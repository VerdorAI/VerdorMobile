/// `GrpcPluginRepository` 进程内真实 gRPC 通道集成测试（分片 SHA-256 校验与窗口状态上报）。
///
/// 依据 `design/0091`、`plan/0095` 与 `spec/0003`（单文件 <= 400 行，零 `.skip`）。
library;

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:test/test.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/plugin.pbgrpc.dart'
    as pluginv1;
import 'package:verdor_mobile/data/grpc_plugin_repository.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';

class _TestPluginService extends pluginv1.PluginServiceBase {
  _TestPluginService({required this.assetBytes, this.tamperSha256 = false});

  final List<int> assetBytes;
  final bool tamperSha256;
  final List<pluginv1.ReportPluginWindowStateRequest> reports =
      <pluginv1.ReportPluginWindowStateRequest>[];

  @override
  Future<pluginv1.ListPluginsResponse> listPlugins(
    grpc.ServiceCall call,
    pluginv1.ListPluginsRequest request,
  ) async {
    return pluginv1.ListPluginsResponse(
      pluginsEnabled: true,
      plugins: <pluginv1.PluginInfo>[
        pluginv1.PluginInfo(
          pluginId: 'demo-win',
          displayName: '示例扩展',
          enabled: true,
          trusted: true,
          abilitiesProvides: <String>['ui.window@v1', 'ui.sdui@v1'],
          windows: <pluginv1.PluginWindowBlueprintInfo>[
            pluginv1.PluginWindowBlueprintInfo(
              windowKey: 'mascot',
              preset: 'overlay',
              title: '状态微标',
              autoOpenOnEnable: true,
              mobile: pluginv1.PluginWindowPlatformInfo(
                mode: 'declarative',
                viewId: 'mobile-overlay',
                liveCapsuleSync: true,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Future<pluginv1.GetPluginViewResponse> getPluginView(
    grpc.ServiceCall call,
    pluginv1.GetPluginViewRequest request,
  ) async {
    return pluginv1.GetPluginViewResponse(
      document: pluginv1.PluginViewDocument(
        viewId: request.viewId,
        layoutHash: 'h1',
        dataRev: Int64(2),
        title: '状态微标',
        root: pluginv1.PluginViewNode(
          id: 'root',
          kind: 'text',
          text: '一切就绪',
        ),
        windowSummary: pluginv1.PluginWindowSummary(
          tone: 'done',
          title: '构建完成',
          subtitle: '全部测试通过',
        ),
      ),
    );
  }

  @override
  Future<pluginv1.ReadPluginAssetChunkResponse> readPluginAssetChunk(
    grpc.ServiceCall call,
    pluginv1.ReadPluginAssetChunkRequest request,
  ) async {
    final expectedEtag = 'etag-v1';
    final digest = tamperSha256
        ? '0000000000000000000000000000000000000000000000000000000000000000'
        : sha256.convert(assetBytes).toString();
    if (request.ifNoneMatch == expectedEtag) {
      return pluginv1.ReadPluginAssetChunkResponse(
        notModified: true,
        contentType: 'image/webp',
        etag: expectedEtag,
        fileSha256: digest,
      );
    }
    final start = request.offset.toInt();
    final end = (start + request.maxBytes).clamp(0, assetBytes.length);
    return pluginv1.ReadPluginAssetChunkResponse(
      notModified: false,
      contentType: 'image/webp',
      etag: expectedEtag,
      fileSha256: digest,
      totalBytes: Int64(assetBytes.length),
      chunk: assetBytes.sublist(start, end),
      eof: end >= assetBytes.length,
    );
  }

  @override
  Future<pluginv1.ReportPluginWindowStateResponse> reportPluginWindowState(
    grpc.ServiceCall call,
    pluginv1.ReportPluginWindowStateRequest request,
  ) async {
    reports.add(request);
    return pluginv1.ReportPluginWindowStateResponse(ok: true);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('GrpcPluginRepository 分片拼装、SHA-256 沙盒落盘、304 复用与窗口状态上报', () async {
    final payload = utf8.encode('verdor-sprite-chunk-' * 700);
    final svc = _TestPluginService(assetBytes: payload);
    final server = grpc.Server.create(services: <grpc.Service>[svc]);
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final channel = grpc.ClientChannel(
      InternetAddress.loopbackIPv4.address,
      port: server.port!,
      options: const grpc.ChannelOptions(
        credentials: grpc.ChannelCredentials.insecure(),
      ),
    );
    final cacheDir = await Directory.systemTemp.createTemp('verdor_plug_cache');
    addTearDown(() async {
      await channel.shutdown();
      await server.shutdown();
      if (await cacheDir.exists()) {
        await cacheDir.delete(recursive: true);
      }
    });

    final repo = GrpcPluginRepository(
      channel,
      cacheDirectory: cacheDir,
      chunkSizeBytes: 4096,
    );

    final plugins = await repo.listPlugins(workspaceRoot: '/ws');
    expect(plugins, hasLength(1));
    expect(plugins.single.windows.single.effectiveMobileViewId, 'mobile-overlay');

    final doc = await repo.getPluginView(
      pluginId: 'demo-win',
      workspaceRoot: '/ws',
      viewId: 'mobile-overlay',
    );
    expect(doc?.windowSummary?.tone, 'done');

    // 分片拼装 + SHA-256 校验 + 沙盒磁盘落盘
    final asset = await repo.readPluginAssetChunk(
      pluginId: 'demo-win',
      workspaceRoot: '/ws',
      assetPath: 'spritesheet.webp',
    );
    expect(asset.notModified, isFalse);
    expect(asset.bytes, payload);
    expect(asset.cachedFilePath, isNotNull);
    expect(File(asset.cachedFilePath!).existsSync(), isTrue);

    // ifNoneMatch 命中 304 后从应用沙盒缓存直接回填字节
    final cached = await repo.readPluginAssetChunk(
      pluginId: 'demo-win',
      workspaceRoot: '/ws',
      assetPath: 'spritesheet.webp',
      ifNoneMatch: asset.etag,
    );
    expect(cached.notModified, isTrue);
    expect(cached.bytes, payload);

    // 路径穿越拒绝
    await expectLater(
      () => repo.readPluginAssetChunk(
        pluginId: 'demo-win',
        workspaceRoot: '/ws',
        assetPath: '../secrets.json',
      ),
      throwsA(isA<VerdorError>()),
    );

    // 上报窗口状态
    final ok = await repo.reportPluginWindowState(
      clientId: 'verdor-mobile',
      pluginId: 'demo-win',
      workspaceRoot: '/ws',
      windows: const <PluginOpenWindowReport>[
        PluginOpenWindowReport(
          windowKey: 'mascot',
          preset: PluginWindowPreset.overlay,
          title: '状态微标',
        ),
      ],
    );
    expect(ok, isTrue);
    expect(svc.reports.single.windows.single.windowKey, 'mascot');
  });

  test('GrpcPluginRepository 拒绝 SHA-256 摘要不匹配的篡改资产', () async {
    final svc = _TestPluginService(
      assetBytes: utf8.encode('tampered-bytes'),
      tamperSha256: true,
    );
    final server = grpc.Server.create(services: <grpc.Service>[svc]);
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final channel = grpc.ClientChannel(
      InternetAddress.loopbackIPv4.address,
      port: server.port!,
      options: const grpc.ChannelOptions(
        credentials: grpc.ChannelCredentials.insecure(),
      ),
    );
    final cacheDir = await Directory.systemTemp.createTemp('verdor_plug_bad');
    addTearDown(() async {
      await channel.shutdown();
      await server.shutdown();
      if (await cacheDir.exists()) {
        await cacheDir.delete(recursive: true);
      }
    });

    final repo = GrpcPluginRepository(channel, cacheDirectory: cacheDir);
    await expectLater(
      () => repo.readPluginAssetChunk(
        pluginId: 'demo-win',
        workspaceRoot: '/ws',
        assetPath: 'spritesheet.webp',
      ),
      throwsA(isA<VerdorError>()),
    );
  });
}
