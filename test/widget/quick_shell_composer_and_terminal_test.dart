/// 快捷终端输入舱 IME 触发、代码块运行门禁、时间线卡片与单命令交互终端 Widget 测试（`spec/0003` <= 400 行）。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/features/chat/chat_composer_bar.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/renderers/markdown_renderer.dart';
import 'package:verdor_mobile/ui/renderers/quick_shell_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/terminal_log_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

void main() {
  group('ChatComposerBar ! / ！ IME 触发与终端直跑交互', () {
    testWidgets('IME 组合态不提前误触，落字 ！ 与英文 ! 准确进入终端直跑并支持切换与提交', (
      tester,
    ) async {
      final notifier = _FakeQuickShellWorkspaceNotifier(
        capabilities: const <String>[kCapabilityQuickShellV1],
      );
      await tester.pumpWidget(_buildComposerApp(notifier));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(EditableText));
      await tester.pump();

      // 1. 中文 IME 组合中（isComposingRangeValid == true）：绝不提前切模式
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '！',
          selection: TextSelection.collapsed(offset: 1),
          composing: TextRange(start: 0, end: 1),
        ),
      );
      await tester.pump();
      expect(find.byKey(_kQsComposer), findsNothing);

      // 2. 中文 IME 落字结束（!isComposingRangeValid && _lastRawText.isEmpty）：准确切入终端直跑
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '！',
          selection: TextSelection.collapsed(offset: 1),
          composing: TextRange.empty,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(_kQsComposer), findsOneWidget);
      expect(find.text('终端直跑'), findsOneWidget);
      expect(find.text('运行后让助手继续回答'), findsOneWidget);

      // 3. 切换为「仅本地运行」并提交安全命令
      await tester.tap(find.byKey(_kQsToggle));
      await tester.pump();
      expect(find.text('仅本地运行'), findsOneWidget);

      await tester.enterText(find.byKey(_kQsInput), 'git status -sb');
      await tester.pump();
      await tester.tap(find.byKey(_kQsRun));
      await tester.pumpAndSettle();

      expect(notifier.submittedCommands, hasLength(1));
      expect(notifier.submittedCommands.first.command, 'git status -sb');
      expect(notifier.submittedCommands.first.autoContinueAi, isFalse);
      expect(find.byKey(_kQsComposer), findsNothing);

      // 4. 空框直接键入英文 ! 再次切入，点击「返回对话」退出
      await tester.tap(find.byType(EditableText));
      await tester.pump();
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '!',
          selection: TextSelection.collapsed(offset: 1),
          composing: TextRange.empty,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(_kQsComposer), findsOneWidget);

      await tester.tap(find.byKey(_kQsExit));
      await tester.pumpAndSettle();
      expect(find.byKey(_kQsComposer), findsNothing);
    });

    testWidgets('多字符粘贴、退格回 ! 与缺少 quick_shell.v1 能力均绝不误触终端直跑', (
      tester,
    ) async {
      final supported = _FakeQuickShellWorkspaceNotifier(
        capabilities: const <String>[kCapabilityQuickShellV1],
      );
      await tester.pumpWidget(_buildComposerApp(supported));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(EditableText));
      await tester.pump();

      // 多字符粘贴 `!important` 不得触发
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '!important',
          selection: TextSelection.collapsed(offset: 10),
          composing: TextRange.empty,
        ),
      );
      await tester.pump();
      expect(find.byKey(_kQsComposer), findsNothing);

      // 从 `!important` 删回 `!`（原文本非空）不得误触
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '!',
          selection: TextSelection.collapsed(offset: 1),
          composing: TextRange.empty,
        ),
      );
      await tester.pump();
      expect(find.byKey(_kQsComposer), findsNothing);

      // 老版 Daemon 未宣告 quick_shell.v1 时，空框输入 ! 不得触发
      final unsupported = _FakeQuickShellWorkspaceNotifier(
        capabilities: const <String>['session_plans.v1'],
      );
      await tester.pumpWidget(_buildComposerApp(unsupported));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(EditableText));
      await tester.pump();
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '!',
          selection: TextSelection.collapsed(offset: 1),
          composing: TextRange.empty,
        ),
      );
      await tester.pump();
      expect(find.byKey(_kQsComposer), findsNothing);
    });

    testWidgets('终端直跑提交高危命令时先弹出轻量确认单，取消不执行、确认才派发', (tester) async {
      final notifier = _FakeQuickShellWorkspaceNotifier(
        capabilities: const <String>[kCapabilityQuickShellV1],
      );
      await tester.pumpWidget(_buildComposerApp(notifier));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(EditableText));
      await tester.pump();
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '!',
          selection: TextSelection.collapsed(offset: 1),
          composing: TextRange.empty,
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(_kQsInput), 'rm -rf ./tmp_build');
      await tester.pump();
      await tester.tap(find.byKey(_kQsRun));
      await tester.pumpAndSettle();

      expect(find.text('确认在远端电脑运行高风险命令'), findsOneWidget);
      await tester.tap(
        find.byKey(const ValueKey<String>('quick_shell_confirm_cancel')),
      );
      await tester.pumpAndSettle();
      expect(notifier.submittedCommands, isEmpty);

      await tester.tap(find.byKey(_kQsRun));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey<String>('quick_shell_confirm_accept')),
      );
      await tester.pumpAndSettle();
      expect(notifier.submittedCommands, hasLength(1));
      expect(notifier.submittedCommands.first.command, 'rm -rf ./tmp_build');
    });
  });

  group('MarkdownRenderer、TerminalLogRenderer 与 QuickShellCardRenderer', () {
    testWidgets('MarkdownRenderer 仅在非流式且已闭合的标准 Shell 围栏展示运行按钮', (
      tester,
    ) async {
      String? ranCmd;
      String? ranLang;
      int? ranIdx;

      Future<void> pumpMarkdown(String md, {bool isStreaming = false}) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: MarkdownRenderer(
              tokens: VerdorThemeTokens.qinqiLight,
              markdown: md,
              isStreaming: isStreaming,
              canRunShellCodeBlock: true,
              onRunShellCodeBlock: (cmd, lang, idx) {
                ranCmd = cmd;
                ranLang = lang;
                ranIdx = idx;
              },
            ),
          ),
        );
        await tester.pump();
      }

      await pumpMarkdown('```bash\necho pending');
      expect(find.text('运行'), findsNothing);

      await pumpMarkdown('```python\nprint("hi")\n```');
      expect(find.text('运行'), findsNothing);

      await pumpMarkdown('```bash\necho streaming\n```', isStreaming: true);
      expect(find.text('运行'), findsNothing);

      await pumpMarkdown('```bash\necho ready\n```');
      expect(find.text('运行'), findsOneWidget);
      await tester.tap(
        find.byKey(const ValueKey<String>('markdown_code_run_button_0')),
      );
      await tester.pump();
      expect((ranCmd, ranLang, ranIdx), ('echo ready', 'bash', 0));
    });

    testWidgets(
      'TerminalLogRenderer(singleCommandInteractiveMode: true) 隐藏预设芯片并允许空回车发送 \\r',
      (tester) async {
        final rawInputs = <String>[];
        final submittedCmds = <String>[];

        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: TerminalLogRenderer(
              initialLines: const <String>['Proceed? [Y/n]'],
              readOnly: false,
              singleCommandInteractiveMode: true,
              height: 200,
              onSendRawInput: rawInputs.add,
              onSubmitCommand: submittedCmds.add,
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('git status'), findsNothing);
        expect(find.text('go test'), findsNothing);
        expect(find.text('Ctrl+C'), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey<String>('terminal_submit_button')),
        );
        await tester.pump();
        expect(rawInputs, <String>['\r']);
        expect(submittedCmds, isEmpty);

        await tester.enterText(find.byType(EditableText), 'y');
        await tester.tap(
          find.byKey(const ValueKey<String>('terminal_submit_button')),
        );
        await tester.pump();
        expect(submittedCmds, <String>['y']);
      },
    );

    testWidgets('QuickShellCardRenderer 正确渲染运行中与截断终态卡片并分发回调', (tester) async {
      var stopped = false;
      var detached = false;
      var continued = false;
      var openedTerminal = false;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: <Widget>[
              QuickShellCardRenderer(
                tokens: VerdorThemeTokens.qinqiDark,
                item: const QuickShellTimelineItem(
                  seq: 1,
                  id: 'qs-1',
                  taskId: 'bg_run',
                  command: 'pnpm dev',
                  status: QuickShellStatus.running,
                  detectedLocalUrl: 'http://127.0.0.1:5173',
                ),
                onStopTask: () => stopped = true,
                onDetachAndContinue: () => detached = true,
                onOpenInTerminal: () => openedTerminal = true,
              ),
              QuickShellCardRenderer(
                tokens: VerdorThemeTokens.qinqiLight,
                item: const QuickShellTimelineItem(
                  seq: 2,
                  id: 'qs-2',
                  taskId: 'bg_done',
                  command: 'go test ./...',
                  status: QuickShellStatus.exited,
                  exitCode: 0,
                  hasExitCode: true,
                  outputPreview: 'ok  verdor/core 0.12s',
                  outputTruncated: true,
                  totalLines: 320,
                  totalBytes: 24576,
                  transcriptAvailable: true,
                ),
                onContinueWithAssistant: () => continued = true,
                onOpenInTerminal: () => openedTerminal = true,
              ),
            ],
          ),
        ),
      );
      await tester.pump();

      expect(find.text('运行中'), findsOneWidget);
      expect(find.text('输出较长，已摘录首尾交给助手，完整过程可按需查阅'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey<String>('quick_shell_stop_bg_run')));
      await tester.tap(find.byKey(const ValueKey<String>('quick_shell_detach_bg_run')));
      await tester.tap(find.byKey(const ValueKey<String>('quick_shell_continue_bg_done')));
      await tester.tap(find.byKey(const ValueKey<String>('quick_shell_terminal_bg_done')));
      await tester.pump();

      expect((stopped, detached, continued, openedTerminal), (true, true, true, true));
    });
  });
}

// ==============================
// 私有测试键、宿主与可控工作区状态替身
// ==============================

const ValueKey<String> _kQsComposer = ValueKey<String>('chat_quick_shell_composer');
const ValueKey<String> _kQsInput = ValueKey<String>('chat_quick_shell_input');
const ValueKey<String> _kQsToggle = ValueKey<String>('chat_quick_shell_continue_toggle');
const ValueKey<String> _kQsRun = ValueKey<String>('chat_quick_shell_run_button');
const ValueKey<String> _kQsExit = ValueKey<String>('chat_quick_shell_exit_button');

Widget _buildComposerApp(_FakeQuickShellWorkspaceNotifier notifier) {
  return ProviderScope(
    overrides: [mobileWorkspaceProvider.overrideWith(() => notifier)],
    child: WidgetsApp(
      color: VerdorThemeTokens.qinqiDark.background,
      pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) =>
          PageRouteBuilder<T>(
            settings: settings,
            pageBuilder: (ctx, _, _) => builder(ctx),
          ),
      home: VerdorThemeScope(
        tokens: VerdorThemeTokens.qinqiDark,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: ChatComposerBar(
            tokens: VerdorThemeTokens.qinqiDark,
            sessionId: 'sess-qs',
            onOpenWorkspace: () {},
            onOpenRollback: () {},
          ),
        ),
      ),
    ),
  );
}

class _FakeQuickShellWorkspaceNotifier extends MobileWorkspaceNotifier {
  _FakeQuickShellWorkspaceNotifier({required this.capabilities});

  final List<String> capabilities;
  final List<({String command, bool autoContinueAi})> submittedCommands =
      <({String command, bool autoContinueAi})>[];

  @override
  MobileWorkspaceState build() => MobileWorkspaceState(
    isBootstrapping: false,
    connectionStatus: DeviceConnectionStatus.connected,
    activeSessionId: 'sess-qs',
    activeWorkspaceRoot: '/repo/verdor',
    daemonCapabilities: capabilities,
  );

  @override
  Future<bool> runQuickShellFromComposer({
    required String command,
    required bool autoContinueAi,
    String workingDir = '',
    String shellHint = '',
  }) async {
    submittedCommands.add((command: command, autoContinueAi: autoContinueAi));
    return true;
  }
}
