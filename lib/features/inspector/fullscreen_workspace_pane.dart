/// 右翼 100% 全屏铺满工作区面板（变更 / 文件 / 实况 / 终端）。
///
/// 依据 `design/0018`、`design/0083`、`spec/0007` 与 `spec/0013`：
/// - 采用 100% 全屏铺满无框画布与对称 `16dp` 水平内边距，绝不渲染半模态外框或顶部把手；
/// - 统一聚合 Git Diff 审阅（绑定复合已审阅键）、目录树与源码预览、后台任务实况卡片
///   及持久流式交互终端，严格仅依赖 `package:flutter/widgets.dart` 与双配色四态（`design/0083`）主题令牌。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pb.dart'
    as wsv1;
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/renderers/sdui_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/terminal_log_renderer.dart';
import 'package:verdor_mobile/ui/renderers/unified_diff_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 全屏铺满工作区面板（变更 / 文件 / 实况 / 终端）。
///
/// 需位于 [ProviderScope] 祖先树中，通常作为右翼满屏面板挂载于三栏手势空间内。
/// 当外部工作区状态设置 `focusedDiffPath` 时，面板会自动切至「变更」分栏并定位目标文件。
class FullScreenWorkspacePane extends ConsumerStatefulWidget {
  /// 构造全屏铺满工作区面板。
  const FullScreenWorkspacePane({
    super.key,
    required this.tokens,
    required this.onBackToCenter,
    this.onJumpToConversationCheckpoint,
  });

  /// 当前双配色四态（`design/0083`）主题令牌。
  final PaperInkTokens tokens;

  /// 点击左上 `<` 返回中屏对话或欢迎舞台回调。
  final VoidCallback onBackToCenter;

  /// 点击「定位对话检查点」返回对话回调。
  final VoidCallback? onJumpToConversationCheckpoint;

  @override
  ConsumerState<FullScreenWorkspacePane> createState() =>
      _FullScreenWorkspacePaneState();
}

// ==============================
// 私有状态与分栏视图构建
// ==============================

class _FullScreenWorkspacePaneState
    extends ConsumerState<FullScreenWorkspacePane> {
  int _activeTab = 0;
  bool _copiedPreview = false;

  @override
  void initState() {
    super.initState();
    final initialFocused = ref.read(mobileWorkspaceProvider).focusedDiffPath;
    if (initialFocused != null && initialFocused.isNotEmpty) {
      _activeTab = 0;
    }
  }

  void _selectTab(int index, MobileWorkspaceNotifier notifier) {
    if (_activeTab == index) {
      return;
    }
    if (index != 0) {
      notifier.clearFocusedDiffFile();
    }
    setState(() {
      _activeTab = index;
      _copiedPreview = false;
    });
  }

  ReviewedFileKey _makeReviewedKey(
    MobileWorkspaceState state,
    DiffFileModel file,
  ) {
    return ReviewedFileKey(
      daemonId: state.activeDeviceId,
      workspaceRoot: state.activeWorkspaceRoot,
      relativePath: file.relativePath,
      diffContentHash: ReviewedFileKey.hashDiffContent(
        file.lines.map((l) => '${l.kind.name}:${l.content}').join('\n'),
      ),
    );
  }

  String _resolveProjectOrFolder(MobileWorkspaceState state) {
    final projectName = state.activeSession?.projectName.trim() ?? '';
    if (projectName.isNotEmpty && projectName != '自由对话') {
      return projectName;
    }
    final root = state.activeWorkspaceRoot.trim();
    if (root.isNotEmpty) {
      final clean = root.replaceAll(RegExp(r'[/\\]+$'), '');
      if (clean.isNotEmpty) {
        final parts = clean.split(RegExp(r'[/\\]'));
        if (parts.isNotEmpty && parts.last.isNotEmpty) {
          return parts.last;
        }
      }
    }
    return projectName.isNotEmpty ? projectName : '当前工作区';
  }

  String _parentRelativeDir(String current) {
    final clean = current.trim().replaceAll(RegExp(r'^/+|/+$'), '');
    if (clean.isEmpty) {
      return '';
    }
    final idx = clean.lastIndexOf('/');
    return idx < 0 ? '' : clean.substring(0, idx);
  }

  String _resolveEntryRelativePath(
    String currentRelativeDir,
    wsv1.DirectoryEntry entry,
  ) {
    if (entry.path.isNotEmpty) {
      return entry.path;
    }
    final cleanDir = currentRelativeDir.trim().replaceAll(
      RegExp(r'^/+|/+$'),
      '',
    );
    if (cleanDir.isEmpty) {
      return entry.name;
    }
    return '$cleanDir/${entry.name}';
  }

  String _formatFileSize(int bytes) {
    if (bytes <= 0) {
      return '';
    }
    if (bytes < 1024) {
      return '$bytes B';
    }
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  Future<void> _copyPreviewContent(String content) async {
    await Clipboard.setData(ClipboardData(text: content));
    if (!mounted) {
      return;
    }
    setState(() => _copiedPreview = true);
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final prefs = ref.watch(mobilePreferencesProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    ref.listen<MobileWorkspaceState>(mobileWorkspaceProvider, (prev, next) {
      final focused = next.focusedDiffPath;
      if (focused != null &&
          focused.isNotEmpty &&
          focused != prev?.focusedDiffPath &&
          mounted &&
          _activeTab != 0) {
        setState(() => _activeTab = 0);
      }
      if (prev != null &&
          next.terminalTabFocusRevision != prev.terminalTabFocusRevision &&
          mounted &&
          _activeTab != 3) {
        setState(() => _activeTab = 3);
      }
    });

    final projectOrFolder = _resolveProjectOrFolder(state);
    final deviceName = state.activeDevice?.displayName ?? '当前电脑';
    final workspaceRoot = state.activeWorkspaceRoot.isNotEmpty
        ? state.activeWorkspaceRoot
        : '暂未关联项目目录';

    return ColoredBox(
      color: t.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
              child: Row(
                children: <Widget>[
                  GestureDetector(
                    key: const ValueKey<String>('workspace_back_button'),
                    behavior: HitTestBehavior.opaque,
                    onTap: widget.onBackToCenter,
                    child: Container(
                      width: 34,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: t.secondary,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                      ),
                      child: VerdorIcon(
                        VerdorIconKind.chevronLeft,
                        size: 18,
                        color: t.foreground,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          '工作区 · $projectOrFolder',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: t.foreground,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          '$deviceName · $workspaceRoot',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: t.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    key: const ValueKey<String>('workspace_refresh_button'),
                    behavior: HitTestBehavior.opaque,
                    onTap: state.inspectorLoading
                        ? null
                        : () => unawaited(notifier.loadWorkspaceInspector()),
                    child: Container(
                      height: 32,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: state.inspectorLoading
                            ? t.emphasisSoft
                            : t.secondary,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          VerdorIcon(
                            VerdorIconKind.rollback,
                            size: 14,
                            color: state.inspectorLoading
                                ? t.emphasis
                                : t.mutedForeground,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            state.inspectorLoading ? '刷新中' : '刷新',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: state.inspectorLoading
                                  ? t.emphasis
                                  : t.foreground,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: _buildSegmentSwitcher(t, state, notifier),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(16, 2, 16, bottomInset + 22),
              children: <Widget>[
                switch (_activeTab) {
                  0 => _buildDiffTab(t, state, prefs),
                  1 => _buildFilesTab(t, state, notifier),
                  2 => _buildLiveTab(t, state),
                  _ => _buildTerminalTab(t, state, notifier),
                },
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentSwitcher(
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    final labels = <String>[
      '变更 (${state.changedFiles.length})',
      '文件',
      '实况 (${state.liveCards.length})',
      '终端',
    ];
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: t.segTrack,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
      ),
      child: Row(
        children: List<Widget>.generate(labels.length, (index) {
          final active = _activeTab == index;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _selectTab(index, notifier),
              child: Container(
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: active ? t.segThumb : const Color(0x00000000),
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
                ),
                child: Text(
                  labels[index],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    color: active ? t.foreground : t.mutedForeground,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildDiffTab(
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobilePreferencesState prefs,
  ) {
    return UnifiedDiffRenderer(
      tokens: t,
      files: state.changedFiles,
      initialFilePath: state.focusedDiffPath,
      isFileReviewed: (file) =>
          prefs.isFileReviewed(_makeReviewedKey(state, file)),
      onToggleReviewed: (file) {
        unawaited(
          ref
              .read(mobilePreferencesProvider.notifier)
              .toggleFileReviewed(_makeReviewedKey(state, file)),
        );
      },
      onLocateCheckpoint: (_) {
        (widget.onJumpToConversationCheckpoint ?? widget.onBackToCenter)();
      },
    );
  }

  Widget _buildFilesTab(
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    final previewPath = state.previewFilePath;
    if (previewPath != null) {
      return _buildFilePreview(
        t,
        previewPath: previewPath,
        content: state.previewFileContent ?? '',
        notifier: notifier,
      );
    }

    final sortedEntries = List<wsv1.DirectoryEntry>.of(state.directoryEntries)
      ..sort((a, b) {
        if (a.isDir != b.isDir) {
          return a.isDir ? -1 : 1;
        }
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _buildDirectoryBreadcrumb(t, state, notifier),
        const SizedBox(height: 10),
        if (state.currentRelativeDir.isNotEmpty) ...<Widget>[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => unawaited(
              notifier.browseDirectory(
                _parentRelativeDir(state.currentRelativeDir),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: t.card,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                border: Border.all(color: t.border),
              ),
              child: Row(
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.chevronLeft,
                    size: 15,
                    color: t.emphasis,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '..',
                    style: TextStyle(
                      fontSize: 13,
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w700,
                      color: t.emphasis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '返回上一级目录',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: t.emphasis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (sortedEntries.isEmpty)
          _buildEmptyStateCard(
            t,
            icon: VerdorIconKind.folder,
            title: state.activeWorkspaceRoot.isEmpty
                ? '尚未选择远端工作区'
                : '当前目录暂无可展示文件',
            subtitle: state.activeWorkspaceRoot.isEmpty
                ? '进入已关联项目的对话后，可在此浏览目录结构与源码。'
                : '可点击右上角刷新同步最新文件列表。',
          )
        else
          Container(
            decoration: BoxDecoration(
              color: t.card,
              borderRadius: BorderRadius.circular(MobileRadii.card),
              border: Border.all(color: t.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: List<Widget>.generate(sortedEntries.length, (index) {
                final entry = sortedEntries[index];
                final relPath = _resolveEntryRelativePath(
                  state.currentRelativeDir,
                  entry,
                );
                return Column(
                  children: <Widget>[
                    if (index > 0) Container(height: 1, color: t.borderSubtle),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        if (entry.isDir) {
                          unawaited(notifier.browseDirectory(relPath));
                        } else {
                          setState(() => _copiedPreview = false);
                          unawaited(notifier.readWorkspaceFile(relPath));
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 11,
                        ),
                        child: Row(
                          children: <Widget>[
                            VerdorIcon(
                              entry.isDir
                                  ? VerdorIconKind.folder
                                  : VerdorIconKind.fileCode,
                              size: 16,
                              color: entry.isDir
                                  ? t.emphasis
                                  : (entry.isIgnored
                                        ? t.mutedForeground
                                        : t.sidebarForeground),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                entry.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: entry.isDir
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: entry.isIgnored
                                      ? t.mutedForeground
                                      : t.foreground,
                                ),
                              ),
                            ),
                            if (entry.gitStatus.isNotEmpty) ...<Widget>[
                              const SizedBox(width: 8),
                              _buildGitStatusBadge(t, entry.gitStatus),
                            ],
                            if (!entry.isDir &&
                                entry.sizeBytes > 0) ...<Widget>[
                              const SizedBox(width: 8),
                              Text(
                                _formatFileSize(entry.sizeBytes.toInt()),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontFamily: 'monospace',
                                  color: t.mutedForeground,
                                ),
                              ),
                            ],
                            if (entry.isDir) ...<Widget>[
                              const SizedBox(width: 6),
                              VerdorIcon(
                                VerdorIconKind.chevronRight,
                                size: 14,
                                color: t.mutedForeground,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
      ],
    );
  }

  Widget _buildDirectoryBreadcrumb(
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    final segments = state.currentRelativeDir
        .trim()
        .split('/')
        .where((s) => s.isNotEmpty)
        .toList(growable: false);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: segments.isEmpty
                  ? null
                  : () => unawaited(notifier.browseDirectory('')),
              child: Text(
                '工作区根目录',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: segments.isEmpty
                      ? FontWeight.w600
                      : FontWeight.w500,
                  color: segments.isEmpty ? t.foreground : t.emphasis,
                ),
              ),
            ),
            for (var i = 0; i < segments.length; i++) ...<Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: VerdorIcon(
                  VerdorIconKind.chevronRight,
                  size: 12,
                  color: t.mutedForeground,
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: i == segments.length - 1
                    ? null
                    : () => unawaited(
                        notifier.browseDirectory(
                          segments.sublist(0, i + 1).join('/'),
                        ),
                      ),
                child: Text(
                  segments[i],
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    fontWeight: i == segments.length - 1
                        ? FontWeight.w600
                        : FontWeight.w500,
                    color: i == segments.length - 1 ? t.foreground : t.emphasis,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFilePreview(
    PaperInkTokens t, {
    required String previewPath,
    required String content,
    required MobileWorkspaceNotifier notifier,
  }) {
    final lines = content.isEmpty ? const <String>[''] : content.split('\n');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                setState(() => _copiedPreview = false);
                notifier.closePreviewFile();
              },
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 11),
                decoration: BoxDecoration(
                  color: t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    VerdorIcon(
                      VerdorIconKind.chevronLeft,
                      size: 14,
                      color: t.foreground,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '返回目录',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: t.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => unawaited(_copyPreviewContent(content)),
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 11),
                decoration: BoxDecoration(
                  color: _copiedPreview ? t.doneSoft : t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    VerdorIcon(
                      _copiedPreview
                          ? VerdorIconKind.check
                          : VerdorIconKind.copy,
                      size: 13.5,
                      color: _copiedPreview ? t.done : t.foreground,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      _copiedPreview ? '已复制内容' : '复制全文',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: _copiedPreview ? t.done : t.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(MobileRadii.card),
            border: Border.all(color: t.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Container(
                color: t.sidebar,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        previewPath,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w600,
                          color: t.foreground,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${lines.length} 行',
                      style: TextStyle(fontSize: 11, color: t.mutedForeground),
                    ),
                  ],
                ),
              ),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 460),
                child: SingleChildScrollView(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List<Widget>.generate(lines.length, (i) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 1),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              SizedBox(
                                width: 32,
                                child: Text(
                                  '${i + 1}',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    fontSize: 11,
                                    height: 1.55,
                                    fontFamily: 'monospace',
                                    color: t.mutedForeground.withValues(
                                      alpha: 0.65,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                lines[i],
                                style: TextStyle(
                                  fontSize: 11.5,
                                  height: 1.55,
                                  fontFamily: 'monospace',
                                  color: t.foreground,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGitStatusBadge(PaperInkTokens t, String status) {
    final code = status.trim().toUpperCase();
    final (bg, fg) = switch (code) {
      'A' || '??' => (t.diffAddBg, t.diffAddFg),
      'D' => (t.destructiveSoft, t.destructive),
      _ => (t.amberSoft, t.amber),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(MobileRadii.micro),
      ),
      child: Text(
        code,
        style: TextStyle(
          fontSize: 10.5,
          fontFamily: 'monospace',
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }

  Widget _buildLiveTab(PaperInkTokens t, MobileWorkspaceState state) {
    if (state.liveCards.isEmpty) {
      return _buildEmptyStateCard(
        t,
        icon: VerdorIconKind.sparkles,
        title: '当前没有运行中的后台实况',
        subtitle: '当电脑端执行构建、测试或长耗时后台任务时，实时进度与日志卡片会在此呈现。',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: List<Widget>.generate(state.liveCards.length, (index) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: index == state.liveCards.length - 1 ? 0 : 10,
          ),
          child: SduiCardRenderer(tokens: t, card: state.liveCards[index]),
        );
      }),
    );
  }

  Widget _buildTerminalTab(
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    final hasTerminal = state.activeTerminalTaskId != null;
    final deviceName = state.activeDevice?.displayName ?? '当前电脑';
    final latency = state.activeDevice?.latencyMs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(MobileRadii.card),
            border: Border.all(color: t.border),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: hasTerminal ? t.done : t.mutedForeground,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      hasTerminal
                          ? (state.activeTerminalIsQuickShell
                                ? '快捷命令交互终端已连接'
                                : '远端交互终端已连接')
                          : '尚未开启远端交互终端',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: t.foreground,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      hasTerminal
                          ? '$deviceName${latency != null ? ' · ${latency}ms' : ''}'
                          : '点击右侧按钮在当前工作区打开交互式命令行',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: t.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
              if (!hasTerminal) ...<Widget>[
                const SizedBox(width: 10),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: state.activeWorkspaceRoot.isEmpty
                      ? null
                      : () => unawaited(notifier.createAndAttachTerminal()),
                  child: Container(
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: state.activeWorkspaceRoot.isEmpty
                          ? t.secondary
                          : t.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        VerdorIcon(
                          VerdorIconKind.terminal,
                          size: 14,
                          color: state.activeWorkspaceRoot.isEmpty
                              ? t.mutedForeground
                              : t.primaryForeground,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '新建终端',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: state.activeWorkspaceRoot.isEmpty
                                ? t.mutedForeground
                                : t.primaryForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
        TerminalLogRenderer(
          tokens: t,
          initialLines: state.terminalLines,
          chunks: state.terminalChunks,
          readOnly: false,
          singleCommandInteractiveMode: state.activeTerminalIsQuickShell,
          height: 340,
          onSendRawInput: notifier.sendRawTerminalInput,
          onSubmitCommand: notifier.sendTerminalCommand,
        ),
      ],
    );
  }

  Widget _buildEmptyStateCard(
    PaperInkTokens t, {
    required VerdorIconKind icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 28),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: t.secondary,
              borderRadius: BorderRadius.circular(MobileRadii.pill),
            ),
            child: VerdorIcon(icon, size: 19, color: t.mutedForeground),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: t.mutedForeground,
            ),
          ),
        ],
      ),
    );
  }
}
