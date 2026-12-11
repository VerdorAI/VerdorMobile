/// 原生半模态工作区 Sheet（四段原生切换：变更 / 文件 / 实况 / 终端，全量真实 RPC 驱动）。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/renderers/sdui_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/terminal_log_renderer.dart';
import 'package:verdor_mobile/ui/renderers/unified_diff_renderer.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 半模态工作区检视器内容组件。
class WorkspaceSheet extends ConsumerStatefulWidget {
  /// 构造工作区 Sheet。
  const WorkspaceSheet({super.key, required this.tokens});

  /// 当前主题令牌。
  final NativeTokens tokens;

  @override
  ConsumerState<WorkspaceSheet> createState() => _WorkspaceSheetState();
}

class _WorkspaceSheetState extends ConsumerState<WorkspaceSheet> {
  int _tabIndex = 0;
  final TextEditingController _termCmdCtrl = TextEditingController();
  final FocusNode _termCmdFocus = FocusNode();

  static const List<String> _tabs = <String>['变更', '文件', '实况', '终端'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(mobileWorkspaceProvider.notifier).loadWorkspaceInspector();
      }
    });
  }

  @override
  void dispose() {
    _termCmdCtrl.dispose();
    _termCmdFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final height = MediaQuery.sizeOf(context).height * 0.84;
    final session = state.activeSession;
    final subtitle = session != null
        ? '${session.projectName} · 分支 ${session.branchName}'
        : (state.activeWorkspaceRoot.isNotEmpty
              ? state.activeWorkspaceRoot
              : '未选择工作区');

    return SizedBox(
      height: height,
      child: Column(
        children: <Widget>[
          const SizedBox(height: 10),
          Container(
            width: 38,
            height: 4.5,
            decoration: BoxDecoration(
              color: t.surfaceStrong,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '工作区',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: t.textPrimary,
                        ),
                      ),
                      Text(
                        subtitle,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: t.textSecondary),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.surface,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '×',
                      style: TextStyle(fontSize: 18, color: t.textSecondary),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: t.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: List<Widget>.generate(_tabs.length, (idx) {
                  final active = idx == _tabIndex;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _tabIndex = idx),
                      child: Container(
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: active ? t.canvas : const Color(0x00000000),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          _tabs[idx],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: active
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: active ? t.textPrimary : t.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              children: <Widget>[
                if (state.inspectorLoading)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      '正在从电脑同步最新工作区状态...',
                      style: TextStyle(fontSize: 12.5, color: t.textSecondary),
                    ),
                  ),
                if (_tabIndex == 0) _buildChangesTab(t, state),
                if (_tabIndex == 1) _buildFilesTab(t, state, notifier),
                if (_tabIndex == 2) _buildLiveTab(t, state),
                if (_tabIndex == 3) _buildTerminalTab(t, state, notifier),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChangesTab(NativeTokens t, MobileWorkspaceState state) {
    if (state.changedFiles.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: t.surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          '当前工作区工作树干净，暂无未提交的代码变更。',
          style: TextStyle(fontSize: 13, color: t.textSecondary),
        ),
      );
    }
    return UnifiedDiffRenderer(tokens: t, files: state.changedFiles);
  }

  Widget _buildFilesTab(
    NativeTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    if (state.previewFilePath != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          GestureDetector(
            onTap: notifier.closePreviewFile,
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: t.surface,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '← 返回目录 · ${state.previewFilePath}',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: t.accentText,
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: t.codeBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                state.previewFileContent ?? '',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.55,
                  fontFamily: 'monospace',
                  color: t.textPrimary,
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (state.currentRelativeDir.isNotEmpty)
          GestureDetector(
            onTap: () {
              final cur = state.currentRelativeDir;
              final idx = cur.lastIndexOf('/');
              notifier.browseDirectory(idx > 0 ? cur.substring(0, idx) : '');
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
              decoration: BoxDecoration(
                color: t.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                '← 返回上级（/${state.currentRelativeDir}）',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: t.accentText,
                ),
              ),
            ),
          ),
        if (state.directoryEntries.isEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              '目录为空或工作区尚未挂载。',
              style: TextStyle(fontSize: 13, color: t.textSecondary),
            ),
          )
        else
          ...state.directoryEntries.map(
            (entry) => GestureDetector(
              onTap: () {
                if (entry.isDir) {
                  notifier.browseDirectory(entry.path);
                } else {
                  notifier.readWorkspaceFile(entry.path);
                }
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: t.surface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        entry.isDir ? '${entry.name}/' : entry.name,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontFamily: 'monospace',
                          fontWeight: entry.isDir
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: t.textPrimary,
                        ),
                      ),
                    ),
                    if (entry.gitStatus.isNotEmpty)
                      Text(
                        entry.gitStatus,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: t.accentText,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLiveTab(NativeTokens t, MobileWorkspaceState state) {
    if (state.liveCards.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: t.surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          '当前工作区没有后台运行中的构建或测试任务。',
          style: TextStyle(fontSize: 13, color: t.textSecondary),
        ),
      );
    }
    return Column(
      children: state.liveCards
          .map(
            (card) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SduiCardRenderer(tokens: t, card: card),
            ),
          )
          .toList(growable: false),
    );
  }

  Widget _buildTerminalTab(
    NativeTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              state.activeTerminalTaskId != null
                  ? '已接入远端终端'
                  : '尚未打开交互终端',
              style: TextStyle(fontSize: 12.5, color: t.textSecondary),
            ),
            GestureDetector(
              onTap: notifier.createAndAttachTerminal,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: t.surface,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '+ 新建远端终端',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.accentText,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        TerminalLogRenderer(
          initialLines: state.terminalLines.isEmpty
              ? const <String>['[点击右上角「+ 新建远端终端」即可接入远端 Shell]']
              : state.terminalLines,
          height: 290,
        ),
        if (state.activeTerminalTaskId != null) ...<Widget>[
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => _termCmdFocus.requestFocus(),
            child: Container(
              height: 40,
              padding: const EdgeInsets.only(left: 12, right: 6),
              decoration: BoxDecoration(
                color: t.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: EditableText(
                      controller: _termCmdCtrl,
                      focusNode: _termCmdFocus,
                      style: TextStyle(
                        fontSize: 13,
                        fontFamily: 'monospace',
                        color: t.textPrimary,
                      ),
                      cursorColor: t.accent,
                      backgroundCursorColor: t.surfaceStrong,
                      onSubmitted: (val) {
                        _termCmdCtrl.clear();
                        notifier.sendTerminalCommand(val);
                      },
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      final cmd = _termCmdCtrl.text;
                      _termCmdCtrl.clear();
                      notifier.sendTerminalCommand(cmd);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: t.primaryActionBg,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '执行',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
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
      ],
    );
  }
}
