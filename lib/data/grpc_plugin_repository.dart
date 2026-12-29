/// 基于统一 `ClientChannel` 的插件服务 gRPC 仓储与沙盒分片缓存实现。
///
/// 依据 `design/0091`、`spec/0005` 与 `spec/0019`：
/// - 复用统一 [grpc_api.ClientChannel]，透明穿透直连 TLS 与 `VerdorHub` 零知识 E2EE 隧道；
/// - 封装 `PluginService.{ListPlugins,GetPluginView,InvokePluginAction,ReadPluginAssetChunk,ReportPluginWindowState}`；
/// - `readPluginAssetChunk` 按单片 `<= 1 MiB` 流式拼装上限 `64 MiB` 的插件静态资产，
///   使用纯 Dart `SHA-256` 校验完整性并落盘至应用沙盒缓存目录（拒绝符号链接与路径穿越，
///   绝不触碰鸿蒙 `@kit.AssetStoreKit` `1,024B` 硬件凭据存储区）。
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:grpc/service_api.dart' as grpc_api;
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pb.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/plugin.pbgrpc.dart'
    as pluginv1;
import 'package:verdor_mobile/domain/approval/plugin_approval_models.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';

/// 插件动作调用回执模型。
class PluginActionResultModel {
  /// 构造动作调用结果。
  const PluginActionResultModel({
    required this.ok,
    this.errorMessage = '',
    this.updatedDocument,
    this.composeQuote = '',
  });

  /// 服务端动作是否执行成功。
  final bool ok;

  /// 失败时的可读错误说明。
  final String errorMessage;

  /// 若动作返回刷新后的完整视图文档，则为映射后的领域文档。
  final SduiViewDocumentModel? updatedDocument;

  /// 可选需填入输入框的引用文案。
  final String composeQuote;
}

/// 分片读取并校验落盘后的插件静态资产结果。
class PluginAssetReadResult {
  /// 构造静态资产读取结果。
  const PluginAssetReadResult({
    required this.notModified,
    required this.contentType,
    required this.etag,
    required this.fileSha256,
    required this.bytes,
    this.cachedFilePath,
  });

  /// 命中 `ifNoneMatch` 协商缓存未变更标记。
  final bool notModified;

  /// 资产 MIME 类型。
  final String contentType;

  /// 服务端返回的强 ETag。
  final String etag;

  /// 校验通过的完整文件十六进制 SHA-256 摘要。
  final String fileSha256;

  /// 完整资产二进制字节（`notModified == true` 且本地有缓存时回填缓存字节）。
  final Uint8List bytes;

  /// 落盘于应用沙盒缓存目录的本地绝对路径（供后续复用）。
  final String? cachedFilePath;
}

/// 移动端插件服务抽象仓储接口（便于 Riverpod 注入与纯内存单测替换）。
abstract interface class PluginRepository {
  /// 列举当前工作区下已发现的插件与 `ui.window@v1` 独立窗口蓝图。
  Future<List<PluginDescriptorModel>> listPlugins({
    required String workspaceRoot,
    bool includeDisabled = false,
  });

  /// 拉取指定插件的声明式 `ui.sdui@v1` 视图文档。
  Future<SduiViewDocumentModel?> getPluginView({
    required String pluginId,
    required String workspaceRoot,
    String sessionId = '',
    required String viewId,
    String knownLayoutHash = '',
    int knownDataRev = 0,
    String slot = '',
  });

  /// 触发插件声明的交互动作并获取刷新后的视图文档。
  Future<PluginActionResultModel> invokePluginAction({
    required String pluginId,
    required String workspaceRoot,
    String sessionId = '',
    required String viewId,
    required String actionId,
    String payloadJson = '{}',
    String stateJson = '{}',
  });

  /// 按 `<= 1 MiB` 分片流式拉取插件静态资源、校验 `SHA-256` 并写入应用沙盒缓存目录。
  Future<PluginAssetReadResult> readPluginAssetChunk({
    required String pluginId,
    required String workspaceRoot,
    required String assetPath,
    String ifNoneMatch = '',
  });

  /// 将本机打开的插件窗口脱敏元数据回执至 `VerdorDaemon`。
  Future<bool> reportPluginWindowState({
    required String clientId,
    required String pluginId,
    required String workspaceRoot,
    required List<PluginOpenWindowReport> windows,
  });

  /// 列举当前远端节点上待处理的插件宿主写操作审批请求（`design/0096`）。
  Future<List<PendingPluginApproval>> listPendingPluginApprovals({
    String projectId = '',
    String pluginId = '',
  });

  /// 批准或拒绝指定的插件宿主写操作审批请求。
  Future<PendingPluginApproval> resolvePluginApproval({
    required String approvalId,
    required bool approve,
    String reason = '',
  });
}

/// 基于 `verdor.core.v1.PluginServiceClient` 的真实 gRPC 插件仓储实现。
class GrpcPluginRepository implements PluginRepository {
  /// 单片静态资产读取上限（`1 MiB`）。
  static const int maxChunkBytes = 1024 * 1024;

  /// 单个静态资产允许读取的硬上限（`64 MiB`）。
  static const int maxTotalAssetBytes = 64 * 1024 * 1024;

  /// 使用统一 gRPC 通道与可选沙盒缓存目录构造插件仓储。
  GrpcPluginRepository(
    grpc_api.ClientChannel channel, {
    Directory? cacheDirectory,
    int chunkSizeBytes = maxChunkBytes,
  }) : _client = pluginv1.PluginServiceClient(channel),
       _cacheDirectory =
           cacheDirectory ??
           Directory(
             '${Directory.systemTemp.path}${Platform.pathSeparator}verdor_mobile_plugin_cache',
           ),
       _chunkSizeBytes = chunkSizeBytes.clamp(4096, maxChunkBytes);

  final pluginv1.PluginServiceClient _client;
  final Directory _cacheDirectory;
  final int _chunkSizeBytes;

  @override
  Future<List<PluginDescriptorModel>> listPlugins({
    required String workspaceRoot,
    bool includeDisabled = false,
  }) async {
    try {
      final resp = await _client.listPlugins(
        pluginv1.ListPluginsRequest(
          workspaceRoot: workspaceRoot,
          includeDisabled: includeDisabled,
        ),
      );
      return resp.plugins.map(mapPluginDescriptor).toList(growable: false);
    } on grpc.GrpcError catch (e) {
      if (e.code == grpc.StatusCode.unimplemented) {
        return const <PluginDescriptorModel>[];
      }
      rethrow;
    }
  }

  @override
  Future<SduiViewDocumentModel?> getPluginView({
    required String pluginId,
    required String workspaceRoot,
    String sessionId = '',
    required String viewId,
    String knownLayoutHash = '',
    int knownDataRev = 0,
    String slot = '',
  }) async {
    try {
      final resp = await _client.getPluginView(
        pluginv1.GetPluginViewRequest(
          pluginId: pluginId,
          workspaceRoot: workspaceRoot,
          sessionId: sessionId,
          viewId: viewId,
          knownLayoutHash: knownLayoutHash,
          knownDataRev: Int64(knownDataRev),
          slot: slot,
        ),
      );
      if (resp.notModified || !resp.hasDocument()) {
        return null;
      }
      return mapViewDocument(pluginId, resp.document);
    } on grpc.GrpcError catch (e) {
      if (e.code == grpc.StatusCode.unimplemented) {
        return null;
      }
      rethrow;
    }
  }

  @override
  Future<PluginActionResultModel> invokePluginAction({
    required String pluginId,
    required String workspaceRoot,
    String sessionId = '',
    required String viewId,
    required String actionId,
    String payloadJson = '{}',
    String stateJson = '{}',
  }) async {
    final resp = await _client.invokePluginAction(
      pluginv1.InvokePluginActionRequest(
        pluginId: pluginId,
        workspaceRoot: workspaceRoot,
        sessionId: sessionId,
        viewId: viewId,
        actionId: actionId,
        payloadJson: payloadJson,
        stateJson: stateJson,
      ),
    );
    return PluginActionResultModel(
      ok: resp.ok,
      errorMessage: resp.errorMessage,
      updatedDocument: resp.hasUpdatedDocument()
          ? mapViewDocument(pluginId, resp.updatedDocument)
          : null,
      composeQuote: resp.composeQuote,
    );
  }

  @override
  Future<PluginAssetReadResult> readPluginAssetChunk({
    required String pluginId,
    required String workspaceRoot,
    required String assetPath,
    String ifNoneMatch = '',
  }) async {
    final sanitizedPath = _sanitizeRelativeAssetPath(assetPath);
    if (sanitizedPath == null) {
      throw const VerdorError(
        kind: VerdorErrorKind.unknown,
        userMessage: '扩展资源路径无效，已阻止读取。',
      );
    }

    final buffer = BytesBuilder(copy: false);
    var offset = 0;
    var contentType = 'application/octet-stream';
    var etag = '';
    var expectedSha256 = '';
    var totalBytes = 0;

    while (true) {
      final resp = await _client.readPluginAssetChunk(
        pluginv1.ReadPluginAssetChunkRequest(
          pluginId: pluginId,
          workspaceRoot: workspaceRoot,
          assetPath: sanitizedPath,
          offset: Int64(offset),
          maxBytes: _chunkSizeBytes,
          ifNoneMatch: offset == 0 ? ifNoneMatch : '',
        ),
      );

      if (offset == 0 && resp.notModified) {
        final cached = await _readCachedAsset(
          pluginId: pluginId,
          assetPath: sanitizedPath,
          etag: resp.etag.isNotEmpty ? resp.etag : ifNoneMatch,
        );
        return PluginAssetReadResult(
          notModified: true,
          contentType: resp.contentType,
          etag: resp.etag.isNotEmpty ? resp.etag : ifNoneMatch,
          fileSha256: resp.fileSha256,
          bytes: cached?.bytes ?? Uint8List(0),
          cachedFilePath: cached?.path,
        );
      }

      if (resp.contentType.isNotEmpty) {
        contentType = resp.contentType;
      }
      if (resp.etag.isNotEmpty) {
        etag = resp.etag;
      }
      if (resp.fileSha256.isNotEmpty) {
        expectedSha256 = resp.fileSha256.trim().toLowerCase();
      }
      if (resp.totalBytes.toInt() > 0) {
        totalBytes = resp.totalBytes.toInt();
        if (totalBytes > maxTotalAssetBytes) {
          throw const VerdorError(
            kind: VerdorErrorKind.unknown,
            userMessage: '扩展资源体积超出安全上限，已取消下载。',
          );
        }
      }

      final chunk = resp.chunk;
      if (chunk.length > maxChunkBytes) {
        throw const VerdorError(
          kind: VerdorErrorKind.unknown,
          userMessage: '扩展资源分片超出单次读取上限，已中止传输。',
        );
      }
      if (buffer.length + chunk.length > maxTotalAssetBytes) {
        throw const VerdorError(
          kind: VerdorErrorKind.unknown,
          userMessage: '扩展资源累计体积超出安全上限，已中止传输。',
        );
      }
      buffer.add(chunk);
      offset += chunk.length;

      if (resp.eof || (totalBytes > 0 && offset >= totalBytes)) {
        break;
      }
      if (chunk.isEmpty) {
        throw const VerdorError(
          kind: VerdorErrorKind.unknown,
          userMessage: '扩展资源分片提前中断，未能完整读取。',
        );
      }
    }

    final bytes = buffer.takeBytes();
    final computedSha256 = sha256.convert(bytes).toString().toLowerCase();
    if (expectedSha256.isNotEmpty && computedSha256 != expectedSha256) {
      throw const VerdorError(
        kind: VerdorErrorKind.unknown,
        userMessage: '扩展资源完整性校验未通过，已丢弃该文件。',
      );
    }

    final cacheKeyTag = etag.isNotEmpty ? etag : computedSha256;
    final cachedPath = await _writeCachedAsset(
      pluginId: pluginId,
      assetPath: sanitizedPath,
      etag: cacheKeyTag,
      bytes: bytes,
    );

    return PluginAssetReadResult(
      notModified: false,
      contentType: contentType,
      etag: etag,
      fileSha256: computedSha256,
      bytes: bytes,
      cachedFilePath: cachedPath,
    );
  }

  @override
  Future<bool> reportPluginWindowState({
    required String clientId,
    required String pluginId,
    required String workspaceRoot,
    required List<PluginOpenWindowReport> windows,
  }) async {
    try {
      final resp = await _client.reportPluginWindowState(
        pluginv1.ReportPluginWindowStateRequest(
          clientId: clientId,
          pluginId: pluginId,
          workspaceRoot: workspaceRoot,
          windows: windows.map(
            (w) => pluginv1.PluginOpenWindowInstance(
              windowKey: w.windowKey,
              preset: w.preset.wireValue,
              title: w.title,
              visible: w.visible,
              focused: w.focused,
              alwaysOnTop: w.alwaysOnTop,
              logicalWidth: w.logicalWidth,
              logicalHeight: w.logicalHeight,
            ),
          ),
        ),
      );
      return resp.ok;
    } on grpc.GrpcError catch (e) {
      if (e.code == grpc.StatusCode.unimplemented) {
        return false;
      }
      rethrow;
    }
  }

  @override
  Future<List<PendingPluginApproval>> listPendingPluginApprovals({
    String projectId = '',
    String pluginId = '',
  }) async {
    try {
      final resp = await _client.listPendingPluginApprovals(
        pluginv1.ListPendingPluginApprovalsRequest(
          projectId: projectId,
          pluginId: pluginId,
        ),
      );
      return resp.approvals
          .map(mapPluginActionApproval)
          .toList(growable: false);
    } on grpc.GrpcError catch (e) {
      if (e.code == grpc.StatusCode.unimplemented) {
        return const <PendingPluginApproval>[];
      }
      rethrow;
    }
  }

  @override
  Future<PendingPluginApproval> resolvePluginApproval({
    required String approvalId,
    required bool approve,
    String reason = '',
  }) async {
    final resp = await _client.resolvePluginApproval(
      pluginv1.ResolvePluginApprovalRequest(
        approvalId: approvalId,
        approve: approve,
        reason: reason,
      ),
    );
    return mapPluginActionApproval(resp.approval);
  }

  // ==============================
  // 公开 Protobuf 领域模型映射辅助
  // ==============================

  /// 将 Protobuf [pluginv1.PluginActionApprovalInfo] 映射为领域 [PendingPluginApproval]。
  static PendingPluginApproval mapPluginActionApproval(
    pluginv1.PluginActionApprovalInfo info,
  ) {
    final lifecycle = switch (info.state) {
      pluginv1.PluginActionApprovalState.PLUGIN_ACTION_APPROVAL_STATE_APPROVED =>
        PluginApprovalLifecycle.approved,
      pluginv1.PluginActionApprovalState.PLUGIN_ACTION_APPROVAL_STATE_DENIED =>
        PluginApprovalLifecycle.denied,
      pluginv1.PluginActionApprovalState.PLUGIN_ACTION_APPROVAL_STATE_EXPIRED =>
        PluginApprovalLifecycle.expired,
      pluginv1.PluginActionApprovalState.PLUGIN_ACTION_APPROVAL_STATE_REVOKED =>
        PluginApprovalLifecycle.revoked,
      pluginv1.PluginActionApprovalState.PLUGIN_ACTION_APPROVAL_STATE_PENDING ||
      pluginv1
          .PluginActionApprovalState
          .PLUGIN_ACTION_APPROVAL_STATE_UNSPECIFIED ||
      _ => PluginApprovalLifecycle.pending,
    };
    final displayName = info.pluginDisplayName.trim().isNotEmpty
        ? info.pluginDisplayName.trim()
        : info.pluginId.trim();
    return PendingPluginApproval(
      approvalId: info.approvalId,
      pluginId: info.pluginId,
      pluginDisplayName: displayName.isNotEmpty ? displayName : '扩展插件',
      actionKind: info.actionKind,
      targetSummary: info.targetSummary,
      previewDiff: info.previewDiff,
      contentSha256: info.contentSha256,
      reason: info.reason,
      projectId: info.projectId,
      sessionId: info.sessionId,
      mountId: info.mountId,
      lifecycle: lifecycle,
      createdAtMs: info.createdUnixMs.toInt(),
      expiresAtMs: info.expiresUnixMs.toInt(),
      resolvedAtMs: info.resolvedUnixMs.toInt(),
    );
  }

  /// 将 Protobuf [pluginv1.PluginInfo] 映射为纯 Dart [PluginDescriptorModel]。
  ///
  /// 同步解析 `abilities_provides`、`granted_permissions`、`right_side.registered_views`
  /// 及 `windows` 蓝图，支撑 `design/0091` 独立窗口与 `design/0097` 时间线动作安全校验。
  static PluginDescriptorModel mapPluginDescriptor(pluginv1.PluginInfo info) {
    final displayName = info.displayName.trim().isNotEmpty
        ? info.displayName.trim()
        : info.pluginId;
    final hasRightSide = info.hasRightSide();
    final rightSide = hasRightSide ? info.rightSide : null;
    final registeredViews = rightSide == null
        ? const <PluginRegisteredViewModel>[]
        : rightSide.registeredViews
              .where((v) => v.viewId.trim().isNotEmpty)
              .map(mapRegisteredView)
              .toList(growable: false);
    final lifecycleState = switch (info.state) {
      pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_READY =>
        PluginDescriptorLifecycleState.ready,
      pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_STOPPED =>
        PluginDescriptorLifecycleState.stopped,
      pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_UNTRUSTED =>
        PluginDescriptorLifecycleState.untrusted,
      pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_DISABLED =>
        PluginDescriptorLifecycleState.disabled,
      pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_ERROR =>
        PluginDescriptorLifecycleState.error,
      pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_UNSPECIFIED || _ =>
        PluginDescriptorLifecycleState.unspecified,
    };
    return PluginDescriptorModel(
      pluginId: info.pluginId,
      displayName: displayName,
      description: info.description,
      enabled: info.enabled,
      trusted: info.trusted,
      requiresPermissionReview: info.requiresPermissionReview,
      lifecycleState: lifecycleState,
      abilitiesProvides: List<String>.unmodifiable(info.abilitiesProvides),
      grantedPermissions: List<String>.unmodifiable(info.grantedPermissions),
      rightSideRegistered: rightSide?.register ?? false,
      rightSideTitle: rightSide?.title.trim() ?? '',
      registeredViews: List<PluginRegisteredViewModel>.unmodifiable(
        registeredViews,
      ),
      windows: info.windows
          .map(
            (bp) => mapWindowBlueprint(
              pluginId: info.pluginId,
              pluginDisplayName: displayName,
              blueprint: bp,
            ),
          )
          .toList(growable: false),
    );
  }

  /// 将 Protobuf [pluginv1.PluginRegisteredView] 映射为纯 Dart [PluginRegisteredViewModel]。
  static PluginRegisteredViewModel mapRegisteredView(
    pluginv1.PluginRegisteredView view,
  ) {
    final slot = view.slot.trim().toLowerCase();
    return PluginRegisteredViewModel(
      viewId: view.viewId.trim(),
      slot: slot.isNotEmpty ? slot : 'compact',
      title: view.title.trim(),
      skeletonKind: view.skeletonKind.trim(),
      staleAfterMs: view.staleAfterMs,
      optimisticTitleTemplate: view.optimisticTitleTemplate.trim(),
      optimisticSubtitleTemplate: view.optimisticSubtitleTemplate.trim(),
    );
  }

  /// 将 Protobuf [pluginv1.PluginWindowBlueprintInfo] 映射为领域蓝图模型。
  static PluginWindowBlueprintModel mapWindowBlueprint({
    required String pluginId,
    required String pluginDisplayName,
    required pluginv1.PluginWindowBlueprintInfo blueprint,
  }) {
    final mobile = blueprint.hasMobile() ? blueprint.mobile : null;
    final popover = blueprint.hasPopover() ? blueprint.popover : null;
    return PluginWindowBlueprintModel(
      pluginId: pluginId,
      pluginDisplayName: pluginDisplayName,
      windowKey: blueprint.windowKey,
      preset: PluginWindowPreset.fromWireValue(blueprint.preset),
      title: blueprint.title,
      icon: blueprint.icon,
      autoOpenOnEnable: blueprint.autoOpenOnEnable,
      allowPopOutFromTab: blueprint.allowPopOutFromTab,
      uiMode: blueprint.uiMode.isNotEmpty ? blueprint.uiMode : 'declarative',
      viewId: blueprint.viewId.isNotEmpty ? blueprint.viewId : 'main',
      staticViewPath: blueprint.staticViewPath,
      defaultWidth: blueprint.defaultWidth,
      defaultHeight: blueprint.defaultHeight,
      resizable: blueprint.resizable,
      snapToEdge: blueprint.snapToEdge,
      popoverEnabled: popover?.enabled ?? false,
      popoverViewId: popover?.viewId ?? '',
      mobileMode: mobile != null && mobile.mode.isNotEmpty
          ? PluginWindowPlatformMode.fromWireValue(mobile.mode)
          : PluginWindowPlatformMode.declarative,
      mobileViewId: mobile?.viewId ?? '',
      mobileStaticViewPath: mobile?.staticViewPath ?? '',
      liveCapsuleSync: mobile?.liveCapsuleSync ?? false,
    );
  }

  /// 将 Protobuf [pluginv1.PluginWindowSummary] 映射为紧凑脱敏摘要模型。
  static PluginWindowSummaryModel mapWindowSummary(
    pluginv1.PluginWindowSummary summary,
  ) {
    return PluginWindowSummaryModel(
      tone: summary.tone.trim().isNotEmpty ? summary.tone.trim() : 'default',
      title: summary.title.trim(),
      subtitle: summary.subtitle.trim(),
      badgeCount: summary.badgeCount,
      targetSessionId: summary.targetSessionId.trim(),
    );
  }

  /// 将 Protobuf [noticev1.PluginWindowCommandNotice] 映射为领域指令模型。
  static PluginWindowCommandModel mapWindowCommandNotice(
    noticev1.PluginWindowCommandNotice notice,
  ) {
    return PluginWindowCommandModel(
      pluginId: notice.pluginId,
      workspaceRoot: notice.workspaceRoot,
      sessionId: notice.sessionId,
      op: PluginWindowCommandOp.fromWireValue(notice.op),
      windowKey: notice.windowKey,
      preset: PluginWindowPreset.fromWireValue(notice.preset),
      blueprintKey: notice.blueprintKey,
      title: notice.title,
      viewId: notice.viewId,
      stateJson: notice.stateJson,
      preferredWidth: notice.preferredWidth,
      preferredHeight: notice.preferredHeight,
      userInitiated: notice.userInitiated,
      visible: notice.hasVisible() ? notice.visible : null,
      summary: notice.hasSummary() ? mapWindowSummary(notice.summary) : null,
      refreshView: notice.refreshView,
    );
  }

  /// 将 Protobuf [pluginv1.PluginViewDocument] 映射为纯 Dart [SduiViewDocumentModel]。
  static SduiViewDocumentModel mapViewDocument(
    String pluginId,
    pluginv1.PluginViewDocument doc,
  ) {
    final stateMap = _tryDecodeObject(doc.stateJson);
    return SduiViewDocumentModel(
      pluginId: pluginId,
      viewId: doc.viewId.isNotEmpty ? doc.viewId : 'main',
      layoutHash: doc.layoutHash,
      dataRev: doc.dataRev.toInt(),
      title: doc.title,
      subtitle: doc.subtitle,
      state: stateMap,
      root: doc.hasRoot() ? mapViewNode(doc.root) : null,
      footerActions: doc.footerActions.map(mapViewNode).toList(growable: false),
      windowSummary: doc.hasWindowSummary()
          ? mapWindowSummary(doc.windowSummary)
          : null,
    );
  }

  /// 递归将 Protobuf [pluginv1.PluginViewNode] 映射为领域节点模型。
  static SduiViewNodeModel mapViewNode(pluginv1.PluginViewNode node) {
    final props = _tryDecodeDynamicMap(node.propsJson);
    final payload = _tryDecodeDynamicMap(node.actionPayloadJson);
    final spriteSpec = node.kind == 'sprite_sheet'
        ? SduiSpriteSheetSpec.fromJson(props)
        : null;
    return SduiViewNodeModel(
      id: node.id,
      kind: node.kind,
      label: node.label,
      text: node.text,
      tone: node.tone.isNotEmpty ? node.tone : 'default',
      stateKey: node.stateKey,
      actionId: node.actionId,
      actionKind: node.actionKind,
      actionPayload: payload,
      props: props,
      spriteSheet: spriteSpec,
      children: node.children.map(mapViewNode).toList(growable: false),
    );
  }

  // ==============================
  // 私有应用沙盒缓存读写与路径安全校验
  // ==============================

  String? _sanitizeRelativeAssetPath(String rawPath) {
    final normalized = rawPath.trim().replaceAll(r'\', '/');
    if (normalized.isEmpty || normalized.startsWith('/')) {
      return null;
    }
    final segments = normalized.split('/');
    final clean = <String>[];
    for (final seg in segments) {
      if (seg.isEmpty || seg == '.' || seg == '..') {
        return null;
      }
      if (seg.contains('\u0000')) {
        return null;
      }
      clean.add(seg);
    }
    return clean.join('/');
  }

  File _resolveCacheFile({
    required String pluginId,
    required String assetPath,
    required String etag,
  }) {
    final digest = sha256
        .convert(utf8.encode('$pluginId\u0000$assetPath\u0000$etag'))
        .toString();
    final safePlugin = pluginId.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    return File(
      '${_cacheDirectory.path}${Platform.pathSeparator}$safePlugin'
      '${Platform.pathSeparator}$digest.bin',
    );
  }

  Future<({Uint8List bytes, String path})?> _readCachedAsset({
    required String pluginId,
    required String assetPath,
    required String etag,
  }) async {
    if (etag.isEmpty) {
      return null;
    }
    try {
      final file = _resolveCacheFile(
        pluginId: pluginId,
        assetPath: assetPath,
        etag: etag,
      );
      if (await FileSystemEntity.isLink(file.path)) {
        return null;
      }
      if (!await file.exists()) {
        return null;
      }
      final bytes = await file.readAsBytes();
      return (bytes: bytes, path: file.path);
    } catch (_) {
      return null;
    }
  }

  Future<String?> _writeCachedAsset({
    required String pluginId,
    required String assetPath,
    required String etag,
    required Uint8List bytes,
  }) async {
    try {
      if (await FileSystemEntity.isLink(_cacheDirectory.path)) {
        return null;
      }
      await _cacheDirectory.create(recursive: true);
      final target = _resolveCacheFile(
        pluginId: pluginId,
        assetPath: assetPath,
        etag: etag,
      );
      final parent = target.parent;
      if (await FileSystemEntity.isLink(parent.path)) {
        return null;
      }
      await parent.create(recursive: true);
      if (await FileSystemEntity.isLink(target.path)) {
        return null;
      }
      final tmp = File(
        '${target.path}.tmp.${DateTime.now().microsecondsSinceEpoch}',
      );
      await tmp.writeAsBytes(bytes, flush: true);
      await tmp.rename(target.path);
      return target.path;
    } catch (_) {
      return null;
    }
  }

  static Map<String, Object?> _tryDecodeObject(String rawJson) {
    final trimmed = rawJson.trim();
    if (trimmed.isEmpty) {
      return const <String, Object?>{};
    }
    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is Map<dynamic, dynamic>) {
        return Map<String, Object?>.unmodifiable(
          decoded.map<String, Object?>(
            (key, value) => MapEntry<String, Object?>(key.toString(), value),
          ),
        );
      }
    } catch (_) {}
    return const <String, Object?>{};
  }

  static Map<String, dynamic> _tryDecodeDynamicMap(String rawJson) {
    final trimmed = rawJson.trim();
    if (trimmed.isEmpty) {
      return const <String, dynamic>{};
    }
    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is Map<dynamic, dynamic>) {
        return Map<String, dynamic>.unmodifiable(
          decoded.map<String, dynamic>(
            (key, value) => MapEntry<String, dynamic>(key.toString(), value),
          ),
        );
      }
    } catch (_) {}
    return const <String, dynamic>{};
  }
}
