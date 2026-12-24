/// 端到端 E2EE 控制闭环、DockedRim 审批与持久流式终端 Widget 测试（`spec/0003` <= 400 行）。
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/app/app.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/renderers/markdown_renderer.dart';
import 'package:verdor_mobile/ui/renderers/terminal_log_renderer.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';

import 'test_hub_daemon_harness.dart';

void main() {
  setUpAll(() {
    HttpOverrides.global = null;
  });

  testWidgets('端到端 E2EE：落地页登录 -> 进机三栏 -> DockedRim 审批 -> 全屏铺满工作区', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final harness = await TestHubDaemonHarness.start();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        await Future<void>.delayed(const Duration(milliseconds: 40));
        await harness.dispose();
      });

      final deepLinks = StreamController<String>.broadcast();
      addTearDown(deepLinks.close);
      final services = createTestRuntimeServices(
        deepLinkStream: deepLinks.stream,
        onOpenExternalUrl: (rawUrl) async {
          final uri = Uri.parse(rawUrl);
          final stateParam = uri.queryParameters['state'] ?? '';
          final redirectUri = uri.queryParameters['redirect_uri'] ?? '';
          deepLinks.add('$redirectUri?code=vhuba_real_1&state=$stateParam');
          return true;
        },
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

      // 1. 落地页点击内联「登录幽篁中继」并走真实 OAuth2 PKCE + WSS Noise NK + Yamux 建连
      await tester.tap(find.text('登录幽篁中继'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText).first, harness.hubUrl);
      await tester.tap(find.text('前往浏览器完成授权登录'));
      await waitUntilFound(tester, find.text('MacBook-Studio'));

      // 2. 点击「MacBook-Studio」进入 /machine/daemon-real-1 三栏空间
      await tester.tap(find.text('MacBook-Studio'));
      await waitUntilFound(
        tester,
        find.byKey(const ValueKey<String>('welcome_sidebar_button')),
      );

      // 3. 打开左翼抽屉，点击真实会话进入沉浸对话
      await tester.tap(
        find.byKey(const ValueKey<String>('welcome_sidebar_button')),
      );
      await tester.pumpAndSettle();
      await waitUntilFound(tester, find.text('真实支付网关并发锁排查'));
      await tester.tap(find.text('真实支付网关并发锁排查'));
      await tester.pumpAndSettle();
      await waitUntilFound(tester, find.byType(MarkdownRenderer));

      // 4. 在输入舱顶沿 DockedRim 审批卡直接批准真实待审批项
      await waitUntilFound(
        tester,
        find.byKey(const ValueKey<String>('rim_allow_appr-real-1')),
      );
      await tester.tap(
        find.byKey(const ValueKey<String>('rim_allow_appr-real-1')),
      );
      await tester.pump();
      await Future<void>.delayed(const Duration(milliseconds: 60));
      await tester.pumpAndSettle();
      expect(harness.resolvedApprovals, contains('appr-real-1'));

      // 5. 平推进入右翼 100% 全屏铺满工作区并验证满屏尺寸与真实 Diff
      await tester.tap(
        find.byKey(const ValueKey<String>('chat_workspace_button')),
      );
      await tester.pumpAndSettle();
      final fullRect = tester.getRect(
        find.byKey(const ValueKey<String>('tri_pane_right_fullscreen')),
      );
      expect(fullRect.width, 390.0);
      expect(fullRect.left, 0.0);
      await waitUntilFound(tester, find.text('callback.go'));
      expect(find.text('callback.go'), findsAtLeastNWidgets(1));
    });
  });

  testWidgets('TerminalLogRenderer 增量写入原始 ANSI 字节流且裸控制键正常透传', (tester) async {
    var chunks = <String>['\x1b[32mPASS\x1b[0m internal/payment\r\n'];
    String? sentRaw;
    String? submittedCmd;
    late StateSetter setHostState;

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: StatefulBuilder(
          builder: (context, setState) {
            setHostState = setState;
            return TerminalLogRenderer(
              initialLines: const <String>[],
              chunks: chunks,
              readOnly: false,
              height: 220,
              onSendRawInput: (raw) => sentRaw = raw,
              onSubmitCommand: (cmd) => submittedCmd = cmd,
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('PASS'), findsOneWidget);

    // 增量追加第二个 chunk，验证不重建丢失首行
    setHostState(() {
      chunks = <String>[...chunks, 'ok  verdor/core 0.12s\r\n'];
    });
    await tester.pumpAndSettle();
    expect(find.textContaining('PASS'), findsOneWidget);
    expect(find.textContaining('verdor/core'), findsOneWidget);

    await tester.tap(find.text('Ctrl+C'));
    await tester.pump();
    expect(sentRaw, '\x03');

    await tester.tap(find.text('git status'));
    await tester.pump();
    expect(submittedCmd, 'git status -sb');
  });
}
