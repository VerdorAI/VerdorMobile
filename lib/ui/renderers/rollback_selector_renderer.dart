/// 三模态会话与工作区检查点回退确认渲染器（纯 `widgets.dart`）。
///
/// 依据 `design/0040`、`design/0043`、`design/0083`、`design/0096` 与 `spec/0007`：
/// - 100% 保留存量 `RollbackSelectorRenderer(tokens: ..., onConfirm: ...)` 签名与行为兼容；
/// - 接入 [SessionCheckpointsSnapshot] 后支持选择具体回合检查点、按 `canRollbackConversation` /
///   `canRollbackFiles` 动态门控可选回退模式、提示外部未提交手改漂移并提供「仍要覆盖未提交改动」勾选、
///   展示 `skippedLargeFiles` 跳过文件说明、点按变更文件按需加载单文件 Unified Diff，
///   以及在 `redoCount > 0` 时提供「恢复上次回退」快捷入口。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/session/checkpoint_diff_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 三模态工作区与对话检查点回退确认卡片组件。
///
/// 采用内部滚动限高设计，可安全嵌入自适应底部抽屉或无头浮层中。
class RollbackSelectorRenderer extends StatefulWidget {
  /// 构造三模态回退确认器（所有新增检查点参数均为可选，保持存量调用 100% 兼容）。
  const RollbackSelectorRenderer({
    super.key,
    required this.tokens,
    this.onConfirm,
    this.checkpointsSnapshot,
    this.isLoadingCheckpoints = false,
    this.diffPreviews = const <String, CheckpointFileDiffPreview>{},
    this.redoCount = 0,
    this.onLoadFileDiff,
    this.onConfirmCheckpoint,
    this.onRedo,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 未提供检查点列表或未绑定 [onConfirmCheckpoint] 时的兼容回退确认回调。
  final ValueChanged<RollbackMode>? onConfirm;

  /// 可选会话回合检查点与外部未提交漂移快照。
  final SessionCheckpointsSnapshot? checkpointsSnapshot;

  /// 是否正在异步拉取检查点清单。
  final bool isLoadingCheckpoints;

  /// 已按需加载的单文件 Unified Diff 预览缓存表（键格式 `$turnId|$mountKey|$relativePath`）。
  final Map<String, CheckpointFileDiffPreview> diffPreviews;

  /// 当前可恢复的上次回退步数（`> 0` 且提供 [onRedo] 时展示「恢复上次回退」入口）。
  final int redoCount;

  /// 点选某个检查点变更文件时按需请求单文件 Unified Diff 的回调。
  final void Function(String turnId, String mountKey, String relativePath)?
  onLoadFileDiff;

  /// 选定具体检查点回合、回退模式与是否覆盖未提交改动后的确认回调。
  final void Function({
    required String targetTurnId,
    required RollbackMode mode,
    required bool force,
  })?
  onConfirmCheckpoint;

  /// 点击「恢复上次回退」时的回调。
  final VoidCallback? onRedo;

  @override
  State<RollbackSelectorRenderer> createState() =>
      _RollbackSelectorRendererState();
}

// ==============================
// 私有检查点选轮、模式门控、外部漂移确认与单文件 Diff 展开实现
// ==============================

class _RollbackSelectorRendererState extends State<RollbackSelectorRenderer> {
  RollbackMode _mode = RollbackMode.chatAndFiles;
  bool _confirmed = false;
  String _selectedTurnId = '';
  bool _forceOverwrite = false;
  String? _expandedFileKey;

  static const List<(RollbackMode, String)> _choices = <(RollbackMode, String)>[
    (RollbackMode.chatAndFiles, '对话与文件一起回退'),
    (RollbackMode.chatOnly, '仅回退对话（保留文件）'),
    (RollbackMode.filesOnly, '仅恢复文件（保留对话）'),
  ];

  @override
  void initState() {
    super.initState();
    _syncCheckpointSelection();
  }

  @override
  void didUpdateWidget(covariant RollbackSelectorRenderer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.checkpointsSnapshot != oldWidget.checkpointsSnapshot) {
      _syncCheckpointSelection();
    }
  }

  void _syncCheckpointSelection() {
    final checkpoints =
        widget.checkpointsSnapshot?.checkpoints ?? const <TurnCheckpointItem>[];
    if (checkpoints.isEmpty) {
      return;
    }
    final stillExists = checkpoints.any((c) => c.turnId == _selectedTurnId);
    if (!stillExists) {
      _selectedTurnId = checkpoints.last.turnId;
      _expandedFileKey = null;
    }
    final activeCp = _resolveSelectedCheckpoint(checkpoints);
    if (activeCp != null && !_isModeSupported(activeCp, _mode)) {
      final fallback = _firstSupportedMode(activeCp);
      if (fallback != null) {
        _mode = fallback;
      }
    }
  }

  TurnCheckpointItem? _resolveSelectedCheckpoint(
    List<TurnCheckpointItem> checkpoints,
  ) {
    if (checkpoints.isEmpty) {
      return null;
    }
    for (final cp in checkpoints) {
      if (cp.turnId == _selectedTurnId) {
        return cp;
      }
    }
    return checkpoints.last;
  }

  bool _isModeSupported(TurnCheckpointItem? cp, RollbackMode mode) {
    if (cp == null) {
      return true;
    }
    return switch (mode) {
      RollbackMode.chatAndFiles =>
        cp.canRollbackConversation && cp.canRollbackFiles,
      RollbackMode.chatOnly => cp.canRollbackConversation,
      RollbackMode.filesOnly => cp.canRollbackFiles,
    };
  }

  RollbackMode? _firstSupportedMode(TurnCheckpointItem cp) {
    for (final (candidate, _) in _choices) {
      if (_isModeSupported(cp, candidate)) {
        return candidate;
      }
    }
    return null;
  }

  CheckpointFileDiffPreview? _lookupDiffPreview(
    String turnId,
    String mountKey,
    String relativePath,
  ) {
    final direct = widget.diffPreviews['$turnId|$mountKey|$relativePath'];
    if (direct != null) {
      return direct;
    }
    for (final entry in widget.diffPreviews.values) {
      if (entry.turnId == turnId &&
          entry.mountKey == mountKey &&
          entry.relativePath == relativePath) {
        return entry;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final snap = widget.checkpointsSnapshot;
    final checkpoints = snap?.checkpoints ?? const <TurnCheckpointItem>[];
    final selectedCp = _resolveSelectedCheckpoint(checkpoints);
    final effectiveModeSupported = _isModeSupported(selectedCp, _mode);
    final requiresForceAck =
        snap != null &&
        snap.hasExternalUncommittedDrift &&
        _mode != RollbackMode.chatOnly;
    final blockedByForceAck = requiresForceAck && !_forceOverwrite;
    final canConfirm =
        !widget.isLoadingCheckpoints &&
        effectiveModeSupported &&
        !blockedByForceAck;
    final showRedo = widget.redoCount > 0 && widget.onRedo != null;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    '三模态回退确认',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: t.foreground,
                    ),
                  ),
                ),
                if (showRedo)
                  GestureDetector(
                    key: const ValueKey<String>('rollback_redo_button'),
                    onTap: widget.onRedo,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: t.emphasisSoft,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                        border: Border.all(color: t.emphasis),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          VerdorIcon(
                            VerdorIconKind.redo,
                            size: 12.5,
                            color: t.emphasis,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '恢复上次回退',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: t.emphasis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            if (widget.isLoadingCheckpoints && checkpoints.isEmpty) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                '正在读取可回退的回合检查点…',
                style: TextStyle(fontSize: 12, color: t.mutedForeground),
              ),
            ],
            if (checkpoints.isNotEmpty) ...<Widget>[
              const SizedBox(height: 10),
              Text(
                '选择目标检查点',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: t.mutedForeground,
                ),
              ),
              const SizedBox(height: 6),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List<Widget>.generate(checkpoints.length, (idx) {
                    final cp = checkpoints[idx];
                    final active = selectedCp?.turnId == cp.turnId;
                    final turnNo = cp.turnSeq > 0 ? cp.turnSeq : idx + 1;
                    final changedCount = cp.cumulativeFilesChanged > 0
                        ? cp.cumulativeFilesChanged
                        : cp.files.length;
                    return GestureDetector(
                      key: ValueKey<String>('checkpoint_pill_${cp.turnId}'),
                      onTap: () {
                        setState(() {
                          _selectedTurnId = cp.turnId;
                          _expandedFileKey = null;
                          _confirmed = false;
                          if (!_isModeSupported(cp, _mode)) {
                            final nextMode = _firstSupportedMode(cp);
                            if (nextMode != null) {
                              _mode = nextMode;
                            }
                          }
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: active ? t.emphasisSoft : t.sidebar,
                          borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                          border: Border.all(
                            color: active ? t.emphasis : t.border,
                            width: active ? 1.5 : 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              '第 $turnNo 轮检查点',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: active
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: active ? t.emphasis : t.foreground,
                              ),
                            ),
                            if (changedCount > 0 ||
                                cp.cumulativeAdditions > 0 ||
                                cp.cumulativeDeletions > 0) ...<Widget>[
                              const SizedBox(height: 2),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Text(
                                    '$changedCount 个文件 ',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: t.mutedForeground,
                                    ),
                                  ),
                                  Text(
                                    '+${cp.cumulativeAdditions}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontFamily: 'monospace',
                                      color: t.diffAddFg,
                                    ),
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    '-${cp.cumulativeDeletions}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontFamily: 'monospace',
                                      color: t.diffDelFg,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
            if (snap != null && snap.hasExternalUncommittedDrift) ...<Widget>[
              const SizedBox(height: 10),
              _buildExternalDriftWarning(t, snap.externalDriftFiles),
            ],
            if (selectedCp != null &&
                selectedCp.skippedLargeFiles.isNotEmpty) ...<Widget>[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: t.sidebar,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
                  border: Border.all(color: t.border),
                ),
                child: Text(
                  '已跳过较大文件（回退时保持原状）：${selectedCp.skippedLargeFiles.join('、')}',
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.4,
                    color: t.mutedForeground,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),
            ..._choices.map((entry) {
              final (mode, label) = entry;
              final supported = _isModeSupported(selectedCp, mode);
              final selected = supported && _mode == mode;
              return GestureDetector(
                onTap: supported
                    ? () => setState(() {
                        _mode = mode;
                        _confirmed = false;
                      })
                    : null,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? t.emphasisSoft
                        : (supported ? const Color(0x00000000) : t.sidebar),
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    border: Border.all(
                      color: selected ? t.emphasis : t.border,
                      width: selected ? 1.5 : 1,
                    ),
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: !supported
                                ? t.mutedForeground.withValues(alpha: 0.65)
                                : (selected ? t.emphasis : t.foreground),
                          ),
                        ),
                      ),
                      if (!supported) ...<Widget>[
                        Text(
                          '不可用',
                          style: TextStyle(
                            fontSize: 11,
                            color: t.mutedForeground,
                          ),
                        ),
                        const SizedBox(width: 6),
                      ],
                      Container(
                        width: 16,
                        height: 16,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selected
                                ? t.emphasis
                                : t.mutedForeground.withValues(
                                    alpha: supported ? 1 : 0.45,
                                  ),
                            width: 1.5,
                          ),
                        ),
                        child: selected
                            ? Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: t.emphasis,
                                  shape: BoxShape.circle,
                                ),
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              );
            }),
            if (selectedCp != null && selectedCp.files.isNotEmpty) ...<Widget>[
              const SizedBox(height: 8),
              _buildCheckpointFilesSection(t, selectedCp),
            ],
            if (!widget.isLoadingCheckpoints &&
                blockedByForceAck) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                '请先勾选上方覆盖确认项，或改选仅回退对话',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: t.amber,
                ),
              ),
            ],
            const SizedBox(height: 8),
            GestureDetector(
              key: const ValueKey<String>('rollback_confirm_button'),
              onTap: !canConfirm
                  ? null
                  : () {
                      setState(() => _confirmed = true);
                      if (selectedCp != null &&
                          widget.onConfirmCheckpoint != null) {
                        widget.onConfirmCheckpoint!(
                          targetTurnId: selectedCp.turnId,
                          mode: _mode,
                          force: _mode == RollbackMode.chatOnly
                              ? false
                              : _forceOverwrite,
                        );
                      } else {
                        widget.onConfirm?.call(_mode);
                      }
                    },
              child: Container(
                width: double.infinity,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: !canConfirm
                      ? t.secondary
                      : (_confirmed ? t.doneSoft : t.primary),
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Text(
                  widget.isLoadingCheckpoints
                      ? '正在读取检查点…'
                      : (_confirmed ? '已恢复至所选检查点' : '确认回退'),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: !canConfirm
                        ? t.mutedForeground
                        : (_confirmed ? t.done : t.primaryForeground),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExternalDriftWarning(PaperInkTokens t, List<String> driftFiles) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: t.amberSoft,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        border: Border.all(color: t.amberBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '检测到工作区存在未提交的手工改动',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: t.amber,
            ),
          ),
          if (driftFiles.isNotEmpty) ...<Widget>[
            const SizedBox(height: 3),
            Text(
              '涉及文件：${driftFiles.take(4).join('、')}${driftFiles.length > 4 ? ' 等 ${driftFiles.length} 个文件' : ''}',
              style: TextStyle(
                fontSize: 11.5,
                height: 1.35,
                color: t.foreground,
              ),
            ),
          ],
          const SizedBox(height: 7),
          GestureDetector(
            key: const ValueKey<String>('rollback_force_checkbox'),
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() {
              _forceOverwrite = !_forceOverwrite;
              _confirmed = false;
            }),
            child: Row(
              children: <Widget>[
                Container(
                  width: 16,
                  height: 16,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _forceOverwrite ? t.amber : const Color(0x00000000),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: t.amber, width: 1.5),
                  ),
                  child: _forceOverwrite
                      ? VerdorIcon(
                          VerdorIconKind.check,
                          size: 11,
                          color: t.card,
                        )
                      : null,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    '仍要覆盖未提交改动',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: t.foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckpointFilesSection(PaperInkTokens t, TurnCheckpointItem cp) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        border: Border.all(color: t.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
            child: Text(
              '本检查点涉及文件（点按查看变更详情）',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: t.mutedForeground,
              ),
            ),
          ),
          Container(height: 1, color: t.border),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 240),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: cp.files
                    .map((f) {
                      final key = '${cp.turnId}|${f.mountKey}|${f.path}';
                      final expanded = _expandedFileKey == key;
                      final preview = _lookupDiffPreview(
                        cp.turnId,
                        f.mountKey,
                        f.path,
                      );
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          GestureDetector(
                            key: ValueKey<String>('checkpoint_file_$key'),
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              final willExpand = !expanded;
                              setState(() {
                                _expandedFileKey = willExpand ? key : null;
                              });
                              if (willExpand && preview == null) {
                                widget.onLoadFileDiff?.call(
                                  cp.turnId,
                                  f.mountKey,
                                  f.path,
                                );
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 8,
                              ),
                              child: Row(
                                children: <Widget>[
                                  VerdorIcon(
                                    expanded
                                        ? VerdorIconKind.chevronDown
                                        : VerdorIconKind.chevronRight,
                                    size: 13,
                                    color: t.mutedForeground,
                                  ),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      f.displayPath,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: 'monospace',
                                        fontWeight: expanded
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                        color: t.foreground,
                                      ),
                                    ),
                                  ),
                                  if (f.isBinary)
                                    Text(
                                      '二进制',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: t.mutedForeground,
                                      ),
                                    )
                                  else ...<Widget>[
                                    Text(
                                      '+${f.additions}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontFamily: 'monospace',
                                        color: t.diffAddFg,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '-${f.deletions}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontFamily: 'monospace',
                                        color: t.diffDelFg,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                          if (expanded) _buildExpandedFileDiff(t, f, preview),
                          Container(height: 1, color: t.borderSubtle),
                        ],
                      );
                    })
                    .toList(growable: false),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedFileDiff(
    PaperInkTokens t,
    CheckpointFileChangeItem file,
    CheckpointFileDiffPreview? preview,
  ) {
    if (file.isBinary || (preview != null && preview.isBinary)) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(26, 2, 11, 8),
        child: Text(
          '二进制文件暂不支持文本差异预览',
          style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
        ),
      );
    }
    if (preview == null) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(26, 2, 11, 8),
        child: Text(
          '正在加载文件变更详情…',
          style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
        ),
      );
    }
    final trimmedDiff = preview.unifiedDiff.trimRight();
    if (trimmedDiff.isEmpty) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(26, 2, 11, 8),
        child: Text(
          '无文本变更内容',
          style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
        ),
      );
    }

    final lines = trimmedDiff.split('\n');
    return Container(
      width: double.infinity,
      color: t.card,
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: lines
                  .map((line) {
                    final isAdd =
                        line.startsWith('+') && !line.startsWith('+++');
                    final isDel =
                        line.startsWith('-') && !line.startsWith('---');
                    final isHunk = line.startsWith('@@');
                    final bg = isAdd
                        ? t.diffAddBg
                        : (isDel ? t.diffDelBg : const Color(0x00000000));
                    final fg = isAdd
                        ? t.diffAddFg
                        : (isDel
                              ? t.diffDelFg
                              : (isHunk ? t.mutedForeground : t.foreground));
                    return Container(
                      color: bg,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 1.5,
                      ),
                      child: Text(
                        line,
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.45,
                          fontFamily: 'monospace',
                          color: fg,
                        ),
                      ),
                    );
                  })
                  .toList(growable: false),
            ),
          ),
          if (preview.truncated)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 2),
              child: Text(
                '差异内容较长，已截断后续部分',
                style: TextStyle(fontSize: 10.5, color: t.mutedForeground),
              ),
            ),
        ],
      ),
    );
  }
}
