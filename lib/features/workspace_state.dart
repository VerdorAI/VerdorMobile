/// 移动端真实工作区 Riverpod v3 状态机（零模拟数据）。
///
/// 依据 `design/0018`、`design/0033`、`design/0047`、`design/0075`、`design/0091`、
/// `design/0093`、`design/0094`、`design/0096`、`design/0098`、`spec/0007`、`spec/0013` 与 `BUG 0195`：
/// - 启动阶段强制核查安全存储中是否存在有效 `VerdorHub` OAuth2 会话或已配对直连主机；
/// - 未登录时显式引导进入 `VerdorHub` OAuth2（PKCE S256）或直连配对，绝不填充虚假演示数据；
/// - 连接成功后全量驱动 `verdor.core.v1` 节点握手、项目列举、会话快照、流式增量订阅、
///   双轨交互式提问与插件宿主审批、向上零跳动历史分页、两阶段检查点单文件 Diff 回退与 `/redo`、
///   服务端一等执行计划、主线原生内置工具微卡、前景异步等待态静默收束、节点级通知保活看门狗
///   与 60 秒有界自动重连、插件窗口指令转发、跨端互斥审批、Git Diff / 目录浏览与后台 PTY 终端。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/background.pb.dart'
    as bgv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pb.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pb.dart'
    as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pb.dart'
    as wsv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/data/grpc_plugin_repository.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/data/native_tool_mapper.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/approval/plugin_approval_models.dart';
import 'package:verdor_mobile/domain/recovery/magic_link_parser.dart';
import 'package:verdor_mobile/domain/recovery/notice_liveness_policy.dart';
import 'package:verdor_mobile/domain/recovery/session_recovery.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/session/checkpoint_diff_models.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/platform/method_channel_ports.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/hub_relay_client.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

/// 远端设备连接阶段枚举。
enum DeviceConnectionStatus {
  /// 尚未连接任何电脑。
  disconnected,

  /// 正在拨通 TLS 钉扎或 Hub E2EE 加密隧道。
  connecting,

  /// 已完成 `NodeService.Handshake` 校验并实时在线。
  connected,

  /// 底层隧道意外中断，正在自动换票重连恢复中。
  reconnecting,

  /// 连接失败或凭据失效。
  error,
}

/// TOFU 公钥或证书指纹变更待人工裁决载荷。
class TofuChallenge {
  /// 构造指纹变更待裁决模型。
  const TofuChallenge({
    required this.daemonId,
    required this.deviceName,
    required this.expectedFingerprint,
    required this.observedFingerprint,
  });

  /// 目标远端设备唯一 ID。
  final String daemonId;

  /// 目标设备展示名称。
  final String deviceName;

  /// 本地之前记录的指纹。
  final String expectedFingerprint;

  /// 本次握手收到的新指纹。
  final String observedFingerprint;
}

/// 移动端全局真实交互状态快照。
class MobileWorkspaceState {
  /// 构造真实工作区状态快照（初始全为空态，由安全存储与真实 RPC 水合）。
  const MobileWorkspaceState({
    this.isBootstrapping = true,
    this.hubSession,
    this.lastHubUrl = 'https://hub.verdor.dev',
    this.pendingOAuth,
    this.mfaChallengeToken,
    this.mfaPendingUsername,
    this.mfaPendingHubUrl,
    this.authBusy = false,
    this.authError,
    this.devices = const <EndpointProfile>[],
    this.activeDeviceId = '',
    this.connectionStatus = DeviceConnectionStatus.disconnected,
    this.reconnectAttempt = 0,
    this.connectionError,
    this.pendingTofuChallenge,
    this.projects = const <projv1.ProjectSummary>[],
    this.sessions = const <SessionSummary>[],
    this.activeSessionId = '',
    this.activeWorkspaceRoot = '',
    this.timeline = const <TimelineItem>[],
    this.approvals = const <PendingApproval>[],
    this.changedFiles = const <DiffFileModel>[],
    this.directoryEntries = const <wsv1.DirectoryEntry>[],
    this.currentRelativeDir = '',
    this.previewFilePath,
    this.previewFileContent,
    this.liveCards = const <SduiCardModel>[],
    this.terminalLines = const <String>[],
    this.terminalChunks = const <String>[],
    this.activeTerminalTaskId,
    this.activeTerminalIsQuickShell = false,
    this.terminalTabFocusRevision = 0,
    this.inspectorLoading = false,
    this.isSendingPrompt = false,
    this.biometricRequiredForHighRisk = true,
    this.followSystemTheme = true,
    this.lastRecoveryBanner,
    this.activeTurnRunning = false,
    this.daemonCapabilities = const <String>[],
    this.serverPlans = const <SessionPlanModel>[],
    this.hasServerPlans = false,
    this.activePlan,
    this.planSteps = const <PlanStepModel>[],
    this.contextWindow,
    this.configOptions = const <commonpb.SessionConfigOption>[],
    this.availableHarnesses = const <commonpb.HarnessInfo>[],
    this.availableSkills = const <wsv1.SkillInfo>[],
    this.deviceSummaries = const <String, DeviceSummaryCacheEntry>{},
    this.focusedDiffPath,
    this.nativeLiveActivityActive = false,
    this.activeProjectId = '',
    this.activeSegmentId = 0,
    this.olderTimeline = const <TimelineItem>[],
    this.hasMoreHistory = false,
    this.oldestMessageSeq = 0,
    this.isLoadingOlderMessages = false,
    this.undoCount = 0,
    this.redoCount = 0,
    this.pendingTurnQuestion,
    this.pluginApprovals = const <PendingPluginApproval>[],
    this.checkpointsSnapshot,
    this.checkpointDiffPreviews = const <String, CheckpointFileDiffPreview>{},
    this.isLoadingCheckpoints = false,
    this.restoredComposerPrompt,
    this.restoredComposerAttachments = const <ComposerAttachmentDraft>[],
    this.restoredDraftRevision = 0,
  });

  /// 是否正在读取本地安全存储并还原启动态。
  final bool isBootstrapping;

  /// 当前已登录的 `VerdorHub` 会话凭证（为空代表未登录中继账号）。
  final HubSessionRecord? hubSession;

  /// 最近填写过的 Hub 服务器地址。
  final String lastHubUrl;

  /// 正在等待浏览器回调兑换的 OAuth2 PKCE 授权上下文。
  final PendingOAuthRequest? pendingOAuth;

  /// 账密备选登录触发 MFA 二步验证时的受限临时票据。
  final String? mfaChallengeToken;

  /// 等待 MFA 验证的用户名。
  final String? mfaPendingUsername;

  /// 等待 MFA 验证的目标 Hub 地址。
  final String? mfaPendingHubUrl;

  /// Hub 登录/节点刷新请求是否正在进行中。
  final bool authBusy;

  /// 最近一次认证或节点同步可读中文错误提示。
  final String? authError;

  /// 已汇总的远端设备列表（来自 Hub 节点目录 + 本地手动直连主机）。
  final List<EndpointProfile> devices;

  /// 当前选中的远端设备 ID。
  final String activeDeviceId;

  /// 当前选中设备的链路状态。
  final DeviceConnectionStatus connectionStatus;

  /// 当前自动重连尝试轮次（非重连状态为 `0`）。
  final int reconnectAttempt;

  /// 当前连接或指令执行的可读中文错误提示。
  final String? connectionError;

  /// 检测到设备公钥/证书指纹变化时阻塞弹窗所需的真实比对数据。
  final TofuChallenge? pendingTofuChallenge;

  /// 当前已连电脑上的已登记项目列表。
  final List<projv1.ProjectSummary> projects;

  /// 当前设备下真实拉取的会话摘要列表。
  final List<SessionSummary> sessions;

  /// 当前选中的会话 ID。
  final String activeSessionId;

  /// 当前会话或选中工作区的宿主机根路径。
  final String activeWorkspaceRoot;

  /// 当前会话的真实时间线节点。
  final List<TimelineItem> timeline;

  /// 跨会话待决与已决审批队列。
  final List<PendingApproval> approvals;

  /// 工作区 Git 真实变更 Diff 列表。
  final List<DiffFileModel> changedFiles;

  /// 工作区目录浏览条目列表。
  final List<wsv1.DirectoryEntry> directoryEntries;

  /// 工作区文件浏览器当前相对目录。
  final String currentRelativeDir;

  /// 正在预览的工作区文件相对路径。
  final String? previewFilePath;

  /// 正在预览的文件文本内容。
  final String? previewFileContent;

  /// 后台实况任务卡片列表。
  final List<SduiCardModel> liveCards;

  /// 真实远端终端 / 后台任务输出缓冲行（兼容旧测试）。
  final List<String> terminalLines;

  /// 原始 UTF-8 终端流分块（供持久 `xterm` 实例直接消费，保护 ANSI 转义序列）。
  final List<String> terminalChunks;

  /// 当前挂载输出流的后台任务或交互 PTY ID。
  final String? activeTerminalTaskId;

  /// 当前挂载终端是否为快捷终端单命令交互模式（隐藏预设芯片并允许空回车应答）。
  final bool activeTerminalIsQuickShell;

  /// 单调递增的「切至右翼终端分栏」请求修订号。
  final int terminalTabFocusRevision;

  /// 工作区抽屉是否正在刷新远端数据。
  final bool inspectorLoading;

  /// 是否正在发送用户消息或回退操作。
  final bool isSendingPrompt;

  /// 高危审批是否启用系统生物识别确认。
  final bool biometricRequiredForHighRisk;

  /// 外观是否跟随系统深浅色。
  final bool followSystemTheme;

  /// 切回前台触发自动续传后的轻提示文案。
  final String? lastRecoveryBanner;

  /// 当前会话是否正在执行推理回合。
  final bool activeTurnRunning;

  /// 当前已连接 Daemon 在 `NodeService.Handshake` 中声明的能力列表（如 `session_plans.v1`）。
  final List<String> daemonCapabilities;

  /// 当前会话来自服务端的一等权威执行计划槽位列表（含主会话清单、子代理与 `markdown` 槽位，`design/0075`）。
  final List<SessionPlanModel> serverPlans;

  /// 当前会话是否已接收到服务端下发的结构化执行计划（快照非空或收到过 `planUpdated` 帧）。
  final bool hasServerPlans;

  /// 当前生效的主会话执行计划快照（优先取服务端主会话 `checklist`，旧版 Daemon 降级至本地提取）。
  final SessionPlanModel? activePlan;

  /// 当前会话实时归约出的计划步骤清单（供 `DockedRim` 托盘展示，与 [activePlan] 同步）。
  final List<PlanStepModel> planSteps;

  /// 远端 Daemon 是否通过握手声明支持服务端权威执行计划（`session_plans.v1`）。
  bool get daemonSupportsServerPlans =>
      daemonCapabilities.contains(kCapabilitySessionPlansV1);

  /// 当前会话是否启用服务端权威执行计划（开启后即使清空为空态也不回退扫描旧工具消息）。
  bool get supportsServerPlans => daemonSupportsServerPlans || hasServerPlans;

  /// 远端 Daemon 是否通过握手声明支持快捷终端执行（`quick_shell.v1`，`design/0104`）。
  bool get supportsQuickShell =>
      supportsQuickShellCapability(daemonCapabilities);

  /// 当前会话最新上下文窗口占用快照（无真实分母时为 `null`）。
  final ContextWindowSnapshot? contextWindow;

  /// 当前会话动态可调配置项（模型、权限模式、思考强度等）。
  final List<commonpb.SessionConfigOption> configOptions;

  /// 当前已连接电脑上发现的智能体引擎列表。
  final List<commonpb.HarnessInfo> availableHarnesses;

  /// 当前工作区或会话可见的动态技能列表。
  final List<wsv1.SkillInfo> availableSkills;

  /// 按 `daemonId` 缓存的多机轻量摘要（供落地页展示跨机项目数、延迟与近期会话）。
  final Map<String, DeviceSummaryCacheEntry> deviceSummaries;

  /// 从对话行内副色文件芯片跳转定位的目标 Diff 相对路径。
  final String? focusedDiffPath;

  /// 系统级实况窗/灵动岛是否已成功接管（为 `false` 时自动激活应用内顶部胶囊）。
  final bool nativeLiveActivityActive;

  /// 当前会话关联的虚拟项目 ID（供插件写操作审批过滤归属）。
  final String activeProjectId;

  /// 当前会话活跃跨渠道运行段序号（随 `SendSessionCommandRequest.expected_segment_id` 提交）。
  final int activeSegmentId;

  /// 通过 `ListSessionMessages` 向上分页拉取的更早历史节点（升序排列，供 `CustomScrollView(center:)` 顶侧反向 Sliver 渲染以保持零像素跳动）。
  final List<TimelineItem> olderTimeline;

  /// 当前会话是否仍有更早历史记录可供向上续页。
  final bool hasMoreHistory;

  /// 当前已加载最早一条消息的事件序号（作为下一次 `ListSessionMessages.before_seq` 游标）。
  final int oldestMessageSeq;

  /// 是否正在请求更早一页历史消息。
  final bool isLoadingOlderMessages;

  /// 当前会话可执行的回退步数。
  final int undoCount;

  /// 当前会话可恢复回退（`/redo`）的步数。
  final int redoCount;

  /// 尾轮未作答的非阻塞回合结束型 `ask_question` 提问（轨道 B）。
  final PendingTurnAskQuestion? pendingTurnQuestion;

  /// 远端节点上待决或近期已决的插件宿主写操作审批列表。
  final List<PendingPluginApproval> pluginApprovals;

  /// 当前会话最近一次拉取的回合检查点与外部手改漂移快照。
  final SessionCheckpointsSnapshot? checkpointsSnapshot;

  /// 按 `'$turnId|$mountKey|$relativePath'` 缓存的检查点单文件 Unified Diff 预览。
  final Map<String, CheckpointFileDiffPreview> checkpointDiffPreviews;

  /// 是否正在加载检查点摘要或单文件 Diff。
  final bool isLoadingCheckpoints;

  /// 由撤回排队消息、回退会话或重连失败对账回填至输入框的草稿正文。
  final String? restoredComposerPrompt;

  /// 由撤回排队消息或对账回填的附件草稿列表。
  final List<ComposerAttachmentDraft> restoredComposerAttachments;

  /// 单调递增的草稿回填版本号（便于输入舱监听单次触发回填）。
  final int restoredDraftRevision;

  /// 合并早先分页历史与当前主时间线后的完整升序时间线视图。
  List<TimelineItem> get fullTimeline => olderTimeline.isEmpty
      ? timeline
      : List<TimelineItem>.unmodifiable(<TimelineItem>[
          ...olderTimeline,
          ...timeline,
        ]);

  /// 归属当前活跃会话（或同项目全局）的可拍板插件写操作审批清单。
  List<PendingPluginApproval> get activeSessionPluginApprovals =>
      PluginApprovalCoordinator.pendingForSession(
        pluginApprovals,
        sessionId: activeSessionId,
        projectId: activeProjectId,
      );

  /// 节点级全部待拍板插件写操作审批数量。
  int get pendingPluginApprovalCount =>
      pluginApprovals.where((a) => a.isActionableAt()).length;

  /// 当前会话需要用户立即拍板的总待决数（阻塞审批 + 非阻塞问答 + 插件写操作审批）。
  int get totalPendingDecisionCount =>
      pendingApprovalCount +
      activeSessionPluginApprovals.length +
      (pendingTurnQuestion != null ? 1 : 0);

  /// 跨机聚合的近期会话摘要（优先汇总活跃连接与多机缓存）。
  List<CachedSessionDigest> get crossDeviceRecentSessions {
    final byKey = <String, CachedSessionDigest>{};
    final activeDevName = activeDevice?.displayName ?? '当前电脑';
    for (final s in sessions.where((s) => !s.isArchived)) {
      byKey['${s.deviceId}:${s.sessionId}'] = CachedSessionDigest(
        sessionId: s.sessionId,
        daemonId: s.deviceId,
        deviceName: activeDevName,
        projectName: s.projectName,
        title: s.title,
        timeLabel: s.timeLabel,
        agentKind: s.agentKind,
        spineKind: s.spineKind,
        pinned: s.pinned,
      );
    }
    for (final entry in deviceSummaries.values) {
      for (final digest in entry.recentSessionTitles) {
        byKey.putIfAbsent(
          '${digest.daemonId}:${digest.sessionId}',
          () => digest,
        );
      }
    }
    return byKey.values.toList(growable: false);
  }

  /// 当前是否尚未登录 Hub 且无任何本地直连设备（用于首屏展示 OAuth2 登录门户）。
  bool get needsHubLogin =>
      !isBootstrapping && hubSession == null && devices.isEmpty;

  /// 当前活跃设备档案（无设备时返回 `null`）。
  EndpointProfile? get activeDevice {
    if (devices.isEmpty) {
      return null;
    }
    for (final d in devices) {
      if (d.daemonId == activeDeviceId) {
        return d;
      }
    }
    return devices.first;
  }

  /// 当前活跃会话摘要（无会话时返回 `null`）。
  SessionSummary? get activeSession {
    if (sessions.isEmpty || activeSessionId.isEmpty) {
      return null;
    }
    for (final s in sessions) {
      if (s.sessionId == activeSessionId) {
        return s;
      }
    }
    return null;
  }

  /// 待用户拍板的审批数量。
  int get pendingApprovalCount => ApprovalCoordinator.countPending(approvals);

  /// 归约面向 SDUI `$host` 只读命名空间的脱敏工作台活动态快照（`design/0091`）。
  HostActivitySnapshot deriveHostActivity({required bool reducedMotion}) {
    final runningCount =
        sessions.where((s) => s.isRunning).length +
        (activeTurnRunning && !sessions.any((s) => s.isRunning) ? 1 : 0);
    final hasUnreadCompletion = sessions.any((s) => s.hasUnreadCompletion);
    return HostActivitySnapshot.derive(
      pendingApprovalCount: pendingApprovalCount,
      runningSessionCount: runningCount,
      hasUnreadCompletion: hasUnreadCompletion,
      reducedMotion: reducedMotion,
    );
  }

  /// 生成局部更新后的新快照。
  MobileWorkspaceState copyWith({
    bool? isBootstrapping,
    HubSessionRecord? hubSession,
    bool clearHubSession = false,
    String? lastHubUrl,
    PendingOAuthRequest? pendingOAuth,
    bool clearPendingOAuth = false,
    String? mfaChallengeToken,
    String? mfaPendingUsername,
    String? mfaPendingHubUrl,
    bool clearMfa = false,
    bool? authBusy,
    String? authError,
    bool clearAuthError = false,
    List<EndpointProfile>? devices,
    String? activeDeviceId,
    DeviceConnectionStatus? connectionStatus,
    int? reconnectAttempt,
    String? connectionError,
    bool clearConnectionError = false,
    TofuChallenge? pendingTofuChallenge,
    bool clearTofuChallenge = false,
    List<projv1.ProjectSummary>? projects,
    List<SessionSummary>? sessions,
    String? activeSessionId,
    String? activeWorkspaceRoot,
    List<TimelineItem>? timeline,
    List<PendingApproval>? approvals,
    List<DiffFileModel>? changedFiles,
    List<wsv1.DirectoryEntry>? directoryEntries,
    String? currentRelativeDir,
    String? previewFilePath,
    String? previewFileContent,
    bool clearPreviewFile = false,
    List<SduiCardModel>? liveCards,
    List<String>? terminalLines,
    List<String>? terminalChunks,
    String? activeTerminalTaskId,
    bool clearTerminalTaskId = false,
    bool? activeTerminalIsQuickShell,
    int? terminalTabFocusRevision,
    bool? inspectorLoading,
    bool? isSendingPrompt,
    bool? biometricRequiredForHighRisk,
    bool? followSystemTheme,
    String? lastRecoveryBanner,
    bool clearRecoveryBanner = false,
    bool? activeTurnRunning,
    List<String>? daemonCapabilities,
    List<SessionPlanModel>? serverPlans,
    bool? hasServerPlans,
    SessionPlanModel? activePlan,
    bool clearActivePlan = false,
    List<PlanStepModel>? planSteps,
    ContextWindowSnapshot? contextWindow,
    bool clearContextWindow = false,
    List<commonpb.SessionConfigOption>? configOptions,
    List<commonpb.HarnessInfo>? availableHarnesses,
    List<wsv1.SkillInfo>? availableSkills,
    Map<String, DeviceSummaryCacheEntry>? deviceSummaries,
    String? focusedDiffPath,
    bool clearFocusedDiffPath = false,
    bool? nativeLiveActivityActive,
    String? activeProjectId,
    int? activeSegmentId,
    List<TimelineItem>? olderTimeline,
    bool? hasMoreHistory,
    int? oldestMessageSeq,
    bool? isLoadingOlderMessages,
    int? undoCount,
    int? redoCount,
    PendingTurnAskQuestion? pendingTurnQuestion,
    bool clearPendingTurnQuestion = false,
    List<PendingPluginApproval>? pluginApprovals,
    SessionCheckpointsSnapshot? checkpointsSnapshot,
    bool clearCheckpointsSnapshot = false,
    Map<String, CheckpointFileDiffPreview>? checkpointDiffPreviews,
    bool? isLoadingCheckpoints,
    String? restoredComposerPrompt,
    bool clearRestoredComposerPrompt = false,
    List<ComposerAttachmentDraft>? restoredComposerAttachments,
    int? restoredDraftRevision,
  }) {
    return MobileWorkspaceState(
      isBootstrapping: isBootstrapping ?? this.isBootstrapping,
      hubSession: clearHubSession ? null : (hubSession ?? this.hubSession),
      lastHubUrl: lastHubUrl ?? this.lastHubUrl,
      pendingOAuth: clearPendingOAuth
          ? null
          : (pendingOAuth ?? this.pendingOAuth),
      mfaChallengeToken: clearMfa
          ? null
          : (mfaChallengeToken ?? this.mfaChallengeToken),
      mfaPendingUsername: clearMfa
          ? null
          : (mfaPendingUsername ?? this.mfaPendingUsername),
      mfaPendingHubUrl: clearMfa
          ? null
          : (mfaPendingHubUrl ?? this.mfaPendingHubUrl),
      authBusy: authBusy ?? this.authBusy,
      authError: clearAuthError ? null : (authError ?? this.authError),
      devices: devices ?? this.devices,
      activeDeviceId: activeDeviceId ?? this.activeDeviceId,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      reconnectAttempt: reconnectAttempt ?? this.reconnectAttempt,
      connectionError: clearConnectionError
          ? null
          : (connectionError ?? this.connectionError),
      pendingTofuChallenge: clearTofuChallenge
          ? null
          : (pendingTofuChallenge ?? this.pendingTofuChallenge),
      projects: projects ?? this.projects,
      sessions: sessions ?? this.sessions,
      activeSessionId: activeSessionId ?? this.activeSessionId,
      activeWorkspaceRoot: activeWorkspaceRoot ?? this.activeWorkspaceRoot,
      timeline: timeline ?? this.timeline,
      approvals: approvals ?? this.approvals,
      changedFiles: changedFiles ?? this.changedFiles,
      directoryEntries: directoryEntries ?? this.directoryEntries,
      currentRelativeDir: currentRelativeDir ?? this.currentRelativeDir,
      previewFilePath: clearPreviewFile
          ? null
          : (previewFilePath ?? this.previewFilePath),
      previewFileContent: clearPreviewFile
          ? null
          : (previewFileContent ?? this.previewFileContent),
      liveCards: liveCards ?? this.liveCards,
      terminalLines: terminalLines ?? this.terminalLines,
      terminalChunks: terminalChunks ?? this.terminalChunks,
      activeTerminalTaskId: clearTerminalTaskId
          ? null
          : (activeTerminalTaskId ?? this.activeTerminalTaskId),
      activeTerminalIsQuickShell: clearTerminalTaskId
          ? false
          : (activeTerminalIsQuickShell ?? this.activeTerminalIsQuickShell),
      terminalTabFocusRevision:
          terminalTabFocusRevision ?? this.terminalTabFocusRevision,
      inspectorLoading: inspectorLoading ?? this.inspectorLoading,
      isSendingPrompt: isSendingPrompt ?? this.isSendingPrompt,
      biometricRequiredForHighRisk:
          biometricRequiredForHighRisk ?? this.biometricRequiredForHighRisk,
      followSystemTheme: followSystemTheme ?? this.followSystemTheme,
      lastRecoveryBanner: clearRecoveryBanner
          ? null
          : (lastRecoveryBanner ?? this.lastRecoveryBanner),
      activeTurnRunning: activeTurnRunning ?? this.activeTurnRunning,
      daemonCapabilities: daemonCapabilities ?? this.daemonCapabilities,
      serverPlans: serverPlans ?? this.serverPlans,
      hasServerPlans: hasServerPlans ?? this.hasServerPlans,
      activePlan: clearActivePlan ? null : (activePlan ?? this.activePlan),
      planSteps: planSteps ?? this.planSteps,
      contextWindow: clearContextWindow
          ? null
          : (contextWindow ?? this.contextWindow),
      configOptions: configOptions ?? this.configOptions,
      availableHarnesses: availableHarnesses ?? this.availableHarnesses,
      availableSkills: availableSkills ?? this.availableSkills,
      deviceSummaries: deviceSummaries ?? this.deviceSummaries,
      focusedDiffPath: clearFocusedDiffPath
          ? null
          : (focusedDiffPath ?? this.focusedDiffPath),
      nativeLiveActivityActive:
          nativeLiveActivityActive ?? this.nativeLiveActivityActive,
      activeProjectId: activeProjectId ?? this.activeProjectId,
      activeSegmentId: activeSegmentId ?? this.activeSegmentId,
      olderTimeline: olderTimeline ?? this.olderTimeline,
      hasMoreHistory: hasMoreHistory ?? this.hasMoreHistory,
      oldestMessageSeq: oldestMessageSeq ?? this.oldestMessageSeq,
      isLoadingOlderMessages:
          isLoadingOlderMessages ?? this.isLoadingOlderMessages,
      undoCount: undoCount ?? this.undoCount,
      redoCount: redoCount ?? this.redoCount,
      pendingTurnQuestion: clearPendingTurnQuestion
          ? null
          : (pendingTurnQuestion ?? this.pendingTurnQuestion),
      pluginApprovals: pluginApprovals ?? this.pluginApprovals,
      checkpointsSnapshot: clearCheckpointsSnapshot
          ? null
          : (checkpointsSnapshot ?? this.checkpointsSnapshot),
      checkpointDiffPreviews:
          checkpointDiffPreviews ?? this.checkpointDiffPreviews,
      isLoadingCheckpoints: isLoadingCheckpoints ?? this.isLoadingCheckpoints,
      restoredComposerPrompt: clearRestoredComposerPrompt
          ? null
          : (restoredComposerPrompt ?? this.restoredComposerPrompt),
      restoredComposerAttachments:
          restoredComposerAttachments ?? this.restoredComposerAttachments,
      restoredDraftRevision:
          restoredDraftRevision ?? this.restoredDraftRevision,
    );
  }
}

/// 移动端环境依赖容器（支持单测/Widget 测试注入自定义存储、端口与连接器）。
class MobileRuntimeServices {
  /// 构造运行时依赖，缺省装配三端原生 `MethodChannel` 与真实网络传输。
  factory MobileRuntimeServices.production() {
    final storage = MethodChannelSecureStorage();
    final oauth = HubOAuthService();
    final trust = TofuTrustStore(storage);
    final directCreds = DirectCredentialStore(storage);
    return MobileRuntimeServices(
      storage: storage,
      biometric: const MethodChannelBiometricPort(),
      systemLink: MethodChannelSystemLinkPort(),
      liveActivity: MethodChannelLiveActivityPort(),
      qrScanner: const MethodChannelQrScannerPort(),
      mediaPicker: const MethodChannelMediaPickerPort(),
      oauthService: oauth,
      trustStore: trust,
      connectionManager: DeviceConnectionManager(
        trustStore: trust,
        credentialStore: directCreds,
        oauthService: oauth,
      ),
    );
  }

  /// 自定义构造运行时依赖（供测试环境复用）。
  const MobileRuntimeServices({
    required this.storage,
    required this.biometric,
    required this.systemLink,
    this.liveActivity = const StubLiveActivityPort(),
    this.qrScanner = const StubQrScannerPort(),
    this.mediaPicker = const StubMediaPickerPort(),
    required this.oauthService,
    required this.trustStore,
    required this.connectionManager,
    this.hubClientFactory,
    this.reconnectDelays,
    this.noticeLivenessConfig = const NoticeLivenessConfig(),
    this.clockMs,
  });

  /// 安全存储端口。
  final SecureStoragePort storage;

  /// 系统生物识别端口。
  final BiometricPort biometric;

  /// 系统浏览器唤起与深度链接端口。
  final SystemLinkPort systemLink;

  /// 系统级实况活动胶囊端口。
  final LiveActivityPort liveActivity;

  /// 原生二维码扫描端口。
  final QrScannerPort qrScanner;

  /// 三端零常驻权限媒体与文档采集端口（`design/0096`）。
  final MediaPickerPort mediaPicker;

  /// Hub OAuth2 服务。
  final HubOAuthService oauthService;

  /// TOFU 公钥信任库。
  final TofuTrustStore trustStore;

  /// 真实设备拨号管理器。
  final DeviceConnectionManager connectionManager;

  /// 可选 `HubRelayClient` 构造覆写（测试用）。
  final HubRelayClient Function(String hubUrl)? hubClientFactory;

  /// 可选固定自动重连退避序列覆写（缺省 `null` 时按 [noticeLivenessConfig] 的 60 秒有界预算窗运行；测试可注入短序列快速收敛）。
  final List<Duration>? reconnectDelays;

  /// 节点级通知保活看门狗与 60 秒有界重连预算窗阈值配置（对齐 `design/0094`）。
  final NoticeLivenessConfig noticeLivenessConfig;

  /// 可选时钟注入（返回当前 Unix 毫秒，供测试确定性推进静默与重连预算窗）。
  final int Function()? clockMs;
}

/// 移动端真实工作区主控制器（Riverpod `Notifier` 状态机）。
///
/// 托管多设备连接代次防串台（单调连接代次与会话切换代次）、前台唤醒单飞探活与
/// 60 秒有界自动重连退避（遇 TOFU 指纹变更或凭据吊销立即硬阻断），并在 `ref.onDispose`
/// 中统一取消所有看门狗/重连定时器、流订阅、插件指令广播流与可释放原生端口资源。
class MobileWorkspaceNotifier extends Notifier<MobileWorkspaceState> {
  static const String _keyHubSession = 'verdor.mobile.hub_session.v1';
  static const String _keyPendingOAuth = 'verdor.mobile.pending_oauth.v1';
  static const String _keyDirectDevices = 'verdor.mobile.direct_devices.v1';
  static const String _keyLastHubUrl = 'verdor.mobile.last_hub_url.v1';
  static const String _keyPrefs = 'verdor.mobile.prefs.v1';
  static const String _keyDeviceSummaries = 'verdor.mobile.device_summaries.v1';
  static const String _keyHubConnectPrefs =
      'verdor.mobile.hub_connect_prefs.v1';

  /// 使用 EWMA（`0.7 * prev + 0.3 * sample`）平滑实时往返延迟样本（BUG 0184）。
  static int smoothLatencyMs({
    required int? previousMs,
    required int sampleMs,
  }) {
    final safeSample = sampleMs < 0 ? 0 : sampleMs;
    if (previousMs == null) {
      return safeSample;
    }
    return ((previousMs * 0.7) + (safeSample * 0.3)).round();
  }

  late MobileRuntimeServices _services;
  List<EndpointProfile> _directDevices = <EndpointProfile>[];
  List<EndpointProfile> _hubDevices = <EndpointProfile>[];

  ActiveDaemonConnection? _activeConnection;
  GrpcNodeRepository? _nodeRepo;
  GrpcSessionRepository? _sessionRepo;
  GrpcNoticeRepository? _noticeRepo;
  GrpcWorkspaceRepository? _workspaceRepo;
  GrpcUsageRepository? _usageRepo;
  GrpcPluginRepository? _pluginRepo;
  final StreamController<({String daemonId, PluginWindowCommandModel command})>
  _pluginWindowCommandController =
      StreamController<
        ({String daemonId, PluginWindowCommandModel command})
      >.broadcast();
  final StreamController<
    ({String sessionId, HydratedSessionSnapshot snapshot})
  >
  _sessionSnapshotHydratedController =
      StreamController<
        ({String sessionId, HydratedSessionSnapshot snapshot})
      >.broadcast();
  final StreamController<
    ({String sessionId, sessionv1.SessionServerFrame frame})
  >
  _sessionFrameController =
      StreamController<
        ({String sessionId, sessionv1.SessionServerFrame frame})
      >.broadcast();
  final StreamController<noticev1.NoticeFrame> _noticeFrameController =
      StreamController<noticev1.NoticeFrame>.broadcast();
  static const int _maxExternalImageCacheBytes = 32 * 1024 * 1024;
  final Map<String, HydratedSessionSnapshot> _latestHydratedSnapshots =
      <String, HydratedSessionSnapshot>{};
  final Map<String, Uint8List> _externalImageCache = <String, Uint8List>{};
  int _externalImageCacheBytes = 0;
  final Set<String> _inFlightApprovalEnrichIds = <String>{};
  final List<PlanToolEvent> _sessionPlanEvents = <PlanToolEvent>[];
  final Map<String, int> _planSlotRevisions = <String, int>{};

  /// 向独立子状态切片暴露当前活跃节点仓储。
  GrpcNodeRepository? get activeNodeRepo => _nodeRepo;

  /// 向独立子状态切片暴露当前活跃会话仓储。
  GrpcSessionRepository? get activeSessionRepo => _sessionRepo;

  /// 向独立子状态切片暴露当前活跃用量仓储。
  GrpcUsageRepository? get activeUsageRepo => _usageRepo;

  /// 向独立子状态切片暴露当前活跃工作区仓储。
  GrpcWorkspaceRepository? get activeWorkspaceRepo => _workspaceRepo;

  /// 向插件独立窗口控制器暴露基于统一通道的插件仓储。
  GrpcPluginRepository? get activePluginRepo => _pluginRepo;

  /// 广播来自 `NoticeService` 的 `PluginWindowCommandNotice` 领域指令流。
  Stream<({String daemonId, PluginWindowCommandModel command})>
  get pluginWindowCommands => _pluginWindowCommandController.stream;

  /// 单向广播已水合的会话快照（供 `SessionDeliveryController` 与 `SubagentInspectorController` 零循环订阅）。
  Stream<({String sessionId, HydratedSessionSnapshot snapshot})>
  get sessionSnapshotsHydrated => _sessionSnapshotHydratedController.stream;

  /// 单向广播当前会话接收到的 `SessionServerFrame` 增量帧。
  Stream<({String sessionId, sessionv1.SessionServerFrame frame})>
  get sessionFrames => _sessionFrameController.stream;

  /// 单向广播节点级 `NoticeFrame` 通知帧。
  Stream<noticev1.NoticeFrame> get noticeFrames =>
      _noticeFrameController.stream;

  /// 读取指定会话最近一次水合的领域快照种子（尚未水合时返回 `null`）。
  HydratedSessionSnapshot? latestHydratedSnapshotFor(String sessionId) =>
      _latestHydratedSnapshots[sessionId];

  StreamSubscription<String>? _deepLinkSub;
  StreamSubscription<String>? _liveActivityTapSub;
  StreamSubscription<noticev1.NoticeFrame>? _noticeSub;
  StreamSubscription<sessionv1.SessionServerFrame>? _sessionWatchSub;
  StreamSubscription<String>? _terminalSub;
  Timer? _reconnectTimer;
  Completer<void>? _reconnectWaitCompleter;
  Timer? _noticeResubscribeTimer;
  Timer? _sessionResubscribeTimer;
  Timer? _noticeWatchdogTimer;
  late NoticeLivenessPolicy _noticeLivenessPolicy;
  Future<bool>? _inFlightLivenessProbe;
  int _inFlightLivenessProbeGen = -1;
  bool _isAppBackgrounded = false;
  int _noticeFrameSeq = 0;
  String _lastDaemonEpoch = '';
  void Function(String)? _connectPreferredCallback;
  int _connectionGen = 0;
  int _sessionSelectGen = 0;
  bool _isReconnecting = false;
  int _lastSessionSeq = 0;
  int _lastNoticeId = 0;

  @override
  MobileWorkspaceState build() {
    _services = ref.watch(mobileRuntimeServicesProvider);
    _noticeLivenessPolicy = NoticeLivenessPolicy(
      config: _services.noticeLivenessConfig,
    );
    ref.onDispose(_disposeResources);
    unawaited(bootstrap());
    return const MobileWorkspaceState(isBootstrapping: true);
  }

  /// 初始化：恢复本地加密会话与直连档案、绑定 Deep Link 回调，并拉取真实节点与会话。
  Future<void> bootstrap() async {
    try {
      final prefsJson = await _services.storage.read(_keyPrefs);
      var biometricReq = true;
      var followSysTheme = true;
      if (prefsJson != null && prefsJson.isNotEmpty) {
        final prefsMap = jsonDecode(prefsJson) as Map<String, dynamic>;
        biometricReq =
            prefsMap['biometricRequiredForHighRisk'] as bool? ?? true;
        followSysTheme = prefsMap['followSystemTheme'] as bool? ?? true;
      }

      final savedHubUrl =
          (await _services.storage.read(_keyLastHubUrl))?.trim() ?? '';
      final connectPrefsRaw = await _services.storage.read(_keyHubConnectPrefs);
      if (connectPrefsRaw != null && connectPrefsRaw.isNotEmpty) {
        try {
          final decoded = jsonDecode(connectPrefsRaw) as List<dynamic>;
          HubRelayClient.seedConnectPreferredHubs(decoded.whereType<String>());
        } catch (_) {}
      }
      void onPreferredDetected(String _) {
        if (!_disposed) {
          unawaited(_persistHubConnectPrefs());
        }
      }

      _connectPreferredCallback = onPreferredDetected;
      HubRelayClient.onConnectPreferredDetected = onPreferredDetected;

      final directRaw = await _services.storage.read(_keyDirectDevices);
      if (directRaw != null && directRaw.isNotEmpty) {
        final decoded = jsonDecode(directRaw) as List<dynamic>;
        _directDevices = decoded
            .whereType<Map<String, dynamic>>()
            .map(EndpointProfile.fromJson)
            .where((d) => d.daemonId.isNotEmpty && d.endpoint.isNotEmpty)
            .toList(growable: false);
      }

      final cachedSummaries = <String, DeviceSummaryCacheEntry>{};
      final summariesRaw = await _services.storage.read(_keyDeviceSummaries);
      if (summariesRaw != null && summariesRaw.isNotEmpty) {
        try {
          final decoded = jsonDecode(summariesRaw) as Map<String, dynamic>;
          for (final entry in decoded.entries) {
            if (entry.value is Map<String, dynamic>) {
              final parsed = DeviceSummaryCacheEntry.fromJson(
                entry.value as Map<String, dynamic>,
              );
              if (parsed.daemonId.isNotEmpty) {
                cachedSummaries[parsed.daemonId] = parsed;
              }
            }
          }
        } catch (_) {}
      }

      HubSessionRecord? hubSession;
      final sessionRaw = await _services.storage.read(_keyHubSession);
      if (sessionRaw != null && sessionRaw.isNotEmpty) {
        final parsed = HubSessionRecord.fromJson(
          jsonDecode(sessionRaw) as Map<String, dynamic>,
        );
        if (parsed.hubUrl.isNotEmpty && !parsed.isRefreshExpired) {
          hubSession = parsed;
        }
      }

      PendingOAuthRequest? pendingOAuth;
      final pendingRaw = await _services.storage.read(_keyPendingOAuth);
      if (pendingRaw != null && pendingRaw.isNotEmpty) {
        final parsed = PendingOAuthRequest.fromJson(
          jsonDecode(pendingRaw) as Map<String, dynamic>,
        );
        // 超过 10 分钟的陈旧授权请求自动失效清理。
        if (parsed.hubUrl.isNotEmpty &&
            DateTime.now().millisecondsSinceEpoch - parsed.createdAtMs <
                10 * 60 * 1000) {
          pendingOAuth = parsed;
        } else {
          await _services.storage.delete(_keyPendingOAuth);
        }
      }

      if (!ref.mounted) {
        return;
      }
      _updateState(
        (s) => s.copyWith(
          isBootstrapping: false,
          hubSession: hubSession,
          lastHubUrl: savedHubUrl.isNotEmpty
              ? savedHubUrl
              : (hubSession?.hubUrl ?? 'https://hub.verdor.dev'),
          pendingOAuth: pendingOAuth,
          devices: _mergeDevices(),
          deviceSummaries: cachedSummaries,
          biometricRequiredForHighRisk: biometricReq,
          followSystemTheme: followSysTheme,
        ),
      );

      await _deepLinkSub?.cancel();
      _deepLinkSub = _services.systemLink.onDeepLink.listen((rawUri) {
        unawaited(_handleIncomingDeepLink(rawUri));
      });
      final initialLink = await _services.systemLink.getInitialDeepLink();
      if (!ref.mounted) {
        return;
      }
      if (initialLink != null && initialLink.isNotEmpty) {
        await _handleIncomingDeepLink(initialLink);
        return;
      }

      if (state.hubSession != null) {
        await refreshHubNodes(autoConnectFirst: true);
      } else if (_directDevices.isNotEmpty) {
        await connectToDevice(_directDevices.first.daemonId);
      }
    } catch (_) {
      if (ref.mounted) {
        _updateState((s) => s.copyWith(isBootstrapping: false));
      }
    }
  }

  // ==============================
  // 真实 VerdorHub OAuth2 (PKCE S256) 与备选账密登录
  // ==============================

  /// 启动浏览器 `VerdorHub` OAuth2（PKCE S256）授权流程。
  Future<void> startHubOAuthLogin({
    required String hubUrlInput,
    bool useLoopbackCallback = false,
  }) async {
    _updateState(
      (s) => s.copyWith(authBusy: true, clearAuthError: true, clearMfa: true),
    );
    try {
      final normalized = HubOAuthService.normalizeHubUri(hubUrlInput)
          .toString();
      await _services.storage.write(_keyLastHubUrl, normalized);

      final pending = await _services.oauthService.prepareAuthorization(
        hubInput: normalized,
        useLoopbackCallback: useLoopbackCallback,
        onLoopbackCode: (code) {
          unawaited(completeHubOAuthWithInput(code));
        },
        onLoopbackError: (err) {
          _updateState(
            (s) => s.copyWith(authBusy: false, authError: err.userMessage),
          );
        },
      );
      await _services.storage.write(
        _keyPendingOAuth,
        jsonEncode(pending.toJson()),
      );

      _updateState(
        (s) => s.copyWith(
          authBusy: false,
          lastHubUrl: normalized,
          pendingOAuth: pending,
        ),
      );

      await _services.systemLink.openExternalUrl(pending.authorizeUrl);
    } on VerdorError catch (e) {
      _updateState(
        (s) => s.copyWith(authBusy: false, authError: e.userMessage),
      );
    } catch (e) {
      _updateState(
        (s) => s.copyWith(authBusy: false, authError: '发起授权登录失败：$e'),
      );
    }
  }

  /// 收到 `verdor://oauth/callback` 深链或用户手动粘贴的回调 URL / 授权码后，完成兑换并拉取电脑节点。
  Future<void> completeHubOAuthWithInput(String rawCallbackOrCode) async {
    final pending = state.pendingOAuth;
    if (pending == null) {
      _updateState((s) => s.copyWith(authError: '当前没有进行中的授权请求，请重新发起登录。'));
      return;
    }

    _updateState((s) => s.copyWith(authBusy: true, clearAuthError: true));
    try {
      final code = _services.oauthService.extractAuthorizationCode(
        rawInput: rawCallbackOrCode,
        expectedState: pending.state,
      );
      final session = await _services.oauthService.exchangeAuthorizationCode(
        pending: pending,
        code: code,
      );
      await _services.storage.delete(_keyPendingOAuth);
      await _services.oauthService.stopLoopbackListener();
      await _persistHubSession(session);

      _updateState(
        (s) => s.copyWith(
          authBusy: false,
          hubSession: session,
          clearPendingOAuth: true,
          clearAuthError: true,
        ),
      );
      await refreshHubNodes(autoConnectFirst: true);
    } on VerdorError catch (e) {
      _updateState(
        (s) => s.copyWith(authBusy: false, authError: e.userMessage),
      );
    } catch (e) {
      _updateState(
        (s) => s.copyWith(authBusy: false, authError: '兑换授权凭据失败：$e'),
      );
    }
  }

  /// 取消当前等待中的 OAuth2 授权请求并关闭本地回环监听。
  Future<void> cancelPendingOAuth() async {
    await _services.oauthService.stopLoopbackListener();
    await _services.storage.delete(_keyPendingOAuth);
    _updateState((s) => s.copyWith(clearPendingOAuth: true, authBusy: false));
  }

  /// 备选方式：使用账号密码直接登录 `VerdorHub`（支持 MFA 二步验证）。
  Future<void> loginHubWithPassword({
    required String hubUrlInput,
    required String username,
    required String password,
  }) async {
    if (username.trim().isEmpty || password.isEmpty) {
      _updateState((s) => s.copyWith(authError: '请输入账号和密码。'));
      return;
    }
    _updateState(
      (s) => s.copyWith(authBusy: true, clearAuthError: true, clearMfa: true),
    );

    HubRelayClient? client;
    var owned = false;
    try {
      final normalized = HubOAuthService.normalizeHubUri(hubUrlInput)
          .toString();
      await _services.storage.write(_keyLastHubUrl, normalized);
      final acquired = _acquireHubClient(normalized);
      client = acquired.$1;
      owned = acquired.$2;
      final resp = await client.login(
        username: username.trim(),
        password: password,
      );

      if (resp.mfaRequired || resp.mfaSetupRequired) {
        if (resp.mfaSetupRequired && !resp.mfaRequired) {
          _updateState(
            (s) => s.copyWith(
              authBusy: false,
              authError: '您的账号要求先在网页控制台绑定两步验证器（或改用浏览器 OAuth2 登录）。',
            ),
          );
          return;
        }
        _updateState(
          (s) => s.copyWith(
            authBusy: false,
            lastHubUrl: normalized,
            mfaChallengeToken: resp.mfaToken,
            mfaPendingUsername: username.trim(),
            mfaPendingHubUrl: normalized,
          ),
        );
        return;
      }

      final record = HubSessionRecord(
        hubUrl: normalized,
        username: resp.tokens.user.username.isNotEmpty
            ? resp.tokens.user.username
            : username.trim(),
        accessToken: resp.tokens.accessToken,
        accessExpiresMs: resp.tokens.accessExpiresMs.toInt(),
        refreshToken: resp.tokens.refreshToken,
        refreshExpiresMs: resp.tokens.refreshExpiresMs.toInt(),
        userId: resp.tokens.user.userId,
        role: resp.tokens.user.role,
        authKind: HubAuthKind.password,
      );
      await _persistHubSession(record);
      _updateState(
        (s) => s.copyWith(
          authBusy: false,
          lastHubUrl: normalized,
          hubSession: record,
          clearMfa: true,
        ),
      );
      await refreshHubNodes(autoConnectFirst: true);
    } on VerdorError catch (e) {
      _updateState(
        (s) => s.copyWith(authBusy: false, authError: e.userMessage),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(authBusy: false, authError: '登录失败：$e'));
    } finally {
      if (owned && client != null) {
        await client.close();
      }
    }
  }

  /// 提交 6 位 TOTP 动态码完成账密登录二步验证。
  Future<void> submitHubMfaCode(String totpCode) async {
    final token = state.mfaChallengeToken;
    final hubUrl = state.mfaPendingHubUrl;
    if (token == null || hubUrl == null) {
      return;
    }
    _updateState((s) => s.copyWith(authBusy: true, clearAuthError: true));
    final (client, owned) = _acquireHubClient(hubUrl);
    try {
      final tokens = await client.verifyTotp(
        mfaToken: token,
        code: totpCode.trim(),
      );
      final record = HubSessionRecord(
        hubUrl: hubUrl,
        username: tokens.user.username.isNotEmpty
            ? tokens.user.username
            : (state.mfaPendingUsername ?? ''),
        accessToken: tokens.accessToken,
        accessExpiresMs: tokens.accessExpiresMs.toInt(),
        refreshToken: tokens.refreshToken,
        refreshExpiresMs: tokens.refreshExpiresMs.toInt(),
        userId: tokens.user.userId,
        role: tokens.user.role,
        authKind: HubAuthKind.password,
      );
      await _persistHubSession(record);
      _updateState(
        (s) => s.copyWith(authBusy: false, hubSession: record, clearMfa: true),
      );
      await refreshHubNodes(autoConnectFirst: true);
    } on VerdorError catch (e) {
      _updateState(
        (s) => s.copyWith(authBusy: false, authError: e.userMessage),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(authBusy: false, authError: '动态码校验失败：$e'));
    } finally {
      if (owned) {
        await client.close();
      }
    }
  }

  /// 退出 `VerdorHub` 登录并清理本地授权凭证与当前中继连接。
  Future<void> logoutHub() async {
    final current = state.hubSession;
    if (current != null) {
      await _services.oauthService.revokeSessionBestEffort(current);
    }
    await _services.storage.delete(_keyHubSession);
    _hubDevices = <EndpointProfile>[];

    final currentDev = state.activeDevice;
    if (currentDev == null ||
        currentDev.routeMode == ConnectionRouteMode.hubZkRelay) {
      await _teardownActiveConnection(invalidateGeneration: true);
      _updateState(
        (s) => s.copyWith(
          clearHubSession: true,
          clearMfa: true,
          devices: _mergeDevices(),
          activeDeviceId: _directDevices.isNotEmpty
              ? _directDevices.first.daemonId
              : '',
          connectionStatus: DeviceConnectionStatus.disconnected,
          reconnectAttempt: 0,
          sessions: const <SessionSummary>[],
          activeSessionId: '',
          timeline: const <TimelineItem>[],
          approvals: const <PendingApproval>[],
          changedFiles: const <DiffFileModel>[],
          liveCards: const <SduiCardModel>[],
          terminalLines: const <String>[],
        ),
      );
      if (_directDevices.isNotEmpty) {
        await connectToDevice(_directDevices.first.daemonId);
      }
      return;
    }

    _updateState(
      (s) => s.copyWith(
        clearHubSession: true,
        clearMfa: true,
        devices: _mergeDevices(),
      ),
    );
  }

  /// 从已登录 `VerdorHub` 拉取账号名下全部真实注册电脑节点。
  Future<void> refreshHubNodes({bool autoConnectFirst = false}) async {
    var session = state.hubSession;
    if (session == null) {
      return;
    }

    _updateState((s) => s.copyWith(authBusy: true, clearAuthError: true));
    HubRelayClient? client;
    var owned = false;
    try {
      session = await _ensureValidHubSession(session);
      final acquired = _acquireHubClient(session.hubUrl);
      client = acquired.$1;
      owned = acquired.$2;
      final nodes = await client.listMyNodes(accessToken: session.accessToken);
      if (!ref.mounted) {
        return;
      }
      _hubDevices = nodes
          .map(
            (n) => EndpointProfile(
              daemonId: n.daemonId,
              displayName: n.hostname.isNotEmpty ? n.hostname : n.daemonId,
              routeMode: ConnectionRouteMode.hubZkRelay,
              endpoint: session!.hubUrl,
              pinnedFingerprintHex: n.pubkeyFingerprint,
              online: n.online,
              osArch: n.osArch,
            ),
          )
          .toList(growable: false);

      final merged = _mergeDevices();
      var targetId = state.activeDeviceId;
      if (targetId.isEmpty || !merged.any((d) => d.daemonId == targetId)) {
        final onlineFirst = merged.where((d) => d.online).toList();
        targetId = onlineFirst.isNotEmpty
            ? onlineFirst.first.daemonId
            : (merged.isNotEmpty ? merged.first.daemonId : '');
      }

      _updateState(
        (s) => s.copyWith(
          authBusy: false,
          hubSession: session,
          devices: merged,
          activeDeviceId: targetId,
        ),
      );

      if (autoConnectFirst &&
          targetId.isNotEmpty &&
          state.connectionStatus != DeviceConnectionStatus.connected) {
        final target = merged.firstWhere((d) => d.daemonId == targetId);
        if (target.online) {
          await connectToDevice(targetId);
        }
      }
    } on VerdorError catch (e) {
      if (e.kind == VerdorErrorKind.unauthorized) {
        await _services.storage.delete(_keyHubSession);
        _hubDevices = <EndpointProfile>[];
        _updateState(
          (s) => s.copyWith(
            authBusy: false,
            clearHubSession: true,
            devices: _mergeDevices(),
            authError: e.userMessage,
          ),
        );
      } else {
        _updateState(
          (s) => s.copyWith(authBusy: false, authError: e.userMessage),
        );
      }
    } catch (e) {
      _updateState(
        (s) => s.copyWith(authBusy: false, authError: '同步设备目录失败：$e'),
      );
    } finally {
      if (owned && client != null) {
        await client.close();
      }
    }
  }

  // ==============================
  // 设备配对、真实隧道/直连握手与 TOFU 指纹变更人工确认
  // ==============================

  /// 切换当前活跃电脑并立即发起真实连接。
  Future<void> selectDevice(String daemonId) async {
    if (daemonId.isEmpty) {
      return;
    }
    if (daemonId == state.activeDeviceId &&
        state.connectionStatus == DeviceConnectionStatus.connected) {
      return;
    }
    await connectToDevice(daemonId);
  }

  /// 新增一台直连 TLS 电脑（可选将 [directCredential] 写入硬件级安全存储）并立即尝试握手连接。
  Future<void> addDevice(
    EndpointProfile profile, {
    String? directCredential,
  }) async {
    if (profile.routeMode == ConnectionRouteMode.directTls &&
        directCredential != null &&
        directCredential.trim().isNotEmpty) {
      await _services.connectionManager.credentialStore.writeToken(
        daemonId: profile.daemonId,
        endpoint: profile.endpoint,
        token: directCredential.trim(),
      );
    }
    _directDevices = <EndpointProfile>[
      ..._directDevices.where((d) => d.daemonId != profile.daemonId),
      profile,
    ];
    await _persistDirectDevices();
    _updateState(
      (s) => s.copyWith(
        devices: _mergeDevices(),
        activeDeviceId: profile.daemonId,
      ),
    );
    await connectToDevice(profile.daemonId);
  }

  /// 移除本地保存的一台直连主机及其安全存储中的访问凭证。
  Future<void> removeDirectDevice(String daemonId) async {
    final removed = _directDevices
        .where((d) => d.daemonId == daemonId)
        .firstOrNull;
    _directDevices = _directDevices
        .where((d) => d.daemonId != daemonId)
        .toList(growable: false);
    await _services.connectionManager.credentialStore.deleteToken(
      daemonId: daemonId,
      endpoint: removed?.endpoint ?? '',
    );
    await _persistDirectDevices();
    final wasActive = state.activeDeviceId == daemonId;
    if (wasActive) {
      _lastNoticeId = 0;
      _sessionPlanEvents.clear();
      _planSlotRevisions.clear();
      await _teardownActiveConnection(invalidateGeneration: true);
    }
    final merged = _mergeDevices();
    _updateState(
      (s) => s.copyWith(
        devices: merged,
        activeDeviceId: merged.isNotEmpty ? merged.first.daemonId : '',
        connectionStatus: wasActive
            ? DeviceConnectionStatus.disconnected
            : state.connectionStatus,
        daemonCapabilities: wasActive ? const <String>[] : s.daemonCapabilities,
        serverPlans: wasActive ? const <SessionPlanModel>[] : s.serverPlans,
        hasServerPlans: wasActive ? false : s.hasServerPlans,
        clearActivePlan: wasActive,
        planSteps: wasActive ? const <PlanStepModel>[] : s.planSteps,
      ),
    );
  }

  /// 拨通目标 [daemonId]（直连 TLS 或 Hub E2EE 隧道），握手并同步会话/通知流。
  Future<void> connectToDevice(String daemonId) async {
    final profile = _findDevice(daemonId);
    if (profile == null) {
      return;
    }

    final myGen = ++_connectionGen;
    _sessionSelectGen++;
    _lastNoticeId = 0;
    _lastDaemonEpoch = '';
    _sessionPlanEvents.clear();
    _planSlotRevisions.clear();
    _latestHydratedSnapshots.clear();
    _clearExternalImageCache();
    _inFlightApprovalEnrichIds.clear();
    _cancelPendingReconnect();
    await _teardownActiveConnection();
    _updateState(
      (s) => s.copyWith(
        activeDeviceId: daemonId,
        connectionStatus: DeviceConnectionStatus.connecting,
        reconnectAttempt: 0,
        clearConnectionError: true,
        clearTofuChallenge: true,
        daemonCapabilities: const <String>[],
        sessions: const <SessionSummary>[],
        activeSessionId: '',
        activeProjectId: '',
        activeSegmentId: 0,
        timeline: const <TimelineItem>[],
        olderTimeline: const <TimelineItem>[],
        hasMoreHistory: false,
        oldestMessageSeq: 0,
        isLoadingOlderMessages: false,
        undoCount: 0,
        redoCount: 0,
        clearPendingTurnQuestion: true,
        pluginApprovals: const <PendingPluginApproval>[],
        clearCheckpointsSnapshot: true,
        checkpointDiffPreviews: const <String, CheckpointFileDiffPreview>{},
        serverPlans: const <SessionPlanModel>[],
        hasServerPlans: false,
        clearActivePlan: true,
        planSteps: const <PlanStepModel>[],
        changedFiles: const <DiffFileModel>[],
        liveCards: const <SduiCardModel>[],
        terminalLines: const <String>[],
      ),
    );

    try {
      final conn = await _services.connectionManager.connect(
        profile: profile,
        hubSession: state.hubSession,
        onHubSessionRefreshed: (updated) async {
          await _persistHubSession(updated);
          _updateState((s) => s.copyWith(hubSession: updated));
        },
        onPingRtt: (rttMs) => _handleRealtimeRttSample(
          gen: myGen,
          daemonId: daemonId,
          sampleMs: rttMs,
        ),
        onDisconnected: (reason) => _handleActiveTransportDropped(
          gen: myGen,
          daemonId: daemonId,
          reason: reason,
        ),
      );
      if (_disposed || !ref.mounted || myGen != _connectionGen) {
        await conn.dispose();
        return;
      }

      _activeConnection = conn;
      _nodeRepo = GrpcNodeRepository(conn.channel);
      _sessionRepo = GrpcSessionRepository(conn.channel);
      _noticeRepo = GrpcNoticeRepository(conn.channel);
      _workspaceRepo = GrpcWorkspaceRepository(conn.channel);
      _usageRepo = GrpcUsageRepository(conn.channel);
      _pluginRepo = GrpcPluginRepository(conn.channel);

      // 更新该设备的真实网络 RTT 延迟。
      _updateDeviceLatency(daemonId, conn.latencyMs);

      final projects = await _safeListProjects();
      final reposCount = await _safeCountRegisteredRepos(projects.length);
      final sessions = await _sessionRepo!.listSessions(deviceId: daemonId);
      final harnesses = await _safeListHarnesses();
      if (_disposed || !ref.mounted || myGen != _connectionGen) {
        return;
      }
      _updateDeviceProjectCount(daemonId, reposCount);
      final defaultRoot = sessions.isNotEmpty
          ? sessions.first.workspaceRoot
          : (projects.isNotEmpty ? _resolveProjectRoot(projects.first) : '');
      final skills = await _safeListSkills(workspaceRoot: defaultRoot);
      if (_disposed || !ref.mounted || myGen != _connectionGen) {
        return;
      }

      _updateState(
        (s) => s.copyWith(
          connectionStatus: DeviceConnectionStatus.connected,
          reconnectAttempt: 0,
          daemonCapabilities: conn.daemonCapabilities,
          devices: _mergeDevices(),
          projects: projects,
          sessions: sessions,
          availableHarnesses: harnesses,
          availableSkills: skills,
          activeWorkspaceRoot: defaultRoot,
          clearConnectionError: true,
        ),
      );
      unawaited(
        _updateCachedDeviceSummary(
          daemonId: daemonId,
          deviceName: profile.displayName,
          latencyMs: conn.latencyMs,
          projectCount: reposCount,
          sessions: sessions,
        ),
      );

      _noticeLivenessPolicy.reset(nowMs: _nowMs());
      _startNoticeStream(gen: myGen, daemonId: daemonId);
      unawaited(_syncPendingPluginApprovals());

      if (sessions.isNotEmpty) {
        await selectSession(sessions.first.sessionId);
      }
    } on VerdorError catch (e) {
      if (myGen != _connectionGen) {
        return;
      }
      if (e.kind == VerdorErrorKind.trustPinMismatch) {
        _updateState(
          (s) => s.copyWith(
            connectionStatus: DeviceConnectionStatus.error,
            reconnectAttempt: 0,
            connectionError: e.userMessage,
            pendingTofuChallenge: TofuChallenge(
              daemonId: e.daemonId ?? profile.daemonId,
              deviceName: profile.displayName,
              expectedFingerprint:
                  e.expectedFingerprint ?? profile.pinnedFingerprintHex,
              observedFingerprint: e.observedFingerprint ?? '未知新指纹',
            ),
          ),
        );
        return;
      }
      if (e.kind == VerdorErrorKind.unauthorized &&
          profile.routeMode == ConnectionRouteMode.hubZkRelay) {
        _updateState(
          (s) => s.copyWith(
            connectionStatus: DeviceConnectionStatus.error,
            reconnectAttempt: 0,
            connectionError: e.userMessage,
            authError: e.userMessage,
          ),
        );
        return;
      }
      _updateState(
        (s) => s.copyWith(
          connectionStatus: DeviceConnectionStatus.error,
          reconnectAttempt: 0,
          connectionError: e.userMessage,
        ),
      );
    } catch (e) {
      if (myGen != _connectionGen) {
        return;
      }
      _updateState(
        (s) => s.copyWith(
          connectionStatus: DeviceConnectionStatus.error,
          reconnectAttempt: 0,
          connectionError: '连接电脑失败：$e',
        ),
      );
    }
  }

  /// 人工核验安全指纹无误后重新信任指定设备的新指纹并立即重连。
  Future<void> confirmTofuNewFingerprint() async {
    final challenge = state.pendingTofuChallenge;
    if (challenge == null) {
      return;
    }

    final cleanHex = challenge.observedFingerprint.replaceAll(
      RegExp(r'[^0-9a-fA-F]'),
      '',
    );
    // 兼容十六进制指纹写入 TOFU 存储或直连档案。
    if (cleanHex.length == 64) {
      final bytes = <int>[];
      for (var i = 0; i < 64; i += 2) {
        bytes.add(int.parse(cleanHex.substring(i, i + 2), radix: 16));
      }
      await _services.trustStore.rePinAfterUserConfirm(
        daemonId: challenge.daemonId,
        confirmedSha256: bytes,
      );
    }
    _directDevices = _directDevices
        .map(
          (d) => d.daemonId == challenge.daemonId
              ? EndpointProfile(
                  daemonId: d.daemonId,
                  displayName: d.displayName,
                  routeMode: d.routeMode,
                  endpoint: d.endpoint,
                  pinnedFingerprintHex: challenge.observedFingerprint,
                  projectCount: d.projectCount,
                )
              : d,
        )
        .toList(growable: false);
    await _persistDirectDevices();

    final targetId = state.activeDeviceId;
    _updateState(
      (s) => s.copyWith(clearTofuChallenge: true, devices: _mergeDevices()),
    );
    if (targetId.isNotEmpty) {
      await connectToDevice(targetId);
    }
  }

  /// 拒绝信任已变更指纹，保持阻断拦截并关闭提示框。
  void abortTofuChallenge() {
    _updateState((s) => s.copyWith(clearTofuChallenge: true));
  }

  // ==============================
  // 真实会话、流式事件、跨端审批与工作区/终端控制
  // ==============================

  /// 切换活跃会话：拉取全量快照并开启 `WatchSession` 增量订阅（带单调代次防慢回包串台）。
  Future<void> selectSession(String sessionId) async {
    final repo = _sessionRepo;
    if (repo == null || sessionId.isEmpty) {
      return;
    }

    final mySelectGen = ++_sessionSelectGen;
    final myConnGen = _connectionGen;
    final isSameSession = state.activeSessionId == sessionId;
    _sessionResubscribeTimer?.cancel();
    _sessionResubscribeTimer = null;
    await _sessionWatchSub?.cancel();
    _sessionWatchSub = null;
    if (_disposed ||
        !ref.mounted ||
        mySelectGen != _sessionSelectGen ||
        myConnGen != _connectionGen) {
      return;
    }
    _lastSessionSeq = 0;

    _updateState(
      (s) => s.copyWith(
        activeSessionId: sessionId,
        clearPreviewFile: true,
        clearConnectionError: true,
        clearContextWindow: !isSameSession,
        serverPlans: isSameSession ? s.serverPlans : const <SessionPlanModel>[],
        hasServerPlans: isSameSession ? s.hasServerPlans : false,
        clearActivePlan: !isSameSession,
        planSteps: isSameSession ? s.planSteps : const <PlanStepModel>[],
      ),
    );

    try {
      final deviceId = state.activeDeviceId;
      final deviceName = state.activeDevice?.displayName ?? '我的电脑';
      final snapshot = await repo.getSessionSnapshot(
        sessionId: sessionId,
        deviceId: deviceId,
        deviceName: deviceName,
      );
      if (_disposed ||
          !ref.mounted ||
          mySelectGen != _sessionSelectGen ||
          myConnGen != _connectionGen ||
          state.activeSessionId != sessionId) {
        return;
      }
      _lastSessionSeq = snapshot.latestSeq;
      _sessionPlanEvents
        ..clear()
        ..addAll(snapshot.planToolEvents);
      final normalizedServerPlans = SessionPlanReducer.normalizeSnapshots(
        snapshot.serverPlans,
      );
      _syncPlanSlotRevisions(normalizedServerPlans);
      final nextHasServerPlans =
          (isSameSession && state.hasServerPlans) ||
          normalizedServerPlans.isNotEmpty;
      final resolvedPlan = SessionPlanReducer.resolveActivePlan(
        serverPlans: normalizedServerPlans,
        daemonSupportsServerPlans: state.daemonSupportsServerPlans,
        hasServerPlans: nextHasServerPlans,
        fallbackToolEvents: _sessionPlanEvents,
      );
      if (state.daemonSupportsServerPlans || nextHasServerPlans) {
        _sessionPlanEvents.clear();
      }

      final mergedApprovals = _mergeSessionApprovals(
        sessionId: sessionId,
        incoming: snapshot.approvals,
      );
      final root = snapshot.workspaceRoot.isNotEmpty
          ? snapshot.workspaceRoot
          : state.activeWorkspaceRoot;

      _updateState(
        (s) => s.copyWith(
          activeSessionId: sessionId,
          activeWorkspaceRoot: root,
          activeProjectId: snapshot.projectId,
          activeSegmentId: snapshot.activeSegmentId,
          timeline: snapshot.timeline,
          olderTimeline: const <TimelineItem>[],
          hasMoreHistory: snapshot.hasMoreMessages,
          oldestMessageSeq: snapshot.oldestMessageSeq,
          isLoadingOlderMessages: false,
          undoCount: snapshot.undoCount,
          redoCount: snapshot.redoCount,
          pendingTurnQuestion: snapshot.pendingTurnQuestion,
          clearPendingTurnQuestion: snapshot.pendingTurnQuestion == null,
          clearCheckpointsSnapshot: !isSameSession,
          checkpointDiffPreviews: isSameSession
              ? s.checkpointDiffPreviews
              : const <String, CheckpointFileDiffPreview>{},
          approvals: mergedApprovals,
          serverPlans: normalizedServerPlans,
          hasServerPlans: nextHasServerPlans,
          activePlan: resolvedPlan,
          clearActivePlan: resolvedPlan == null,
          planSteps: resolvedPlan?.entries ?? const <PlanStepModel>[],
          contextWindow: snapshot.contextWindow,
          clearContextWindow: snapshot.contextWindow == null,
          configOptions: snapshot.configOptions,
          activeTurnRunning: state.activeSession?.isRunning ?? false,
        ),
      );
      _latestHydratedSnapshots[sessionId] = snapshot;
      if (!_sessionSnapshotHydratedController.isClosed) {
        _sessionSnapshotHydratedController.add((
          sessionId: sessionId,
          snapshot: snapshot,
        ));
      }

      unawaited(_syncPendingPluginApprovals(projectId: snapshot.projectId));
      unawaited(markSessionRead(sessionId, latestSeq: snapshot.latestSeq));
      unawaited(syncLiveActivity());
      _startSessionWatch(
        sessionId: sessionId,
        afterSeq: _lastSessionSeq,
        selectGen: mySelectGen,
      );
    } on VerdorError catch (e) {
      if (_disposed ||
          !ref.mounted ||
          mySelectGen != _sessionSelectGen ||
          myConnGen != _connectionGen) {
        return;
      }
      _updateState((s) => s.copyWith(connectionError: e.userMessage));
    } catch (e) {
      if (_disposed ||
          !ref.mounted ||
          mySelectGen != _sessionSelectGen ||
          myConnGen != _connectionGen) {
        return;
      }
      _updateState((s) => s.copyWith(connectionError: '读取对话记录失败：$e'));
    }
  }

  /// 在当前连接的电脑上新建真实会话并自动切换进入（支持预选技能与模型）。
  Future<String?> createNewSession({
    String? workspaceRoot,
    String title = '',
    commonv1.HarnessKind? harnessKind,
    String modelId = '',
    List<String> enabledSkills = const <String>[],
  }) async {
    final repo = _sessionRepo;
    if (repo == null) {
      _updateState((s) => s.copyWith(connectionError: '请先连接一台在线电脑后再新建对话。'));
      return null;
    }
    var root = (workspaceRoot ?? state.activeWorkspaceRoot).trim();
    if (root.isEmpty && state.projects.isNotEmpty) {
      root = _resolveProjectRoot(state.projects.first);
    }
    if (root.isEmpty) {
      _updateState(
        (s) => s.copyWith(connectionError: '远端电脑暂无可用工作区，请先在桌面端打开一个项目目录。'),
      );
      return null;
    }

    try {
      final created = await repo.createSession(
        deviceId: state.activeDeviceId,
        workspaceRoot: root,
        title: title,
        harnessKind: harnessKind,
        modelId: modelId,
      );
      if (enabledSkills.isNotEmpty && _workspaceRepo != null) {
        try {
          await _workspaceRepo!.updateSessionSkills(
            sessionId: created.sessionId,
            enabledSkillNames: enabledSkills,
          );
        } catch (_) {}
      }
      _updateState(
        (s) => s.copyWith(
          sessions: <SessionSummary>[created, ...state.sessions],
          activeWorkspaceRoot: created.workspaceRoot,
        ),
      );
      await selectSession(created.sessionId);
      return created.sessionId;
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '新建对话失败：$e'));
      return null;
    }
  }

  /// 采纳通过 `SessionService.CreateSessionStream` 流式建会就绪的 [rawSession] 并切换进入。
  Future<String?> adoptStreamCreatedSession(
    sessionv1.SessionSummary rawSession, {
    List<String> enabledSkills = const <String>[],
  }) async {
    final created = GrpcSessionRepository.mapSessionSummary(
      rawSession,
      deviceId: state.activeDeviceId,
    );
    if (created.sessionId.isEmpty) {
      return null;
    }
    if (enabledSkills.isNotEmpty && _workspaceRepo != null) {
      try {
        await _workspaceRepo!.updateSessionSkills(
          sessionId: created.sessionId,
          enabledSkillNames: enabledSkills,
        );
      } catch (_) {}
    }
    _updateState(
      (s) => s.copyWith(
        sessions: <SessionSummary>[
          created,
          ...s.sessions.where((it) => it.sessionId != created.sessionId),
        ],
        activeWorkspaceRoot: created.workspaceRoot.isNotEmpty
            ? created.workspaceRoot
            : s.activeWorkspaceRoot,
      ),
    );
    await selectSession(created.sessionId);
    return created.sessionId;
  }

  /// 置顶或取消置顶指定会话。
  Future<void> toggleSessionPinned(String sessionId) async {
    final repo = _sessionRepo;
    if (repo == null || state.activeDeviceId.isEmpty) {
      return;
    }
    final target = state.sessions
        .where((s) => s.sessionId == sessionId)
        .firstOrNull;
    if (target == null) {
      return;
    }
    final nextPinned = !target.pinned;
    _updateState(
      (s) => s.copyWith(
        sessions: s.sessions
            .map(
              (item) => item.sessionId == sessionId
                  ? item.copyWith(pinned: nextPinned)
                  : item,
            )
            .toList(growable: false),
      ),
    );
    try {
      await repo.updateSessionMetadata(
        deviceId: state.activeDeviceId,
        sessionId: sessionId,
        pinned: nextPinned,
      );
    } catch (_) {
      unawaited(_refreshSessionsSilently());
    }
  }

  /// 重命名指定会话标题。
  Future<void> renameSession(String sessionId, String newTitle) async {
    final repo = _sessionRepo;
    final trimmed = newTitle.trim();
    if (repo == null || trimmed.isEmpty || state.activeDeviceId.isEmpty) {
      return;
    }
    try {
      final updated = await repo.updateSessionMetadata(
        deviceId: state.activeDeviceId,
        sessionId: sessionId,
        title: trimmed,
      );
      _updateState(
        (s) => s.copyWith(
          sessions: s.sessions
              .map((item) => item.sessionId == sessionId ? updated : item)
              .toList(growable: false),
        ),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '重命名对话失败：$e'));
    }
  }

  /// 归档指定会话并从活跃侧栏移除；若归档当前活跃会话则立即终止流监听与重订定时器。
  Future<void> archiveSession(String sessionId) async {
    final repo = _sessionRepo;
    if (repo == null) {
      return;
    }
    try {
      await repo.archiveSession(sessionId);
      final isArchivingActive = state.activeSessionId == sessionId;
      if (isArchivingActive) {
        _sessionSelectGen++;
        _sessionResubscribeTimer?.cancel();
        _sessionResubscribeTimer = null;
        await _sessionWatchSub?.cancel();
        _sessionWatchSub = null;
        _lastSessionSeq = 0;
        _sessionPlanEvents.clear();
        _planSlotRevisions.clear();
      }
      final remaining = state.sessions
          .where((s) => s.sessionId != sessionId)
          .toList(growable: false);
      _updateState(
        (s) => s.copyWith(
          sessions: remaining,
          activeSessionId: isArchivingActive ? '' : s.activeSessionId,
          activeProjectId: isArchivingActive ? '' : s.activeProjectId,
          activeSegmentId: isArchivingActive ? 0 : s.activeSegmentId,
          timeline: isArchivingActive ? const <TimelineItem>[] : s.timeline,
          olderTimeline: isArchivingActive
              ? const <TimelineItem>[]
              : s.olderTimeline,
          hasMoreHistory: isArchivingActive ? false : s.hasMoreHistory,
          oldestMessageSeq: isArchivingActive ? 0 : s.oldestMessageSeq,
          undoCount: isArchivingActive ? 0 : s.undoCount,
          redoCount: isArchivingActive ? 0 : s.redoCount,
          clearPendingTurnQuestion: isArchivingActive,
          clearCheckpointsSnapshot: isArchivingActive,
          serverPlans: isArchivingActive
              ? const <SessionPlanModel>[]
              : s.serverPlans,
          hasServerPlans: isArchivingActive ? false : s.hasServerPlans,
          clearActivePlan: isArchivingActive,
          planSteps: isArchivingActive ? const <PlanStepModel>[] : s.planSteps,
          activeTurnRunning: isArchivingActive ? false : s.activeTurnRunning,
          clearContextWindow: isArchivingActive,
        ),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '归档对话失败：$e'));
    }
  }

  /// 回写 `lastReadSeq` 消除会话列表中的固定绿新完成书脊。
  Future<void> markSessionRead(String sessionId, {int? latestSeq}) async {
    final repo = _sessionRepo;
    if (repo == null || sessionId.isEmpty || state.activeDeviceId.isEmpty) {
      return;
    }
    final seq =
        latestSeq ??
        state.sessions
            .where((s) => s.sessionId == sessionId)
            .map((s) => s.latestSeq)
            .firstOrNull ??
        0;
    if (seq <= 0) {
      return;
    }
    _updateState(
      (s) => s.copyWith(
        sessions: s.sessions
            .map(
              (item) => item.sessionId == sessionId
                  ? item.copyWith(lastReadSeq: seq)
                  : item,
            )
            .toList(growable: false),
      ),
    );
    try {
      await repo.updateSessionMetadata(
        deviceId: state.activeDeviceId,
        sessionId: sessionId,
        lastReadSeq: seq,
      );
    } catch (_) {}
  }

  /// 切换当前活跃会话的同引擎配置项（模型或权限模式）。
  Future<void> setSessionConfigOption({
    required String optionId,
    required String value,
  }) async {
    final repo = _sessionRepo;
    final sid = state.activeSessionId;
    if (repo == null || sid.isEmpty) {
      return;
    }
    try {
      await repo.setConfigOption(
        sessionId: sid,
        clientCmdId: 'cfg-${DateTime.now().microsecondsSinceEpoch}',
        optionId: optionId,
        value: value,
      );
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '切换运行配置失败：$e'));
    }
  }

  /// 中断当前正在执行的推理回合。
  Future<void> interruptActiveTurn() async {
    final repo = _sessionRepo;
    final sid = state.activeSessionId;
    if (repo == null || sid.isEmpty) {
      return;
    }
    try {
      await repo.interruptTurn(
        sessionId: sid,
        clientCmdId: 'int-${DateTime.now().microsecondsSinceEpoch}',
      );
      _updateState((s) => s.copyWith(activeTurnRunning: false));
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '停止生成失败：$e'));
    }
  }

  /// 预热指定引擎以获取动态候选模型与模式清单。
  Future<List<commonpb.SessionConfigOption>> warmupHarnessOptions(
    commonv1.HarnessKind kind,
  ) async {
    final repo = _nodeRepo;
    if (repo == null) {
      return const <commonpb.SessionConfigOption>[];
    }
    try {
      final resp = await repo.warmupHarness(kind: kind);
      return resp.configOptions;
    } catch (_) {
      return const <commonpb.SessionConfigOption>[];
    }
  }

  /// 记录从对话行内文件芯片点击定位的 Diff 相对路径。
  void focusDiffFile(String relativePath) {
    _updateState((s) => s.copyWith(focusedDiffPath: relativePath));
  }

  /// 清除已消费的 Diff 定位标记。
  void clearFocusedDiffFile() {
    _updateState((s) => s.copyWith(clearFocusedDiffPath: true));
  }

  /// 调起原生二维码扫描并经 `VerdorMagicLinkParser` 白名单校验分发。
  Future<String?> scanPairingQrAndHandle() async {
    final raw = await _services.qrScanner.scanPairingQr();
    if (raw == null || raw.isEmpty) {
      return null;
    }
    return handleMagicLinkInput(raw);
  }

  /// 解析并处理用户粘贴或扫描到的 `verdor://` 魔术地址（严守 `design/0047` 白名单）。
  Future<String?> handleMagicLinkInput(String rawInput) async {
    final parsed = VerdorMagicLinkParser.parse(rawInput);
    switch (parsed) {
      case OAuthCallbackMagicLink(:final rawUri):
        await completeHubOAuthWithInput(rawUri);
        return null;
      case DirectConnectMagicLink(
        :final endpoint,
        :final fingerprint,
        :final label,
        :final token,
        :final daemonId,
      ):
        await addDevice(
          EndpointProfile(
            daemonId: daemonId.isNotEmpty
                ? daemonId
                : EndpointProfile.directDaemonIdForEndpoint(endpoint),
            displayName: label,
            routeMode: ConnectionRouteMode.directTls,
            endpoint: endpoint,
            pinnedFingerprintHex: fingerprint,
          ),
          directCredential: token,
        );
        return null;
      case HubLoginMagicLink(:final hubUrl):
        await startHubOAuthLogin(hubUrlInput: hubUrl);
        return null;
      case BlockedHubPairMagicLink(:final reason):
        _updateState((s) => s.copyWith(connectionError: reason));
        return reason;
      case InvalidMagicLink(:final reason):
        _updateState((s) => s.copyWith(connectionError: reason));
        return reason;
    }
  }

  /// 将当前待审批或运行中状态同步至系统级实况胶囊（不支持时记录降级标志）。
  Future<void> syncLiveActivity({bool enabled = true}) async {
    if (!enabled) {
      await _services.liveActivity.end('verdor-mobile-live');
      _updateState((s) => s.copyWith(nativeLiveActivityActive: false));
      return;
    }
    final pending = state.approvals
        .where((a) => a.state == ApprovalDecisionState.pending)
        .toList(growable: false);
    if (pending.isNotEmpty) {
      final first = pending.first;
      final ok = await _services.liveActivity.startOrUpdate(
        LiveActivitySummary(
          taskId: 'verdor-mobile-live',
          daemonId: first.daemonId.isNotEmpty
              ? first.daemonId
              : state.activeDeviceId,
          sessionId: first.sessionId,
          title: '${first.deviceName} · ${first.projectName}',
          detail: '有 ${pending.length} 项操作等待您的安全确认',
          badgeLabel: '${pending.length} 项待确认',
          isWarning: true,
        ),
      );
      _updateState((s) => s.copyWith(nativeLiveActivityActive: ok));
      return;
    }
    if (state.activeTurnRunning) {
      final devName = state.activeDevice?.displayName ?? '我的电脑';
      final projName = state.activeSession?.projectName ?? '进行中';
      final ok = await _services.liveActivity.startOrUpdate(
        LiveActivitySummary(
          taskId: 'verdor-mobile-live',
          daemonId: state.activeDeviceId,
          sessionId: state.activeSessionId,
          title: '$devName · $projName',
          detail: '智能体正在远端电脑持续执行任务',
          badgeLabel: '运行中',
        ),
      );
      _updateState((s) => s.copyWith(nativeLiveActivityActive: ok));
      return;
    }
    await _services.liveActivity.end('verdor-mobile-live');
    _updateState((s) => s.copyWith(nativeLiveActivityActive: false));
  }

  /// 发送用户消息到远端电脑真实执行（0ms 乐观渲染 + 乱序安全收敛，Q-11 / Q-18）。
  Future<void> sendUserMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return;
    }
    final repo = _sessionRepo;
    if (repo == null) {
      _updateState((s) => s.copyWith(connectionError: '尚未连接远端电脑，无法发送消息。'));
      return;
    }

    var targetSessionId = state.activeSessionId;
    if (targetSessionId.isEmpty || targetSessionId == 'new') {
      final createdId = await createNewSession();
      if (createdId == null) {
        return;
      }
      targetSessionId = createdId;
    }

    final cmdId = 'mob-${DateTime.now().microsecondsSinceEpoch}';
    final prevActiveTurnRunning = state.activeTurnRunning;
    final optimisticSeq = TimelineReducer.latestSeq(state.timeline) + 1;
    final optimisticItem = UserMessageItem(
      seq: optimisticSeq,
      id: cmdId,
      text: trimmed,
    );

    // 发送前 0ms 乐观上屏用户消息，并将目标会话从 WAITING_ASYNC 切换为 ACTIVE，
    // 绝不在 ACK 回来后再覆写时间线或复活已被 Watch 流先结算的回合（Q-18）。
    _updateState(
      (s) => s.copyWith(
        isSendingPrompt: true,
        activeTurnRunning: true,
        clearConnectionError: true,
        timeline: TimelineReducer.merge(s.timeline, <TimelineItem>[
          optimisticItem,
        ]),
        sessions: _withSessionWaitingAsync(
          s.sessions,
          targetSessionId,
          waitingAsync: false,
          isRunningOverride: true,
        ),
      ),
    );

    void rollbackOptimisticIfUncommitted({String? errorMessage}) {
      _updateState((s) {
        if (s.activeSessionId != targetSessionId) {
          return s.copyWith(
            isSendingPrompt: false,
            connectionError: errorMessage,
          );
        }
        final hasUncommittedOptimistic = s.timeline.any(
          (item) =>
              item is UserMessageItem &&
              item.id == cmdId &&
              item.seq == optimisticSeq,
        );
        if (!hasUncommittedOptimistic) {
          return s.copyWith(
            isSendingPrompt: false,
            connectionError: errorMessage,
          );
        }
        final remaining = s.timeline
            .where((item) => item.id != cmdId)
            .toList(growable: false);
        return s.copyWith(
          isSendingPrompt: false,
          activeTurnRunning: prevActiveTurnRunning,
          timeline: remaining,
          connectionError: errorMessage,
        );
      });
    }

    try {
      final ack = await repo.submitPrompt(
        sessionId: targetSessionId,
        clientCmdId: cmdId,
        prompt: trimmed,
      );
      if (ack.status == commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        rollbackOptimisticIfUncommitted(
          errorMessage: ack.message.isNotEmpty ? ack.message : '远端电脑拒绝了本次发送请求。',
        );
        return;
      }
      final isQueued =
          ack.disposition ==
              sessionv1.DeliveryDisposition.DELIVERY_DISPOSITION_QUEUED ||
          ack.disposition ==
              sessionv1
                  .DeliveryDisposition
                  .DELIVERY_DISPOSITION_WAITING_BOUNDARY ||
          ack.disposition ==
              sessionv1
                  .DeliveryDisposition
                  .DELIVERY_DISPOSITION_WAITING_APPROVAL ||
          ack.disposition ==
              sessionv1.DeliveryDisposition.DELIVERY_DISPOSITION_INTERRUPTING;
      if (isQueued) {
        rollbackOptimisticIfUncommitted();
        return;
      }
      // STARTED / STEERING / 兼容旧版未设 disposition：保留已上屏（或已被 Watch 帧升级/结算）的时间线，
      // 仅结束发送中标志，绝不再次追加气泡或覆写 activeTurnRunning。
      _updateState((s) => s.copyWith(isSendingPrompt: false));
    } catch (e) {
      rollbackOptimisticIfUncommitted(errorMessage: '发送指令失败：$e');
    }
  }

  /// 对指定待决审批项执行真实生物识别（按需）+ `ResolveApprovalCommand` 裁决。
  Future<void> decideApproval(
    String approvalId, {
    required bool allow,
    bool allowAlways = false,
  }) async {
    final repo = activeSessionRepo;
    PendingApproval? target;
    for (final a in state.approvals) {
      if (a.approvalId == approvalId) {
        target = a;
        break;
      }
    }
    if (target == null) {
      return;
    }

    if (allow &&
        target.requiresBiometric &&
        ref.read(mobilePreferencesProvider).biometricRequiredForHighRisk) {
      final canBio = await _services.biometric.canAuthenticate();
      if (canBio) {
        final passed = await _services.biometric.authenticate(
          reason: '确认允许在「${target.deviceName}」执行：${target.title}',
        );
        if (!passed) {
          _updateState((s) => s.copyWith(connectionError: '未通过身份验证，已保持待确认状态。'));
          return;
        }
      }
    }

    final previous = state.approvals;
    _updateState(
      (s) => s.copyWith(
        approvals: ApprovalCoordinator.applyLocalDecision(
          state.approvals,
          approvalId: approvalId,
          allow: allow,
        ),
      ),
    );

    if (repo == null) {
      return;
    }
    try {
      final ack = await repo.resolveApproval(
        sessionId: target.sessionId,
        clientCmdId: 'appr-${DateTime.now().microsecondsSinceEpoch}',
        approvalId: approvalId,
        allow: allow,
        allowAlways: target.disallowAllowAlways ? false : allowAlways,
      );
      if (ack.status ==
          commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        _updateState(
          (s) => s.copyWith(
            approvals: previous,
            connectionError: _formatApprovalRejectedMessage(
              '提交审批裁决',
              ack.message,
            ),
          ),
        );
        unawaited(syncLiveActivity());
        return;
      }
      if (ack.status ==
          commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ALREADY_RESOLVED) {
        _updateState(
          (s) => s.copyWith(
            approvals: _convergeAlreadyResolvedApproval(
              s.approvals,
              approvalId: approvalId,
            ),
          ),
        );
        unawaited(syncLiveActivity());
      }
    } on grpc.GrpcError catch (err) {
      _updateState(
        (s) => s.copyWith(
          approvals: previous,
          connectionError: formatActionFailureForUser(
            '提交审批裁决',
            grpcStatusCode: err.code,
            rawMessage: err.message,
          ),
        ),
      );
      unawaited(syncLiveActivity());
    } catch (e) {
      _updateState(
        (s) => s.copyWith(
          approvals: previous,
          connectionError: formatActionFailureForUser(
            '提交审批裁决',
            rawMessage: e.toString(),
          ),
        ),
      );
      unawaited(syncLiveActivity());
    }
  }

  /// 解析目标会话 [targetSessionId] 当前已知的跨渠道运行段序号（`expected_segment_id`）。
  ///
  /// 当目标即为当前活跃会话时取 [MobileWorkspaceState.activeSegmentId]（若为 `0` 则回退检索列表项）；
  /// 否则在 [MobileWorkspaceState.sessions] 中查找匹配 `sessionId` 的 `activeSegmentId`，未命中返回 `0`。
  int resolveExpectedSegmentId(String targetSessionId) {
    final trimmed = targetSessionId.trim();
    if (trimmed.isEmpty) {
      return 0;
    }
    if (trimmed == state.activeSessionId && state.activeSegmentId > 0) {
      return state.activeSegmentId;
    }
    for (final s in state.sessions) {
      if (s.sessionId == trimmed) {
        return s.activeSegmentId;
      }
    }
    return trimmed == state.activeSessionId ? state.activeSegmentId : 0;
  }

  /// 对阻塞式交互问答、Pi 提示或 ACP Elicitation 执行 6 类编码矩阵提交（保留高危工具生物识别保护）。
  Future<void> submitStructuredApproval(
    String approvalId,
    EncodedApprovalResolution resolution,
  ) async {
    final repo = activeSessionRepo;
    PendingApproval? target;
    for (final a in state.approvals) {
      if (a.approvalId == approvalId) {
        target = a;
        break;
      }
    }
    if (target == null) {
      return;
    }

    if (resolution.allow &&
        target.requiresBiometric &&
        ref.read(mobilePreferencesProvider).biometricRequiredForHighRisk) {
      final canBio = await _services.biometric.canAuthenticate();
      if (canBio) {
        final passed = await _services.biometric.authenticate(
          reason: '确认允许在「${target.deviceName}」执行：${target.title}',
        );
        if (!passed) {
          _updateState((s) => s.copyWith(connectionError: '未通过身份验证，已保持待确认状态。'));
          return;
        }
      }
    }

    final previous = state.approvals;
    _updateState(
      (s) => s.copyWith(
        approvals: ApprovalCoordinator.applyLocalDecision(
          state.approvals,
          approvalId: approvalId,
          allow: resolution.allow,
        ),
      ),
    );
    unawaited(syncLiveActivity());

    if (repo == null) {
      return;
    }
    try {
      final ack = await repo.resolveApprovalDetailed(
        sessionId: target.sessionId,
        clientCmdId: 'appr-${DateTime.now().microsecondsSinceEpoch}',
        approvalId: approvalId,
        allow: resolution.allow,
        allowAlways: target.disallowAllowAlways
            ? false
            : resolution.allowAlways,
        updatedInputJson: resolution.updatedInputJson,
        selectedValue: resolution.selectedValue,
        reason: resolution.reason,
        expectedSegmentId: resolveExpectedSegmentId(target.sessionId),
      );
      if (ack.status ==
          commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        _updateState(
          (s) => s.copyWith(
            approvals: previous,
            connectionError: _formatApprovalRejectedMessage(
              '提交问答或审批',
              ack.message,
            ),
          ),
        );
        unawaited(syncLiveActivity());
        return;
      }
      if (ack.status ==
          commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ALREADY_RESOLVED) {
        _updateState(
          (s) => s.copyWith(
            approvals: _convergeAlreadyResolvedApproval(
              s.approvals,
              approvalId: approvalId,
            ),
          ),
        );
        unawaited(syncLiveActivity());
      }
    } on grpc.GrpcError catch (err) {
      _updateState(
        (s) => s.copyWith(
          approvals: previous,
          connectionError: formatActionFailureForUser(
            '提交问答或审批',
            grpcStatusCode: err.code,
            rawMessage: err.message,
          ),
        ),
      );
      unawaited(syncLiveActivity());
    } catch (e) {
      _updateState(
        (s) => s.copyWith(
          approvals: previous,
          connectionError: formatActionFailureForUser(
            '提交问答或审批',
            rawMessage: e.toString(),
          ),
        ),
      );
      unawaited(syncLiveActivity());
    }
  }

  /// 校验并调起系统默认浏览器打开 ACP `elicitation_url` 外部授权页（返回 `true` 后才解锁确认按钮）。
  Future<bool> openElicitationExternalUrl(String rawUrl) async {
    final parsed = AskQuestionCodec.parseElicitationUrl(rawUrl);
    if (!parsed.isValidHttp) {
      _updateState((s) => s.copyWith(connectionError: '外部授权链接协议不受信任，已拦截打开。'));
      return false;
    }
    try {
      final launched = await _services.systemLink.openExternalUrl(
        parsed.normalizedUrl,
      );
      if (!launched) {
        _updateState(
          (s) => s.copyWith(connectionError: '未能唤起系统浏览器，请检查系统默认浏览器设置。'),
        );
      }
      return launched;
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '打开外部授权链接失败：$e'));
      return false;
    }
  }

  /// 提交非阻塞回合结束型 `ask_question` 回答（轨道 B：走 `DELIVERY_INTENT_REPLY` + `reply_to_question_id`）。
  Future<void> submitTurnQuestionReply({
    required PendingTurnAskQuestion question,
    required AskQuestionSubmission submission,
  }) async {
    final repo = _sessionRepo;
    final targetSid = question.sessionId.isNotEmpty
        ? question.sessionId
        : state.activeSessionId;
    if (repo == null || targetSid.isEmpty) {
      _updateState((s) => s.copyWith(connectionError: '尚未连接远端电脑，无法提交回答。'));
      return;
    }

    final cmdId = 'qrep-${DateTime.now().microsecondsSinceEpoch}';
    final prevQuestion = state.pendingTurnQuestion;
    final prevRunning = state.activeTurnRunning;
    final optimisticSeq = TimelineReducer.latestSeq(state.timeline) + 1;
    final optimisticItem = UserMessageItem(
      seq: optimisticSeq,
      id: cmdId,
      text: submission.replyPrompt,
    );

    _updateState(
      (s) => s.copyWith(
        isSendingPrompt: true,
        activeTurnRunning: true,
        clearPendingTurnQuestion: true,
        clearConnectionError: true,
        timeline: TimelineReducer.merge(s.timeline, <TimelineItem>[
          optimisticItem,
        ]),
      ),
    );

    try {
      final ack = await repo.deliverTurn(
        sessionId: targetSid,
        clientCmdId: cmdId,
        prompt: submission.replyPrompt,
        intent: MobileDeliveryIntent.reply,
        isDecisionReply: true,
        replyToQuestionId: question.toolCallId,
        expectedSegmentId: state.activeSegmentId,
      );
      if (ack.status == commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        _updateState(
          (s) => s.copyWith(
            isSendingPrompt: false,
            activeTurnRunning: prevRunning,
            pendingTurnQuestion: prevQuestion,
            timeline: s.timeline
                .where((it) => it.id != cmdId)
                .toList(growable: false),
            connectionError: ack.message.isNotEmpty
                ? ack.message
                : '远端电脑未能接收问答回复。',
          ),
        );
        return;
      }
      _updateState((s) => s.copyWith(isSendingPrompt: false));
    } catch (e) {
      _updateState(
        (s) => s.copyWith(
          isSendingPrompt: false,
          activeTurnRunning: prevRunning,
          pendingTurnQuestion: prevQuestion,
          timeline: s.timeline
              .where((it) => it.id != cmdId)
              .toList(growable: false),
          connectionError: '提交问答回复失败：$e',
        ),
      );
    }
  }

  /// 批准或拒绝插件宿主写操作审批请求（`PluginService.ResolvePluginApproval`）。
  Future<void> decidePluginApproval(
    String approvalId, {
    required bool approve,
    String reason = '',
  }) async {
    final pluginRepo = _pluginRepo;
    PendingPluginApproval? target;
    for (final item in state.pluginApprovals) {
      if (item.approvalId == approvalId) {
        target = item;
        break;
      }
    }
    if (target == null) {
      return;
    }

    final previous = state.pluginApprovals;
    final optimistic = target.copyWith(
      lifecycle: approve
          ? PluginApprovalLifecycle.approved
          : PluginApprovalLifecycle.denied,
      reason: reason.isNotEmpty ? reason : target.reason,
      resolvedAtMs: _nowMs(),
    );
    _updateState(
      (s) => s.copyWith(
        pluginApprovals: PluginApprovalCoordinator.upsert(
          s.pluginApprovals,
          optimistic,
        ),
      ),
    );
    unawaited(syncLiveActivity());

    if (pluginRepo == null) {
      return;
    }
    try {
      final settled = await pluginRepo.resolvePluginApproval(
        approvalId: approvalId,
        approve: approve,
        reason: reason,
      );
      _updateState(
        (s) => s.copyWith(
          pluginApprovals: PluginApprovalCoordinator.upsert(
            s.pluginApprovals,
            settled,
          ),
        ),
      );
    } catch (e) {
      _updateState(
        (s) => s.copyWith(
          pluginApprovals: previous,
          connectionError: '处理扩展操作确认失败：$e',
        ),
      );
    }
  }

  /// 刷新真实工作区状态（Git Diff、当前目录文件列表、后台任务与交互终端流）。
  Future<void> loadWorkspaceInspector() async {
    final ws = _workspaceRepo;
    final root = state.activeWorkspaceRoot;
    if (ws == null || root.isEmpty) {
      return;
    }

    _updateState((s) => s.copyWith(inspectorLoading: true));
    try {
      final results = await Future.wait<dynamic>(<Future<dynamic>>[
        ws.getGitStatus(root).catchError((_) => wsv1.GetGitStatusResponse()),
        ws
            .listDirectory(
              workspaceRoot: root,
              relativeDir: state.currentRelativeDir,
            )
            .catchError((_) => const <wsv1.DirectoryEntry>[]),
        ws
            .listBackgroundTasks(
              sessionId: state.activeSessionId,
              workspaceRoot: root,
            )
            .catchError((_) => const <bgv1.BackgroundTaskSummary>[]),
      ]);

      final gitResp = results[0] as wsv1.GetGitStatusResponse;
      final dirEntries = results[1] as List<wsv1.DirectoryEntry>;
      final bgTasks = results[2] as List<bgv1.BackgroundTaskSummary>;

      final diffs = <DiffFileModel>[];
      for (final change in gitResp.changes.take(12)) {
        if (change.isBinary) {
          diffs.add(
            DiffFileModel(
              fileName: change.path.split('/').last,
              relativePath: change.path,
              additions: change.additions,
              deletions: change.deletions,
              lines: const <DiffLineModel>[],
            ),
          );
          continue;
        }
        try {
          diffs.add(
            await ws.getFileDiff(
              workspaceRoot: root,
              relativePath: change.path,
            ),
          );
        } catch (_) {}
      }

      final liveCards = bgTasks
          .map((t) {
            final (statusLabel, pct) = switch (t.status) {
              commonv1.TaskStatus.TASK_STATUS_RUNNING => ('运行中', 65),
              commonv1.TaskStatus.TASK_STATUS_SCHEDULED => ('定时待触发', 25),
              commonv1.TaskStatus.TASK_STATUS_CANCELLED => ('已取消', 100),
              commonv1.TaskStatus.TASK_STATUS_KILLED => ('已终止', 100),
              commonv1.TaskStatus.TASK_STATUS_FAILED => (
                '失败 (${t.exitCode})',
                100,
              ),
              commonv1.TaskStatus.TASK_STATUS_EXITED => (
                t.exitCode == 0 ? '已完成' : '已退出 (${t.exitCode})',
                100,
              ),
              _ => ('状态未知', 0),
            };
            return SduiCardModel(
              id: t.taskId,
              title: t.title.isNotEmpty ? t.title : t.command,
              progressPercent: pct,
              metrics: <SduiMetric>[
                SduiMetric(label: '状态', value: statusLabel),
                SduiMetric(label: '类型', value: t.kind),
              ],
              logLines: <String>[if (t.command.isNotEmpty) '\$ ${t.command}'],
            );
          })
          .toList(growable: false);

      _updateState(
        (s) => s.copyWith(
          inspectorLoading: false,
          changedFiles: diffs,
          directoryEntries: dirEntries,
          liveCards: liveCards,
        ),
      );

      if (bgTasks.isNotEmpty &&
          state.activeTerminalTaskId != bgTasks.first.taskId) {
        _attachTerminalTask(
          bgTasks.first.taskId,
          singleCommandInteractive:
              bgTasks.first.category ==
              bgv1.TaskCategory.TASK_CATEGORY_USER_QUICK_SHELL,
        );
      }
    } catch (e) {
      _updateState(
        (s) => s.copyWith(
          inspectorLoading: false,
          connectionError: '读取工作区信息失败：$e',
        ),
      );
    }
  }

  /// 进入远端工作区子目录或返回上级目录。
  Future<void> browseDirectory(String relativeDir) async {
    final ws = _workspaceRepo;
    final root = state.activeWorkspaceRoot;
    if (ws == null || root.isEmpty) {
      return;
    }
    _updateState(
      (s) => s.copyWith(
        inspectorLoading: true,
        currentRelativeDir: relativeDir,
        clearPreviewFile: true,
      ),
    );
    try {
      final entries = await ws.listDirectory(
        workspaceRoot: root,
        relativeDir: relativeDir,
      );
      _updateState(
        (s) => s.copyWith(inspectorLoading: false, directoryEntries: entries),
      );
    } catch (e) {
      _updateState(
        (s) =>
            s.copyWith(inspectorLoading: false, connectionError: '读取目录失败：$e'),
      );
    }
  }

  /// 读取并预览远端工作区文件正文。
  Future<void> readWorkspaceFile(String relativePath) async {
    final ws = _workspaceRepo;
    final root = state.activeWorkspaceRoot;
    if (ws == null || root.isEmpty) {
      return;
    }
    _updateState((s) => s.copyWith(inspectorLoading: true));
    try {
      final resp = await ws.readWorkspaceFile(
        workspaceRoot: root,
        relativePath: relativePath,
      );
      _updateState(
        (s) => s.copyWith(
          inspectorLoading: false,
          previewFilePath: relativePath,
          previewFileContent: resp.isBinary
              ? '（二进制文件，共 ${resp.totalBytes} 字节）'
              : resp.textContent,
        ),
      );
    } catch (e) {
      _updateState(
        (s) =>
            s.copyWith(inspectorLoading: false, connectionError: '读取文件失败：$e'),
      );
    }
  }

  /// 关闭当前正在预览的文件。
  void closePreviewFile() {
    _updateState((s) => s.copyWith(clearPreviewFile: true));
  }

  /// 在远端电脑新建交互式用户终端并订阅实时输出。
  Future<void> createAndAttachTerminal() async {
    final ws = _workspaceRepo;
    final root = state.activeWorkspaceRoot;
    if (ws == null || root.isEmpty) {
      return;
    }
    try {
      final task = await ws.createUserTerminal(workspaceRoot: root);
      _updateState(
        (s) => s.copyWith(terminalLines: <String>['[已开启远端终端 ${task.title}]']),
      );
      _attachTerminalTask(task.taskId);
      await loadWorkspaceInspector();
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '打开远端终端失败：$e'));
    }
  }

  /// 向当前挂载的远端交互终端发送命令行指令（自动补回车）。
  Future<void> sendTerminalCommand(String command) async {
    final ws = _workspaceRepo;
    final taskId = state.activeTerminalTaskId;
    if (ws == null || taskId == null || command.trim().isEmpty) {
      return;
    }
    try {
      await ws.writePtyInput(taskId: taskId, input: '$command\n');
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '发送终端命令失败：$e'));
    }
  }

  /// 向当前挂载的远端交互终端发送原始控制字符或字节序列（如 `\x03`、`Tab`、方向键）。
  Future<void> sendRawTerminalInput(String rawSequence) async {
    final ws = _workspaceRepo;
    final taskId = state.activeTerminalTaskId;
    if (ws == null || taskId == null || rawSequence.isEmpty) {
      return;
    }
    try {
      await ws.writePtyInput(taskId: taskId, input: rawSequence);
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '发送终端按键失败：$e'));
    }
  }

  /// 从对话内的 Shell 代码块在远端电脑直接运行单条命令，并切换至右翼单命令交互终端视图（`design/0104`）。
  Future<String?> runQuickShellFromCodeBlock({
    required String command,
    String shellHint = '',
    String workingDir = '',
    String sourceMessageId = '',
    int sourceBlockIndex = 0,
    bool attachTerminal = true,
  }) async {
    final trimmed = command.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    if (!state.supportsQuickShell) {
      _updateState(
        (s) => s.copyWith(connectionError: '当前连接的电脑端暂不支持快捷运行命令，请升级电脑端后重试。'),
      );
      return null;
    }
    final ws = _workspaceRepo;
    if (ws == null) {
      _updateState((s) => s.copyWith(connectionError: '请先连接在线电脑后再运行命令。'));
      return null;
    }
    final root = state.activeWorkspaceRoot.trim();
    final effectiveCwd = workingDir.trim().isNotEmpty
        ? workingDir.trim()
        : root;
    try {
      final task = await ws.runQuickShell(
        sessionId: state.activeSessionId,
        workspaceRoot: root,
        workingDir: effectiveCwd,
        command: trimmed,
        shellHint: shellHint.trim(),
        source: bgv1.QuickShellSource.QUICK_SHELL_SOURCE_CODE_BLOCK,
        sourceMessageId: sourceMessageId.trim(),
        sourceBlockIndex: sourceBlockIndex,
      );
      if (attachTerminal && task.taskId.isNotEmpty) {
        openQuickShellInTerminal(task.taskId, command: trimmed);
      }
      return task.taskId;
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '运行代码块命令失败：$e'));
      return null;
    }
  }

  /// 从输入舱「终端直跑」模式（`!` / `！`）向当前会话派发单命令 PTY 执行（`design/0104`）。
  Future<bool> runQuickShellFromComposer({
    required String command,
    required bool autoContinueAi,
    String workingDir = '',
    String shellHint = '',
  }) async {
    final trimmed = command.trim();
    if (trimmed.isEmpty) {
      return false;
    }
    if (!state.supportsQuickShell) {
      _updateState(
        (s) => s.copyWith(connectionError: '当前连接的电脑端暂不支持终端直跑，请升级电脑端后重试。'),
      );
      return false;
    }
    final repo = _sessionRepo;
    var targetSid = state.activeSessionId;
    if (repo == null) {
      _updateState((s) => s.copyWith(connectionError: '尚未连接远端电脑，无法运行命令。'));
      return false;
    }
    if (targetSid.isEmpty || targetSid == 'new') {
      final created = await createNewSession();
      if (created == null || created.isEmpty) {
        return false;
      }
      targetSid = created;
    }
    final root = state.activeWorkspaceRoot.trim();
    final effectiveCwd = workingDir.trim().isNotEmpty
        ? workingDir.trim()
        : root;
    try {
      final ack = await repo.runQuickShell(
        sessionId: targetSid,
        clientCmdId: 'qsh-${DateTime.now().microsecondsSinceEpoch}',
        command: trimmed,
        workingDir: effectiveCwd,
        workspaceRoot: root,
        shellHint: shellHint.trim(),
        source: bgv1.QuickShellSource.QUICK_SHELL_SOURCE_MOBILE,
        autoContinueAi: autoContinueAi,
        expectedSegmentId: resolveExpectedSegmentId(targetSid),
      );
      if (ack.status == commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        _updateState(
          (s) => s.copyWith(
            connectionError: ack.message.trim().isNotEmpty
                ? ack.message.trim()
                : '当前状态下暂无法运行该命令。',
          ),
        );
        return false;
      }
      return true;
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '启动终端直跑失败：$e'));
      return false;
    }
  }

  /// 将已结束或运行中的快捷终端任务结果接续交由助手分析（`design/0104`）。
  Future<bool> continueQuickShell({
    required String taskId,
    String userNote = '',
    bool detachIfRunning = false,
  }) async {
    final trimmedTaskId = taskId.trim();
    final repo = _sessionRepo;
    final sid = state.activeSessionId;
    if (repo == null || sid.isEmpty || trimmedTaskId.isEmpty) {
      return false;
    }
    try {
      final ack = await repo.continueQuickShell(
        sessionId: sid,
        clientCmdId: 'qsh-cont-${DateTime.now().microsecondsSinceEpoch}',
        taskId: trimmedTaskId,
        userNote: userNote.trim(),
        detachIfRunning: detachIfRunning,
        expectedSegmentId: resolveExpectedSegmentId(sid),
      );
      if (ack.status == commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        _updateState(
          (s) => s.copyWith(
            connectionError: ack.message.trim().isNotEmpty
                ? ack.message.trim()
                : '当前无法将该命令结果交给助手继续回答。',
          ),
        );
        return false;
      }
      return true;
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '让助手继续回答失败：$e'));
      return false;
    }
  }

  /// 停止正在运行的快捷终端任务。
  Future<bool> stopQuickShellTask(String taskId, {bool force = false}) async {
    final trimmedTaskId = taskId.trim();
    final ws = _workspaceRepo;
    if (ws == null || trimmedTaskId.isEmpty) {
      return false;
    }
    try {
      return await ws.stopQuickShellTask(taskId: trimmedTaskId, force: force);
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '停止命令失败：$e'));
      return false;
    }
  }

  /// 按需读取快捷终端清洗后的纯文本日志片段（供移动端溯源或调试使用）。
  Future<QuickShellTranscriptSnapshot?> getQuickShellTranscript({
    required String taskId,
    int startLine = 0,
    int endLine = 0,
    int tailLines = 0,
    String grep = '',
    int contextLines = 0,
    int maxBytes = 0,
  }) async {
    final ws = _workspaceRepo;
    final trimmedTaskId = taskId.trim();
    if (ws == null || trimmedTaskId.isEmpty) {
      return null;
    }
    try {
      return await ws.getQuickShellTranscript(
        taskId: trimmedTaskId,
        startLine: startLine,
        endLine: endLine,
        tailLines: tailLines,
        grep: grep,
        contextLines: contextLines,
        maxBytes: maxBytes,
      );
    } catch (_) {
      return null;
    }
  }

  /// 将指定快捷终端任务挂载至右翼单命令交互终端，并请求聚焦至「终端」分栏。
  void openQuickShellInTerminal(String taskId, {String command = ''}) {
    final trimmedTaskId = taskId.trim();
    if (trimmedTaskId.isEmpty) {
      return;
    }
    _attachTerminalTask(
      trimmedTaskId,
      singleCommandInteractive: true,
      focusTerminalTab: true,
      bannerLines: command.trim().isNotEmpty
          ? <String>['\$ ${command.trim()}']
          : const <String>[],
    );
  }

  /// 执行真实三模态会话/工作区回退。
  Future<void> rollbackSession(RollbackMode mode, {int steps = 1}) async {
    await rollbackToCheckpoint(mode: mode, steps: steps);
  }

  /// 按 `oldestMessageSeq` 游标向上分页拉取更早历史消息（单飞防抖、严格去重且零视口跳动）。
  Future<void> loadOlderMessages({int limit = 40}) async {
    final repo = _sessionRepo;
    final sid = state.activeSessionId;
    if (repo == null ||
        sid.isEmpty ||
        state.isLoadingOlderMessages ||
        !state.hasMoreHistory ||
        state.oldestMessageSeq <= 1) {
      return;
    }
    final cursorSeq = state.oldestMessageSeq;
    _updateState((s) => s.copyWith(isLoadingOlderMessages: true));
    try {
      final page = await repo.listSessionMessages(
        sessionId: sid,
        beforeSeq: cursorSeq,
        limit: limit,
      );
      if (_disposed || !ref.mounted || state.activeSessionId != sid) {
        return;
      }
      final existingMainIds = state.timeline.map((e) => e.id).toSet();
      final dedupedOlder = page.items
          .where((it) => it.seq < cursorSeq && !existingMainIds.contains(it.id))
          .toList(growable: false);
      final nextOlder = TimelineReducer.merge(
        dedupedOlder,
        state.olderTimeline,
      );
      final resolvedOldest = page.oldestSeq > 0
          ? page.oldestSeq
          : (nextOlder.isNotEmpty ? nextOlder.first.seq : cursorSeq);
      final progressed = resolvedOldest > 0 && resolvedOldest < cursorSeq;
      _updateState(
        (s) => s.copyWith(
          isLoadingOlderMessages: false,
          olderTimeline: nextOlder,
          hasMoreHistory: page.hasMore && progressed && resolvedOldest > 1,
          oldestMessageSeq: progressed ? resolvedOldest : cursorSeq,
        ),
      );
    } catch (e) {
      if (ref.mounted && state.activeSessionId == sid) {
        _updateState(
          (s) => s.copyWith(
            isLoadingOlderMessages: false,
            connectionError: '加载更早对话记录失败：$e',
          ),
        );
      }
    }
  }

  /// 拉取当前会话完整检查点清单、变更文件统计与外部手改漂移标记（`ListTurnCheckpoints`）。
  Future<SessionCheckpointsSnapshot?> inspectActiveCheckpoints() async {
    final repo = _sessionRepo;
    final sid = state.activeSessionId;
    if (repo == null || sid.isEmpty) {
      return null;
    }
    _updateState((s) => s.copyWith(isLoadingCheckpoints: true));
    try {
      final snap = await repo.inspectTurnCheckpoints(
        sessionId: sid,
        includeFileList: true,
      );
      if (ref.mounted && state.activeSessionId == sid) {
        _updateState(
          (s) => s.copyWith(
            isLoadingCheckpoints: false,
            checkpointsSnapshot: snap,
          ),
        );
      }
      return snap;
    } catch (e) {
      if (ref.mounted) {
        _updateState(
          (s) => s.copyWith(
            isLoadingCheckpoints: false,
            connectionError: '读取回退检查点失败：$e',
          ),
        );
      }
      return null;
    }
  }

  /// 按 `(turnId, mountKey, relativePath)` 按需拉取并缓存检查点内单文件 Unified Diff。
  Future<CheckpointFileDiffPreview?> loadCheckpointFileDiff({
    required String turnId,
    required String mountKey,
    required String relativePath,
  }) async {
    final repo = _sessionRepo;
    final sid = state.activeSessionId;
    if (repo == null || sid.isEmpty) {
      return null;
    }
    final cacheKey = '$turnId|$mountKey|$relativePath';
    final cached = state.checkpointDiffPreviews[cacheKey];
    if (cached != null) {
      return cached;
    }
    try {
      final preview = await repo.getTurnCheckpointDiff(
        sessionId: sid,
        turnId: turnId,
        mountKey: mountKey,
        relativePath: relativePath,
      );
      if (ref.mounted && state.activeSessionId == sid) {
        _updateState(
          (s) => s.copyWith(
            checkpointDiffPreviews: <String, CheckpointFileDiffPreview>{
              ...s.checkpointDiffPreviews,
              cacheKey: preview,
            },
          ),
        );
      }
      return preview;
    } catch (e) {
      if (ref.mounted) {
        _updateState((s) => s.copyWith(connectionError: '读取检查点文件差异失败：$e'));
      }
      return null;
    }
  }

  /// 执行指定检查点 `targetTurnId` 或步数的三模态回退，并将 `restored_prompt` 自动回填至输入框。
  Future<void> rollbackToCheckpoint({
    String targetTurnId = '',
    int steps = 1,
    required RollbackMode mode,
    bool force = false,
  }) async {
    final repo = _sessionRepo;
    final sessionId = state.activeSessionId;
    if (repo == null || sessionId.isEmpty) {
      return;
    }
    _updateState((s) => s.copyWith(isSendingPrompt: true));
    try {
      final resp = await repo.rollbackSessionDetailed(
        sessionId: sessionId,
        targetTurnId: targetTurnId,
        steps: steps,
        mode: mode,
        force: force,
      );
      if (resp.restoredPrompt.trim().isNotEmpty ||
          resp.restoredMentions.isNotEmpty) {
        injectRestoredComposerDraft(
          prompt: resp.restoredPrompt,
          mentions: resp.restoredMentions,
        );
      }
      _updateState(
        (s) => s.copyWith(
          isSendingPrompt: false,
          undoCount: resp.hasSession() ? resp.session.undoCount : s.undoCount,
          redoCount: resp.hasSession() ? resp.session.redoCount : s.redoCount,
        ),
      );
      await selectSession(sessionId);
    } catch (e) {
      _updateState(
        (s) => s.copyWith(isSendingPrompt: false, connectionError: '执行回退失败：$e'),
      );
    }
  }

  /// 恢复上一次被回退的对话与工作区变更（对称 `SessionService.RedoSession` / `/redo`）。
  Future<void> redoLastRollback({int steps = 1}) async {
    final repo = _sessionRepo;
    final sessionId = state.activeSessionId;
    if (repo == null || sessionId.isEmpty) {
      return;
    }
    _updateState((s) => s.copyWith(isSendingPrompt: true));
    try {
      final resp = await repo.redoSession(sessionId: sessionId, steps: steps);
      _updateState(
        (s) => s.copyWith(
          isSendingPrompt: false,
          undoCount: resp.hasSession() ? resp.session.undoCount : s.undoCount,
          redoCount: resp.hasSession() ? resp.session.redoCount : s.redoCount,
          lastRecoveryBanner: '已恢复上一次回退的对话进度',
        ),
      );
      await selectSession(sessionId);
    } catch (e) {
      _updateState(
        (s) =>
            s.copyWith(isSendingPrompt: false, connectionError: '恢复回退失败：$e'),
      );
    }
  }

  /// 向输入舱注入撤回或回退返还的文本草稿与附件，触发输入控件无损回填。
  void injectRestoredComposerDraft({
    String? prompt,
    List<String> mentions = const <String>[],
    List<ComposerAttachmentDraft> attachments =
        const <ComposerAttachmentDraft>[],
  }) {
    var effectivePrompt = (prompt ?? '').trim();
    for (final m in mentions) {
      final token = '@${m.trim()}';
      if (m.trim().isNotEmpty && !effectivePrompt.contains(token)) {
        effectivePrompt = effectivePrompt.isEmpty
            ? token
            : '$effectivePrompt $token';
      }
    }
    _updateState(
      (s) => s.copyWith(
        restoredComposerPrompt: effectivePrompt.isNotEmpty
            ? effectivePrompt
            : null,
        clearRestoredComposerPrompt: effectivePrompt.isEmpty,
        restoredComposerAttachments:
            List<ComposerAttachmentDraft>.unmodifiable(attachments),
        restoredDraftRevision: s.restoredDraftRevision + 1,
      ),
    );
  }

  /// 输入舱完成草稿回填后清理一次性回填槽位。
  void consumeRestoredComposerDraft() {
    _updateState(
      (s) => s.copyWith(
        clearRestoredComposerPrompt: true,
        restoredComposerAttachments: const <ComposerAttachmentDraft>[],
      ),
    );
  }

  /// 按需调用 `WorkspaceService.ReadExternalFile` 读取历史消息附件在远端落盘的高清原图字节（设备隔离 + 32 MiB 有界缓存）。
  Future<Uint8List?> loadExternalImageBytes(String localPath) async {
    final trimmed = localPath.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    final myGen = _connectionGen;
    final cacheKey = '${state.activeDeviceId}|$trimmed';
    final cached = _externalImageCache[cacheKey];
    if (cached != null) {
      return cached;
    }
    final ws = _workspaceRepo;
    if (ws == null) {
      return null;
    }
    try {
      final resp = await ws.readExternalFile(
        path: trimmed,
        allowBinaryImage: true,
      );
      if (_disposed ||
          !ref.mounted ||
          myGen != _connectionGen ||
          resp.binaryData.isEmpty) {
        return null;
      }
      final bytes = Uint8List.fromList(resp.binaryData);
      if (bytes.lengthInBytes <= _maxExternalImageCacheBytes) {
        final prev = _externalImageCache.remove(cacheKey);
        if (prev != null) {
          _externalImageCacheBytes -= prev.lengthInBytes;
        }
        while (_externalImageCache.isNotEmpty &&
            (_externalImageCache.length >= 24 ||
                _externalImageCacheBytes + bytes.lengthInBytes >
                    _maxExternalImageCacheBytes)) {
          final oldestKey = _externalImageCache.keys.first;
          final evicted = _externalImageCache.remove(oldestKey);
          if (evicted != null) {
            _externalImageCacheBytes -= evicted.lengthInBytes;
          }
        }
        if (_externalImageCacheBytes < 0) {
          _externalImageCacheBytes = 0;
        }
        _externalImageCache[cacheKey] = bytes;
        _externalImageCacheBytes += bytes.lengthInBytes;
      }
      return bytes;
    } catch (_) {
      return null;
    }
  }

  Future<void> _syncPendingPluginApprovals({String projectId = ''}) async {
    final pluginRepo = _pluginRepo;
    if (pluginRepo == null) {
      return;
    }
    try {
      final list = await pluginRepo.listPendingPluginApprovals(
        projectId: projectId,
      );
      if (_disposed || !ref.mounted) {
        return;
      }
      _updateState(
        (s) => s.copyWith(
          pluginApprovals: PluginApprovalCoordinator.reconcilePending(
            s.pluginApprovals,
            list,
          ),
        ),
      );
    } catch (_) {}
  }

  /// 应用进入后台或被系统挂起时暂停纯计时器看门狗，防止后台调度冻结引发误杀（`design/0094`）。
  void handleAppBackgrounded() {
    if (_disposed || _isAppBackgrounded) {
      return;
    }
    _isAppBackgrounded = true;
    _cancelNoticeWatchdog();
    _noticeLivenessPolicy.clearHeartbeatIntervalBaseline();
  }

  /// 切回前台时解除后台挂起，并在静默达到 15 秒时先以单飞 `Handshake(5s)` 穿透半开连接黑洞（`design/0094`）。
  Future<void> handleAppResumed() async {
    _isAppBackgrounded = false;
    if (_disposed || !ref.mounted) {
      return;
    }
    final deviceId = state.activeDeviceId;
    if (deviceId.isEmpty) {
      return;
    }
    final gen = _connectionGen;
    final transportAlive =
        _activeConnection != null &&
        _activeConnection!.isTransportAlive &&
        state.connectionStatus == DeviceConnectionStatus.connected &&
        !_isReconnecting;

    if (transportAlive) {
      if (_noticeLivenessPolicy.shouldProbeOnForegroundResume(
        nowMs: _nowMs(),
      )) {
        final probeAlive = await _probeActiveNodeLiveness(
          gen: gen,
          daemonId: deviceId,
        );
        if (_disposed ||
            !ref.mounted ||
            gen != _connectionGen ||
            state.activeDeviceId != deviceId ||
            _isReconnecting ||
            state.connectionStatus != DeviceConnectionStatus.connected) {
          return;
        }
        if (!probeAlive) {
          _cancelNoticeWatchdog();
          _handleActiveTransportDropped(
            gen: gen,
            daemonId: deviceId,
            reason: StateError('Foreground resume liveness probe failed'),
          );
          return;
        }
        _noticeLivenessPolicy.recordProbeSuccess(nowMs: _nowMs());
      }
      _armNoticeSoftWatchdog(gen: gen, daemonId: deviceId);
    }

    final sessionId = state.activeSessionId;
    final timelineLatestSeq = TimelineReducer.latestSeq(state.timeline);
    final localLatestSeq = _lastSessionSeq > timelineLatestSeq
        ? _lastSessionSeq
        : timelineLatestSeq;
    final plan = SessionRecoveryCoordinator.plan(
      localLatestSeq: localLatestSeq,
      transportAlive: transportAlive,
      streamGapReported: false,
    );

    if (plan.mustReconnectTransport) {
      await connectToDevice(deviceId);
      if (!_disposed &&
          ref.mounted &&
          state.connectionStatus == DeviceConnectionStatus.connected) {
        _updateState((s) => s.copyWith(lastRecoveryBanner: '已重新连接电脑并同步进度'));
      }
      return;
    }

    if (sessionId.isNotEmpty && _sessionRepo != null) {
      _updateState(
        (s) => s.copyWith(
          lastRecoveryBanner: plan.kind == RecoveryActionKind.resumeFromSeq
              ? '已自动续传至最新对话进度'
              : '已重新同步完整对话记录',
        ),
      );
      if (plan.kind == RecoveryActionKind.fetchFullSnapshot) {
        await selectSession(sessionId);
      } else {
        _startSessionWatch(sessionId: sessionId, afterSeq: plan.afterSeq);
      }
    }
  }

  /// 关闭切回前台续传提示条。
  void dismissRecoveryBanner() {
    _updateState((s) => s.copyWith(clearRecoveryBanner: true));
  }

  /// 切换高危操作生物识别确认开关（同步收敛至 [mobilePreferencesProvider] 单一偏好真源）。
  Future<void> setBiometricRequired(bool value) async {
    _updateState((s) => s.copyWith(biometricRequiredForHighRisk: value));
    if (ref.read(mobilePreferencesProvider).biometricRequiredForHighRisk !=
        value) {
      await ref
          .read(mobilePreferencesProvider.notifier)
          .setBiometricRequired(value);
    }
    await _persistPrefs();
  }

  /// 切换外观是否跟随系统深浅色。
  Future<void> setFollowSystemTheme(bool value) async {
    _updateState((s) => s.copyWith(followSystemTheme: value));
    await _persistPrefs();
  }

  // ==============================
  // 私有内部流订阅、持久化与生命周期回收
  // ==============================

  Future<void> _handleIncomingDeepLink(String rawUri) async {
    await handleMagicLinkInput(rawUri);
  }

  int _nowMs() =>
      _services.clockMs?.call() ?? DateTime.now().millisecondsSinceEpoch;

  void _cancelNoticeWatchdog() {
    _noticeWatchdogTimer?.cancel();
    _noticeWatchdogTimer = null;
  }

  void _armNoticeSoftWatchdog({required int gen, required String daemonId}) {
    _cancelNoticeWatchdog();
    if (_disposed ||
        !ref.mounted ||
        _isAppBackgrounded ||
        _isReconnecting ||
        gen != _connectionGen ||
        state.activeDeviceId != daemonId ||
        state.connectionStatus != DeviceConnectionStatus.connected) {
      return;
    }
    final delay = _noticeLivenessPolicy.nextSoftTimeoutDelay(nowMs: _nowMs());
    _noticeWatchdogTimer = Timer(delay, () {
      _onNoticeSoftWatchdogTimeout(gen: gen, daemonId: daemonId);
    });
  }

  void _onNoticeSoftWatchdogTimeout({
    required int gen,
    required String daemonId,
  }) {
    _noticeWatchdogTimer = null;
    if (_disposed ||
        !ref.mounted ||
        _isAppBackgrounded ||
        _isReconnecting ||
        gen != _connectionGen ||
        state.activeDeviceId != daemonId ||
        state.connectionStatus != DeviceConnectionStatus.connected) {
      return;
    }

    final nowMs = _nowMs();
    if (_noticeLivenessPolicy.isHardTimeoutExceeded(nowMs: nowMs)) {
      _handleActiveTransportDropped(
        gen: gen,
        daemonId: daemonId,
        reason: StateError('Notice watchdog hard timeout exceeded'),
      );
      return;
    }

    // 挂装硬超时兜底计时器，确保即便软探活异常滞留也在硬上限内拆流重连。
    final hardDelay = _noticeLivenessPolicy.nextHardTimeoutDelay(nowMs: nowMs);
    _noticeWatchdogTimer = Timer(hardDelay, () {
      _noticeWatchdogTimer = null;
      if (_disposed ||
          !ref.mounted ||
          _isAppBackgrounded ||
          _isReconnecting ||
          gen != _connectionGen ||
          state.activeDeviceId != daemonId ||
          state.connectionStatus != DeviceConnectionStatus.connected) {
        return;
      }
      _handleActiveTransportDropped(
        gen: gen,
        daemonId: daemonId,
        reason: StateError('Notice watchdog hard timeout'),
      );
    });

    final probeStartFrameSeq = _noticeFrameSeq;
    unawaited(
      _probeActiveNodeLiveness(gen: gen, daemonId: daemonId).then((alive) {
        if (_disposed ||
            !ref.mounted ||
            gen != _connectionGen ||
            state.activeDeviceId != daemonId ||
            _isReconnecting ||
            state.connectionStatus != DeviceConnectionStatus.connected) {
          return;
        }
        // 探活期间已收到服务端新通知帧，保留新帧重装后的看门狗，不再误判。
        if (_noticeFrameSeq != probeStartFrameSeq) {
          return;
        }
        if (alive) {
          _noticeLivenessPolicy.recordProbeSuccess(nowMs: _nowMs());
          _armNoticeSoftWatchdog(gen: gen, daemonId: daemonId);
          return;
        }
        if (_isAppBackgrounded) {
          _cancelNoticeWatchdog();
          return;
        }
        _cancelNoticeWatchdog();
        _handleActiveTransportDropped(
          gen: gen,
          daemonId: daemonId,
          reason: StateError('Notice watchdog soft probe failed'),
        );
      }),
    );
  }

  Future<bool> _probeActiveNodeLiveness({
    required int gen,
    required String daemonId,
  }) {
    final existing = _inFlightLivenessProbe;
    if (existing != null && _inFlightLivenessProbeGen == gen) {
      return existing;
    }

    final probeFuture = _executeNodeLivenessProbe(gen: gen, daemonId: daemonId);
    _inFlightLivenessProbe = probeFuture;
    _inFlightLivenessProbeGen = gen;
    unawaited(
      probeFuture.whenComplete(() {
        if (identical(_inFlightLivenessProbe, probeFuture)) {
          _inFlightLivenessProbe = null;
          _inFlightLivenessProbeGen = -1;
        }
      }),
    );
    return probeFuture;
  }

  Future<bool> _executeNodeLivenessProbe({
    required int gen,
    required String daemonId,
  }) async {
    final nodeRepo = _nodeRepo;
    if (_disposed ||
        !ref.mounted ||
        gen != _connectionGen ||
        state.activeDeviceId != daemonId ||
        nodeRepo == null) {
      return false;
    }
    try {
      final resp = await nodeRepo.handshake(
        clientId: 'verdor-mobile',
        timeout: _noticeLivenessPolicy.config.probeTimeout,
      );
      if (_disposed ||
          !ref.mounted ||
          gen != _connectionGen ||
          state.activeDeviceId != daemonId) {
        return false;
      }
      _handleObservedDaemonEpoch(resp.daemonEpoch);
      return true;
    } catch (_) {
      return false;
    }
  }

  void _handleObservedDaemonEpoch(String rawEpoch) {
    final epoch = rawEpoch.trim();
    if (epoch.isEmpty) {
      return;
    }
    final changed = _lastDaemonEpoch.isNotEmpty && _lastDaemonEpoch != epoch;
    _lastDaemonEpoch = epoch;
    if (changed) {
      unawaited(_refreshSessionsSilently());
      if (state.activeSessionId.isNotEmpty) {
        unawaited(selectSession(state.activeSessionId));
      }
    }
  }

  void _startNoticeStream({required int gen, required String daemonId}) {
    final noticeRepo = _noticeRepo;
    if (noticeRepo == null) {
      return;
    }
    _cancelNoticeWatchdog();
    _noticeResubscribeTimer?.cancel();
    _noticeResubscribeTimer = null;
    unawaited(_noticeSub?.cancel());
    _armNoticeSoftWatchdog(gen: gen, daemonId: daemonId);
    _noticeSub = noticeRepo
        .watchNotices(afterNoticeId: _lastNoticeId)
        .listen(
          (frame) {
            if (_disposed || !ref.mounted || gen != _connectionGen) {
              return;
            }
            final incomingNoticeId = frame.noticeId.toInt();
            if (incomingNoticeId > _lastNoticeId) {
              _lastNoticeId = incomingNoticeId;
            }
            _noticeFrameSeq++;
            final payloadKind = frame.whichPayload();
            _noticeLivenessPolicy.recordNoticeFrame(
              nowMs: _nowMs(),
              isHeartbeat:
                  payloadKind == noticev1.NoticeFrame_Payload.heartbeat,
            );
            _armNoticeSoftWatchdog(gen: gen, daemonId: daemonId);
            if (!_noticeFrameController.isClosed) {
              _noticeFrameController.add(frame);
            }
            switch (payloadKind) {
              case noticev1.NoticeFrame_Payload.approvalPending:
                _handleApprovalPendingNotice(frame.approvalPending, gen: gen);
              case noticev1.NoticeFrame_Payload.approvalResolved:
                final r = frame.approvalResolved;
                _updateState(
                  (s) => s.copyWith(
                    approvals: ApprovalCoordinator.applyRemoteResolution(
                      state.approvals,
                      approvalId: r.approvalId,
                      resolvedByDevice: r.resolvedByClientId.isNotEmpty
                          ? r.resolvedByClientId
                          : '其他已登录终端',
                    ),
                  ),
                );
                unawaited(syncLiveActivity());
              case noticev1.NoticeFrame_Payload.sessionChanged:
                final sc = frame.sessionChanged;
                if (sc.action == 'runtime_phase_changed' &&
                    sc.sessionId.isNotEmpty) {
                  final waitingAsync =
                      sc.turnStatus ==
                          commonv1.TurnStatus.TURN_STATUS_RUNNING &&
                      sc.foregroundPhase ==
                          commonv1
                              .SessionForegroundPhase
                              .SESSION_FOREGROUND_PHASE_WAITING_ASYNC;
                  _patchSessionWaitingAsync(
                    sc.sessionId,
                    waitingAsync: waitingAsync,
                    isRunningOverride:
                        sc.turnStatus ==
                        commonv1.TurnStatus.TURN_STATUS_RUNNING,
                    updateActiveTurnRunning:
                        sc.sessionId == state.activeSessionId,
                  );
                  break;
                }
                if (sc.action == 'edit_diff_changed') {
                  if (sc.sessionId.isNotEmpty) {
                    _patchSessionEditDiff(
                      sc.sessionId,
                      sc.hasEditDiff() ? sc.editDiff : null,
                    );
                  }
                  break;
                }
                if ((sc.action == 'turn_settled' ||
                        sc.action == 'turn_started') &&
                    sc.sessionId.isNotEmpty &&
                    sc.hasEditDiff()) {
                  _patchSessionEditDiff(sc.sessionId, sc.editDiff);
                }
                unawaited(_refreshSessionsSilently());
              case noticev1.NoticeFrame_Payload.noticeGap:
                unawaited(_refreshSessionsSilently());
                unawaited(
                  _syncPendingPluginApprovals(projectId: state.activeProjectId),
                );
              case noticev1.NoticeFrame_Payload.pluginActionApproval:
                if (frame.pluginActionApproval.hasApproval()) {
                  final mapped = GrpcPluginRepository.mapPluginActionApproval(
                    frame.pluginActionApproval.approval,
                  );
                  _updateState(
                    (s) => s.copyWith(
                      pluginApprovals: PluginApprovalCoordinator.upsert(
                        s.pluginApprovals,
                        mapped,
                      ),
                    ),
                  );
                  unawaited(syncLiveActivity());
                }
              case noticev1.NoticeFrame_Payload.pluginWindowCommand:
                if (!_pluginWindowCommandController.isClosed) {
                  _pluginWindowCommandController.add((
                    daemonId: daemonId,
                    command: GrpcPluginRepository.mapWindowCommandNotice(
                      frame.pluginWindowCommand,
                    ),
                  ));
                }
              case noticev1.NoticeFrame_Payload.heartbeat:
                _handleObservedDaemonEpoch(frame.heartbeat.daemonEpoch);
              case noticev1.NoticeFrame_Payload.workspaceFsChanged:
              case noticev1.NoticeFrame_Payload.backgroundTask:
              case noticev1.NoticeFrame_Payload.daemonStatus:
              case noticev1.NoticeFrame_Payload.pluginStateChanged:
              case noticev1.NoticeFrame_Payload.pluginUiEffect:
              case noticev1.NoticeFrame_Payload.pluginViewPatched:
              case noticev1.NoticeFrame_Payload.repoDescription:
              case noticev1.NoticeFrame_Payload.repoRenameProposal:
              case noticev1.NoticeFrame_Payload.projectTopologyChanged:
              case noticev1.NoticeFrame_Payload.subSessionChanged:
              case noticev1.NoticeFrame_Payload.daemonUpdate:
              case noticev1.NoticeFrame_Payload.quotaThreshold:
              case noticev1.NoticeFrame_Payload.configChanged:
              case noticev1.NoticeFrame_Payload.harnessCatalogChanged:
              case noticev1.NoticeFrame_Payload.repoLibraryChanged:
              case noticev1.NoticeFrame_Payload.browserControlState:
              case noticev1.NoticeFrame_Payload.computerControlState:
              case noticev1.NoticeFrame_Payload.sessionRightSideChanged:
              case noticev1.NoticeFrame_Payload.automationChanged:
              case noticev1.NoticeFrame_Payload.artifactChanged:
              case noticev1.NoticeFrame_Payload.directEndpointsChanged:
              case noticev1.NoticeFrame_Payload.notSet:
                break;
            }
          },
          onError: (Object err) {
            if (_disposed || !ref.mounted || gen != _connectionGen) {
              return;
            }
            _cancelNoticeWatchdog();
            _handleActiveTransportDropped(
              gen: gen,
              daemonId: daemonId,
              reason: err,
            );
          },
          onDone: () {
            if (_disposed || !ref.mounted || gen != _connectionGen) {
              return;
            }
            _cancelNoticeWatchdog();
            if (_activeConnection == null ||
                !_activeConnection!.isTransportAlive) {
              _handleActiveTransportDropped(
                gen: gen,
                daemonId: daemonId,
                reason: StateError('Notice stream ended with dead transport'),
              );
              return;
            }
            // 底层隧道仍健康存活，仅单条通知流正常结束，稍后在现有通道上优雅重订通知流。
            _noticeResubscribeTimer?.cancel();
            _noticeResubscribeTimer = Timer(const Duration(seconds: 2), () {
              if (_disposed ||
                  !ref.mounted ||
                  gen != _connectionGen ||
                  state.connectionStatus != DeviceConnectionStatus.connected) {
                return;
              }
              _noticeLivenessPolicy.clearHeartbeatIntervalBaseline();
              _startNoticeStream(gen: gen, daemonId: daemonId);
            });
          },
          cancelOnError: true,
        );
  }

  void _startSessionWatch({
    required String sessionId,
    required int afterSeq,
    int? selectGen,
  }) {
    final repo = _sessionRepo;
    if (repo == null) {
      return;
    }
    final gen = _connectionGen;
    final activeSelectGen = selectGen ?? _sessionSelectGen;
    final daemonId = state.activeDeviceId;
    _sessionResubscribeTimer?.cancel();
    _sessionResubscribeTimer = null;
    unawaited(_sessionWatchSub?.cancel());
    _sessionWatchSub = repo
        .watchSession(sessionId: sessionId, afterSeq: afterSeq)
        .listen(
          (frame) {
            if (gen != _connectionGen ||
                activeSelectGen != _sessionSelectGen ||
                state.activeSessionId != sessionId) {
              return;
            }
            _applySessionFrame(sessionId, frame);
          },
          onError: (Object err) {
            if (_disposed ||
                !ref.mounted ||
                gen != _connectionGen ||
                activeSelectGen != _sessionSelectGen) {
              return;
            }
            if (err is VerdorError && err.kind == VerdorErrorKind.streamGap) {
              unawaited(selectSession(sessionId));
              return;
            }
            _handleActiveTransportDropped(
              gen: gen,
              daemonId: daemonId,
              reason: err,
            );
          },
          onDone: () {
            if (_disposed ||
                !ref.mounted ||
                gen != _connectionGen ||
                activeSelectGen != _sessionSelectGen ||
                state.activeSessionId != sessionId) {
              return;
            }
            if (_activeConnection == null ||
                !_activeConnection!.isTransportAlive) {
              _handleActiveTransportDropped(
                gen: gen,
                daemonId: daemonId,
                reason: StateError(
                  'Session watch stream closed with dead transport',
                ),
              );
              return;
            }
            // 底层隧道仍存活但服务端主动结束了单条流，短暂退避后按 _lastSessionSeq 续订。
            _sessionResubscribeTimer = Timer(
              const Duration(milliseconds: 500),
              () {
                if (_disposed ||
                    !ref.mounted ||
                    gen != _connectionGen ||
                    activeSelectGen != _sessionSelectGen ||
                    state.activeSessionId != sessionId ||
                    state.connectionStatus !=
                        DeviceConnectionStatus.connected) {
                  return;
                }
                _startSessionWatch(
                  sessionId: sessionId,
                  afterSeq: _lastSessionSeq,
                  selectGen: activeSelectGen,
                );
              },
            );
          },
          cancelOnError: true,
        );
  }

  void _handleRealtimeRttSample({
    required int gen,
    required String daemonId,
    required int sampleMs,
  }) {
    if (_disposed ||
        !ref.mounted ||
        gen != _connectionGen ||
        state.activeDeviceId != daemonId) {
      return;
    }
    final prev = _findDevice(daemonId)?.latencyMs;
    final smoothed = smoothLatencyMs(previousMs: prev, sampleMs: sampleMs);
    _updateDeviceLatency(daemonId, smoothed);
    final existingSummary = state.deviceSummaries[daemonId];
    final nextSummaries = existingSummary == null
        ? state.deviceSummaries
        : (Map<String, DeviceSummaryCacheEntry>.from(state.deviceSummaries)
            ..[daemonId] = existingSummary.copyWith(latencyMs: smoothed));
    _updateState(
      (s) =>
          s.copyWith(devices: _mergeDevices(), deviceSummaries: nextSummaries),
    );
  }

  void _handleActiveTransportDropped({
    required int gen,
    required String daemonId,
    Object? reason,
  }) {
    if (_disposed ||
        !ref.mounted ||
        gen != _connectionGen ||
        state.activeDeviceId != daemonId ||
        _isReconnecting) {
      return;
    }
    final profile = _findDevice(daemonId);
    if (profile == null) {
      return;
    }
    _cancelNoticeWatchdog();
    _isReconnecting = true;
    unawaited(
      _runAutoReconnect(gen: gen, daemonId: daemonId, profile: profile),
    );
  }

  Future<void> _runAutoReconnect({
    required int gen,
    required String daemonId,
    required EndpointProfile profile,
  }) async {
    _cancelNoticeWatchdog();
    await _teardownActiveConnection();
    if (_disposed || !ref.mounted || gen != _connectionGen) {
      _isReconnecting = false;
      return;
    }

    final reconnectStartedAtMs = _nowMs();
    final fixedDelays = _services.reconnectDelays;
    _updateState(
      (s) => s.copyWith(
        connectionStatus: DeviceConnectionStatus.reconnecting,
        reconnectAttempt: 1,
        clearConnectionError: true,
      ),
    );

    var attempt = 1;
    while (true) {
      final elapsedMs = _nowMs() - reconnectStartedAtMs;
      final waitDelay = _noticeLivenessPolicy.nextReconnectDelay(
        attempt: attempt,
        elapsedMs: elapsedMs,
        fixedDelaysOverride: fixedDelays,
      );
      if (waitDelay == null) {
        break;
      }

      _updateState(
        (s) => s.copyWith(
          connectionStatus: DeviceConnectionStatus.reconnecting,
          reconnectAttempt: attempt,
        ),
      );

      final waitDone = Completer<void>();
      _reconnectWaitCompleter = waitDone;
      _reconnectTimer?.cancel();
      _reconnectTimer = Timer(waitDelay, () {
        if (!waitDone.isCompleted) {
          waitDone.complete();
        }
      });
      await waitDone.future;
      if (identical(_reconnectWaitCompleter, waitDone)) {
        _reconnectWaitCompleter = null;
      }

      if (_disposed || !ref.mounted || gen != _connectionGen) {
        _isReconnecting = false;
        return;
      }

      try {
        final conn = await _services.connectionManager.connect(
          profile: profile,
          hubSession: state.hubSession,
          onHubSessionRefreshed: (updated) async {
            await _persistHubSession(updated);
            _updateState((s) => s.copyWith(hubSession: updated));
          },
          onPingRtt: (rttMs) => _handleRealtimeRttSample(
            gen: gen,
            daemonId: daemonId,
            sampleMs: rttMs,
          ),
          onDisconnected: (reason) => _handleActiveTransportDropped(
            gen: gen,
            daemonId: daemonId,
            reason: reason,
          ),
        );

        if (_disposed || !ref.mounted || gen != _connectionGen) {
          await conn.dispose();
          _isReconnecting = false;
          return;
        }

        _activeConnection = conn;
        _nodeRepo = GrpcNodeRepository(conn.channel);
        _sessionRepo = GrpcSessionRepository(conn.channel);
        _noticeRepo = GrpcNoticeRepository(conn.channel);
        _workspaceRepo = GrpcWorkspaceRepository(conn.channel);
        _usageRepo = GrpcUsageRepository(conn.channel);
        _pluginRepo = GrpcPluginRepository(conn.channel);

        _updateDeviceLatency(daemonId, conn.latencyMs);
        _isReconnecting = false;
        _updateState(
          (s) => s.copyWith(
            connectionStatus: DeviceConnectionStatus.connected,
            reconnectAttempt: 0,
            daemonCapabilities: conn.daemonCapabilities,
            devices: _mergeDevices(),
            clearConnectionError: true,
            lastRecoveryBanner: '已自动恢复与电脑的连接',
          ),
        );

        _noticeLivenessPolicy.reset(nowMs: _nowMs());
        _startNoticeStream(gen: gen, daemonId: daemonId);
        unawaited(_refreshSessionsSilently());
        unawaited(
          _syncPendingPluginApprovals(projectId: state.activeProjectId),
        );
        if (state.activeSessionId.isNotEmpty) {
          unawaited(selectSession(state.activeSessionId));
        }
        return;
      } on VerdorError catch (e) {
        if (_disposed || !ref.mounted || gen != _connectionGen) {
          _isReconnecting = false;
          return;
        }
        // 高危安全拦截（TOFU 篡改或凭据被吊销）：第 1 轮立即硬阻断，严禁继续重试。
        if (e.kind == VerdorErrorKind.trustPinMismatch) {
          _isReconnecting = false;
          _updateState(
            (s) => s.copyWith(
              connectionStatus: DeviceConnectionStatus.error,
              reconnectAttempt: 0,
              connectionError: e.userMessage,
              pendingTofuChallenge: TofuChallenge(
                daemonId: e.daemonId ?? profile.daemonId,
                deviceName: profile.displayName,
                expectedFingerprint:
                    e.expectedFingerprint ?? profile.pinnedFingerprintHex,
                observedFingerprint: e.observedFingerprint ?? '未知新指纹',
              ),
            ),
          );
          return;
        }
        if (e.kind == VerdorErrorKind.unauthorized) {
          _isReconnecting = false;
          _updateState(
            (s) => s.copyWith(
              connectionStatus: DeviceConnectionStatus.error,
              reconnectAttempt: 0,
              connectionError: e.userMessage,
              authError: profile.routeMode == ConnectionRouteMode.hubZkRelay
                  ? e.userMessage
                  : s.authError,
            ),
          );
          return;
        }
      } catch (_) {
        // 瞬时网络/中继不可达，继续下一轮指数退避重试。
      }
      attempt++;
    }

    if (_disposed || !ref.mounted || gen != _connectionGen) {
      _isReconnecting = false;
      return;
    }
    _isReconnecting = false;
    _updateState(
      (s) => s.copyWith(
        connectionStatus: DeviceConnectionStatus.error,
        reconnectAttempt: 0,
        connectionError: '连接已中断，自动重连未成功，请点击重试。',
      ),
    );
  }

  void _cancelPendingReconnect() {
    _isReconnecting = false;
    _cancelNoticeWatchdog();
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    final pendingWait = _reconnectWaitCompleter;
    _reconnectWaitCompleter = null;
    if (pendingWait != null && !pendingWait.isCompleted) {
      pendingWait.complete();
    }
    _noticeResubscribeTimer?.cancel();
    _noticeResubscribeTimer = null;
    _sessionResubscribeTimer?.cancel();
    _sessionResubscribeTimer = null;
  }

  void _applySessionFrame(
    String sessionId,
    sessionv1.SessionServerFrame frame,
  ) {
    if (frame.sessionId.isNotEmpty &&
        frame.sessionId != state.activeSessionId) {
      return;
    }
    final resolvedSid = frame.sessionId.isNotEmpty
        ? frame.sessionId
        : (sessionId.isNotEmpty ? sessionId : state.activeSessionId);
    final seq = frame.seq.toInt();
    if (seq > _lastSessionSeq) {
      _lastSessionSeq = seq;
    }
    if (!_sessionFrameController.isClosed && resolvedSid.isNotEmpty) {
      _sessionFrameController.add((sessionId: resolvedSid, frame: frame));
    }

    switch (frame.whichEvent()) {
      case sessionv1.SessionServerFrame_Event.userTurnCommitted:
        final u = frame.userTurnCommitted;
        final existingIdx = state.timeline.indexWhere(
          (item) => item is UserMessageItem && item.id == u.clientCmdId,
        );
        final item = UserMessageItem(
          seq: seq,
          id: u.clientCmdId.isNotEmpty ? u.clientCmdId : u.messageId,
          text: u.prompt,
          turnId: frame.turnId,
          mentions: List<String>.unmodifiable(u.mentions),
          attachments: u.attachments
              .map(GrpcSessionRepository.mapAttachmentBlock)
              .toList(growable: false),
        );
        final updated = existingIdx >= 0
            ? state.timeline
                  .where((e) => e.id != u.clientCmdId)
                  .toList(growable: false)
            : state.timeline;
        _updateState(
          (s) => s.copyWith(
            activeTurnRunning: true,
            clearPendingTurnQuestion: true,
            timeline: TimelineReducer.merge(updated, <TimelineItem>[item]),
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: false,
              isRunningOverride: true,
            ),
          ),
        );

      case sessionv1.SessionServerFrame_Event.followUpCommitted:
        final fc = frame.followUpCommitted;
        if (fc.text.trim().isEmpty) {
          break;
        }
        final itemId = fc.clientCmdId.isNotEmpty
            ? fc.clientCmdId
            : 'followup-$seq';
        final item = UserMessageItem(
          seq: seq,
          id: itemId,
          text: fc.text,
          turnId: frame.turnId,
        );
        final updated = fc.clientCmdId.isNotEmpty
            ? state.timeline
                  .where((e) => e.id != fc.clientCmdId)
                  .toList(growable: false)
            : state.timeline;
        _updateState(
          (s) => s.copyWith(
            activeTurnRunning: true,
            clearPendingTurnQuestion: true,
            timeline: TimelineReducer.merge(updated, <TimelineItem>[item]),
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: false,
              isRunningOverride: true,
            ),
          ),
        );

      case sessionv1.SessionServerFrame_Event.textDelta:
        final td = frame.textDelta;
        // Q-17：严格过滤外部子代理文本增量（由 SubagentInspectorController 独立归集），绝不污染主对话正文。
        if (td.subagentId.trim().isNotEmpty) {
          break;
        }
        final itemId = td.itemId.isNotEmpty
            ? td.itemId
            : 'assistant-${frame.turnId}';
        _updateState(
          (s) => s.copyWith(
            activeTurnRunning: true,
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: false,
              isRunningOverride: true,
            ),
            timeline: TimelineReducer.appendAssistantDelta(
              s.timeline,
              seq: seq,
              itemId: itemId,
              delta: td.delta,
            ),
          ),
        );

      case sessionv1.SessionServerFrame_Event.thinkingDelta:
        final th = frame.thinkingDelta;
        // Q-17：仅主线思考增量触发父会话从 WAITING_ASYNC 回到运行态，子代理思考严格隔离。
        if (th.subagentId.trim().isNotEmpty) {
          break;
        }
        _updateState(
          (s) => s.copyWith(
            activeTurnRunning: true,
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: false,
              isRunningOverride: true,
            ),
          ),
        );

      case sessionv1.SessionServerFrame_Event.steerCommitted:
        final sc = frame.steerCommitted;
        final msgId = sc.messageId.trim();
        if (msgId.isEmpty && sc.text.trim().isEmpty) {
          break;
        }
        final resolvedId = sc.clientCmdId.isNotEmpty ? sc.clientCmdId : msgId;
        final item = UserMessageItem(
          seq: seq,
          id: resolvedId.isNotEmpty ? resolvedId : 'steer-$seq',
          text: sc.text,
          turnId: frame.turnId,
          mentions: List<String>.unmodifiable(sc.mentions),
          attachments: sc.attachments
              .map(GrpcSessionRepository.mapAttachmentBlock)
              .toList(growable: false),
        );
        final updated = sc.clientCmdId.isNotEmpty
            ? state.timeline
                  .where((e) => e.id != sc.clientCmdId)
                  .toList(growable: false)
            : state.timeline;
        _updateState(
          (s) => s.copyWith(
            activeTurnRunning: true,
            clearPendingTurnQuestion: true,
            timeline: TimelineReducer.merge(updated, <TimelineItem>[item]),
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: false,
              isRunningOverride: true,
            ),
          ),
        );

      case sessionv1.SessionServerFrame_Event.toolCallStarted:
        final tc = frame.toolCallStarted;
        // 依据 `design/0093` 与 `design/0096`：外部子代理工具帧由 SubagentInspectorController 独立归集。
        if (tc.subagentId.trim().isNotEmpty) {
          break;
        }
        final groupId = frame.turnId.isNotEmpty
            ? 'trace-${frame.turnId}'
            : 'trace-${tc.toolCallId}';
        SessionPlanModel? fallbackPlan;
        var updateFallbackPlan = false;
        if (!state.supportsServerPlans) {
          _sessionPlanEvents.add(
            PlanToolEvent(toolName: tc.toolName, inputJson: tc.inputJson),
          );
          fallbackPlan = SessionPlanReducer.resolveActivePlan(
            serverPlans: state.serverPlans,
            daemonSupportsServerPlans: false,
            hasServerPlans: false,
            fallbackToolEvents: _sessionPlanEvents,
          );
          updateFallbackPlan = true;
        }
        PendingTurnAskQuestion? detectedTurnQuestion;
        if (AskQuestionCodec.isAskUserQuestionToolName(tc.toolName)) {
          final parsedQ = AskQuestionCodec.parseAskQuestionInput(
            tc.toolName,
            tc.inputJson,
          );
          final hasBlockingSameCall = state.approvals.any(
            (a) => a.toolCallId.isNotEmpty && a.toolCallId == tc.toolCallId,
          );
          if (parsedQ != null && !hasBlockingSameCall) {
            detectedTurnQuestion = PendingTurnAskQuestion(
              sessionId: resolvedSid,
              turnId: frame.turnId,
              toolCallId: tc.toolCallId,
              toolName: tc.toolName,
              payload: parsedQ,
              rawInputJson: tc.inputJson,
            );
          }
        }
        final mappedCard = tc.hasToolMeta()
            ? NativeToolMapper.fromProto(
                tc.toolMeta,
                toolCallId: tc.toolCallId,
                fallbackPhase: NativeToolPhase.running,
              )
            : null;
        var nextTimeline = mappedCard != null
            ? NativeToolMapper.applyNativeToolToTimeline(
                state.timeline,
                seq: seq,
                traceGroupId: groupId,
                card: mappedCard,
              )
            : TimelineReducer.upsertProcessStep(
                state.timeline,
                seq: seq,
                groupId: groupId,
                stepDescription: '执行 ${tc.toolName}',
              );
        if (tc.linkedSubagentId.trim().isNotEmpty) {
          nextTimeline = _attachLinkedSubagentToTrace(
            nextTimeline,
            groupId: groupId,
            subagentId: tc.linkedSubagentId.trim(),
          );
        }
        _updateState(
          (s) => s.copyWith(
            activeTurnRunning: true,
            pendingTurnQuestion: detectedTurnQuestion ?? s.pendingTurnQuestion,
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: false,
              isRunningOverride: true,
            ),
            activePlan: updateFallbackPlan ? fallbackPlan : null,
            clearActivePlan: updateFallbackPlan && fallbackPlan == null,
            planSteps: updateFallbackPlan
                ? (fallbackPlan?.entries ?? const <PlanStepModel>[])
                : s.planSteps,
            timeline: nextTimeline,
          ),
        );

      case sessionv1.SessionServerFrame_Event.toolCallCompleted:
        final tc = frame.toolCallCompleted;
        if (tc.subagentId.trim().isNotEmpty) {
          break;
        }
        final groupId = frame.turnId.isNotEmpty
            ? 'trace-${frame.turnId}'
            : 'trace-${tc.toolCallId}';
        SessionPlanModel? fallbackPlan;
        var updateFallbackPlan = false;
        if (!state.supportsServerPlans) {
          _sessionPlanEvents.add(
            PlanToolEvent(toolName: tc.toolName, output: tc.output),
          );
          fallbackPlan = SessionPlanReducer.resolveActivePlan(
            serverPlans: state.serverPlans,
            daemonSupportsServerPlans: false,
            hasServerPlans: false,
            fallbackToolEvents: _sessionPlanEvents,
          );
          updateFallbackPlan = true;
        }
        final clearQuestion =
            state.pendingTurnQuestion != null &&
            state.pendingTurnQuestion!.toolCallId == tc.toolCallId &&
            AskQuestionCodec.hasRealAskQuestionAnswerOutput(tc.output);
        final mappedCard = tc.hasToolMeta()
            ? NativeToolMapper.fromProto(
                tc.toolMeta,
                toolCallId: tc.toolCallId,
                fallbackPhase: tc.isError
                    ? NativeToolPhase.failed
                    : NativeToolPhase.succeeded,
              )
            : null;
        var nextTimeline = mappedCard != null
            ? NativeToolMapper.applyNativeToolToTimeline(
                state.timeline,
                seq: seq,
                traceGroupId: groupId,
                card: mappedCard,
              )
            : TimelineReducer.upsertProcessStep(
                state.timeline,
                seq: seq,
                groupId: groupId,
                stepDescription:
                    '${tc.isError ? '失败' : '完成'} ${tc.toolName}',
              );
        if (tc.linkedSubagentId.trim().isNotEmpty) {
          nextTimeline = _attachLinkedSubagentToTrace(
            nextTimeline,
            groupId: groupId,
            subagentId: tc.linkedSubagentId.trim(),
          );
        }
        _updateState(
          (s) => s.copyWith(
            activeTurnRunning: true,
            clearPendingTurnQuestion: clearQuestion,
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: false,
              isRunningOverride: true,
            ),
            activePlan: updateFallbackPlan ? fallbackPlan : null,
            clearActivePlan: updateFallbackPlan && fallbackPlan == null,
            planSteps: updateFallbackPlan
                ? (fallbackPlan?.entries ?? const <PlanStepModel>[])
                : s.planSteps,
            timeline: nextTimeline,
          ),
        );

      case sessionv1.SessionServerFrame_Event.nativeToolUpdated:
        final nt = frame.nativeToolUpdated;
        // 依据 `design/0093`：过滤外部子代理更新帧并按终态单调锁原位合并主线原生微卡。
        if (nt.subagentId.trim().isNotEmpty || !nt.hasToolMeta()) {
          break;
        }
        final mappedCard = NativeToolMapper.fromProto(
          nt.toolMeta,
          toolCallId: nt.toolCallId,
          executionId: nt.nativeExecutionId,
          fallbackPhase: NativeToolPhase.running,
        );
        if (mappedCard == null) {
          break;
        }
        final groupId = frame.turnId.isNotEmpty
            ? 'trace-${frame.turnId}'
            : 'trace-${mappedCard.stableKey}';
        _updateState(
          (s) => s.copyWith(
            timeline: NativeToolMapper.applyNativeToolToTimeline(
              s.timeline,
              seq: seq,
              traceGroupId: groupId,
              card: mappedCard,
            ),
          ),
        );

      case sessionv1.SessionServerFrame_Event.planUpdated:
        final pu = frame.planUpdated;
        if (!pu.hasPlan()) {
          break;
        }
        final mapped = GrpcSessionRepository.mapSessionPlanSnapshot(pu.plan);
        final nextServerPlans = SessionPlanReducer.applyPlanUpdate(
          current: state.serverPlans,
          plan: mapped,
          removed: pu.removed,
          highWaterRevisions: _planSlotRevisions,
        );
        _sessionPlanEvents.clear();
        final primary = SessionPlanReducer.selectPrimaryChecklist(
          nextServerPlans,
        );
        _updateState(
          (s) => s.copyWith(
            serverPlans: nextServerPlans,
            hasServerPlans: true,
            activePlan: primary,
            clearActivePlan: primary == null,
            planSteps: primary?.entries ?? const <PlanStepModel>[],
          ),
        );

      case sessionv1.SessionServerFrame_Event.approvalRequested:
        final mapped = GrpcSessionRepository.mapPendingApproval(
          frame.approvalRequested.approval,
          daemonId: state.activeDeviceId,
          deviceName: state.activeDevice?.displayName ?? '我的电脑',
          projectName: state.activeSession?.projectName ?? '当前项目',
        );
        final clearSameQuestion =
            state.pendingTurnQuestion != null &&
            mapped.toolCallId.isNotEmpty &&
            state.pendingTurnQuestion!.toolCallId == mapped.toolCallId;
        final nextApprovals = ApprovalCoordinator.upsertIncoming(
          state.approvals,
          mapped,
        );
        if (!identical(nextApprovals, state.approvals) || clearSameQuestion) {
          _updateState(
            (s) => s.copyWith(
              clearPendingTurnQuestion: clearSameQuestion,
              approvals: ApprovalCoordinator.upsertIncoming(
                s.approvals,
                mapped,
              ),
            ),
          );
          unawaited(syncLiveActivity());
        }

      case sessionv1.SessionServerFrame_Event.approvalResolved:
        final r = frame.approvalResolved;
        _updateState(
          (s) => s.copyWith(
            approvals: ApprovalCoordinator.applyRemoteResolution(
              state.approvals,
              approvalId: r.approvalId,
              resolvedByDevice: r.resolvedByClientId.isNotEmpty
                  ? r.resolvedByClientId
                  : '其他已登录终端',
            ),
          ),
        );
        unawaited(syncLiveActivity());

      case sessionv1.SessionServerFrame_Event.usageUpdated:
        if (frame.usageUpdated.hasContextWindow()) {
          _updateState(
            (s) => s.copyWith(
              contextWindow: GrpcSessionRepository.mapContextWindow(
                frame.usageUpdated.contextWindow,
              ),
            ),
          );
        }

      case sessionv1.SessionServerFrame_Event.slashCommandOutput:
        final so = frame.slashCommandOutput;
        final item = SlashOutputTimelineItem(
          seq: seq,
          id: 'slash-out-$seq',
          command: so.command,
          output: so.output,
          isError: so.isError,
          undoCount: so.undoCount,
        );
        _updateState(
          (s) => s.copyWith(
            undoCount: so.hasUndoCount() ? so.undoCount : s.undoCount,
            timeline: TimelineReducer.merge(s.timeline, <TimelineItem>[item]),
          ),
        );

      case sessionv1.SessionServerFrame_Event.turnSettled:
        final settledCtx = frame.turnSettled.hasContextWindow()
            ? GrpcSessionRepository.mapContextWindow(
                frame.turnSettled.contextWindow,
              )
            : null;
        _updateState(
          (s) => s.copyWith(
            activeTurnRunning: false,
            contextWindow: settledCtx ?? s.contextWindow,
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: false,
              isRunningOverride: false,
            ),
          ),
        );
        unawaited(syncLiveActivity());
        unawaited(_refreshSessionsSilently());

      case sessionv1.SessionServerFrame_Event.turnAborted:
        _updateState(
          (s) => s.copyWith(
            activeTurnRunning: false,
            clearPendingTurnQuestion: true,
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: false,
              isRunningOverride: false,
            ),
          ),
        );
        unawaited(syncLiveActivity());
        unawaited(_refreshSessionsSilently());

      case sessionv1.SessionServerFrame_Event.configOptionsUpdated:
        _updateState(
          (s) => s.copyWith(
            configOptions: frame.configOptionsUpdated.configOptions,
          ),
        );

      case sessionv1.SessionServerFrame_Event.sessionRolledBack:
        final rb = frame.sessionRolledBack;
        if (rb.mode != sessionv1.RollbackMode.ROLLBACK_MODE_FILES_ONLY) {
          _planSlotRevisions.clear();
          _sessionPlanEvents.clear();
        }
        _updateState(
          (s) => s.copyWith(
            undoCount: rb.undoCount,
            redoCount: rb.redoCount,
          ),
        );
        unawaited(selectSession(resolvedSid));

      case sessionv1.SessionServerFrame_Event.sessionRedone:
        final rd = frame.sessionRedone;
        if (rd.mode != sessionv1.RollbackMode.ROLLBACK_MODE_FILES_ONLY) {
          _planSlotRevisions.clear();
          _sessionPlanEvents.clear();
        }
        _updateState(
          (s) => s.copyWith(
            undoCount: rd.undoCount,
            redoCount: rd.redoCount,
          ),
        );
        unawaited(selectSession(resolvedSid));

      case sessionv1.SessionServerFrame_Event.watchAttached:
        final att = frame.watchAttached;
        final incoming = att.pendingApprovals
            .map(
              (a) => GrpcSessionRepository.mapPendingApproval(
                a,
                daemonId: state.activeDeviceId,
                deviceName: state.activeDevice?.displayName ?? '我的电脑',
                projectName: state.activeSession?.projectName ?? '当前项目',
              ),
            )
            .toList(growable: false);
        final mappedPlans = GrpcSessionRepository.mapSessionPlans(att.plans);
        final shouldHydrateServerPlans =
            state.daemonSupportsServerPlans ||
            state.hasServerPlans ||
            mappedPlans.isNotEmpty;
        List<SessionPlanModel>? nextServerPlans;
        bool? nextHasServerPlans;
        SessionPlanModel? nextActivePlan;
        var clearActivePlan = false;
        List<PlanStepModel>? nextPlanSteps;
        if (shouldHydrateServerPlans) {
          _syncPlanSlotRevisions(mappedPlans);
          _sessionPlanEvents.clear();
          nextServerPlans = mappedPlans;
          nextHasServerPlans = state.hasServerPlans || mappedPlans.isNotEmpty;
          nextActivePlan = SessionPlanReducer.selectPrimaryChecklist(
            mappedPlans,
          );
          clearActivePlan = nextActivePlan == null;
          nextPlanSteps = nextActivePlan?.entries ?? const <PlanStepModel>[];
        }
        final attRunning =
            att.turnStatus == commonv1.TurnStatus.TURN_STATUS_RUNNING;
        final attWaitingAsync =
            attRunning &&
            att.hasRuntimeState() &&
            att.runtimeState.foregroundPhase ==
                commonv1
                    .SessionForegroundPhase
                    .SESSION_FOREGROUND_PHASE_WAITING_ASYNC;
        final attachedContextWindow = att.hasLatestContextWindow()
            ? GrpcSessionRepository.mapContextWindow(att.latestContextWindow)
            : null;
        _updateState(
          (s) => s.copyWith(
            approvals: _mergeSessionApprovals(
              sessionId: resolvedSid,
              incoming: incoming,
            ),
            activeTurnRunning: attRunning && !attWaitingAsync,
            contextWindow: attachedContextWindow ?? s.contextWindow,
            sessions: _withSessionWaitingAsync(
              s.sessions,
              resolvedSid,
              waitingAsync: attWaitingAsync,
              isRunningOverride: attRunning,
            ),
            serverPlans: nextServerPlans,
            hasServerPlans: nextHasServerPlans,
            activePlan: nextActivePlan,
            clearActivePlan: clearActivePlan,
            planSteps: nextPlanSteps,
          ),
        );

      case sessionv1.SessionServerFrame_Event.compactionUpdated:
        // 兼容旧版未补发压缩后 UsageUpdated 帧的守护进程：收到完成态时本地清零并标记已压缩。
        final compactStatus = frame.compactionUpdated.status
            .trim()
            .toLowerCase();
        if (compactStatus == 'completed' || compactStatus == 'done') {
          _updateState((s) {
            if (s.contextWindow?.compacted == true) {
              return s;
            }
            return s.copyWith(
              contextWindow: ContextWindowSnapshot(
                usedTokens: 0,
                contextWindowTokens: s.contextWindow?.contextWindowTokens ?? 0,
                compacted: true,
              ),
            );
          });
        }
        break;

      case sessionv1.SessionServerFrame_Event.continuationCommitted:
        if (frame.continuationCommitted.hasUpdatedSession()) {
          final seg = frame.continuationCommitted.updatedSession.activeSegmentId
              .toInt();
          if (seg > 0) {
            _updateState((s) => s.copyWith(activeSegmentId: seg));
          }
        }

      case sessionv1.SessionServerFrame_Event.heartbeat:
      case sessionv1.SessionServerFrame_Event.streamGap:
      case sessionv1.SessionServerFrame_Event.toolCallDelta:
      case sessionv1.SessionServerFrame_Event.systemNotice:
      case sessionv1.SessionServerFrame_Event.queueUpdated:
      case sessionv1.SessionServerFrame_Event.subagentUpdated:
      case sessionv1.SessionServerFrame_Event.subagentMessage:
      case sessionv1.SessionServerFrame_Event.availableCommandsUpdated:
      case sessionv1.SessionServerFrame_Event.controlChanged:
      case sessionv1.SessionServerFrame_Event.continuationUpdated:
      case sessionv1.SessionServerFrame_Event.approvalExecutionChanged:
        break;

      case sessionv1.SessionServerFrame_Event.runtimeStateChanged:
        final rt = frame.runtimeStateChanged.runtimeState;
        final rtRunning =
            rt.turnStatus == commonv1.TurnStatus.TURN_STATUS_RUNNING;
        final waitingAsync =
            rtRunning &&
            rt.foregroundPhase ==
                commonv1
                    .SessionForegroundPhase
                    .SESSION_FOREGROUND_PHASE_WAITING_ASYNC;
        _patchSessionWaitingAsync(
          resolvedSid,
          waitingAsync: waitingAsync,
          isRunningOverride: rtRunning,
          updateActiveTurnRunning: resolvedSid == state.activeSessionId,
        );

      case sessionv1.SessionServerFrame_Event.backgroundTaskUpdated:
        break;

      case sessionv1.SessionServerFrame_Event.quickShellUpdated:
        final qs = frame.quickShellUpdated;
        if (!qs.hasBlock()) {
          break;
        }
        final item = GrpcSessionRepository.mapQuickShellBlock(
          qs.block,
          seq: seq,
          messageId: qs.messageId,
          timestampLabel: _formatQuickShellTimeHm(frame.timestampUnixMs.toInt()),
        );
        // 严禁在此改动 `activeTurnRunning`：仅当后续真实 AI 回合启动时由回合帧推进运行态。
        _updateState(
          (s) => s.copyWith(
            timeline: TimelineReducer.upsertQuickShell(s.timeline, item),
          ),
        );
        break;

      case sessionv1.SessionServerFrame_Event.notSet:
        break;
    }
  }

  List<TimelineItem> _attachLinkedSubagentToTrace(
    List<TimelineItem> items, {
    required String groupId,
    required String subagentId,
  }) {
    final idx = items.indexWhere(
      (it) => it is ProcessTraceGroupItem && it.id == groupId,
    );
    if (idx < 0) {
      return items;
    }
    final prev = items[idx] as ProcessTraceGroupItem;
    if (prev.linkedSubagentIds.contains(subagentId)) {
      return items;
    }
    final copy = List<TimelineItem>.from(items);
    copy[idx] = ProcessTraceGroupItem(
      seq: prev.seq,
      id: prev.id,
      summary: prev.summary,
      steps: prev.steps,
      checkpointLabel: prev.checkpointLabel,
      checkpointHash: prev.checkpointHash,
      diffAdditions: prev.diffAdditions,
      diffDeletions: prev.diffDeletions,
      linkedSubagentIds: List<String>.unmodifiable(<String>[
        ...prev.linkedSubagentIds,
        subagentId,
      ]),
    );
    return List<TimelineItem>.unmodifiable(copy);
  }

  /// 仅供单元测试在无真实 gRPC 连接下验证会话增量帧状态迁移（BUG 0195）。
  void applySessionFrameForTesting(
    String sessionId,
    sessionv1.SessionServerFrame frame,
  ) => _applySessionFrame(sessionId, frame);

  List<SessionSummary> _withSessionWaitingAsync(
    List<SessionSummary> sessions,
    String targetSessionId, {
    required bool waitingAsync,
    bool? isRunningOverride,
  }) {
    if (targetSessionId.isEmpty) {
      return sessions;
    }
    var changed = false;
    final next = sessions
        .map((item) {
          if (item.sessionId != targetSessionId) return item;
          final rawRunning =
              isRunningOverride ?? (item.isRunning || item.isWaitingAsync);
          final effectiveWaiting = rawRunning && waitingAsync;
          final effectiveRunning = rawRunning && !effectiveWaiting;
          final nextTimeLabel = effectiveRunning
              ? '执行中'
              : (item.timeLabel == '等待后台' || item.timeLabel == '执行中'
                    ? '刚刚'
                    : item.timeLabel);
          if (item.isWaitingAsync == effectiveWaiting &&
              item.isRunning == effectiveRunning &&
              item.timeLabel == nextTimeLabel) {
            return item;
          }
          changed = true;
          return item.copyWith(
            isRunning: effectiveRunning,
            isWaitingAsync: effectiveWaiting,
            timeLabel: nextTimeLabel,
          );
        })
        .toList(growable: false);
    return changed ? next : sessions;
  }

  void _patchSessionWaitingAsync(
    String targetSessionId, {
    required bool waitingAsync,
    bool? isRunningOverride,
    bool updateActiveTurnRunning = false,
  }) {
    if (targetSessionId.isEmpty) return;
    _updateState((s) {
      final updated = _withSessionWaitingAsync(
        s.sessions,
        targetSessionId,
        waitingAsync: waitingAsync,
        isRunningOverride: isRunningOverride,
      );
      final nextActiveRunning = updateActiveTurnRunning
          ? ((isRunningOverride ?? s.activeTurnRunning) && !waitingAsync)
          : s.activeTurnRunning;
      if (identical(updated, s.sessions) &&
          nextActiveRunning == s.activeTurnRunning) {
        return s;
      }
      return s.copyWith(
        sessions: updated,
        activeTurnRunning: nextActiveRunning,
      );
    });
  }

  void _patchSessionEditDiff(
    String targetSessionId,
    commonpb.SessionEditDiffSummary? diff,
  ) {
    if (targetSessionId.isEmpty || _disposed || !ref.mounted) {
      return;
    }
    final incomingAdditions = diff?.additions ?? 0;
    final incomingDeletions = diff?.deletions ?? 0;
    final incomingFiles = diff?.filesChanged ?? 0;
    final incomingUpdatedMs = diff?.updatedUnixMs.toInt() ?? 0;
    final updated = SessionSummary.patchEditDiffInList(
      state.sessions,
      targetSessionId,
      additions: incomingAdditions,
      deletions: incomingDeletions,
      files: incomingFiles,
      updatedUnixMs: incomingUpdatedMs,
    );
    if (identical(updated, state.sessions)) {
      return;
    }
    _updateState((s) => s.copyWith(sessions: updated));
  }

  void _syncPlanSlotRevisions(List<SessionPlanModel> plans) {
    _planSlotRevisions.clear();
    for (final plan in plans) {
      if (plan.revision > 0) {
        _planSlotRevisions[plan.slotKey] = plan.revision;
      }
    }
  }

  static String _formatQuickShellTimeHm(int unixMs) {
    if (unixMs <= 0) {
      return '';
    }
    final dt = DateTime.fromMillisecondsSinceEpoch(unixMs);
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  void _attachTerminalTask(
    String taskId, {
    bool singleCommandInteractive = false,
    bool focusTerminalTab = false,
    List<String> bannerLines = const <String>[],
  }) {
    final ws = _workspaceRepo;
    if (ws == null) {
      return;
    }
    unawaited(_terminalSub?.cancel());
    _updateState(
      (s) => s.copyWith(
        activeTerminalTaskId: taskId,
        activeTerminalIsQuickShell: singleCommandInteractive,
        terminalTabFocusRevision: focusTerminalTab
            ? s.terminalTabFocusRevision + 1
            : s.terminalTabFocusRevision,
        terminalChunks: const <String>[],
        terminalLines: bannerLines.isNotEmpty ? bannerLines : s.terminalLines,
      ),
    );
    _terminalSub = ws.watchBackgroundOutput(taskId).listen((chunk) {
      if (chunk.isEmpty) {
        return;
      }
      final nextChunks = <String>[...state.terminalChunks, chunk];
      final trimmedChunks = nextChunks.length > 500
          ? nextChunks.sublist(nextChunks.length - 500)
          : nextChunks;
      final newLines = const LineSplitter().convert(chunk);
      final combinedLines = newLines.isEmpty
          ? state.terminalLines
          : <String>[...state.terminalLines, ...newLines];
      final trimmedLines = combinedLines.length > 400
          ? combinedLines.sublist(combinedLines.length - 400)
          : combinedLines;
      _updateState(
        (s) => s.copyWith(
          terminalChunks: trimmedChunks,
          terminalLines: trimmedLines,
        ),
      );
    }, onError: (_) {});
  }

  Future<void> _refreshSessionsSilently() async {
    final repo = _sessionRepo;
    if (repo == null || state.activeDeviceId.isEmpty) {
      return;
    }
    try {
      final list = await repo.listSessions(deviceId: state.activeDeviceId);
      _updateState(
        (s) => s.copyWith(
          sessions: SessionSummary.mergeEditDiffMonotonic(s.sessions, list),
        ),
      );
    } catch (_) {}
  }

  Future<List<projv1.ProjectSummary>> _safeListProjects() async {
    final repo = _nodeRepo;
    if (repo == null) {
      return const <projv1.ProjectSummary>[];
    }
    try {
      return await repo.listProjects();
    } catch (_) {
      return const <projv1.ProjectSummary>[];
    }
  }

  Future<int> _safeCountRegisteredRepos(int fallbackCount) async {
    final repo = _nodeRepo;
    if (repo == null) {
      return fallbackCount;
    }
    try {
      final repos = await repo.listRegisteredRepos();
      return repos.isNotEmpty ? repos.length : fallbackCount;
    } catch (_) {
      return fallbackCount;
    }
  }

  Future<List<commonpb.HarnessInfo>> _safeListHarnesses() async {
    final repo = _nodeRepo;
    if (repo == null) {
      return const <commonpb.HarnessInfo>[];
    }
    try {
      return await repo.listHarnesses();
    } catch (_) {
      return const <commonpb.HarnessInfo>[];
    }
  }

  Future<List<wsv1.SkillInfo>> _safeListSkills({
    required String workspaceRoot,
  }) async {
    final repo = _workspaceRepo;
    if (repo == null) {
      return const <wsv1.SkillInfo>[];
    }
    try {
      return await repo.listSkills(workspaceRoot: workspaceRoot);
    } catch (_) {
      return const <wsv1.SkillInfo>[];
    }
  }

  void _updateDeviceProjectCount(String daemonId, int projectCount) {
    _hubDevices = _hubDevices
        .map(
          (d) => d.daemonId == daemonId
              ? EndpointProfile(
                  daemonId: d.daemonId,
                  displayName: d.displayName,
                  routeMode: d.routeMode,
                  endpoint: d.endpoint,
                  pinnedFingerprintHex: d.pinnedFingerprintHex,
                  latencyMs: d.latencyMs,
                  projectCount: projectCount,
                  online: d.online,
                  osArch: d.osArch,
                )
              : d,
        )
        .toList(growable: false);
    _directDevices = _directDevices
        .map(
          (d) => d.daemonId == daemonId
              ? EndpointProfile(
                  daemonId: d.daemonId,
                  displayName: d.displayName,
                  routeMode: d.routeMode,
                  endpoint: d.endpoint,
                  pinnedFingerprintHex: d.pinnedFingerprintHex,
                  latencyMs: d.latencyMs,
                  projectCount: projectCount,
                  online: d.online,
                  osArch: d.osArch,
                )
              : d,
        )
        .toList(growable: false);
  }

  Future<void> _updateCachedDeviceSummary({
    required String daemonId,
    required String deviceName,
    required int latencyMs,
    required int projectCount,
    required List<SessionSummary> sessions,
  }) async {
    final digests = sessions
        .where((s) => !s.isArchived)
        .take(6)
        .map(
          (s) => CachedSessionDigest(
            sessionId: s.sessionId,
            daemonId: daemonId,
            deviceName: deviceName,
            projectName: s.projectName,
            title: s.title,
            timeLabel: s.timeLabel,
            agentKind: s.agentKind,
            spineKind: s.spineKind,
            pinned: s.pinned,
          ),
        )
        .toList(growable: false);
    final entry = DeviceSummaryCacheEntry(
      daemonId: daemonId,
      latencyMs: latencyMs,
      projectCount: projectCount,
      runningSessionCount: sessions.where((s) => s.isRunning).length,
      recentSessionTitles: digests,
      updatedAtMs: DateTime.now().millisecondsSinceEpoch,
    );
    final nextMap = Map<String, DeviceSummaryCacheEntry>.from(
      state.deviceSummaries,
    )..[daemonId] = entry;
    _updateState((s) => s.copyWith(deviceSummaries: nextMap));
    try {
      await _services.storage.write(
        _keyDeviceSummaries,
        jsonEncode(
          nextMap.map((k, v) => MapEntry<String, dynamic>(k, v.toJson())),
        ),
      );
    } catch (_) {}
  }

  Future<HubSessionRecord> _ensureValidHubSession(
    HubSessionRecord session,
  ) async {
    if (!session.isAccessExpiringSoon) {
      return session;
    }
    if (session.authKind == HubAuthKind.oauth) {
      final updated = await _services.oauthService.refreshOAuthSession(session);
      await _persistHubSession(updated);
      return updated;
    }
    final (client, owned) = _acquireHubClient(session.hubUrl);
    try {
      final tokens = await client.refreshToken(
        refreshToken: session.refreshToken,
      );
      final updated = HubSessionRecord(
        hubUrl: session.hubUrl,
        username: tokens.user.username.isNotEmpty
            ? tokens.user.username
            : session.username,
        accessToken: tokens.accessToken,
        accessExpiresMs: tokens.accessExpiresMs.toInt(),
        refreshToken: tokens.refreshToken,
        refreshExpiresMs: tokens.refreshExpiresMs.toInt(),
        userId: tokens.user.userId,
        role: tokens.user.role,
        authKind: HubAuthKind.password,
      );
      await _persistHubSession(updated);
      return updated;
    } finally {
      if (owned) {
        await client.close();
      }
    }
  }

  /// 获取控制面 [HubRelayClient]；若未注入测试工厂则复用 [DeviceConnectionManager] 长连接池。
  (HubRelayClient client, bool owned) _acquireHubClient(String hubUrl) {
    final factory = _services.hubClientFactory;
    if (factory != null) {
      return (factory(hubUrl), true);
    }
    return (_services.connectionManager.obtainHubClient(hubUrl), false);
  }

  List<EndpointProfile> _mergeDevices() {
    final byId = <String, EndpointProfile>{};
    for (final d in _hubDevices) {
      byId[d.daemonId] = d;
    }
    for (final d in _directDevices) {
      byId[d.daemonId] = d;
    }
    return byId.values.toList(growable: false);
  }

  EndpointProfile? _findDevice(String daemonId) {
    for (final d in state.devices) {
      if (d.daemonId == daemonId) {
        return d;
      }
    }
    return null;
  }

  void _updateDeviceLatency(String daemonId, int latencyMs) {
    _hubDevices = _hubDevices
        .map(
          (d) => d.daemonId == daemonId
              ? EndpointProfile(
                  daemonId: d.daemonId,
                  displayName: d.displayName,
                  routeMode: d.routeMode,
                  endpoint: d.endpoint,
                  pinnedFingerprintHex: d.pinnedFingerprintHex,
                  latencyMs: latencyMs,
                  projectCount: d.projectCount,
                  online: true,
                  osArch: d.osArch,
                )
              : d,
        )
        .toList(growable: false);
    _directDevices = _directDevices
        .map(
          (d) => d.daemonId == daemonId
              ? EndpointProfile(
                  daemonId: d.daemonId,
                  displayName: d.displayName,
                  routeMode: d.routeMode,
                  endpoint: d.endpoint,
                  pinnedFingerprintHex: d.pinnedFingerprintHex,
                  latencyMs: latencyMs,
                  projectCount: d.projectCount,
                  online: true,
                  osArch: d.osArch,
                )
              : d,
        )
        .toList(growable: false);
  }

  List<PendingApproval> _mergeSessionApprovals({
    required String sessionId,
    required List<PendingApproval> incoming,
  }) {
    return ApprovalCoordinator.mergeSessionSnapshot(
      state.approvals,
      sessionId: sessionId,
      incoming: incoming,
    );
  }

  void _clearExternalImageCache() {
    _externalImageCache.clear();
    _externalImageCacheBytes = 0;
  }

  String _formatApprovalRejectedMessage(String actionLabel, String rawMessage) {
    final trimmed = rawMessage.trim();
    if (trimmed.isEmpty) {
      return '远端电脑未能受理「$actionLabel」，请稍后重试。';
    }
    if (RegExp(r'[\u4e00-\u9fff]').hasMatch(trimmed) &&
        !trimmed.toLowerCase().startsWith('grpc error')) {
      return trimmed;
    }
    return formatActionFailureForUser(actionLabel, rawMessage: trimmed);
  }

  List<PendingApproval> _convergeAlreadyResolvedApproval(
    List<PendingApproval> list, {
    required String approvalId,
  }) {
    final reopenedForConvergence = list
        .map(
          (item) => item.approvalId == approvalId
              ? item.copyWith(state: ApprovalDecisionState.pending)
              : item,
        )
        .toList(growable: false);
    return ApprovalCoordinator.applyRemoteResolution(
      reopenedForConvergence,
      approvalId: approvalId,
      resolvedByDevice: '其他已登录终端',
    );
  }

  void _handleApprovalPendingNotice(
    noticev1.ApprovalPendingNotice p, {
    required int gen,
  }) {
    if (p.approvalId.isEmpty) {
      return;
    }
    final hadNonLightweight = state.approvals.any(
      (a) => a.approvalId == p.approvalId && !a.isLightweightNotice,
    );
    final isInteractiveNotice =
        AskQuestionCodec.isAskUserQuestionToolName(p.toolName) ||
        p.interactionKind.trim().isNotEmpty;
    final resolvedTitle = p.summary.trim().isNotEmpty
        ? p.summary.trim()
        : (isInteractiveNotice
              ? '待您确认下一步选项'
              : (p.toolName.isNotEmpty ? '确认执行 ${p.toolName}' : '待确认操作'));
    final next = PendingApproval(
      approvalId: p.approvalId,
      sessionId: p.sessionId,
      daemonId: state.activeDeviceId,
      deviceName: state.activeDevice?.displayName ?? '我的电脑',
      projectName: p.subagentTitle.isNotEmpty
          ? p.subagentTitle
          : (p.originTitle.isNotEmpty ? p.originTitle : '当前项目'),
      title: resolvedTitle,
      commandPreview: isInteractiveNotice ? '' : p.toolName,
      requiresBiometric: true,
      disallowAllowAlways: true,
      toolCallId: p.toolCallId,
      toolName: p.toolName,
      originSessionId: p.originSessionId,
      expandsParentScope: p.expandsParentScope,
      interactionKind: p.interactionKind,
      subagentId: p.subagentId,
      subagentTitle: p.subagentTitle,
      originHarnessKind: GrpcSessionRepository.mapHarnessKindToAgentKind(
        p.originHarnessKind,
      ),
      originModelId: p.originModelId,
      originTitle: p.originTitle,
      decisionContext: p.decisionContext,
      isLightweightNotice: true,
    );
    _updateState(
      (s) => s.copyWith(
        approvals: ApprovalCoordinator.upsertIncoming(s.approvals, next),
      ),
    );
    unawaited(syncLiveActivity());

    final activeSid = state.activeSessionId;
    final isActiveOrDelegatedChild =
        activeSid.isNotEmpty &&
        (p.sessionId == activeSid ||
            p.parentSessionId == activeSid ||
            (p.originSessionId.isNotEmpty && p.originSessionId == activeSid) ||
            state.sessions.any(
              (s) =>
                  s.sessionId == p.sessionId && s.parentSessionId == activeSid,
            ));
    if (isActiveOrDelegatedChild &&
        !hadNonLightweight &&
        p.sessionId.isNotEmpty) {
      unawaited(
        _enrichLightweightApprovalSilently(
          targetSessionId: p.sessionId,
          approvalId: p.approvalId,
          expectedGen: gen,
        ),
      );
    }
  }

  Future<void> _enrichLightweightApprovalSilently({
    required String targetSessionId,
    required String approvalId,
    required int expectedGen,
  }) async {
    final repo = activeSessionRepo;
    if (repo == null ||
        _disposed ||
        !ref.mounted ||
        expectedGen != _connectionGen ||
        !_inFlightApprovalEnrichIds.add(approvalId)) {
      return;
    }
    try {
      final snapshot = await repo.getSessionSnapshot(
        sessionId: targetSessionId,
        deviceId: state.activeDeviceId,
        deviceName: state.activeDevice?.displayName ?? '我的电脑',
      );
      if (_disposed || !ref.mounted || expectedGen != _connectionGen) {
        return;
      }
      var nextApprovals = state.approvals;
      var changed = false;
      for (final full in snapshot.approvals) {
        final updated = ApprovalCoordinator.upsertIncoming(nextApprovals, full);
        if (!identical(updated, nextApprovals)) {
          nextApprovals = updated;
          changed = true;
        }
      }
      if (changed) {
        _updateState((s) => s.copyWith(approvals: nextApprovals));
        unawaited(syncLiveActivity());
      }
    } catch (_) {
      // 静默容错：等待后续 WatchSession 完整审批帧或显式快照水合原位升级。
    } finally {
      _inFlightApprovalEnrichIds.remove(approvalId);
    }
  }

  /// 仅供组件/控制器回归测试在无活跃长流时直接注入节点通知帧验证状态收敛。
  void applyNoticeFrameForTesting(noticev1.NoticeFrame frame) {
    if (!_noticeFrameController.isClosed) {
      _noticeFrameController.add(frame);
    }
    switch (frame.whichPayload()) {
      case noticev1.NoticeFrame_Payload.approvalPending:
        _handleApprovalPendingNotice(frame.approvalPending, gen: _connectionGen);
      case noticev1.NoticeFrame_Payload.approvalResolved:
        final r = frame.approvalResolved;
        _updateState(
          (s) => s.copyWith(
            approvals: ApprovalCoordinator.applyRemoteResolution(
              state.approvals,
              approvalId: r.approvalId,
              resolvedByDevice: r.resolvedByClientId.isNotEmpty
                  ? r.resolvedByClientId
                  : '其他已登录终端',
            ),
          ),
        );
      default:
        break;
    }
  }

  String _resolveProjectRoot(projv1.ProjectSummary project) {
    for (final m in project.mounts) {
      if (m.activeTargetPath.isNotEmpty) {
        return m.activeTargetPath;
      }
      if (m.originRootPath.isNotEmpty) {
        return m.originRootPath;
      }
    }
    return project.projectionDir;
  }

  Future<void> _persistHubSession(HubSessionRecord session) {
    return _services.storage.write(
      _keyHubSession,
      jsonEncode(session.toJson()),
    );
  }

  Future<void> _persistDirectDevices() {
    return _services.storage.write(
      _keyDirectDevices,
      jsonEncode(_directDevices.map((d) => d.toJson()).toList(growable: false)),
    );
  }

  Future<void> _persistPrefs() {
    return _services.storage.write(
      _keyPrefs,
      jsonEncode(<String, dynamic>{
        'biometricRequiredForHighRisk': state.biometricRequiredForHighRisk,
        'followSystemTheme': state.followSystemTheme,
      }),
    );
  }

  Future<void> _persistHubConnectPrefs() {
    final list = HubRelayClient.exportConnectPreferredHubs().toList(
      growable: false,
    );
    return _services.storage.write(_keyHubConnectPrefs, jsonEncode(list));
  }

  Future<void> _teardownActiveConnection({
    bool invalidateGeneration = false,
  }) async {
    if (invalidateGeneration) {
      _connectionGen++;
      _lastNoticeId = 0;
      _lastDaemonEpoch = '';
      _cancelPendingReconnect();
    }
    _sessionSelectGen++;
    _cancelNoticeWatchdog();
    _inFlightLivenessProbe = null;
    _inFlightLivenessProbeGen = -1;
    _noticeResubscribeTimer?.cancel();
    _noticeResubscribeTimer = null;
    _sessionResubscribeTimer?.cancel();
    _sessionResubscribeTimer = null;
    await _noticeSub?.cancel();
    _noticeSub = null;
    await _sessionWatchSub?.cancel();
    _sessionWatchSub = null;
    await _terminalSub?.cancel();
    _terminalSub = null;
    _nodeRepo = null;
    _sessionRepo = null;
    _noticeRepo = null;
    _workspaceRepo = null;
    _usageRepo = null;
    _pluginRepo = null;
    final conn = _activeConnection;
    _activeConnection = null;
    if (conn != null) {
      await conn.dispose();
    }
  }

  bool _disposed = false;

  void _updateState(
    MobileWorkspaceState Function(MobileWorkspaceState s) updater,
  ) {
    if (_disposed || !ref.mounted) {
      return;
    }
    state = updater(state);
  }

  void _disposeResources() {
    _disposed = true;
    _connectionGen++;
    _sessionSelectGen++;
    _cancelPendingReconnect();
    if (identical(
      HubRelayClient.onConnectPreferredDetected,
      _connectPreferredCallback,
    )) {
      HubRelayClient.onConnectPreferredDetected = null;
    }
    _connectPreferredCallback = null;
    final deepSub = _deepLinkSub;
    _deepLinkSub = null;
    unawaited(deepSub?.cancel());
    final liveSub = _liveActivityTapSub;
    _liveActivityTapSub = null;
    unawaited(liveSub?.cancel());
    if (!_pluginWindowCommandController.isClosed) {
      unawaited(_pluginWindowCommandController.close());
    }
    if (!_sessionSnapshotHydratedController.isClosed) {
      unawaited(_sessionSnapshotHydratedController.close());
    }
    if (!_sessionFrameController.isClosed) {
      unawaited(_sessionFrameController.close());
    }
    if (!_noticeFrameController.isClosed) {
      unawaited(_noticeFrameController.close());
    }
    _latestHydratedSnapshots.clear();
    _clearExternalImageCache();
    _inFlightApprovalEnrichIds.clear();
    if (_services.systemLink case final DisposablePlatformPort port) {
      unawaited(port.dispose());
    }
    if (_services.liveActivity case final DisposablePlatformPort port) {
      unawaited(port.dispose());
    }
    unawaited(_services.oauthService.stopLoopbackListener());
    unawaited(_teardownActiveConnection());
    unawaited(_services.connectionManager.dispose());
  }
}

/// 移动端运行时依赖 Provider（可在测试 `ProviderScope.overrides` 中精准替换）。
final Provider<MobileRuntimeServices> mobileRuntimeServicesProvider =
    Provider<MobileRuntimeServices>(
      (ref) => MobileRuntimeServices.production(),
    );

/// 全局工作区状态 Provider。
final NotifierProvider<MobileWorkspaceNotifier, MobileWorkspaceState>
mobileWorkspaceProvider =
    NotifierProvider<MobileWorkspaceNotifier, MobileWorkspaceState>(
      MobileWorkspaceNotifier.new,
    );
