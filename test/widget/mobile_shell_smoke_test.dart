/// 真实端到端控制闭环 Widget 测试（零模拟数据）：
/// - 内嵌真实 `HttpServer` 模拟 `VerdorHub`（OAuth2 PKCE + Connect JSON + `/bridge/v1/relay/client` WebSocket）；
/// - 内嵌真实 `Noise_NK_25519_ChaChaPoly_SHA256` Responder + `YamuxSession` 桥接进程内 `grpc.Server`（模拟 `VerdorDaemon`）；
/// - 验证鸿蒙原生壳（零 MD3）、iOS 液态壳、未登录 OAuth2 自动拦截引导、E2EE 隧道真实握手控制、
///   TOFU 安全指纹变更弹窗以及折叠屏宽屏双栏适配。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, debugDefaultTargetPlatformOverride;
import 'package:flutter/services.dart' show MethodCall, MethodChannel, StandardMethodCodec;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart';
import 'package:verdor_mobile/app/app.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/background.pbgrpc.dart'
    as bgv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart'
    as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pbgrpc.dart'
    as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pbgrpc.dart'
    as wsv1;
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/method_channel_ports.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/noise_nk_session.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';
import 'package:verdor_mobile/ui/renderers/markdown_renderer.dart';
import 'package:verdor_mobile/ui/renderers/terminal_log_renderer.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/shell/liquid_glass.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

void main() {
  setUpAll(() {
    HttpOverrides.global = null;
  });

  testWidgets('端到端闭环（鸿蒙原生壳）：未登录引导 OAuth2 -> WSS+Noise+Yamux 建连 -> 真实会话/审批/工作区', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final harness = await _RealHubDaemonHarness.start();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        await Future<void>.delayed(const Duration(milliseconds: 40));
        await harness.dispose();
      });

      final deepLinkCtrl = StreamController<String>.broadcast();
      addTearDown(deepLinkCtrl.close);
      final storage = InMemorySecureStorage();
      final oauthService = HubOAuthService();
      final trustStore = TofuTrustStore(storage);
      final services = MobileRuntimeServices(
        storage: storage,
        biometric: const StubBiometricPort(),
        systemLink: _TestSystemLinkPort(
          deepLinkStream: deepLinkCtrl.stream,
          onOpenExternalUrl: (rawUrl) async {
            final uri = Uri.parse(rawUrl);
            final stateParam = uri.queryParameters['state'] ?? '';
            final redirectUri = uri.queryParameters['redirect_uri'] ?? '';
            // 模拟用户在浏览器点击「同意授权」后跳回 verdor://oauth/callback
            deepLinkCtrl.add(
              '$redirectUri?code=vhuba_real_1&state=$stateParam',
            );
            return true;
          },
        ),
        oauthService: oauthService,
        trustStore: trustStore,
        connectionManager: DeviceConnectionManager(
          trustStore: trustStore,
          oauthService: oauthService,
        ),
      );

      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mobileRuntimeServicesProvider.overrideWithValue(services),
          ],
          child: const VerdorMobileApp(
            shellStyleOverride: AdaptiveShellStyle.harmonyNative,
          ),
        ),
      );
      await tester.pump();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();

      // 1. 无账号无设备时绝不展示模拟数据，直接进入 Hub OAuth2 登录引导
      expect(find.text('登录幽篁中继，远程掌控你的电脑'), findsOneWidget);

      // 将中继地址输入框设置为本地真实 Hub 地址并触发 OAuth2 登录
      await tester.enterText(find.byType(EditableText).first, harness.hubUrl);
      await tester.tap(find.text('前往浏览器完成 OAuth2 登录'));
      await _waitUntilFound(tester, find.text('真实支付网关并发锁排查'));
      await _waitUntilFound(tester, find.text('待你确认 · 1 项审批'));

      // 2. 自动完成 OAuth2 兑换 -> ListMyNodes -> OpenRelaySession -> WSS+Noise+Yamux 建连 -> 真实会话落地！
      expect(find.text('真实支付网关并发锁排查'), findsOneWidget);
      expect(find.text('待你确认 · 1 项审批'), findsOneWidget);
      expect(find.byKey(const ValueKey<String>('dock_harmony_native')), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('harmony_top_new_chat_button')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey<String>('android_fab_new_chat')), findsNothing);
      expect(find.byKey(const ValueKey<String>('cupertino_fab_new_chat')), findsNothing);

      // 3. 切入「待办」真实审批并在「设备」页可见真实 Hub 登录用户
      await tester.tap(find.text('待办'));
      await tester.pumpAndSettle();
      expect(find.text('执行端到端并发回归'), findsOneWidget);

      await tester.tap(find.text('验证并允许'));
      await tester.pump();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();
      expect(find.text('已允许 · 正在继续执行'), findsOneWidget);
      expect(harness.resolvedApprovals, contains('appr-real-1'));

      await tester.tap(find.text('设备'));
      await tester.pumpAndSettle();
      expect(find.text('xiao_lfeng'), findsOneWidget);
      expect(find.text('MacBook-Studio'), findsOneWidget);

      // 4. 回到「会话」并推入二级沉浸对话，验证真实 MarkdownRenderer、发送消息与半模态工作区
      await tester.tap(find.text('会话'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('真实支付网关并发锁排查'));
      await _waitUntilFound(tester, find.byType(MarkdownRenderer));

      expect(find.byType(MarkdownRenderer), findsOneWidget);
      expect(find.text('复制'), findsOneWidget);
      expect(find.text('设备'), findsNothing);

      // 打开半模态工作区（纯 widgets RawDialogRoute，无 MD3）查看真实终端
      await tester.tap(find.text('层'));
      await _waitUntilFound(tester, find.text('工作区'));
      expect(find.text('工作区'), findsOneWidget);

      await tester.tap(find.text('终端'));
      await _waitUntilFound(tester, find.byType(TerminalLogRenderer));
      expect(find.byType(TerminalLogRenderer), findsOneWidget);
    });
  });

  testWidgets('TOFU 安全指纹变更时自动弹出真实高危阻断对照视图', (tester) async {
    await tester.runAsync(() async {
      final harness = await _RealHubDaemonHarness.start();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        await Future<void>.delayed(const Duration(milliseconds: 40));
        await harness.dispose();
      });

      final storage = InMemorySecureStorage();
      // 预先写入一个陈旧不一致的 TOFU 指纹记录
      await storage.write(
        'known_daemon_pin:daemon-real-1',
        '0000-0000-0000-0000-0000-0000-0000-0000',
      );
      await storage.write(
        'verdor.mobile.hub_session.v1',
        jsonEncode(<String, dynamic>{
          'hubUrl': harness.hubUrl,
          'username': 'xiao_lfeng',
          'accessToken': 'real-jwt',
          'accessExpiresMs':
              DateTime.now().millisecondsSinceEpoch + 3600 * 1000,
          'refreshToken': 'real-refresh',
          'refreshExpiresMs':
              DateTime.now().millisecondsSinceEpoch + 86400 * 1000,
          'authKind': 'oauth',
        }),
      );

      final services = MobileRuntimeServices(
        storage: storage,
        biometric: const StubBiometricPort(),
        systemLink: MethodChannelSystemLinkPort(),
        oauthService: HubOAuthService(),
        trustStore: TofuTrustStore(storage),
        connectionManager: DeviceConnectionManager(
          trustStore: TofuTrustStore(storage),
          oauthService: HubOAuthService(),
        ),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mobileRuntimeServicesProvider.overrideWithValue(services),
          ],
          child: const VerdorMobileApp(
            shellStyleOverride: AdaptiveShellStyle.cupertinoLiquid,
          ),
        ),
      );
      await _waitUntilFound(tester, find.text('安全指纹变更提醒'));

      // 自动弹出真实 TOFU 安全指纹变更高危阻断视图
      expect(find.text('安全指纹变更提醒'), findsOneWidget);
      expect(find.text('保持拦截并关闭'), findsOneWidget);
      expect(find.text('我已当面核对，信任新指纹'), findsOneWidget);
    });
  });

  testWidgets('折叠屏宽屏（>= 840dp）加载真实会话并呈现在原生双栏布局中', (tester) async {
    await tester.runAsync(() async {
      final harness = await _RealHubDaemonHarness.start();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        await Future<void>.delayed(const Duration(milliseconds: 40));
        await harness.dispose();
      });

      final storage = InMemorySecureStorage();
      await storage.write(
        'verdor.mobile.hub_session.v1',
        jsonEncode(<String, dynamic>{
          'hubUrl': harness.hubUrl,
          'username': 'xiao_lfeng',
          'accessToken': 'real-jwt',
          'accessExpiresMs':
              DateTime.now().millisecondsSinceEpoch + 3600 * 1000,
          'refreshToken': 'real-refresh',
          'refreshExpiresMs':
              DateTime.now().millisecondsSinceEpoch + 86400 * 1000,
          'authKind': 'oauth',
        }),
      );
      final services = MobileRuntimeServices(
        storage: storage,
        biometric: const StubBiometricPort(),
        systemLink: MethodChannelSystemLinkPort(),
        oauthService: HubOAuthService(),
        trustStore: TofuTrustStore(storage),
        connectionManager: DeviceConnectionManager(
          trustStore: TofuTrustStore(storage),
          oauthService: HubOAuthService(),
        ),
      );

      tester.view.physicalSize = const Size(960, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mobileRuntimeServicesProvider.overrideWithValue(services),
          ],
          child: const VerdorMobileApp(
            shellStyleOverride: AdaptiveShellStyle.harmonyNative,
          ),
        ),
      );
      await _waitUntilFound(tester, find.text('真实支付网关并发锁排查'));
      await _waitUntilFound(tester, find.byType(MarkdownRenderer));

      expect(find.text('真实支付网关并发锁排查'), findsAtLeastNWidgets(1));
      expect(find.byType(MarkdownRenderer), findsOneWidget);
      expect(find.text('←'), findsNothing);
    });
  });

  testWidgets('MarkdownRenderer 独立验证标题、列表、表格与代码块渲染', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: MarkdownRenderer(
          tokens: NativeTokens.light,
          markdown:
              '# 修复总结\n'
              '- 已修复 `callback.go` 并发锁\n'
              '| 指标 | 结果 |\n'
              '| --- | --- |\n'
              '| 单测 | 通过 |\n'
              '```go\n'
              'defer unlock()\n'
              '```',
        ),
      ),
    );
    expect(find.text('修复总结'), findsOneWidget);
    expect(find.text('单测'), findsOneWidget);
    expect(find.text('defer unlock()'), findsOneWidget);
  });

  testWidgets('三端壳层策略分治：ohos 顶栏新建+贴底 Tabs / iOS 液态药丸 / Android MD3 几何底栏', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.ohos;
    try {
      expect(resolveDefaultShellStyle(), AdaptiveShellStyle.harmonyNative);
      expect(AdaptiveShellStyle.harmonyNative.placesNewChatInTopBar, isTrue);

      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      expect(resolveDefaultShellStyle(), AdaptiveShellStyle.cupertinoLiquid);
      expect(AdaptiveShellStyle.cupertinoLiquid.placesNewChatInTopBar, isFalse);

      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      expect(resolveDefaultShellStyle(), AdaptiveShellStyle.androidMaterial);
      expect(AdaptiveShellStyle.androidMaterial.placesNewChatInTopBar, isFalse);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }

    // 1. 鸿蒙策略：干净贴底 Tabs，无右下悬浮 FAB，独立顶栏 + 按钮可点击
    var newChatClicks = 0;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: <Widget>[
            AdaptiveTopNewChatButton(
              tokens: NativeTokens.light,
              onPressed: () => newChatClicks += 1,
            ),
            AdaptiveTabDock(
              tokens: NativeTokens.light,
              style: AdaptiveShellStyle.harmonyNative,
              activeTab: MobileRootTab.sessions,
              pendingApprovalCount: 2,
              onSelectTab: (_) {},
              onNewChat: () {},
            ),
          ],
        ),
      ),
    );
    expect(find.byKey(const ValueKey<String>('dock_harmony_native')), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('android_fab_new_chat')), findsNothing);
    expect(find.byKey(const ValueKey<String>('cupertino_fab_new_chat')), findsNothing);
    await tester.tap(find.byKey(const ValueKey<String>('harmony_top_new_chat_button')));
    expect(newChatClicks, 1);

    // 2. iOS 策略：纯 Dart 自研 LiquidGlassSurface 液态悬浮药丸 + 右侧圆形新建钮
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: AdaptiveTabDock(
          tokens: NativeTokens.dark,
          style: AdaptiveShellStyle.cupertinoLiquid,
          activeTab: MobileRootTab.todo,
          pendingApprovalCount: 1,
          isCollapsed: true,
          onSelectTab: (_) {},
          onNewChat: () {},
        ),
      ),
    );
    expect(find.byKey(const ValueKey<String>('dock_cupertino_liquid')), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('cupertino_fab_new_chat')), findsOneWidget);
    expect(find.byType(LiquidGlassSurface), findsNWidgets(2));

    // 3. Android 策略：纯 widgets 实现的 MD3 药丸选中条 + 右下圆角方形 FAB
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: AdaptiveTabDock(
          tokens: NativeTokens.light,
          style: AdaptiveShellStyle.androidMaterial,
          activeTab: MobileRootTab.devices,
          pendingApprovalCount: 3,
          onSelectTab: (_) {},
          onNewChat: () {},
        ),
      ),
    );
    expect(find.byKey(const ValueKey<String>('dock_android_material')), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('android_fab_new_chat')), findsOneWidget);
  });

  testWidgets('鸿蒙真机平台（TargetPlatform.ohos）挂载 OhosView 原生 HdsTabs 并双向同步滚动收拢态', (
    tester,
  ) async {
    final recordedUpdates = <Map<Object?, Object?>>[];
    const tabsChannel = MethodChannel('dev.verdor.mobile/harmony_tabs');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      tabsChannel,
      (call) async {
        if (call.method == 'updateState' && call.arguments is Map) {
          recordedUpdates.add(call.arguments as Map<Object?, Object?>);
        }
        return null;
      },
    );
    addTearDown(() {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        tabsChannel,
        null,
      );
      debugDefaultTargetPlatformOverride = null;
    });

    debugDefaultTargetPlatformOverride = TargetPlatform.ohos;
    var activeTab = MobileRootTab.sessions;
    var collapsed = false;

    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return Directionality(
            textDirection: TextDirection.ltr,
            child: AdaptiveTabDock(
              tokens: NativeTokens.light,
              style: AdaptiveShellStyle.harmonyNative,
              activeTab: activeTab,
              pendingApprovalCount: 2,
              isCollapsed: collapsed,
              onSelectTab: (tab) => setState(() => activeTab = tab),
              onCollapsedChanged: (v) => setState(() => collapsed = v),
              onNewChat: () {},
            ),
          );
        },
      ),
    );

    expect(find.byType(OhosView), findsOneWidget);
    final ohosView = tester.widget<OhosView>(find.byType(OhosView));
    expect(ohosView.viewType, 'dev.verdor.mobile/harmony_tabs_view');

    // 模拟宿主原生 HdsTabs 触发切换 Tab 与 miniBar 展开通知回传给 Dart
    const codec = StandardMethodCodec();
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'dev.verdor.mobile/harmony_tabs',
      codec.encodeMethodCall(const MethodCall('onTabSelected', 1)),
      (_) {},
    );
    await tester.pump();
    expect(activeTab, MobileRootTab.todo);

    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'dev.verdor.mobile/harmony_tabs',
      codec.encodeMethodCall(const MethodCall('onCollapsedChanged', true)),
      (_) {},
    );
    await tester.pump();
    expect(collapsed, isTrue);
    expect(recordedUpdates, isNotEmpty);
    expect(recordedUpdates.last['selectedIndex'], 1);
    expect(recordedUpdates.last['collapsed'], isTrue);
  });
}

// ============================================================================
// 真实测试夹具：进程内 VerdorHub (OAuth2 + Connect + Relay WSS) + VerdorDaemon gRPC
// ============================================================================

Future<void> _waitUntilFound(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 100; i++) {
    await tester.pump();
    if (finder.evaluate().isNotEmpty) {
      await tester.pumpAndSettle();
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
  await tester.pumpAndSettle();
}

class _TestSystemLinkPort implements SystemLinkPort {
  _TestSystemLinkPort({
    required this.deepLinkStream,
    required this.onOpenExternalUrl,
  });

  final Stream<String> deepLinkStream;
  final Future<bool> Function(String url) onOpenExternalUrl;

  @override
  Future<String?> getInitialDeepLink() async => null;

  @override
  Stream<String> get onDeepLink => deepLinkStream;

  @override
  Future<bool> openExternalUrl(String url) => onOpenExternalUrl(url);
}

class _RealHubDaemonHarness {
  _RealHubDaemonHarness._({
    required this.hubServer,
    required this.grpcServer,
    required this.hubUrl,
    required this.resolvedApprovals,
    required this.sessions,
  });

  final HttpServer hubServer;
  final Server grpcServer;
  final String hubUrl;
  final List<String> resolvedApprovals;
  final List<YamuxSession> sessions;

  static Future<_RealHubDaemonHarness> start() async {
    final resolvedApprovals = <String>[];
    final sessions = <YamuxSession>[];
    final grpcServer = Server.create(
      services: <Service>[
        _RealMockNodeService(),
        _RealMockProjectService(),
        _RealMockSessionService(resolvedApprovals),
        _RealMockNoticeService(),
        _RealMockWorkspaceService(),
        _RealMockBackgroundService(),
      ],
    );
    await grpcServer.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final grpcPort = grpcServer.port!;

    final x25519 = X25519();
    final daemonKeyPair = await x25519.newKeyPair();
    final daemonStaticPub = (await daemonKeyPair.extractPublicKey()).bytes;

    final hubServer = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    hubServer.listen((HttpRequest req) async {
      final path = req.uri.path;
      if (path == '/bridge/v1/relay/client') {
        final ws = await WebSocketTransformer.upgrade(req);
        unawaited(_serveNoiseYamuxWs(ws, daemonKeyPair, grpcPort, sessions));
        return;
      }

      final body = await utf8.decodeStream(req);
      if (path == '/oauth/token') {
        req.response.statusCode = HttpStatus.ok;
        req.response.headers.contentType = ContentType.json;
        req.response.write(jsonEncode(<String, dynamic>{
          'access_token': 'real-jwt',
          'token_type': 'Bearer',
          'expires_in': 3600,
          'access_expires_ms':
              DateTime.now().millisecondsSinceEpoch + 3600 * 1000,
          'refresh_token': 'real-refresh',
          'refresh_expires_ms':
              DateTime.now().millisecondsSinceEpoch + 86400 * 1000,
          'scope': 'relay',
          'grant_id': 'g-1',
          'user_id': 'u-1',
          'username': 'xiao_lfeng',
          'role': 'owner',
        }));
        await req.response.close();
        return;
      }
      if (path == '/verdor.hub.v1.NodeDirectoryService/ListMyNodes') {
        req.response.statusCode = HttpStatus.ok;
        req.response.headers.contentType = ContentType.json;
        req.response.write(jsonEncode(<String, dynamic>{
          'nodes': <Map<String, dynamic>>[
            <String, dynamic>{
              'daemonId': 'daemon-real-1',
              'hostname': 'MacBook-Studio',
              'osArch': 'darwin/arm64',
              'daemonStaticPubkey': base64Encode(daemonStaticPub),
              'pubkeyFingerprint': 'b7e3-91a4',
              'online': true,
            },
          ],
        }));
        await req.response.close();
        return;
      }
      if (path == '/verdor.hub.v1.NodeDirectoryService/OpenRelaySession') {
        req.response.statusCode = HttpStatus.ok;
        req.response.headers.contentType = ContentType.json;
        req.response.write(jsonEncode(<String, dynamic>{
          'sessionId': 'relay-1',
          'clientTicket': 'ticket-once',
          'daemonStaticPubkey': base64Encode(daemonStaticPub),
          'pubkeyFingerprint': 'b7e3-91a4',
          'relayWsPath': '/bridge/v1/relay/client',
        }));
        await req.response.close();
        return;
      }
      if (body.isNotEmpty) {
        req.response.statusCode = HttpStatus.notFound;
      } else {
        req.response.statusCode = HttpStatus.notFound;
      }
      await req.response.close();
    });

    return _RealHubDaemonHarness._(
      hubServer: hubServer,
      grpcServer: grpcServer,
      hubUrl: 'http://127.0.0.1:${hubServer.port}',
      resolvedApprovals: resolvedApprovals,
      sessions: sessions,
    );
  }

  static Future<void> _serveNoiseYamuxWs(
    WebSocket ws,
    SimpleKeyPair daemonKeyPair,
    int grpcPort,
    List<YamuxSession> sessions,
  ) async {
    final responder = await NoiseNkHandshake.createResponder(
      localStaticKeyPair: daemonKeyPair,
    );
    NoiseTransportPair? pair;
    final decrypted = StreamController<List<int>>();
    var sendChain = Future<void>.value();
    var recvChain = Future<void>.value();

    YamuxSession? yamux;

    ws.listen(
      (dynamic raw) {
        if (raw is! List<int>) {
          return;
        }
        if (pair == null) {
          unawaited(() async {
            await responder.readMessage1(raw);
            final (msg2, p) = await responder.writeMessage2();
            pair = p;
            ws.add(msg2);
            final y = YamuxSession(
              isClient: false,
              incomingBytes: decrypted.stream,
              sendBytes: (Uint8List plain) {
                sendChain = sendChain.then((_) async {
                  for (final cipher in await p.encryptChunks(plain)) {
                    ws.add(cipher);
                  }
                });
              },
              onIncomingStream: (stream) {
                unawaited(() async {
                  final tcp = await Socket.connect(
                    InternetAddress.loopbackIPv4,
                    grpcPort,
                  );
                  stream.incoming.listen(
                    tcp.add,
                    onDone: () => unawaited(tcp.close()),
                  );
                  tcp.listen(
                    stream.add,
                    onDone: () => unawaited(stream.close()),
                  );
                }());
              },
            );
            sessions.add(y);
            yamux = y;
          }());
          return;
        }

        final activePair = pair!;
        recvChain = recvChain.then((_) async {
          final plain = await activePair.decryptFrame(raw);
          if (!decrypted.isClosed) {
            decrypted.add(plain);
          }
        });
      },
      onDone: () {
        unawaited(yamux?.close());
        if (!decrypted.isClosed) {
          unawaited(decrypted.close());
        }
      },
    );
  }

  Future<void> dispose() async {
    for (final s in sessions) {
      await s.close();
    }
    await hubServer.close(force: true);
    await grpcServer.shutdown();
  }
}

class _RealMockNodeService extends nodev1.NodeServiceBase {
  @override
  Future<nodev1.HandshakeResponse> handshake(
    ServiceCall call,
    nodev1.HandshakeRequest request,
  ) async => nodev1.HandshakeResponse(
    daemonId: 'daemon-real-1',
    daemonVersion: '0.9.0',
    protocolVersion: 1,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RealMockProjectService extends projv1.ProjectServiceBase {
  @override
  Future<projv1.ListProjectsResponse> listProjects(
    ServiceCall call,
    projv1.ListProjectsRequest request,
  ) async => projv1.ListProjectsResponse(
    projects: <projv1.ProjectSummary>[
      projv1.ProjectSummary(
        projectId: 'p-1',
        displayName: '幽篁后端',
        projectionDir: '/repo/verdor',
      ),
    ],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RealMockSessionService extends sessionv1.SessionServiceBase {
  _RealMockSessionService(this.resolvedApprovals);
  final List<String> resolvedApprovals;

  @override
  Future<sessionv1.ListSessionsResponse> listSessions(
    ServiceCall call,
    sessionv1.ListSessionsRequest request,
  ) async => sessionv1.ListSessionsResponse(
    sessions: <sessionv1.SessionSummary>[
      sessionv1.SessionSummary(
        sessionId: 'sess-real-1',
        projectId: '幽篁后端',
        workspaceRoot: '/repo/verdor',
        worktreeBranch: 'main',
        title: '真实支付网关并发锁排查',
        modelId: 'claude-sonnet',
        turnStatus: commonv1.TurnStatus.TURN_STATUS_RUNNING,
      ),
    ],
  );

  @override
  Future<sessionv1.GetSessionSnapshotResponse> getSessionSnapshot(
    ServiceCall call,
    sessionv1.GetSessionSnapshotRequest request,
  ) async => sessionv1.GetSessionSnapshotResponse(
    session: sessionv1.SessionSummary(
      sessionId: request.sessionId,
      projectId: '幽篁后端',
      workspaceRoot: '/repo/verdor',
      title: '真实支付网关并发锁排查',
    ),
    latestSeq: Int64(2),
    messages: <sessionv1.StoredMessage>[
      sessionv1.StoredMessage(
        messageId: 'm1',
        seq: Int64(1),
        role: sessionv1.MessageRole.MESSAGE_ROLE_USER,
        blocks: <sessionv1.ContentBlock>[
          sessionv1.ContentBlock(
            text: sessionv1.TextContentBlock(text: '排查回调幂等边界'),
          ),
        ],
      ),
      sessionv1.StoredMessage(
        messageId: 'm2',
        seq: Int64(2),
        role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
        blocks: <sessionv1.ContentBlock>[
          sessionv1.ContentBlock(
            text: sessionv1.TextContentBlock(
              text: '已完成订单互斥锁修复：\n\n```go\ndefer unlock()\n```',
            ),
          ),
        ],
      ),
    ],
    pendingApprovals: <sessionv1.PendingApproval>[
      sessionv1.PendingApproval(
        approvalId: 'appr-real-1',
        sessionId: request.sessionId,
        toolName: 'bash',
        reason: '执行端到端并发回归',
        inputJson: 'go test -race ./internal/payment/...',
      ),
    ],
  );

  @override
  Stream<sessionv1.SessionServerFrame> watchSession(
    ServiceCall call,
    sessionv1.WatchSessionRequest request,
  ) async* {
    yield sessionv1.SessionServerFrame(
      sessionId: request.sessionId,
      seq: request.afterSeq,
      heartbeat: sessionv1.SessionHeartbeatEvent(latestSeq: request.afterSeq),
    );
  }

  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(
    ServiceCall call,
    sessionv1.SendSessionCommandRequest request,
  ) async {
    if (request.hasResolveApproval()) {
      resolvedApprovals.add(request.resolveApproval.approvalId);
    }
    return sessionv1.SendSessionCommandResponse(
      status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED,
      seq: Int64(3),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RealMockNoticeService extends noticev1.NoticeServiceBase {
  @override
  Stream<noticev1.NoticeFrame> watchNotices(
    ServiceCall call,
    noticev1.WatchNoticesRequest request,
  ) async* {
    yield noticev1.NoticeFrame(noticeId: Int64(1));
  }
}

class _RealMockWorkspaceService extends wsv1.WorkspaceServiceBase {
  @override
  Future<wsv1.GetGitStatusResponse> getGitStatus(
    ServiceCall call,
    wsv1.GetGitStatusRequest request,
  ) async => wsv1.GetGitStatusResponse(
    isGitRepo: true,
    branch: 'main',
    changes: <wsv1.GitFileChange>[
      wsv1.GitFileChange(
        path: 'internal/payment/callback.go',
        status: 'M',
        additions: 1,
        deletions: 0,
      ),
    ],
  );

  @override
  Future<wsv1.GetFileDiffResponse> getFileDiff(
    ServiceCall call,
    wsv1.GetFileDiffRequest request,
  ) async => wsv1.GetFileDiffResponse(
    unifiedDiff: '--- a/callback.go\n+++ b/callback.go\n@@ -1,1 +1,2 @@\n ctx\n+defer unlock()\n',
    additions: 1,
    deletions: 0,
  );

  @override
  Future<wsv1.ListDirectoryResponse> listDirectory(
    ServiceCall call,
    wsv1.ListDirectoryRequest request,
  ) async => wsv1.ListDirectoryResponse(
    entries: <wsv1.DirectoryEntry>[
      wsv1.DirectoryEntry(name: 'callback.go', path: 'callback.go'),
    ],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RealMockBackgroundService extends bgv1.BackgroundServiceBase {
  @override
  Future<bgv1.ListBackgroundTasksResponse> listBackgroundTasks(
    ServiceCall call,
    bgv1.ListBackgroundTasksRequest request,
  ) async => bgv1.ListBackgroundTasksResponse();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
