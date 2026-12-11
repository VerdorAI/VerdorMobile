/// 二级沉浸对话画布（推入后自动隐藏底栏，回归极简悬浮液态阅读体验）。
///
/// 依据 `design/0018` 与 `.stitch/designs/0018/` 定稿原型：
/// 顶栏仅保留 3 枚轻盈悬浮控件（`←` 返回含待批微点 / 项目与引擎胶囊 / 工作区圆钮），
/// 中部由纯 `widgets` 共享渲染器流式呈现，底部保留悬空药丸输入舱。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/features/inspector/workspace_sheet.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/renderers/elicitation_renderer.dart';
import 'package:verdor_mobile/ui/renderers/process_trace_renderer.dart';
import 'package:verdor_mobile/ui/renderers/rollback_selector_renderer.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 二级沉浸对话页面（不含底部 3-Tab 导航栏）。
class ChatScreen extends ConsumerStatefulWidget {
  /// 构造二级沉浸对话页。
  const ChatScreen({
    super.key,
    required this.sessionId,
    required this.tokens,
    required this.onBack,
  });

  /// 当前会话唯一标识。
  final String sessionId;

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 返回根 3-Tab 回调。
  final VoidCallback onBack;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _openWorkspace() {
    showAdaptiveWorkspaceSheet(
      context: context,
      tokens: widget.tokens,
      builder: (_) => WorkspaceSheet(tokens: widget.tokens),
    );
  }

  void _submitDraft() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      return;
    }
    ref.read(mobileWorkspaceProvider.notifier).sendUserMessage(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ColoredBox(
      color: t.canvas,
      child: Stack(
        children: <Widget>[
          ListView(
            padding: EdgeInsets.fromLTRB(
              18,
              topInset + 64,
              18,
              bottomInset + 84,
            ),
            children: <Widget>[
              Center(
                child: Text(
                  '重构支付回调与重试策略 · ${state.activeDevice.displayName}',
                  style: TextStyle(fontSize: 12, color: t.textTertiary),
                ),
              ),
              const SizedBox(height: 18),
              ...state.timeline.map((item) => _buildTimelineItem(t, item)),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: _openWorkspace,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: t.surface,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '查看 ${state.changedFiles.length} 处文件变更  +42 -12',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: t.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElicitationCardRenderer(
                tokens: t,
                question: '本次需要打包哪些平台？',
                options: const <String>['iOS', 'Android', '鸿蒙', '仅校验'],
                initialSelected: const <String>['iOS', '鸿蒙'],
              ),
              const SizedBox(height: 14),
              RollbackSelectorRenderer(tokens: t),
            ],
          ),

          // 顶部悬浮 3 浮件导航栏
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(14, topInset + 8, 14, 14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    t.canvas.withValues(alpha: 0.96),
                    t.canvas.withValues(alpha: 0.72),
                    t.canvas.withValues(alpha: 0),
                  ],
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  _FloatingCircleButton(
                    tokens: t,
                    label: '←',
                    showBadgeDot: state.pendingApprovalCount > 0,
                    onTap: widget.onBack,
                  ),
                  Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: t.glass,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: t.glassBorder),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Container(
                          width: 6.5,
                          height: 6.5,
                          decoration: BoxDecoration(
                            color: t.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Text(
                          '幽篁后端',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: t.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _FloatingCircleButton(
                    tokens: t,
                    label: '层',
                    onTap: _openWorkspace,
                  ),
                ],
              ),
            ),
          ),

          // 底部悬空药丸输入舱
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(14, 14, 14, bottomInset + 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: <Color>[
                    t.canvas.withValues(alpha: 0.98),
                    t.canvas.withValues(alpha: 0.8),
                    t.canvas.withValues(alpha: 0),
                  ],
                ),
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      height: 44,
                      padding: const EdgeInsets.only(left: 16, right: 6),
                      decoration: BoxDecoration(
                        color: t.surface,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: t.glassBorder),
                      ),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: EditableText(
                              controller: _controller,
                              focusNode: _focusNode,
                              style: TextStyle(
                                fontSize: 14.5,
                                color: t.textPrimary,
                              ),
                              cursorColor: t.accent,
                              backgroundCursorColor: t.surfaceStrong,
                              onSubmitted: (_) => _submitDraft(),
                            ),
                          ),
                          GestureDetector(
                            onTap: _submitDraft,
                            child: Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: t.primaryActionBg,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '↑',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: t.primaryActionFg,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(NativeTokens t, TimelineItem item) {
    return switch (item) {
      UserMessageItem(:final text) => Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
          decoration: BoxDecoration(
            color: t.userBubbleBg,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(6),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 14.5, height: 1.5, color: t.textPrimary),
          ),
        ),
      ),
      ProcessTraceGroupItem(:final summary, :final steps) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: ProcessTraceRenderer(tokens: t, summary: summary, steps: steps),
      ),
      AssistantMarkdownItem(
        :final markdown,
        :final codeTitle,
        :final codeSnippet,
      ) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                markdown,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.65,
                  color: t.textPrimary,
                ),
              ),
              if (codeSnippet != null) ...<Widget>[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: t.codeBg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      if (codeTitle != null)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: t.hairline),
                            ),
                          ),
                          child: Text(
                            codeTitle,
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: 'monospace',
                              color: t.textSecondary,
                            ),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(13),
                        child: Text(
                          codeSnippet,
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.6,
                            fontFamily: 'monospace',
                            color: t.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
    };
  }
}

class _FloatingCircleButton extends StatelessWidget {
  const _FloatingCircleButton({
    required this.tokens,
    required this.label,
    required this.onTap,
    this.showBadgeDot = false,
  });

  final NativeTokens tokens;
  final String label;
  final VoidCallback onTap;
  final bool showBadgeDot;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: t.glass,
              shape: BoxShape.circle,
              border: Border.all(color: t.glassBorder),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: t.textPrimary,
              ),
            ),
          ),
          if (showBadgeDot)
            Positioned(
              top: 2,
              right: 2,
              child: Container(
                width: 7.5,
                height: 7.5,
                decoration: BoxDecoration(
                  color: t.amber,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
