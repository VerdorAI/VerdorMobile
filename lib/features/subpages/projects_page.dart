/// 移动端「项目」独立二级页（已登记项目库与按需展开详情）。
///
/// 依据 `design/0018`、`design/0076`、`design/0083` 与 `spec/0007`：
/// 消费 [mobileProjectsProvider] 展示当前已连接电脑的已登记项目，展开卡片时按需加载
/// 独立工作目录数量、项目规则与关联技能，并支持一键在目标项目发起新对话。
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/state/projects_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 已登记项目库二级页面组件。
///
/// 需位于 [ProviderScope] 祖先树中，挂载后自动拉取当前已连接电脑的项目清单。
class ProjectsPage extends ConsumerStatefulWidget {
  /// 构造项目库二级页面。
  const ProjectsPage({
    super.key,
    required this.tokens,
    required this.onOpenMachine,
  });

  /// 当前双配色四态（`design/0083`）主题令牌。
  final PaperInkTokens tokens;

  /// 新建项目对话后直达电脑工作区回调。
  final void Function(String deviceId, {String? sessionId}) onOpenMachine;

  @override
  ConsumerState<ProjectsPage> createState() => _ProjectsPageState();
}

// ==============================
// 私有状态与项目卡片视图构建
// ==============================

class _ProjectsPageState extends ConsumerState<ProjectsPage> {
  String? _creatingRepoId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(ref.read(mobileProjectsProvider.notifier).load());
      }
    });
  }

  Future<void> _startSessionInProject(ProjectDetailModel project) async {
    if (_creatingRepoId != null) {
      return;
    }
    setState(() => _creatingRepoId = project.repoId);
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final sid = await wsNotifier.createNewSession(
      workspaceRoot: project.originRootPath,
    );
    if (!mounted) {
      return;
    }
    setState(() => _creatingRepoId = null);
    final wsState = ref.read(mobileWorkspaceProvider);
    if (wsState.activeDeviceId.isNotEmpty) {
      widget.onOpenMachine(wsState.activeDeviceId, sessionId: sid);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final projectsState = ref.watch(mobileProjectsProvider);
    final notifier = ref.read(mobileProjectsProvider.notifier);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ListView(
      padding: EdgeInsets.fromLTRB(16, 4, 16, bottomInset + 28),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              projectsState.projects.isEmpty
                  ? '已登记项目'
                  : '已登记项目 (${projectsState.projects.length})',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: t.mutedForeground,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: projectsState.loading
                  ? null
                  : () => unawaited(notifier.load()),
              child: Container(
                height: 28,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: projectsState.loading ? t.emphasisSoft : t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    VerdorIcon(
                      VerdorIconKind.rollback,
                      size: 13,
                      color: projectsState.loading
                          ? t.emphasis
                          : t.mutedForeground,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      projectsState.loading ? '正在刷新' : '刷新列表',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: projectsState.loading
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
        const SizedBox(height: 10),
        if (projectsState.errorMessage != null)
          _buildNoticeCard(
            t,
            icon: VerdorIconKind.laptop,
            title: '暂未获取到项目列表',
            message: projectsState.errorMessage!,
            actionLabel: '重新尝试',
            onAction: () => unawaited(notifier.load()),
          )
        else if (projectsState.loading && projectsState.projects.isEmpty)
          _buildNoticeCard(
            t,
            icon: VerdorIconKind.layers,
            title: '正在读取项目库',
            message: '正在从当前连接的电脑获取已登记项目信息。',
          )
        else if (projectsState.projects.isEmpty)
          _buildNoticeCard(
            t,
            icon: VerdorIconKind.folder,
            title: '暂未登记任何项目',
            message: '在电脑端添加常用项目文件夹后，即可在移动端随时查看分支并一键开启新对话。',
          )
        else
          ...projectsState.projects.map(
            (project) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildProjectCard(
                t,
                project: project,
                expanded: projectsState.expandedRepoId == project.repoId,
                notifier: notifier,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProjectCard(
    PaperInkTokens t, {
    required ProjectDetailModel project,
    required bool expanded,
    required MobileProjectsNotifier notifier,
  }) {
    final isCreating = _creatingRepoId == project.repoId;
    return Container(
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(
          color: expanded ? t.emphasis.withValues(alpha: 0.38) : t.border,
        ),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => unawaited(notifier.toggleExpand(project.repoId)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        project.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: t.foreground,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: t.emphasisSoft,
                              borderRadius: BorderRadius.circular(
                                MobileRadii.pill,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                VerdorIcon(
                                  VerdorIconKind.gitBranch,
                                  size: 12,
                                  color: t.emphasis,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  project.branchName,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: t.emphasis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              VerdorIcon(
                                VerdorIconKind.laptop,
                                size: 12,
                                color: t.mutedForeground,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                project.machineName,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: t.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                          if (project.isGitHub)
                            _buildChip(
                              t,
                              label: 'GitHub',
                              bg: t.emphasisSoft,
                              fg: t.emphasis,
                            ),
                          for (final tag in project.tags)
                            _buildChip(
                              t,
                              label: tag,
                              bg: t.secondary,
                              fg: t.sidebarForeground,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: VerdorIcon(
                    expanded
                        ? VerdorIconKind.chevronUp
                        : VerdorIconKind.chevronDown,
                    size: 16,
                    color: t.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
          if (expanded) ...<Widget>[
            const SizedBox(height: 12),
            Container(height: 1, color: t.borderSubtle),
            const SizedBox(height: 11),
            Text(
              project.originRootPath,
              style: TextStyle(
                fontSize: 11.5,
                fontFamily: 'monospace',
                color: t.mutedForeground,
              ),
            ),
            if (project.remoteSlug.isNotEmpty) ...<Widget>[
              const SizedBox(height: 6),
              Row(
                children: <Widget>[
                  VerdorIcon(VerdorIconKind.globe, size: 13, color: t.emphasis),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      project.remoteSlug,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: t.emphasis,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            if (!project.detailsLoaded) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                '正在读取独立工作目录、规则与技能...',
                style: TextStyle(fontSize: 12, color: t.mutedForeground),
              ),
            ] else ...<Widget>[
              if (project.worktreeCount != null) ...<Widget>[
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    VerdorIcon(
                      VerdorIconKind.layers,
                      size: 13.5,
                      color: t.sidebarForeground,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${project.worktreeCount} 个独立工作目录',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: t.sidebarForeground,
                      ),
                    ),
                  ],
                ),
              ],
              if (project.ruleFiles.isNotEmpty) ...<Widget>[
                const SizedBox(height: 9),
                Text(
                  '项目规则',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: t.mutedForeground,
                  ),
                ),
                const SizedBox(height: 5),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: project.ruleFiles
                      .map(
                        (name) => _buildChip(
                          t,
                          label: name,
                          bg: t.secondary,
                          fg: t.foreground,
                          monospace: true,
                        ),
                      )
                      .toList(growable: false),
                ),
              ],
              if (project.skillNames.isNotEmpty) ...<Widget>[
                const SizedBox(height: 9),
                Text(
                  '项目技能',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: t.mutedForeground,
                  ),
                ),
                const SizedBox(height: 5),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: project.skillNames
                      .map(
                        (skill) => _buildChip(
                          t,
                          label: skill,
                          bg: t.emphasisSoft,
                          fg: t.emphasis,
                        ),
                      )
                      .toList(growable: false),
                ),
              ],
            ],
            const SizedBox(height: 12),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: isCreating
                  ? null
                  : () => unawaited(_startSessionInProject(project)),
              child: Container(
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isCreating ? t.secondary : t.primary,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    VerdorIcon(
                      VerdorIconKind.compose,
                      size: 14.5,
                      color: isCreating
                          ? t.mutedForeground
                          : t.primaryForeground,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isCreating ? '正在开启对话...' : '在此项目新建对话',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isCreating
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
    );
  }

  Widget _buildChip(
    PaperInkTokens t, {
    required String label,
    required Color bg,
    required Color fg,
    bool monospace = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(MobileRadii.micro),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontFamily: monospace ? 'monospace' : null,
          fontWeight: FontWeight.w500,
          color: fg,
        ),
      ),
    );
  }

  Widget _buildNoticeCard(
    PaperInkTokens t, {
    required VerdorIconKind icon,
    required String title,
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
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
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: t.mutedForeground,
            ),
          ),
          if (actionLabel != null && onAction != null) ...<Widget>[
            const SizedBox(height: 14),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onAction,
              child: Container(
                height: 34,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Text(
                  actionLabel,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: t.foreground,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
