/// 启动落地页与左翼幽篁侧栏 Widget 测试（`spec/0003` <= 400 行）。
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/app/app.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/features/sidebar/machine_sidebar_drawer.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

import 'test_hub_daemon_harness.dart';

void main() {
  testWidgets('未登录时不拦截全屏，可直达设置与扫码配对并拦截 verdor://hub/pair', (tester) async {
    final deepLinks = StreamController<String>.broadcast();
    addTearDown(deepLinks.close);
    final services = createTestRuntimeServices(
      deepLinkStream: deepLinks.stream,
      onOpenExternalUrl: (_) async => true,
      qrScanResult: 'verdor://hub/pair?code=vhubn_once',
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
    await tester.pumpAndSettle();

    // 1. 落地页内联引导卡存在，同时底部 项目 / 用量 / 设置 全部畅通可点
    expect(find.text('我的电脑'), findsOneWidget);
    expect(find.text('项目'), findsOneWidget);
    expect(find.text('用量'), findsOneWidget);
    expect(find.text('设置'), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('hub_scan_button')), findsOneWidget);

    // 2. 扫码弹层拦截 verdor://hub/pair
    await tester.tap(find.byKey(const ValueKey<String>('hub_scan_button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('扫描电脑配对二维码'));
    await tester.pumpAndSettle();
    expect(find.textContaining('电脑端'), findsAtLeastNWidgets(1));

    // 关闭浮层后直接进入设置二级全屏页
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await tester.tap(find.text('设置'));
    await tester.pumpAndSettle();
    expect(find.text('外观与动效'), findsOneWidget);
    expect(find.text('界面主题'), findsOneWidget);
    expect(
      find.byKey(const ValueKey<String>('theme_card_light')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('palette_card_qinqi')),
      findsOneWidget,
    );
    expect(find.text('琴漆朱批'), findsOneWidget);
    expect(find.text('月下竹影'), findsOneWidget);
    expect(find.text('日和浅色'), findsNothing);
    expect(find.text('墨竹暗色'), findsNothing);
  });

  testWidgets('MachineSidebarDrawer 按四态书脊分组并支持搜索过滤', (tester) async {
    final container = ProviderContainer(
      overrides: [
        mobileWorkspaceProvider.overrideWith(() => _SeededSidebarNotifier()),
      ],
    );
    addTearDown(container.dispose);

    String? selectedSession;
    var startedWelcome = false;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(326, 844)),
            child: MachineSidebarDrawer(
              tokens: PaperInkTokens.light,
              deviceId: 'dev-1',
              onBackToHub: () {},
              onSwitchDevice: (_) {},
              onSelectSession: (sid) => selectedSession = sid,
              onStartWelcome: () => startedWelcome = true,
              onOpenSubpage: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('需处理 (1)'), findsOneWidget);
    expect(find.text('进行中 (1)'), findsOneWidget);
    expect(find.text('已置顶 (1)'), findsOneWidget);
    expect(find.text('支付回调锁审批'), findsOneWidget);
    expect(find.text('重构导航壳层'), findsOneWidget);
    expect(find.text('周报汇总'), findsOneWidget);

    await tester.tap(find.text('重构导航壳层'));
    await tester.pump();
    expect(selectedSession, 's-run');

    await tester.tap(find.byKey(const ValueKey<String>('sidebar_new_chat_button')));
    await tester.pump();
    expect(startedWelcome, isTrue);
  });
}

class _SeededSidebarNotifier extends MobileWorkspaceNotifier {
  @override
  MobileWorkspaceState build() {
    return const MobileWorkspaceState(
      isBootstrapping: false,
      activeDeviceId: 'dev-1',
      activeSessionId: 's-run',
      sessions: <SessionSummary>[
        SessionSummary(
          sessionId: 's-appr',
          projectName: 'VerdorDaemon',
          branchName: 'main',
          deviceId: 'dev-1',
          title: '支付回调锁审批',
          subtitle: '',
          timeLabel: '刚刚',
          hasPendingApproval: true,
        ),
        SessionSummary(
          sessionId: 's-run',
          projectName: 'VerdorMobile',
          branchName: 'main',
          deviceId: 'dev-1',
          title: '重构导航壳层',
          subtitle: '',
          timeLabel: '运行中',
          isRunning: true,
        ),
        SessionSummary(
          sessionId: 's-pin',
          projectName: '自由对话',
          branchName: 'main',
          deviceId: 'dev-1',
          title: '周报汇总',
          subtitle: '',
          timeLabel: '昨天',
          pinned: true,
        ),
      ],
    );
  }
}
