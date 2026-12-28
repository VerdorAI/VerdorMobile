/// 移动端业务域聚合模型（纯 Dart，严禁导入 Flutter）。
///
/// 依据 `design/0018`、`design/0056`、`design/0076`、`design/0083` 与 `spec/0020`：
/// 统一定义四态语义书脊、双配色四态与三档明暗/动效偏好、复合已审阅键、用量配额、
/// 项目详情及按 `daemonId` 索引的多机摘要缓存模型。
library;

import 'package:verdor_mobile/domain/approval/approval_models.dart';

/// 会话列表左侧 `2.5px` 语义书脊分类。
enum SessionSpineKind {
  /// 存在待审批或待确认项（待决金徽 / 柿漆色）。
  actionRequired,

  /// 正在后台运行或流式生成（各配色主色）。
  running,

  /// 有尚未阅读的新完成内容（全配色恒定固定完成绿）。
  newlyCompleted,

  /// 常规空闲历史会话（无书脊）。
  idle,
}

/// 幽篁双配色方案偏好（对齐 `design/0083` 与桌面端 `DesktopPreferences.colorPalette`）。
enum ColorPalette {
  /// 琴漆朱批（默认）：素笺浓墨 / 漆夜象牙丝弦 + 黛色选中强调 + 朱批副色。
  qinqi,

  /// 月下竹影：月白黛色 / 夜黛月魄蓝 + 竹黄副色。
  moon,
}

/// 三档明暗外观模式偏好（与 [ColorPalette] 正交组合）。
enum ThemePreference {
  /// 始终使用浅色外观（素笺 / 月白）。
  light,

  /// 始终使用深色外观（漆夜 / 夜黛）。
  dark,

  /// 跟随系统明暗外观自动切换。
  system,
}

/// 界面过渡动效档位（对齐 `spec/0020`）。
enum MotionPreference {
  /// 标准灵动弹簧物理曲线。
  standard,

  /// 精简克制短过渡（无障碍与低功耗友好）。
  reduced,
}

/// 变更文件已审阅状态的复合持久化键。
///
/// 绑定 `(daemonId, workspaceRoot, relativePath, diffContentHash)`，
/// 一旦文件内容产生新 Diff 自动失效恢复为「待审阅」。
class ReviewedFileKey {
  /// 构造复合审阅键。
  const ReviewedFileKey({
    required this.daemonId,
    required this.workspaceRoot,
    required this.relativePath,
    required this.diffContentHash,
  });

  /// 远端电脑标识。
  final String daemonId;

  /// 工作区根路径。
  final String workspaceRoot;

  /// 文件相对路径。
  final String relativePath;

  /// 当前 Diff 文本的内容指纹哈希。
  final String diffContentHash;

  /// 返回稳定可序列化的键值字符串。
  String toStorageKey() =>
      '$daemonId|$workspaceRoot|$relativePath|$diffContentHash';

  /// 为 Diff 文本计算轻量稳定指纹（FNV-1a 32-bit 十六进制，零外部依赖）。
  static String hashDiffContent(String content) {
    var hash = 0x811c9dc5;
    for (final unit in content.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }
}

/// 单个订阅配额滑动窗口摘要。
class UsageQuotaWindowModel {
  /// 构造配额窗口模型。
  const UsageQuotaWindowModel({
    required this.label,
    required this.remainingPercent,
    required this.resetLabel,
  });

  /// 窗口标签（如「5 小时窗口」「本周窗口」）。
  final String label;

  /// 剩余额度百分比（`0`–`100`）。
  final int remainingPercent;

  /// 面向用户的中文重置时间说明。
  final String resetLabel;
}

/// 单个已登录智能体引擎的配额与用量快照。
class ProviderQuotaModel {
  /// 构造引擎配额快照。
  const ProviderQuotaModel({
    required this.providerId,
    required this.displayName,
    required this.agentKind,
    required this.remainingPercent,
    required this.resetSummary,
    required this.subtitle,
    this.windows = const <UsageQuotaWindowModel>[],
  });

  /// 引擎唯一标识。
  final String providerId;

  /// 面向用户的引擎展示名。
  final String displayName;

  /// 图标徽标类型（`claude` / `codex` / `bamboo` / `pi` / `verdor`）。
  final String agentKind;

  /// 主窗口剩余百分比（`0`–`100`；`-1` 表示仅本地统计无实时订阅百分比）。
  final int remainingPercent;

  /// 主窗口重置时间或说明。
  final String resetSummary;

  /// 次级辅助说明文案。
  final String subtitle;

  /// 详细配额窗口列表。
  final List<UsageQuotaWindowModel> windows;
}

/// 近 7 日每日消耗柱状图数据点。
class DailyUsagePoint {
  /// 构造单日用量点。
  const DailyUsagePoint({
    required this.dayLabel,
    required this.sessionsCount,
    required this.totalTokens,
    required this.heightRatio,
  });

  /// 日期标签（如「周一」「今日」）。
  final String dayLabel;

  /// 当日会话次数。
  final int sessionsCount;

  /// 当日总 Token 消耗。
  final int totalTokens;

  /// 归一化柱高比例（`0.08`–`1.0`）。
  final double heightRatio;
}

/// 移动端「用量」二级页完整视图模型。
class UsageOverviewModel {
  /// 构造用量总览模型。
  const UsageOverviewModel({
    this.providers = const <ProviderQuotaModel>[],
    this.dailyTrend = const <DailyUsagePoint>[],
    this.unsupportedByDaemon = false,
    this.errorMessage,
  });

  /// 各已登录引擎配额卡片列表。
  final List<ProviderQuotaModel> providers;

  /// 近 7 日活跃消耗趋势。
  final List<DailyUsagePoint> dailyTrend;

  /// 当远端 Daemon 返回 `StatusCode.unimplemented` 时为 `true`，渲染温和升级引导。
  final bool unsupportedByDaemon;

  /// 可选错误提示文案。
  final String? errorMessage;
}

/// 移动端「项目」二级页中单条已登记项目详情模型。
class ProjectDetailModel {
  /// 构造项目详情模型。
  const ProjectDetailModel({
    required this.repoId,
    required this.displayName,
    required this.originRootPath,
    required this.machineName,
    required this.branchName,
    this.tags = const <String>[],
    this.isGitRepo = false,
    this.isGitHub = false,
    this.remoteSlug = '',
    this.worktreeCount,
    this.ruleFiles = const <String>[],
    this.skillNames = const <String>[],
    this.detailsLoaded = false,
  });

  /// 仓库唯一 ID。
  final String repoId;

  /// 项目展示名。
  final String displayName;

  /// 宿主机项目根目录绝对路径。
  final String originRootPath;

  /// 所属电脑名称。
  final String machineName;

  /// 当前 Git 分支名。
  final String branchName;

  /// 自定义项目标签列表。
  final List<String> tags;

  /// 是否已识别为 Git 仓库。
  final bool isGitRepo;

  /// 远端是否为 GitHub 托管。
  final bool isGitHub;

  /// 脱敏后的 `owner/repo` 标识。
  final String remoteSlug;

  /// 活跃 Worktree 数量（展开卡片懒加载后填充）。
  final int? worktreeCount;

  /// 识别到的规则文件名列表（如 `AGENTS.md`）。
  final List<String> ruleFiles;

  /// 项目关联技能名列表。
  final List<String> skillNames;

  /// 是否已执行过按需详情懒加载。
  final bool detailsLoaded;

  /// 返回填充懒加载详情后的新实例。
  ProjectDetailModel copyWith({
    int? worktreeCount,
    List<String>? ruleFiles,
    List<String>? skillNames,
    bool? detailsLoaded,
  }) {
    return ProjectDetailModel(
      repoId: repoId,
      displayName: displayName,
      originRootPath: originRootPath,
      machineName: machineName,
      branchName: branchName,
      tags: tags,
      isGitRepo: isGitRepo,
      isGitHub: isGitHub,
      remoteSlug: remoteSlug,
      worktreeCount: worktreeCount ?? this.worktreeCount,
      ruleFiles: ruleFiles ?? this.ruleFiles,
      skillNames: skillNames ?? this.skillNames,
      detailsLoaded: detailsLoaded ?? this.detailsLoaded,
    );
  }
}

/// 可选引擎与模型配置项摘要（来自 `ListHarnesses` + `WarmupHarness`）。
class HarnessModelOption {
  /// 构造模型选项。
  const HarnessModelOption({
    required this.harnessId,
    required this.harnessName,
    required this.agentKind,
    required this.modelId,
    required this.modelLabel,
    this.modes = const <String>[],
  });

  /// Harness 标识（如 `claude`、`codex`、`bamboo`、`pi`）。
  final String harnessId;

  /// 引擎名称。
  final String harnessName;

  /// 徽标图标类型。
  final String agentKind;

  /// 模型 ID。
  final String modelId;

  /// 模型可读展示名。
  final String modelLabel;

  /// 支持的权限/运行模式选项列表。
  final List<String> modes;
}

/// 按 `daemonId` 索引的多机轻量摘要缓存条目（供落地页离线与跨机展示）。
class DeviceSummaryCacheEntry {
  /// 构造多机摘要缓存条目。
  const DeviceSummaryCacheEntry({
    required this.daemonId,
    this.latencyMs,
    this.projectCount = 0,
    this.runningSessionCount = 0,
    this.pendingApprovals = const <PendingApproval>[],
    this.recentSessionTitles = const <CachedSessionDigest>[],
    this.updatedAtMs = 0,
  });

  /// 远端设备 ID。
  final String daemonId;

  /// 最近一次实测真实往返延迟（毫秒，仅内存实时态，不落盘永久冻结）。
  final int? latencyMs;

  /// 该电脑已登记项目总数。
  final int projectCount;

  /// 正在运行中的会话数。
  final int runningSessionCount;

  /// 该电脑上的待决审批列表（均绑定 [daemonId]）。
  final List<PendingApproval> pendingApprovals;

  /// 该电脑最近会话轻量摘要列表。
  final List<CachedSessionDigest> recentSessionTitles;

  /// 最近一次刷新时间戳（毫秒）。
  final int updatedAtMs;

  /// 生成局部更新后的新缓存条目。
  DeviceSummaryCacheEntry copyWith({
    int? latencyMs,
    bool clearLatencyMs = false,
    int? projectCount,
    int? runningSessionCount,
    List<PendingApproval>? pendingApprovals,
    List<CachedSessionDigest>? recentSessionTitles,
    int? updatedAtMs,
  }) {
    return DeviceSummaryCacheEntry(
      daemonId: daemonId,
      latencyMs: clearLatencyMs ? null : (latencyMs ?? this.latencyMs),
      projectCount: projectCount ?? this.projectCount,
      runningSessionCount: runningSessionCount ?? this.runningSessionCount,
      pendingApprovals: pendingApprovals ?? this.pendingApprovals,
      recentSessionTitles: recentSessionTitles ?? this.recentSessionTitles,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
    );
  }

  /// 序列化为 JSON 以便落入加密安全存储（不持久化瞬时 [latencyMs]，避免跨会话残留过期延迟）。
  Map<String, dynamic> toJson() => <String, dynamic>{
    'daemonId': daemonId,
    'projectCount': projectCount,
    'runningSessionCount': runningSessionCount,
    'updatedAtMs': updatedAtMs,
    'recentSessionTitles': recentSessionTitles.map((e) => e.toJson()).toList(),
  };

  /// 从 JSON 还原缓存条目（始终忽略旧版可能残留的静态延迟字段）。
  factory DeviceSummaryCacheEntry.fromJson(Map<String, dynamic> json) {
    final rawList = (json['recentSessionTitles'] as List<dynamic>?) ?? const [];
    return DeviceSummaryCacheEntry(
      daemonId: (json['daemonId'] as String? ?? '').trim(),
      projectCount: (json['projectCount'] as num?)?.toInt() ?? 0,
      runningSessionCount: (json['runningSessionCount'] as num?)?.toInt() ?? 0,
      updatedAtMs: (json['updatedAtMs'] as num?)?.toInt() ?? 0,
      recentSessionTitles: rawList
          .whereType<Map<String, dynamic>>()
          .map(CachedSessionDigest.fromJson)
          .where((e) => e.sessionId.isNotEmpty)
          .toList(growable: false),
    );
  }
}

/// 供落地页跨机展示的轻量会话摘要。
class CachedSessionDigest {
  /// 构造轻量会话摘要。
  const CachedSessionDigest({
    required this.sessionId,
    required this.daemonId,
    required this.deviceName,
    required this.projectName,
    required this.title,
    required this.timeLabel,
    required this.agentKind,
    required this.spineKind,
    this.pinned = false,
  });

  /// 会话唯一标识。
  final String sessionId;

  /// 所属远端设备标识。
  final String daemonId;

  /// 所属设备名称。
  final String deviceName;

  /// 所属项目名称。
  final String projectName;

  /// 会话标题。
  final String title;

  /// 时间或状态短标签。
  final String timeLabel;

  /// 智能体图标类型（`claude` / `codex` / `bamboo` / `pi`）。
  final String agentKind;

  /// 四态语义书脊分类。
  final SessionSpineKind spineKind;

  /// 是否已置顶。
  final bool pinned;

  /// 序列化为 JSON。
  Map<String, dynamic> toJson() => <String, dynamic>{
    'sessionId': sessionId,
    'daemonId': daemonId,
    'deviceName': deviceName,
    'projectName': projectName,
    'title': title,
    'timeLabel': timeLabel,
    'agentKind': agentKind,
    'spineKind': spineKind.name,
    'pinned': pinned,
  };

  /// 从 JSON 还原摘要。
  factory CachedSessionDigest.fromJson(Map<String, dynamic> json) {
    final spineName = json['spineKind'] as String? ?? '';
    final spine = SessionSpineKind.values.firstWhere(
      (v) => v.name == spineName,
      orElse: () => SessionSpineKind.idle,
    );
    return CachedSessionDigest(
      sessionId: (json['sessionId'] as String? ?? '').trim(),
      daemonId: (json['daemonId'] as String? ?? '').trim(),
      deviceName: (json['deviceName'] as String? ?? '我的电脑').trim(),
      projectName: (json['projectName'] as String? ?? '自由对话').trim(),
      title: (json['title'] as String? ?? '新对话').trim(),
      timeLabel: (json['timeLabel'] as String? ?? '最近').trim(),
      agentKind: (json['agentKind'] as String? ?? 'bamboo').trim(),
      spineKind: spine,
      pinned: json['pinned'] as bool? ?? false,
    );
  }
}
