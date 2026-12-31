/// 幽篁原生内置工具与开放插件强类型卡片领域模型及终态单调状态机（纯 Dart，零 Flutter 与零 Protobuf 依赖）。
///
/// 依据 `design/0093`、`design/0097`、`design/0062` 与 `design/0018`：
/// - 在纯 Dart 领域层以密封类型 [NativeToolCardModel] 表达全部第一方内置工具、开放插件动作卡
///   （[PluginNativeToolCard]）与外部 MCP 的跨端结构化卡片语义，彻底隔离底层 Protobuf 生成类；
/// - 通过 [NativeToolPhase.mergePhase] 施加终态单调守卫，杜绝断线重连或乱序帧将已落定终态
///   （`succeeded` / `failed` / `denied` / `cancelled`）回退至运行或等待态；
/// - 针对桌面控制卡片 [ComputerNativeToolCard] 严格恪守 `design/0062` C5 脱敏不变量，
///   不承载任何屏幕文本、坐标、按键明文或原始窗口标题字段。
library;

/// 原生内置工具权威生命周期阶段（对齐 `design/0093` 阶段状态机）。
enum NativeToolPhase {
  /// 已捕获调用开始但尚未进入服务端执行现场。
  preparing,

  /// 正在服务端执行现场运行中。
  running,

  /// 阻塞等待用户在任意终端审批裁决。
  waitingApproval,

  /// 阻塞等待用户人工协助（如浏览器临时释放接力）。
  waitingHuman,

  /// 执行成功并已产出权威投影结果。
  succeeded,

  /// 执行失败结束。
  failed,

  /// 被用户或策略拒绝执行。
  denied,

  /// 因回合中断或上下文取消而中止。
  cancelled;

  /// 当前阶段是否已进入不可逆终态。
  bool get isTerminal =>
      this == NativeToolPhase.succeeded ||
      this == NativeToolPhase.failed ||
      this == NativeToolPhase.denied ||
      this == NativeToolPhase.cancelled;

  /// 依终态单调守卫合并 [current] 与新到达阶段 [incoming]。
  ///
  /// - 若 [current] 已处于终态（[isTerminal] 为 `true`），始终保留 [current]，拒绝非终态倒退
  ///   及迟到外部帧覆写先落定的权威终态；
  /// - 若 [current] 已推进至 `preparing` 之后的活跃态，迟到的 `preparing` 帧亦不会回退阶段。
  static NativeToolPhase mergePhase(
    NativeToolPhase current,
    NativeToolPhase incoming,
  ) {
    if (current.isTerminal) {
      return current;
    }
    if (incoming == NativeToolPhase.preparing &&
        current != NativeToolPhase.preparing) {
      return current;
    }
    return incoming;
  }
}

/// 原生内置工具与受管扩展能力所属领域枚举（`design/0093`）。
enum NativeToolDomainKind {
  /// 内置浏览器控制域（`verdor_browser_*`）。
  browser,

  /// 产物交付子系统域（`verdor_artifact_*`）。
  artifact,

  /// 产物与源码批注评论域（`verdor_comment_*`）。
  comment,

  /// 桌面窗口控制域（`verdor_computer_*`，C5 强制脱敏）。
  computer,

  /// 子会话与多智能体编排域。
  subsession,

  /// 项目库与工作区目录挂载域。
  workspaceMount,

  /// 持久化自动化任务域。
  automation,

  /// 动态技能发现与读取域。
  skill,

  /// 会话元数据、标签、改名与归档域。
  sessionMeta,

  /// 快捷终端输出只读溯源域（`verdor_read_shell_output`）。
  quickShell,

  /// 幽篁开放插件能力域。
  plugin,

  /// 托管或外部第三方 MCP 工具域。
  externalMcp,
}

/// 浏览器工具动作枚举（零 Protobuf 依赖）。
enum NativeToolBrowserAction {
  /// 列举已打开网页标签。
  listTabs,

  /// 打开新网页标签。
  open,

  /// 导航、前进、后退或刷新页面。
  navigate,

  /// 读取页面结构快照。
  snapshot,

  /// 点击页面元素。
  click,

  /// 悬停页面元素。
  hover,

  /// 拖拽页面元素。
  drag,

  /// 填写页面输入框（严禁携带输入明文）。
  fill,

  /// 选择下拉选项。
  select,

  /// 上传页面文件。
  uploadFile,

  /// 发送页面按键。
  press,

  /// 滚动页面视口。
  scroll,

  /// 处理网页弹窗。
  handleDialog,

  /// 临时释放控制权等待人工协助。
  temporaryRelease,

  /// 等待页面元素或状态就绪。
  wait,

  /// 截取页面画面。
  screenshot,

  /// 读取页面控制台输出。
  console,

  /// 检查页面网络请求。
  network,

  /// 关闭网页标签。
  closeTab,

  /// 执行页面脚本。
  evaluate,

  /// 执行高级页面调试命令。
  cdpCommand,

  /// 未知或兼容扩展动作。
  unknown,
}

/// 产物工具动作枚举（零 Protobuf 依赖）。
enum NativeToolArtifactAction {
  /// 创建新产物。
  create,

  /// 更新既有产物。
  update,

  /// 从工作区导入产物。
  import,

  /// 读取产物内容。
  read,

  /// 列举会话产物。
  list,

  /// 删除产物。
  delete,

  /// 查看产物历史版本。
  versions,

  /// 恢复至指定历史版本。
  restore,

  /// 列举支持的产物类型。
  listTypes,

  /// 读取指定产物类型说明。
  readType,

  /// 未知或兼容扩展动作。
  unknown,
}

/// 评论工具动作枚举（零 Protobuf 依赖）。
enum NativeToolCommentAction {
  /// 读取评论列表。
  read,

  /// 回复评论线程。
  reply,

  /// 标记解决评论线程。
  resolve,

  /// 未知或兼容扩展动作。
  unknown,
}

/// 桌面窗口控制动作枚举（零 Protobuf 依赖，遵循 `design/0062` C5 脱敏）。
enum NativeToolComputerAction {
  /// 查询桌面控制状态。
  status,

  /// 列举可见应用窗口。
  listWindows,

  /// 切换目标应用窗口。
  selectWindow,

  /// 启动目标桌面应用。
  openApp,

  /// 观察目标应用界面。
  observe,

  /// 执行脱敏桌面界面动作。
  act,

  /// 释放桌面控制权。
  release,

  /// 未知或兼容扩展动作。
  unknown,
}

/// 原生内置工具微卡强类型密封基类。
///
/// 所有子类均为不可变纯 Dart 值对象，通过 [mergeWith] 在流式更新与快照水合期间
/// 施加终态单调守卫并保留已落定的权威字段。
sealed class NativeToolCardModel {
  /// 构造原生内置工具微卡公共基座字段。
  const NativeToolCardModel({
    required this.toolCallId,
    required this.executionId,
    required this.domain,
    required this.actionKey,
    required this.phase,
    this.synthetic = false,
  });

  /// 外部或内生引擎工具调用唯一标识（可为空，优先用于时间线去重）。
  final String toolCallId;

  /// 服务端执行现场权威标识（如 `nt_<uuidv7>`，当 [toolCallId] 为空时兜底）。
  final String executionId;

  /// 工具所属能力域。
  final NativeToolDomainKind domain;

  /// 稳定的短动作标识（如 `create`、`temporary_release`、`spawn`）。
  final String actionKey;

  /// 当前生命周期阶段。
  final NativeToolPhase phase;

  /// 是否为回合终态防漏报合成的兜底条目。
  final bool synthetic;

  /// 返回优先取 [toolCallId]、空时回退 [executionId] 的稳定关联键。
  String get stableKey {
    final primary = toolCallId.trim();
    if (primary.isNotEmpty) {
      return primary;
    }
    return executionId.trim();
  }

  /// 返回固定格式的时间线节点 ID：`native-tool-<toolCallId|executionId>`。
  String get timelineItemId {
    final key = stableKey;
    if (key.isNotEmpty) {
      return 'native-tool-$key';
    }
    final act = actionKey.trim().isNotEmpty ? actionKey.trim() : 'unknown';
    return 'native-tool-${domain.name}-$act';
  }

  /// 将新到达的同调用更新 [incoming] 与当前状态合并。
  ///
  /// 遵循终态单调守卫：若当前卡片已处于终态且 [incoming] 仍为非终态，直接保留当前状态；
  /// 否则以非空字段增量富化，并用 [NativeToolPhase.mergePhase] 推进阶段。
  NativeToolCardModel mergeWith(NativeToolCardModel incoming) {
    if (phase.isTerminal && !incoming.phase.isTerminal) {
      return this;
    }
    final mergedPhase = NativeToolPhase.mergePhase(phase, incoming.phase);
    final mergedToolCallId = _preferNonEmpty(incoming.toolCallId, toolCallId);
    final mergedExecId = _preferNonEmpty(incoming.executionId, executionId);
    final mergedActionKey = _preferNonEmpty(incoming.actionKey, actionKey);
    final mergedSynthetic = synthetic && incoming.synthetic;

    if (this is GenericNativeToolCard && incoming is! GenericNativeToolCard) {
      return incoming._withCommon(
        toolCallId: mergedToolCallId,
        executionId: mergedExecId,
        actionKey: mergedActionKey,
        phase: mergedPhase,
        synthetic: mergedSynthetic,
      );
    }

    return _mergeTyped(
      incoming,
      toolCallId: mergedToolCallId,
      executionId: mergedExecId,
      actionKey: mergedActionKey,
      phase: mergedPhase,
      synthetic: mergedSynthetic,
    );
  }

  NativeToolCardModel _withCommon({
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  });

  NativeToolCardModel _mergeTyped(
    NativeToolCardModel incoming, {
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  });
}

/// 浏览器控制微卡模型（含 `temporary_release` 人工接力、跳转摘要与截屏标记）。
final class BrowserNativeToolCard extends NativeToolCardModel {
  /// 构造浏览器控制微卡。
  const BrowserNativeToolCard({
    required super.toolCallId,
    required super.executionId,
    required super.actionKey,
    required super.phase,
    super.synthetic,
    required this.action,
    this.tabId = '',
    this.displayHost = '',
    this.pageTitle = '',
    this.urlSummary = '',
    this.targetLabel = '',
    this.releaseReason = '',
    this.errorCode = '',
    this.hasScreenshot = false,
    this.tabCount = 0,
    this.controlEpoch = 0,
    this.subAction = '',
    this.previewOnly = false,
  }) : super(domain: NativeToolDomainKind.browser);

  /// 强类型浏览器动作。
  final NativeToolBrowserAction action;

  /// 目标浏览器标签标识。
  final String tabId;

  /// 脱敏后的站点主机名（如 `docs.verdor.dev`）。
  final String displayHost;

  /// 页面标题摘要。
  final String pageTitle;

  /// 去除凭据与片段后的安全 URL 摘要。
  final String urlSummary;

  /// 脱敏后的可读交互目标标签（绝不含表单输入明文）。
  final String targetLabel;

  /// 临时释放等待人工协助的原因说明。
  final String releaseReason;

  /// 结构化错误码（仅用于内部状态判定，UI 需转译为自然中文）。
  final String errorCode;

  /// 本次操作是否已生成页面截图（不内联原始图片字节）。
  final bool hasScreenshot;

  /// 标签总数（用于 `listTabs`）。
  final int tabCount;

  /// 控制权纪元编号。
  final int controlEpoch;

  /// 细分动作标识（如 `back`、`forward`、`reload`）。
  final String subAction;

  /// 是否为非受控仅预览标签。
  final bool previewOnly;

  /// 当前是否正阻塞等待人工在电脑端浏览器完成协助。
  bool get isWaitingHuman => phase == NativeToolPhase.waitingHuman;

  @override
  BrowserNativeToolCard _withCommon({
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    return BrowserNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: action,
      tabId: tabId,
      displayHost: displayHost,
      pageTitle: pageTitle,
      urlSummary: urlSummary,
      targetLabel: targetLabel,
      releaseReason: releaseReason,
      errorCode: errorCode,
      hasScreenshot: hasScreenshot,
      tabCount: tabCount,
      controlEpoch: controlEpoch,
      subAction: subAction,
      previewOnly: previewOnly,
    );
  }

  @override
  BrowserNativeToolCard _mergeTyped(
    NativeToolCardModel incoming, {
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    if (incoming is! BrowserNativeToolCard) {
      return _withCommon(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey,
        phase: phase,
        synthetic: synthetic,
      );
    }
    return BrowserNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: incoming.action != NativeToolBrowserAction.unknown
          ? incoming.action
          : action,
      tabId: _preferNonEmpty(incoming.tabId, tabId),
      displayHost: _preferNonEmpty(incoming.displayHost, displayHost),
      pageTitle: _preferNonEmpty(incoming.pageTitle, pageTitle),
      urlSummary: _preferNonEmpty(incoming.urlSummary, urlSummary),
      targetLabel: _preferNonEmpty(incoming.targetLabel, targetLabel),
      releaseReason: _preferNonEmpty(incoming.releaseReason, releaseReason),
      errorCode: _preferNonEmpty(incoming.errorCode, errorCode),
      hasScreenshot: incoming.hasScreenshot || hasScreenshot,
      tabCount: incoming.tabCount > 0 ? incoming.tabCount : tabCount,
      controlEpoch: incoming.controlEpoch > 0
          ? incoming.controlEpoch
          : controlEpoch,
      subAction: _preferNonEmpty(incoming.subAction, subAction),
      previewOnly: incoming.previewOnly || previewOnly,
    );
  }
}

/// 产物交付微卡模型（支持 `preparing` 呼吸占位、版本落定、冲突、恢复与删除）。
final class ArtifactNativeToolCard extends NativeToolCardModel {
  /// 构造产物微卡。
  const ArtifactNativeToolCard({
    required super.toolCallId,
    required super.executionId,
    required super.actionKey,
    required super.phase,
    super.synthetic,
    required this.action,
    this.artifactId = '',
    this.title = '',
    this.typeName = '',
    this.version = 0,
    this.baseVersion = 0,
    this.fileCount = 0,
    this.changedPathsCount = 0,
    this.conflict = false,
    this.latestVersion = 0,
    this.note = '',
    this.linkedMountId = '',
    this.linkedRelativePath = '',
    this.restoredFromVersion = 0,
    this.deleted = false,
    this.isNewArtifact = false,
  }) : super(domain: NativeToolDomainKind.artifact);

  /// 强类型产物动作。
  final NativeToolArtifactAction action;

  /// 服务端落盘后的产物唯一标识（`preparing` 阶段可能为空）。
  final String artifactId;

  /// 面向用户的产物标题（删除成功时保留删前标题）。
  final String title;

  /// 产物类型名称（如 `document`、`web`、`diagram`）。
  final String typeName;

  /// 当前产物版本号。
  final int version;

  /// 更新前的基准版本号。
  final int baseVersion;

  /// 产物包含的文件总数。
  final int fileCount;

  /// 本次写入变更的文件数量。
  final int changedPathsCount;

  /// 是否检测到乐观锁版本冲突。
  final bool conflict;

  /// 冲突时服务端返回的最新版本号。
  final int latestVersion;

  /// 可选简短说明备注。
  final String note;

  /// 关联工作区挂载标识（用于交付物去重）。
  final String linkedMountId;

  /// 关联工作区相对路径。
  final String linkedRelativePath;

  /// 执行版本恢复时的源版本号。
  final int restoredFromVersion;

  /// 产物是否已被删除。
  final bool deleted;

  /// 导入操作是否新建了产物实体。
  final bool isNewArtifact;

  /// 当前卡片是否已落盘并可响应用户点按查看详情。
  bool get isInteractiveReady =>
      artifactId.isNotEmpty && !deleted && phase != NativeToolPhase.preparing;

  @override
  ArtifactNativeToolCard _withCommon({
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    return ArtifactNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: action,
      artifactId: artifactId,
      title: title,
      typeName: typeName,
      version: version,
      baseVersion: baseVersion,
      fileCount: fileCount,
      changedPathsCount: changedPathsCount,
      conflict: conflict,
      latestVersion: latestVersion,
      note: note,
      linkedMountId: linkedMountId,
      linkedRelativePath: linkedRelativePath,
      restoredFromVersion: restoredFromVersion,
      deleted: deleted,
      isNewArtifact: isNewArtifact,
    );
  }

  @override
  ArtifactNativeToolCard _mergeTyped(
    NativeToolCardModel incoming, {
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    if (incoming is! ArtifactNativeToolCard) {
      return _withCommon(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey,
        phase: phase,
        synthetic: synthetic,
      );
    }
    return ArtifactNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: incoming.action != NativeToolArtifactAction.unknown
          ? incoming.action
          : action,
      artifactId: _preferNonEmpty(incoming.artifactId, artifactId),
      title: _preferNonEmpty(incoming.title, title),
      typeName: _preferNonEmpty(incoming.typeName, typeName),
      version: incoming.version > 0 ? incoming.version : version,
      baseVersion: incoming.baseVersion > 0
          ? incoming.baseVersion
          : baseVersion,
      fileCount: incoming.fileCount > 0 ? incoming.fileCount : fileCount,
      changedPathsCount: incoming.changedPathsCount > 0
          ? incoming.changedPathsCount
          : changedPathsCount,
      conflict: incoming.conflict || conflict,
      latestVersion: incoming.latestVersion > 0
          ? incoming.latestVersion
          : latestVersion,
      note: _preferNonEmpty(incoming.note, note),
      linkedMountId: _preferNonEmpty(incoming.linkedMountId, linkedMountId),
      linkedRelativePath: _preferNonEmpty(
        incoming.linkedRelativePath,
        linkedRelativePath,
      ),
      restoredFromVersion: incoming.restoredFromVersion > 0
          ? incoming.restoredFromVersion
          : restoredFromVersion,
      deleted: incoming.deleted || deleted,
      isNewArtifact: incoming.isNewArtifact || isNewArtifact,
    );
  }
}

/// 产物或工作区文件评论微卡模型。
final class CommentNativeToolCard extends NativeToolCardModel {
  /// 构造评论微卡。
  const CommentNativeToolCard({
    required super.toolCallId,
    required super.executionId,
    required super.actionKey,
    required super.phase,
    super.synthetic,
    required this.action,
    this.artifactId = '',
    this.filePath = '',
    this.threadId = '',
    this.resolved = false,
    this.commentCount = 0,
    this.targetKind = '',
    this.targetId = '',
    this.lineNumber = 0,
  }) : super(domain: NativeToolDomainKind.comment);

  /// 强类型评论动作。
  final NativeToolCommentAction action;

  /// 关联产物标识（若评论挂接在产物上）。
  final String artifactId;

  /// 关联相对文件路径。
  final String filePath;

  /// 评论线程唯一标识。
  final String threadId;

  /// 线程是否已标记解决。
  final bool resolved;

  /// 涉及评论条数。
  final int commentCount;

  /// 评论挂接目标类型（`artifact` 或 `workspace_file`）。
  final String targetKind;

  /// 评论目标标识。
  final String targetId;

  /// 可选行号锚点（用于源码批注定位）。
  final int lineNumber;

  @override
  CommentNativeToolCard _withCommon({
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    return CommentNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: action,
      artifactId: artifactId,
      filePath: filePath,
      threadId: threadId,
      resolved: resolved,
      commentCount: commentCount,
      targetKind: targetKind,
      targetId: targetId,
      lineNumber: lineNumber,
    );
  }

  @override
  CommentNativeToolCard _mergeTyped(
    NativeToolCardModel incoming, {
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    if (incoming is! CommentNativeToolCard) {
      return _withCommon(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey,
        phase: phase,
        synthetic: synthetic,
      );
    }
    return CommentNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: incoming.action != NativeToolCommentAction.unknown
          ? incoming.action
          : action,
      artifactId: _preferNonEmpty(incoming.artifactId, artifactId),
      filePath: _preferNonEmpty(incoming.filePath, filePath),
      threadId: _preferNonEmpty(incoming.threadId, threadId),
      resolved: incoming.resolved || resolved,
      commentCount: incoming.commentCount > 0
          ? incoming.commentCount
          : commentCount,
      targetKind: _preferNonEmpty(incoming.targetKind, targetKind),
      targetId: _preferNonEmpty(incoming.targetId, targetId),
      lineNumber: incoming.lineNumber > 0 ? incoming.lineNumber : lineNumber,
    );
  }
}

/// 桌面窗口控制微卡模型（严格遵守 `design/0062` C5 脱敏红线）。
///
/// 仅承载粗粒度应用名、允许列表动作类别与脱敏标记，严禁存储屏幕文字、坐标、
/// 按键输入值或原始窗口标题。
final class ComputerNativeToolCard extends NativeToolCardModel {
  /// 构造 C5 脱敏桌面控制微卡。
  const ComputerNativeToolCard({
    required super.toolCallId,
    required super.executionId,
    required super.actionKey,
    required super.phase,
    super.synthetic,
    required this.action,
    this.actCategory = '',
    this.appDisplayName = '',
    this.delivery = '',
    this.redacted = true,
  }) : super(domain: NativeToolDomainKind.computer);

  /// 强类型桌面控制动作。
  final NativeToolComputerAction action;

  /// 允许列表内的动作类别（如 `click`、`press`、`type`、`scroll`）。
  final String actCategory;

  /// 操作系统确认的粗粒度应用名称（严禁回退原始窗口标题）。
  final String appDisplayName;

  /// 允许列表内的投递通道标识。
  final String delivery;

  /// 恒为 `true` 的 C5 脱敏标记。
  final bool redacted;

  @override
  ComputerNativeToolCard _withCommon({
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    return ComputerNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: action,
      actCategory: actCategory,
      appDisplayName: appDisplayName,
      delivery: delivery,
      redacted: true,
    );
  }

  @override
  ComputerNativeToolCard _mergeTyped(
    NativeToolCardModel incoming, {
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    if (incoming is! ComputerNativeToolCard) {
      return _withCommon(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey,
        phase: phase,
        synthetic: synthetic,
      );
    }
    return ComputerNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: incoming.action != NativeToolComputerAction.unknown
          ? incoming.action
          : action,
      actCategory: _preferNonEmpty(incoming.actCategory, actCategory),
      appDisplayName: _preferNonEmpty(incoming.appDisplayName, appDisplayName),
      delivery: _preferNonEmpty(incoming.delivery, delivery),
      redacted: true,
    );
  }
}

/// 子会话与跨任务协作微卡模型。
final class SubsessionNativeToolCard extends NativeToolCardModel {
  /// 构造子会话微卡。
  const SubsessionNativeToolCard({
    required super.toolCallId,
    required super.executionId,
    required super.actionKey,
    required super.phase,
    super.synthetic,
    required this.action,
    this.targetSessionId = '',
    this.title = '',
    this.providerId = '',
    this.modelId = '',
    this.isolatedWorktree = false,
    this.subsessionState = '',
    this.handoverToUser = false,
    this.itemCount = 0,
  }) : super(domain: NativeToolDomainKind.subsession);

  /// 子会话操作类型（如 `spawn`、`create_session`、`wait`）。
  final String action;

  /// 目标子会话唯一标识。
  final String targetSessionId;

  /// 目标子会话可读标题。
  final String title;

  /// 目标智能体提供方标识。
  final String providerId;

  /// 目标模型名称。
  final String modelId;

  /// 是否在独立工作目录中隔离运行。
  final bool isolatedWorktree;

  /// 子会话当前状态摘要。
  final String subsessionState;

  /// 是否面向用户交接的新对话（区分 `create_new_session` 与 AI 托管子会话）。
  final bool handoverToUser;

  /// 列表或等待场景的数量统计。
  final int itemCount;

  @override
  SubsessionNativeToolCard _withCommon({
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    return SubsessionNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: action,
      targetSessionId: targetSessionId,
      title: title,
      providerId: providerId,
      modelId: modelId,
      isolatedWorktree: isolatedWorktree,
      subsessionState: subsessionState,
      handoverToUser: handoverToUser,
      itemCount: itemCount,
    );
  }

  @override
  SubsessionNativeToolCard _mergeTyped(
    NativeToolCardModel incoming, {
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    if (incoming is! SubsessionNativeToolCard) {
      return _withCommon(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey,
        phase: phase,
        synthetic: synthetic,
      );
    }
    return SubsessionNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      action: _preferNonEmpty(incoming.action, action),
      targetSessionId: _preferNonEmpty(
        incoming.targetSessionId,
        targetSessionId,
      ),
      title: _preferNonEmpty(incoming.title, title),
      providerId: _preferNonEmpty(incoming.providerId, providerId),
      modelId: _preferNonEmpty(incoming.modelId, modelId),
      isolatedWorktree: incoming.isolatedWorktree || isolatedWorktree,
      subsessionState: _preferNonEmpty(
        incoming.subsessionState,
        subsessionState,
      ),
      handoverToUser: incoming.handoverToUser || handoverToUser,
      itemCount: incoming.itemCount > 0 ? incoming.itemCount : itemCount,
    );
  }
}

/// 开放插件时间线动作卡支持的受控声明式动作类型（零 Protobuf 依赖，`design/0097`）。
enum PluginToolActionKindModel {
  /// 打开本插件在右侧面板注册的声明式视图（支持 `*` 通配蓝图匹配）。
  openView('open_view'),

  /// 打开本插件注册的 `ui.window@v1` 独立窗口蓝图。
  openWindow('open_window'),

  /// 触发本插件 `ui.sdui@v1` 受治理动作（写操作仍受宿主独立审批保护）。
  invokeAction('invoke_action'),

  /// 经 `ui:navigate` 权限校验后跳转至作用域允许的工作区文件或 Git 变更。
  navigateTarget('navigate_target'),

  /// 未知或兼容扩展动作类型（Fail-Closed 忽略）。
  unknown('');

  /// 绑定枚举值与跨端协议字符串标识 [wireValue]。
  const PluginToolActionKindModel(this.wireValue);

  /// 跨端协议约定的小写动作类型标识。
  final String wireValue;

  /// 将协议字符串解析为 [PluginToolActionKindModel]；未知值安全回落为 [unknown]。
  static PluginToolActionKindModel fromWireValue(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final value in values) {
      if (value.wireValue.isNotEmpty && value.wireValue == normalized) {
        return value;
      }
    }
    return PluginToolActionKindModel.unknown;
  }
}

/// 开放插件时间线动作卡上的单枚语义状态徽标值对象（`design/0097`）。
final class PluginToolBadgeModel {
  /// 构造紧凑状态徽标。
  const PluginToolBadgeModel({required this.label, this.tone = 'default'});

  /// 徽标短文案（`<= 32` 字符）。
  final String label;

  /// 语义角色（`default` / `primary` / `muted` / `amber` / `done` / `destructive`）。
  final String tone;
}

/// 开放插件时间线动作卡内的单项键值摘要字段值对象（`design/0097`）。
final class PluginToolFieldModel {
  /// 构造键值摘要字段。
  const PluginToolFieldModel({
    required this.label,
    required this.value,
    this.tone = 'default',
    this.monospace = false,
  });

  /// 字段名（`<= 32` 字符）。
  final String label;

  /// 字段值（已脱敏虚拟路径与 URL，`<= 160` 字符）。
  final String value;

  /// 语义角色。
  final String tone;

  /// 是否使用等宽字体展示（如提交哈希、分支名或编号）。
  final bool monospace;
}

/// 开放插件时间线动作卡上的单个受控声明式动作按钮值对象（`design/0097`）。
final class PluginToolActionModel {
  /// 构造受控声明式动作按钮模型。
  const PluginToolActionModel({
    required this.id,
    required this.label,
    required this.kind,
    this.icon = '',
    this.tone = 'default',
    this.targetId = '',
    this.payloadJson = '',
    this.requiresConfirmation = false,
  });

  /// 稳定动作标识键（`<= 48` 字符）。
  final String id;

  /// 按钮展示文案（`<= 32` 字符）。
  final String label;

  /// 白名单语义图标键（缺省不展示前置图标或按需回落 `puzzle`）。
  final String icon;

  /// 按钮语义色调（`default` / `primary` / `muted` / `amber` / `destructive`）。
  final String tone;

  /// 受控动作路由类型。
  final PluginToolActionKindModel kind;

  /// 目标动态 `viewId`、`windowKey`、`actionId` 或导航语义键。
  final String targetId;

  /// 紧凑 JSON 附加参数字符串。
  final String payloadJson;

  /// 为 `true` 时客户端执行前须先弹出轻量二次确认浮层。
  final bool requiresConfirmation;
}

/// 开放插件时间线强类型动作卡领域模型（零 Flutter / 零 Protobuf 依赖，`design/0097`）。
///
/// 承接 `verdor.core.v1.PluginToolDetail` 的基础身份与富卡片扩展元数据（标题、副标题、
/// 白名单图标、语义色阶、徽标、键值摘要、受控声明式动作按钮与只读紧凑 SDUI 折叠详情），
/// 并在流式更新或快照刷新时按非空字段合并，确保终态富卡片不被后续事件覆写清零。
final class PluginNativeToolCard extends NativeToolCardModel {
  /// 构造开放插件强类型动作卡。
  const PluginNativeToolCard({
    required super.toolCallId,
    required super.executionId,
    required super.actionKey,
    required super.phase,
    super.synthetic,
    required this.pluginId,
    this.pluginDisplayName = '',
    this.toolName = '',
    this.requiresApproval = false,
    this.title = '',
    this.subtitle = '',
    this.icon = '',
    this.tone = '',
    this.badges = const <PluginToolBadgeModel>[],
    this.fields = const <PluginToolFieldModel>[],
    this.actions = const <PluginToolActionModel>[],
    this.compactSduiTitle = '',
    this.compactSduiJson = '',
    this.hasLiveProgress = false,
    this.cardSchemaVersion = 0,
  }) : super(domain: NativeToolDomainKind.plugin);

  /// 宿主权威签发的开放插件唯一标识。
  final String pluginId;

  /// 面向用户的插件展示名称。
  final String pluginDisplayName;

  /// 插件暴露的 AI 工具名称。
  final String toolName;

  /// 该调用是否关联宿主独立审批确认。
  final bool requiresApproval;

  /// 面向人类的语义卡片标题（`<= 120` 字符）。
  final String title;

  /// 可选单行副标题（`<= 180` 字符）。
  final String subtitle;

  /// 白名单语义图标键（未命中时 UI 层确定性回落 `puzzle`）。
  final String icon;

  /// 卡片语义角色（`default` / `primary` / `muted` / `amber` / `done` / `destructive`）。
  final String tone;

  /// 状态徽标列表（至多 4 枚）。
  final List<PluginToolBadgeModel> badges;

  /// 键值摘要字段列表（至多 6 项）。
  final List<PluginToolFieldModel> fields;

  /// 受控声明式动作按钮列表（至多 3 项）。
  final List<PluginToolActionModel> actions;

  /// 折叠详情区标题（缺省由 UI 展示「查看详情」）。
  final String compactSduiTitle;

  /// 经 Daemon 裁剪编码的只读紧凑 SDUI 节点数组 JSON（`<= 6 KiB`）。
  final String compactSduiJson;

  /// 是否在运行期推送过独立实时进度事件。
  final bool hasLiveProgress;

  /// 卡片契约版本号（首版为 `1`；`0` 代表旧版无富卡片元数据）。
  final int cardSchemaVersion;

  /// 返回是否携带有效富卡片结构化内容（供移动端高低信号分流判定升格）。
  bool get hasRichContent =>
      cardSchemaVersion > 0 &&
      (title.isNotEmpty ||
          subtitle.isNotEmpty ||
          badges.isNotEmpty ||
          fields.isNotEmpty ||
          actions.isNotEmpty ||
          compactSduiJson.isNotEmpty);

  /// 返回面向用户的插件展示名称（优先 [pluginDisplayName]，缺省回退 [pluginId] 或「扩展」）。
  String get effectivePluginName {
    final display = pluginDisplayName.trim();
    if (display.isNotEmpty) {
      return display;
    }
    final id = pluginId.trim();
    if (id.isNotEmpty) {
      return id;
    }
    return '扩展';
  }

  @override
  PluginNativeToolCard _withCommon({
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    return PluginNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      pluginId: pluginId,
      pluginDisplayName: pluginDisplayName,
      toolName: toolName,
      requiresApproval: requiresApproval,
      title: title,
      subtitle: subtitle,
      icon: icon,
      tone: tone,
      badges: badges,
      fields: fields,
      actions: actions,
      compactSduiTitle: compactSduiTitle,
      compactSduiJson: compactSduiJson,
      hasLiveProgress: hasLiveProgress,
      cardSchemaVersion: cardSchemaVersion,
    );
  }

  @override
  PluginNativeToolCard _mergeTyped(
    NativeToolCardModel incoming, {
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    if (incoming is! PluginNativeToolCard) {
      return _withCommon(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey,
        phase: phase,
        synthetic: synthetic,
      );
    }
    return PluginNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      pluginId: _preferNonEmpty(incoming.pluginId, pluginId),
      pluginDisplayName: _preferNonEmpty(
        incoming.pluginDisplayName,
        pluginDisplayName,
      ),
      toolName: _preferNonEmpty(incoming.toolName, toolName),
      requiresApproval: incoming.requiresApproval || requiresApproval,
      title: _preferNonEmpty(incoming.title, title),
      subtitle: _preferNonEmpty(incoming.subtitle, subtitle),
      icon: _preferNonEmpty(incoming.icon, icon),
      tone: _preferNonEmpty(incoming.tone, tone),
      badges: incoming.badges.isNotEmpty ? incoming.badges : badges,
      fields: incoming.fields.isNotEmpty ? incoming.fields : fields,
      actions: incoming.actions.isNotEmpty ? incoming.actions : actions,
      compactSduiTitle: _preferNonEmpty(
        incoming.compactSduiTitle,
        compactSduiTitle,
      ),
      compactSduiJson: _preferNonEmpty(
        incoming.compactSduiJson,
        compactSduiJson,
      ),
      hasLiveProgress: incoming.hasLiveProgress || hasLiveProgress,
      cardSchemaVersion: incoming.cardSchemaVersion > cardSchemaVersion
          ? incoming.cardSchemaVersion
          : cardSchemaVersion,
    );
  }
}

/// 通用原生能力与外部 MCP 微卡模型。
///
/// 承接工作区挂载、自动化任务、技能读取、会话元数据及外部 MCP 工具。
final class GenericNativeToolCard extends NativeToolCardModel {
  /// 构造通用原生工具微卡。
  const GenericNativeToolCard({
    required super.toolCallId,
    required super.executionId,
    required super.domain,
    required super.actionKey,
    required super.phase,
    super.synthetic,
    required this.title,
    this.summary = '',
    this.badgeLabel = '',
    this.requiresApproval = false,
  });

  /// 面向用户的自然中文动作标题。
  final String title;

  /// 面向用户的精简中文摘要。
  final String summary;

  /// 可选来源或状态微标文案。
  final String badgeLabel;

  /// 该调用是否关联敏感审批确认。
  final bool requiresApproval;

  @override
  GenericNativeToolCard _withCommon({
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    return GenericNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      domain: domain,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      title: title,
      summary: summary,
      badgeLabel: badgeLabel,
      requiresApproval: requiresApproval,
    );
  }

  @override
  GenericNativeToolCard _mergeTyped(
    NativeToolCardModel incoming, {
    required String toolCallId,
    required String executionId,
    required String actionKey,
    required NativeToolPhase phase,
    required bool synthetic,
  }) {
    if (incoming is! GenericNativeToolCard) {
      return _withCommon(
        toolCallId: toolCallId,
        executionId: executionId,
        actionKey: actionKey,
        phase: phase,
        synthetic: synthetic,
      );
    }
    return GenericNativeToolCard(
      toolCallId: toolCallId,
      executionId: executionId,
      domain: domain,
      actionKey: actionKey,
      phase: phase,
      synthetic: synthetic,
      title: _preferNonEmpty(incoming.title, title),
      summary: _preferNonEmpty(incoming.summary, summary),
      badgeLabel: _preferNonEmpty(incoming.badgeLabel, badgeLabel),
      requiresApproval: incoming.requiresApproval || requiresApproval,
    );
  }
}

// ==============================
// 私有字段合并辅助
// ==============================

String _preferNonEmpty(String candidate, String fallback) {
  final trimmed = candidate.trim();
  return trimmed.isNotEmpty ? trimmed : fallback;
}
