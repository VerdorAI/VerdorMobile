/// 快捷终端直跑时间线卡片渲染器（纯 `package:flutter/widgets.dart`，零 `features/` 耦合）。
///
/// 依据 `design/0104`、`design/0083`、`spec/0007` 与 `spec/0015`：
/// - 严格仅依赖轻量 `package:flutter/widgets.dart` 与双配色四态语义令牌 [VerdorThemeTokens]；
/// - 展示命令标题栏、状态/退出码徽标、耗时、等宽输出摘录、头尾截断提示、本地监听地址与接续状态；
/// - 将「让助手继续回答」「转入后台并让助手继续」「在终端查看」「停止」动作通过回调向外委托，
///   保持渲染器零业务状态耦合。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 移动端快捷终端时间线卡片组件。
class QuickShellCardRenderer extends StatelessWidget {
  /// 构造快捷终端时间线卡片。
  const QuickShellCardRenderer({
    super.key,
    required this.tokens,
    required this.item,
    this.onContinueWithAssistant,
    this.onDetachAndContinue,
    this.onOpenInTerminal,
    this.onStopTask,
  });

  /// 当前生效的双配色四态主题令牌（`design/0083`）。
  final VerdorThemeTokens tokens;

  /// 待渲染的纯 Dart 快捷终端时间线节点。
  final QuickShellTimelineItem item;

  /// 命令完结后点击「让助手继续回答」的回调。
  final VoidCallback? onContinueWithAssistant;

  /// 命令运行中点击「转入后台并让助手继续」的回调。
  final VoidCallback? onDetachAndContinue;

  /// 点击「在终端查看」切换至右翼全屏终端的回调。
  final VoidCallback? onOpenInTerminal;

  /// 命令运行中点击「停止」的回调。
  final VoidCallback? onStopTask;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final statusBadge = _resolveStatusBadge(t);
    final continuationLabel = _resolveContinuationLabel();
    final shortDir = _formatWorkingDirBasename(item.workingDir);
    final durationLabel = _formatDuration(item.durationMs);
    final canContinue =
        item.isTerminal &&
        item.taskId.isNotEmpty &&
        item.continuationState != QuickShellContinuationPhase.continued &&
        item.continuationState != QuickShellContinuationPhase.queued &&
        onContinueWithAssistant != null;
    final canDetach =
        item.isRunning &&
        !item.detachedToBackground &&
        item.taskId.isNotEmpty &&
        onDetachAndContinue != null;
    final canStop =
        item.isRunning && item.taskId.isNotEmpty && onStopTask != null;
    final canOpenTerminal =
        item.taskId.isNotEmpty && onOpenInTerminal != null;

    return Container(
      key: ValueKey<String>(
        'quick_shell_card_${item.taskId.isNotEmpty ? item.taskId : item.id}',
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // 顶栏：命令标题 + 状态/退出码徽标
          Container(
            color: t.sidebar,
            padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: VerdorIcon(
                    VerdorIconKind.terminal,
                    size: 14,
                    color: item.isRunning ? t.emphasis : t.mutedForeground,
                  ),
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '\$ ${item.command}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.4,
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w600,
                          color: t.foreground,
                        ),
                      ),
                      if (shortDir.isNotEmpty ||
                          durationLabel.isNotEmpty ||
                          item.timestampLabel.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Text(
                            <String>[
                              if (shortDir.isNotEmpty) shortDir,
                              if (durationLabel.isNotEmpty) durationLabel,
                              if (item.timestampLabel.isNotEmpty)
                                item.timestampLabel,
                            ].join(' · '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: t.mutedForeground,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: statusBadge.bg,
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                  ),
                  child: Text(
                    statusBadge.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: statusBadge.fg,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 等宽输出摘录区
          if (item.binaryOmitted ||
              item.outputPreview.isNotEmpty ||
              item.isRunning)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: t.card,
                border: Border(top: BorderSide(color: t.borderSubtle)),
              ),
              child: item.binaryOmitted
                  ? Text(
                      '输出包含二进制内容，已自动省略预览。',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.45,
                        color: t.mutedForeground,
                      ),
                    )
                  : item.outputPreview.isNotEmpty
                  ? ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 176),
                      child: SingleChildScrollView(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Text(
                            item.outputPreview,
                            style: TextStyle(
                              fontSize: 11.5,
                              height: 1.5,
                              fontFamily: 'monospace',
                              color: t.foreground,
                            ),
                          ),
                        ),
                      ),
                    )
                  : Text(
                      '正在远端电脑运行命令，等待输出…',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.45,
                        color: t.mutedForeground,
                      ),
                    ),
            ),

          // 截断提示、本地地址与接续态元信息
          if (item.outputTruncated ||
              item.detectedLocalUrl.isNotEmpty ||
              continuationLabel.isNotEmpty ||
              item.totalLines > 0)
            Container(
              padding: const EdgeInsets.fromLTRB(12, 7, 12, 7),
              decoration: BoxDecoration(
                color: t.card,
                border: Border(top: BorderSide(color: t.borderSubtle)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if (item.outputTruncated)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        '输出较长，已摘录首尾交给助手，完整过程可按需查阅',
                        style: TextStyle(
                          fontSize: 11.5,
                          height: 1.4,
                          color: t.amber,
                        ),
                      ),
                    ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: <Widget>[
                      if (item.totalLines > 0 || item.totalBytes > 0)
                        Text(
                          _formatSizeStats(item.totalLines, item.totalBytes),
                          style: TextStyle(
                            fontSize: 11,
                            fontFamily: 'monospace',
                            color: t.mutedForeground,
                          ),
                        ),
                      if (item.detectedLocalUrl.isNotEmpty)
                        Text(
                          '本地地址：${item.detectedLocalUrl}',
                          style: TextStyle(
                            fontSize: 11,
                            fontFamily: 'monospace',
                            color: t.emphasis,
                          ),
                        ),
                      if (continuationLabel.isNotEmpty)
                        Text(
                          continuationLabel,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color:
                                item.continuationState ==
                                    QuickShellContinuationPhase.continued
                                ? t.done
                                : t.mutedForeground,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

          // 底部交互动作栏
          if (canContinue || canDetach || canStop || canOpenTerminal)
            Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              decoration: BoxDecoration(
                color: t.card,
                border: Border(top: BorderSide(color: t.borderSubtle)),
              ),
              child: Wrap(
                spacing: 8,
                runSpacing: 7,
                children: <Widget>[
                  if (canContinue)
                    _actionPill(
                      key: ValueKey<String>(
                        'quick_shell_continue_${item.taskId}',
                      ),
                      label: '让助手继续回答',
                      icon: VerdorIconKind.sparkles,
                      bg: t.primary,
                      fg: t.primaryForeground,
                      onTap: onContinueWithAssistant!,
                    ),
                  if (canDetach)
                    _actionPill(
                      key: ValueKey<String>(
                        'quick_shell_detach_${item.taskId}',
                      ),
                      label: '转入后台并让助手继续',
                      icon: VerdorIconKind.play,
                      bg: t.emphasisSoft,
                      fg: t.emphasis,
                      onTap: onDetachAndContinue!,
                    ),
                  if (canStop)
                    _actionPill(
                      key: ValueKey<String>('quick_shell_stop_${item.taskId}'),
                      label: '停止',
                      icon: VerdorIconKind.stop,
                      bg: t.destructiveSoft,
                      fg: t.destructive,
                      onTap: onStopTask!,
                    ),
                  if (canOpenTerminal)
                    _actionPill(
                      key: ValueKey<String>(
                        'quick_shell_terminal_${item.taskId}',
                      ),
                      label: '在终端查看',
                      icon: VerdorIconKind.terminal,
                      bg: t.secondary,
                      fg: t.foreground,
                      onTap: onOpenInTerminal!,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ==============================
  // 私有状态样式、动作胶囊与统计格式化辅助
  // ==============================

  Widget _actionPill({
    required Key key,
    required String label,
    required VerdorIconKind icon,
    required Color bg,
    required Color fg,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      key: key,
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            VerdorIcon(icon, size: 12.5, color: fg),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }

  ({String label, Color bg, Color fg}) _resolveStatusBadge(
    VerdorThemeTokens t,
  ) {
    return switch (item.status) {
      QuickShellStatus.running => (
        label: item.detachedToBackground ? '后台运行中' : '运行中',
        bg: t.emphasisSoft,
        fg: t.emphasis,
      ),
      QuickShellStatus.exited =>
        item.isSucceeded
            ? (label: '已完成', bg: t.doneSoft, fg: t.done)
            : (
                label: '退出码 ${item.exitCode}',
                bg: t.destructiveSoft,
                fg: t.destructive,
              ),
      QuickShellStatus.failed => (
        label: item.hasExitCode ? '失败 · ${item.exitCode}' : '执行失败',
        bg: t.destructiveSoft,
        fg: t.destructive,
      ),
      QuickShellStatus.killed || QuickShellStatus.cancelled => (
        label: '已停止',
        bg: t.secondary,
        fg: t.mutedForeground,
      ),
      QuickShellStatus.unknown => (
        label: '状态未知',
        bg: t.secondary,
        fg: t.mutedForeground,
      ),
    };
  }

  String _resolveContinuationLabel() {
    return switch (item.continuationState) {
      QuickShellContinuationPhase.pendingExit => '完成后将自动让助手继续回答',
      QuickShellContinuationPhase.queued => '已排队等待助手继续回答',
      QuickShellContinuationPhase.continued => '已交由助手继续分析',
      QuickShellContinuationPhase.cancelled => '已取消自动续答',
      QuickShellContinuationPhase.none =>
        item.isTerminal ? '仅本地运行，未发送给助手' : '',
    };
  }

  static String _formatWorkingDirBasename(String raw) {
    final clean = raw
        .trim()
        .replaceAll(r'\', '/')
        .replaceAll(RegExp(r'/+$'), '');
    if (clean.isEmpty) {
      return '';
    }
    final idx = clean.lastIndexOf('/');
    return idx >= 0 ? clean.substring(idx + 1) : clean;
  }

  static String _formatDuration(int ms) {
    if (ms <= 0) {
      return '';
    }
    if (ms < 1000) {
      return '${ms}ms';
    }
    final secs = ms / 1000.0;
    if (secs < 60) {
      return '${secs.toStringAsFixed(1)}s';
    }
    final mins = ms ~/ 60000;
    final remSecs = ((ms % 60000) / 1000.0).round();
    return '${mins}m ${remSecs}s';
  }

  static String _formatSizeStats(int totalLines, int totalBytes) {
    final parts = <String>[];
    if (totalLines > 0) {
      parts.add('共 $totalLines 行');
    }
    if (totalBytes > 0) {
      if (totalBytes < 1024) {
        parts.add('$totalBytes B');
      } else if (totalBytes < 1024 * 1024) {
        parts.add('${(totalBytes / 1024).toStringAsFixed(1)} KB');
      } else {
        parts.add('${(totalBytes / (1024 * 1024)).toStringAsFixed(1)} MB');
      }
    }
    return parts.join(' · ');
  }
}
