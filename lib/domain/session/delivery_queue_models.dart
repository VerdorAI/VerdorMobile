/// 多模态附件配额校验、输入舱 `@`/`/` 触发词法、双车道运行中队列与命令幂等对账领域模型（纯 Dart）。
///
/// 依据 `design/0022`、`design/0054`、`design/0086`、`design/0096` 与 `spec/0007`：
/// - 附件配额与 `VerdorDaemon/internal/daemon/actor_attachments.go` 保持字节级一致
///   （单轮 `<= 16` 项、单图 `<= 10 MiB`、单内联文档 `<= 4 MiB`、总内联载荷 `<= 20 MiB`、
///   缩略图 `<= 192 KiB`、禁传压缩归档包）；
/// - 严格分离输入舱待发原件 [ComposerAttachmentDraft] 与不含原件 `data` 的历史消息块
///   [TimelineAttachmentDescriptor]；
/// - 精确建模 `QueueUpdatedEvent` 双车道（无 ID 引擎内生 `steering` 项不可按 ID 撤回、
///   `paused` 为全队列级状态、`expectedQueueRevision` CAS 保护）与 `GetSessionCommandResult`
///   真实执行态对账（严禁把 `found == true && FAILED` 误判为成功）。
library;

import 'dart:typed_data';

/// 附件协议分类（对齐 `session.proto` `AttachmentKind`）。
enum MobileAttachmentKind {
  /// 内联图片二进制附件（`ATTACHMENT_KIND_IMAGE`，上限 `10 MiB`）。
  image,

  /// 远端宿主机本地路径引用（`ATTACHMENT_KIND_FILE_LINK`）。
  fileLink,

  /// 内联文档/文本二进制附件（`ATTACHMENT_KIND_INLINE_FILE`，上限 `4 MiB`）。
  inlineFile,
}

/// 输入舱待发送多模态附件草稿（持有完整原始 `bytes` 与预生成缩略图）。
final class ComposerAttachmentDraft {
  /// 构造输入舱待发附件草稿。
  const ComposerAttachmentDraft({
    required this.id,
    required this.name,
    required this.mimeType,
    required this.kind,
    required this.bytes,
    this.thumbnailBytes,
    this.localPath = '',
    this.width,
    this.height,
  });

  /// 本地草稿槽位唯一标识。
  final String id;

  /// 文件展示名称。
  final String name;

  /// 标准 MIME 类型。
  final String mimeType;

  /// 附件协议类型。
  final MobileAttachmentKind kind;

  /// 原始文件完整二进制数据。
  final Uint8List bytes;

  /// 可选预压缩缩略图字节（`<= 192 KiB`）。
  final Uint8List? thumbnailBytes;

  /// 可选宿主机路径（仅 `fileLink` 使用）。
  final String localPath;

  /// 可选图片像素宽。
  final int? width;

  /// 可选图片像素高。
  final int? height;

  /// 原始文件字节大小。
  int get sizeBytes => bytes.length;

  /// 是否为图片类型附件。
  bool get isImage =>
      kind == MobileAttachmentKind.image ||
      mimeType.toLowerCase().startsWith('image/');
}

/// 时间线历史消息或回退事件中的只读附件描述符（映射 `AttachmentContentBlock`，**不含原件 `data`**）。
final class TimelineAttachmentDescriptor {
  /// 构造时间线只读附件描述符。
  const TimelineAttachmentDescriptor({
    required this.name,
    required this.mimeType,
    required this.kind,
    this.localPath = '',
    this.sizeBytes = 0,
    this.thumbnailBytes,
  });

  /// 文件名。
  final String name;

  /// MIME 类型。
  final String mimeType;

  /// 附件分类。
  final MobileAttachmentKind kind;

  /// 远端 Daemon 落盘暂存的宿主机路径（供 `ReadExternalFile` 按需加载原图）。
  final String localPath;

  /// 原始文件体积（字节）。
  final int sizeBytes;

  /// 可选缩略图字节（`<= 192 KiB`，可能为空）。
  final Uint8List? thumbnailBytes;

  /// 是否为图片附件。
  bool get isImage =>
      kind == MobileAttachmentKind.image ||
      mimeType.toLowerCase().startsWith('image/');
}

/// 多模态附件配额与扩展名安全校验器（100% 对齐 `VerdorDaemon` `actor_attachments.go`）。
abstract final class AttachmentQuotaValidator {
  /// 单轮允许携带的最大附件数量。
  static const int maxTurnAttachments = 16;

  /// 单张内联图片最大字节数（`10 MiB`）。
  static const int maxInlineImageBytes = 10 * 1024 * 1024;

  /// 单个内联非图片文档最大字节数（`4 MiB`）。
  static const int maxInlineFileBytes = 4 * 1024 * 1024;

  /// 单轮全部内联附件累计最大字节数（`20 MiB`）。
  static const int maxTotalInlineAttachmentBytes = 20 * 1024 * 1024;

  /// 缩略图长边推荐像素上限。
  static const int maxThumbnailEdgePx = 320;

  /// 服务端落库保留的缩略图最大字节数（`192 KiB`）。
  static const int maxStoredThumbnailBytes = 192 * 1024;

  /// 禁止走 `INLINE_FILE` 内联上传的压缩归档与磁盘镜像后缀集合。
  static const Set<String> disallowedInlineArchiveExts = <String>{
    '.zip',
    '.tar',
    '.gz',
    '.tgz',
    '.bz2',
    '.xz',
    '.7z',
    '.rar',
    '.zst',
    '.dmg',
    '.iso',
    '.pkg',
  };

  /// 根据文件名与 MIME 推断附件分类。
  static MobileAttachmentKind inferKind({
    required String fileName,
    required String mimeType,
  }) {
    final lowerMime = mimeType.trim().toLowerCase();
    if (lowerMime.startsWith('image/')) {
      return MobileAttachmentKind.image;
    }
    final lowerName = fileName.trim().toLowerCase();
    for (final ext in const <String>[
      '.png',
      '.jpg',
      '.jpeg',
      '.webp',
      '.gif',
      '.bmp',
      '.heic',
      '.heif',
    ]) {
      if (lowerName.endsWith(ext)) {
        return MobileAttachmentKind.image;
      }
    }
    return MobileAttachmentKind.inlineFile;
  }

  /// 判断文件名是否命中服务端禁止内联上传的归档格式。
  static bool isDisallowedArchiveFileName(String fileName) {
    final lower = fileName.trim().toLowerCase();
    if (lower.isEmpty) {
      return false;
    }
    for (final ext in disallowedInlineArchiveExts) {
      if (lower.endsWith(ext)) {
        return true;
      }
    }
    return false;
  }

  /// 校验向当前草稿列表 [existing] 追加新附件是否符合全部业务配额；通过返回 `null`，超限返回自然中文说明。
  static String? validateAddition({
    required List<ComposerAttachmentDraft> existing,
    required String fileName,
    required MobileAttachmentKind kind,
    required int byteLength,
  }) {
    if (byteLength <= 0) {
      return '所选文件为空，无法添加。';
    }
    if (existing.length >= maxTurnAttachments) {
      return '单次发送最多添加 $maxTurnAttachments 个附件。';
    }
    if (kind == MobileAttachmentKind.inlineFile &&
        isDisallowedArchiveFileName(fileName)) {
      return '暂不支持直接发送压缩包或安装包文件（$fileName），请选择具体的文档或图片。';
    }
    if (kind == MobileAttachmentKind.image &&
        byteLength > maxInlineImageBytes) {
      return '图片「$fileName」超过 10 MB 上限，请压缩或裁剪后再添加。';
    }
    if (kind == MobileAttachmentKind.inlineFile &&
        byteLength > maxInlineFileBytes) {
      return '文档「$fileName」超过 4 MB 上限，请精简后再添加。';
    }
    final currentTotal = existing.fold<int>(
      0,
      (sum, item) =>
          item.kind == MobileAttachmentKind.fileLink ? sum : sum + item.sizeBytes,
    );
    final addedInline = kind == MobileAttachmentKind.fileLink ? 0 : byteLength;
    if (currentTotal + addedInline > maxTotalInlineAttachmentBytes) {
      return '本轮附件累计大小不能超过 20 MB，请先移除部分附件。';
    }
    return null;
  }
}

/// 输入舱 `@` 引用与 `/` 斜杠指令候选来源分类（预留插件扩展槽位，`design/0096`）。
enum ComposerCandidateSource {
  /// 工作区文件系统路径。
  workspace,

  /// 当前会话智能体引擎内置斜杠指令。
  engine,

  /// 已启用开放插件注册的引用或命令（供后续波次零改签名扩展）。
  plugin,
}

/// `@` 工作区文件或实体引用候选模型（序列化提交时转换为 `SubmitTurnCommand.mentions` 字符串）。
final class ComposerFileMention {
  /// 构造引用候选项。
  const ComposerFileMention({
    required this.path,
    required this.label,
    this.kind = 'file',
    this.score = 0,
    this.source = ComposerCandidateSource.workspace,
    this.pluginId = '',
    this.insertToken = '',
  });

  /// 相对工作区的文件或目录路径。
  final String path;

  /// 浮层主展示标签。
  final String label;

  /// 条目类别（如 `'file'`、`'directory'`）。
  final String kind;

  /// 服务端相关性评分。
  final double score;

  /// 候选来源。
  final ComposerCandidateSource source;

  /// 若源自插件则记录 `pluginId`。
  final String pluginId;

  /// 自定义插入标记（为空时默认插入 `@$path`）。
  final String insertToken;

  /// 实际写入输入框的引用文本片段。
  String get effectiveToken =>
      insertToken.isNotEmpty ? insertToken : '@$path';
}

/// `/` 斜杠命令候选模型（保留 `available` 与 `unavailableReason` 防止误触不可用命令）。
final class SlashCommandCandidate {
  /// 构造斜杠命令候选项。
  const SlashCommandCandidate({
    required this.name,
    this.description = '',
    this.usage = '',
    this.available = true,
    this.unavailableReason = '',
    this.source = ComposerCandidateSource.engine,
    this.pluginId = '',
  });

  /// 不带前导斜杠或带前导斜杠的规范命令名（统一归一化去除多余 `/`）。
  final String name;

  /// 命令用途说明。
  final String description;

  /// 可选参数示例。
  final String usage;

  /// 当前会话状态下是否允许执行。
  final bool available;

  /// 当 [available] 为 `false` 时的可读原因。
  final String unavailableReason;

  /// 候选来源。
  final ComposerCandidateSource source;

  /// 若源自插件则记录 `pluginId`。
  final String pluginId;

  /// 去除前导 `/` 后的纯净命令名。
  String get cleanName => name.startsWith('/') ? name.substring(1) : name;

  /// 带前导 `/` 的展示名。
  String get displaySlashName => '/$cleanName';
}

/// 输入框光标处激活的自动补全触发类型。
enum ComposerTriggerKind {
  /// `@` 工作区文件补全。
  mention,

  /// 行首 `/` 斜杠指令补全。
  slash,
}

/// 光标处识别出的活跃触发词区间快照。
final class ActiveComposerTrigger {
  /// 构造活跃触发词快照。
  const ActiveComposerTrigger({
    required this.kind,
    required this.query,
    required this.tokenStart,
    required this.tokenEnd,
  });

  /// 触发类型。
  final ComposerTriggerKind kind;

  /// 触发符之后不含空白的检索关键字。
  final String query;

  /// 包含触发符（`@` 或 `/`）的起始字符下标。
  final int tokenStart;

  /// 当前光标所在的结束字符下标。
  final int tokenEnd;
}

/// 输入框 `@` 与 `/` 实时词法检测与候选替换纯函数工具。
abstract final class ComposerTriggerDetector {
  /// 根据输入框全文 [text] 与光标位置 [cursorOffset] 提取当前活跃的 `@` 或 `/` 触发词。
  static ActiveComposerTrigger? detect(String text, int cursorOffset) {
    if (text.isEmpty) {
      return null;
    }
    final safeCursor = cursorOffset < 0
        ? text.length
        : (cursorOffset > text.length ? text.length : cursorOffset);
    if (safeCursor == 0) {
      return null;
    }

    // 1. 首字符 `/` 斜杠指令：仅当全文去前导空白后以 `/` 开头且光标仍在首个命令词内时激活。
    final leadingTrimmed = text.trimLeft();
    final leadingSpaces = text.length - leadingTrimmed.length;
    if (leadingTrimmed.startsWith('/') && safeCursor > leadingSpaces) {
      final tokenSlice = text.substring(leadingSpaces + 1, safeCursor);
      if (!RegExp(r'\s').hasMatch(tokenSlice)) {
        return ActiveComposerTrigger(
          kind: ComposerTriggerKind.slash,
          query: tokenSlice,
          tokenStart: leadingSpaces,
          tokenEnd: safeCursor,
        );
      }
    }

    // 2. 光标前最近一个词首 `@` 引用（前一个字符须为字符串开头或空白符，排除邮箱 `a@b`）。
    var idx = safeCursor - 1;
    while (idx >= 0 && !RegExp(r'\s').hasMatch(text[idx])) {
      if (text[idx] == '@') {
        final atStartOrAfterSpace =
            idx == 0 || RegExp(r'\s').hasMatch(text[idx - 1]);
        if (atStartOrAfterSpace) {
          return ActiveComposerTrigger(
            kind: ComposerTriggerKind.mention,
            query: text.substring(idx + 1, safeCursor),
            tokenStart: idx,
            tokenEnd: safeCursor,
          );
        }
        break;
      }
      idx--;
    }
    return null;
  }

  /// 将选中的候选词 [replacementToken]（如 `@lib/main.dart` 或 `/compact`）替换进 [text]，返回新文本与新光标位置。
  static ({String text, int cursorOffset}) applyReplacement({
    required String text,
    required ActiveComposerTrigger trigger,
    required String replacementToken,
  }) {
    final before = text.substring(0, trigger.tokenStart);
    final after = text.substring(trigger.tokenEnd);
    final needsTrailingSpace = after.isEmpty || !after.startsWith(' ');
    final inserted = needsTrailingSpace
        ? '$replacementToken '
        : replacementToken;
    final nextText = '$before$inserted$after';
    return (text: nextText, cursorOffset: before.length + inserted.length);
  }
}

/// 消息投递意图（完整对齐 `session.proto` `DeliveryIntent`）。
enum MobileDeliveryIntent {
  /// 默认自动模式：空闲立即开轮，运行中自动入队。
  auto,

  /// 显式排队：当前轮结束后按序执行。
  enqueue,

  /// 优先插队（Steer）：在当前轮工具边界实时纠偏注入，不强制硬中断。
  insert,

  /// 立即中断并发送：由 Daemon 编排中断当前轮、排空后立即派发。
  sendNow,

  /// 对非阻塞 `ask_question` 的最高优先级决策回答。
  reply,
}

/// 服务端受理投递指令后的实际处置流向（对齐 `DeliveryDisposition`）。
enum MobileDeliveryDisposition {
  /// 未指定（兼容旧版 Daemon）。
  unspecified,

  /// 已立即开启新回合。
  started,

  /// 已进入待发队列。
  queued,

  /// 正在作为同轮插队纠偏注入。
  steering,

  /// 正在等待当前工具小轮边界。
  waitingBoundary,

  /// 正在中断当前回合准备派发。
  interrupting,

  /// 正在等待前置审批完成。
  waitingApproval,
}

/// 幂等命令落库执行状态（对齐 `CommandOperationState`）。
enum MobileCommandOpState {
  /// 未指定。
  unspecified,

  /// 已排队待处理。
  pending,

  /// 正在执行中。
  running,

  /// 已成功完成。
  completed,

  /// 执行失败（即使 `found == true` 也必须视为失败并恢复用户草稿）。
  failed,

  /// 被业务规则拒绝。
  rejected,

  /// 状态未知。
  unknown,
}

/// 队列投递异常项（对应 `session.proto` `DeliveryIssue`）。
final class MobileDeliveryIssue {
  /// 构造队列投递异常项。
  const MobileDeliveryIssue({
    required this.deliveryId,
    required this.text,
    required this.state,
  });

  /// 关联待发项 ID。
  final String deliveryId;

  /// 待发消息摘要。
  final String text;

  /// 异常状态说明。
  final String state;
}

/// 双车道待发队列中的单条消息投影。
final class MobileQueuedDelivery {
  /// 构造单条待发队列项。
  const MobileQueuedDelivery({
    required this.prompt,
    required this.lane,
    this.deliveryId,
    this.localAttachmentCount,
  });

  /// 宿主队列分配的唯一 ID；**引擎内生 `steering` 条目为 `null`，禁止展示单条撤回/移至队首**。
  final String? deliveryId;

  /// 待发消息文本。
  final String prompt;

  /// 所属队列车道（`'steering'` 插队车道 或 `'followUp'` 排队车道）。
  final String lane;

  /// 仅当本机缓存已知该 `deliveryId` 附带的附件数量时非空（绝不把跨端未知项伪造为 `0`）。
  final int? localAttachmentCount;

  /// 是否属于宿主托管、允许通过 `ManageDeliveryCommand` 按 ID 撤回或提权的条目。
  bool get isHostManaged => deliveryId != null && deliveryId!.trim().isNotEmpty;
}

/// 运行中会话双车道待发队列权威快照（精确映射 `QueueUpdatedEvent`）。
final class DeliveryQueueSnapshot {
  /// 构造双车道待发队列快照。
  const DeliveryQueueSnapshot({
    this.steering = const <MobileQueuedDelivery>[],
    this.followUp = const <MobileQueuedDelivery>[],
    this.paused = false,
    this.queueRevision = 0,
    this.issues = const <MobileDeliveryIssue>[],
  });

  /// 插队（Steering）车道条目列表（前缀有 ID，尾部可能含无 ID 的引擎内生项）。
  final List<MobileQueuedDelivery> steering;

  /// 排队跟进（Follow-up）车道条目列表。
  final List<MobileQueuedDelivery> followUp;

  /// 全队列是否已处于暂停派发态（全队列级属性，非单条属性）。
  final bool paused;

  /// 服务端单调递增队列版本号（供 `ManageDeliveryCommand.expected_queue_revision` CAS 校验）。
  final int queueRevision;

  /// 未确认的队列异常条目列表。
  final List<MobileDeliveryIssue> issues;

  /// 队列总待发条数。
  int get totalCount => steering.length + followUp.length;

  /// 队列与待处理异常是否全部为空。
  bool get isEmpty => steering.isEmpty && followUp.isEmpty && issues.isEmpty;
}

/// 在途 `SendSessionCommand` 本地幂等跟踪记录（防网络闪断丢弃 `client_cmd_id`）。
final class InFlightCommandRecord {
  /// 构造在途指令跟踪记录。
  const InFlightCommandRecord({
    required this.clientCmdId,
    required this.sessionId,
    required this.prompt,
    this.mentions = const <String>[],
    this.attachments = const <ComposerAttachmentDraft>[],
    this.intent = MobileDeliveryIntent.auto,
    this.expectedSegmentId = 0,
    this.uncertainAfterTransportError = false,
  });

  /// 稳定客户端幂等命令 ID。
  final String clientCmdId;

  /// 目标会话 ID。
  final String sessionId;

  /// 提交时的原始提示词。
  final String prompt;

  /// 提交时的引用路径列表。
  final List<String> mentions;

  /// 提交时的完整附件草稿缓存。
  final List<ComposerAttachmentDraft> attachments;

  /// 提交时的投递意图。
  final MobileDeliveryIntent intent;

  /// 提交时锁定的跨渠道运行段序号（重连 `notFound` 安全补发时携带）。
  final int expectedSegmentId;

  /// 是否因传输中断导致结果未知、正等待重连后 `GetSessionCommandResult` 对账。
  final bool uncertainAfterTransportError;

  /// 返回更新未知传输标志后的副本。
  InFlightCommandRecord markUncertain() {
    return InFlightCommandRecord(
      clientCmdId: clientCmdId,
      sessionId: sessionId,
      prompt: prompt,
      mentions: mentions,
      attachments: attachments,
      intent: intent,
      expectedSegmentId: expectedSegmentId,
      uncertainAfterTransportError: true,
    );
  }
}

/// `GetSessionCommandResult` 重连幂等对账裁决结论。
enum CommandReconcileOutcome {
  /// 服务端确认已成功受理或已完成，可安全消解在途记录。
  acceptedOrCompleted,

  /// 服务端仍在异步处理中，继续保持等待。
  stillRunning,

  /// 服务端记录存在但执行失败或被拒绝（`found == true && FAILED/REJECTED`），须提示失败并恢复草稿。
  failedOrRejected,

  /// 服务端未收到该指令（`found == false`），允许复用原 `client_cmd_id` 重试或恢复草稿。
  notFound,
}

/// 双车道队列与命令幂等对账纯函数归约器。
abstract final class DeliveryQueueReducer {
  /// 从 `QueueUpdatedEvent` 平行数组字段归约生成 [DeliveryQueueSnapshot]。
  static DeliveryQueueSnapshot fromWireFields({
    required List<String> steeringPrompts,
    required List<String> steeringIds,
    required List<String> followUpPrompts,
    required List<String> followUpIds,
    required bool paused,
    required int queueRevision,
    List<MobileDeliveryIssue> incomingIssues = const <MobileDeliveryIssue>[],
    bool issuesComplete = false,
    List<MobileDeliveryIssue> previousIssues = const <MobileDeliveryIssue>[],
    Map<String, List<ComposerAttachmentDraft>> localAttachmentsByDeliveryId =
        const <String, List<ComposerAttachmentDraft>>{},
  }) {
    final steeringItems = <MobileQueuedDelivery>[];
    for (var i = 0; i < steeringPrompts.length; i++) {
      // `steering_ids` 仅对齐宿主管理的前缀；超出部分的引擎自有项 `deliveryId` 置为 `null`。
      final rawId = i < steeringIds.length ? steeringIds[i].trim() : '';
      final id = rawId.isNotEmpty ? rawId : null;
      final cachedAtt = id != null ? localAttachmentsByDeliveryId[id] : null;
      steeringItems.add(
        MobileQueuedDelivery(
          deliveryId: id,
          prompt: steeringPrompts[i],
          lane: 'steering',
          localAttachmentCount: cachedAtt?.length,
        ),
      );
    }

    final followUpItems = <MobileQueuedDelivery>[];
    for (var i = 0; i < followUpPrompts.length; i++) {
      final rawId = i < followUpIds.length ? followUpIds[i].trim() : '';
      final id = rawId.isNotEmpty ? rawId : null;
      final cachedAtt = id != null ? localAttachmentsByDeliveryId[id] : null;
      followUpItems.add(
        MobileQueuedDelivery(
          deliveryId: id,
          prompt: followUpPrompts[i],
          lane: 'followUp',
          localAttachmentCount: cachedAtt?.length,
        ),
      );
    }

    final List<MobileDeliveryIssue> resolvedIssues;
    if (issuesComplete) {
      resolvedIssues = incomingIssues;
    } else if (incomingIssues.isEmpty) {
      resolvedIssues = previousIssues;
    } else {
      final byId = <String, MobileDeliveryIssue>{
        for (final prev in previousIssues) prev.deliveryId: prev,
        for (final next in incomingIssues) next.deliveryId: next,
      };
      resolvedIssues = byId.values.toList(growable: false);
    }

    return DeliveryQueueSnapshot(
      steering: List<MobileQueuedDelivery>.unmodifiable(steeringItems),
      followUp: List<MobileQueuedDelivery>.unmodifiable(followUpItems),
      paused: paused,
      queueRevision: queueRevision,
      issues: List<MobileDeliveryIssue>.unmodifiable(resolvedIssues),
    );
  }

  /// 根据 `GetSessionCommandResult` 返回的多维状态精确判定在途命令结局。
  static CommandReconcileOutcome evaluateCommandResult({
    required bool found,
    required bool ackRejected,
    required MobileCommandOpState operationState,
  }) {
    if (!found) {
      return CommandReconcileOutcome.notFound;
    }
    if (ackRejected ||
        operationState == MobileCommandOpState.failed ||
        operationState == MobileCommandOpState.rejected) {
      return CommandReconcileOutcome.failedOrRejected;
    }
    if (operationState == MobileCommandOpState.pending ||
        operationState == MobileCommandOpState.running) {
      return CommandReconcileOutcome.stillRunning;
    }
    return CommandReconcileOutcome.acceptedOrCompleted;
  }
}

/// `CreateSessionStream` 冷启动步骤状态。
enum MobileBootstrapStepState {
  /// 正在准备中。
  running,

  /// 已完成。
  completed,

  /// 已跳过。
  skipped,

  /// 失败。
  failed,
}

/// `CreateSessionStream` 单条冷启动准备进度模型。
final class MobileBootstrapStep {
  /// 构造流式建会步骤进度模型。
  const MobileBootstrapStep({
    required this.phase,
    required this.displayLabel,
    required this.state,
    this.detail = '',
    this.durationMs = 0,
    this.errorMessage = '',
  });

  /// 原始阶段标识。
  final String phase;

  /// 遵循 `spec/0007` 的自然中文阶段标题。
  final String displayLabel;

  /// 步骤当前状态。
  final MobileBootstrapStepState state;

  /// 可选补充说明。
  final String detail;

  /// 耗时（毫秒）。
  final int durationMs;

  /// 失败时的可读错误提示。
  final String errorMessage;
}

/// `CreateSessionStream` 返回 `BootstrapAuthRequiredEvent` 时的认证引导模型。
final class MobileBootstrapAuthPrompt {
  /// 构造建会未登录引擎引导提示。
  const MobileBootstrapAuthPrompt({
    required this.providerId,
    required this.providerName,
    required this.reason,
    this.authUrl = '',
    this.accountId = '',
    this.accountLabel = '',
    this.methodLabels = const <String>[],
  });

  /// 服务商/引擎标识。
  final String providerId;

  /// 服务商展示名。
  final String providerName;

  /// 需要登录认证的原因说明。
  final String reason;

  /// 可选外部浏览器 OAuth 登录链接（非 OAuth 方式时可能为空）。
  final String authUrl;

  /// 账号槽位标识。
  final String accountId;

  /// 账号展示名。
  final String accountLabel;

  /// 支持的认证方式说明清单（来自 `auth_methods`）。
  final List<String> methodLabels;
}

/// 将 `BootstrapStepEvent.phase` 内部阶段码映射为符合 `spec/0007` 的自然中文文案（零裸露内部码）。
String formatBootstrapPhaseCopy(String rawPhase) {
  final phase = rawPhase.trim().toLowerCase();
  return switch (phase) {
    'validate_workspace' || 'workspace' => '正在核验工作区目录',
    'project_mount' || 'virtual_project' || 'mount_repos' => '正在挂载项目空间',
    'worktree' || 'create_worktree' => '正在准备独立分支工作树',
    'skills' || 'inject_skills' => '正在加载工作区技能与规则',
    'mcp' || 'mcp_bridge' => '正在连接扩展与工具通道',
    'warmup' || 'open_harness' || 'harness' || 'spawn_agent' => '正在唤醒智能体引擎',
    'persist' || 'create_record' => '正在初始化对话上下文',
    _ => '正在准备对话环境',
  };
}

/// 将底层异常或 gRPC 错误转换为符合 `spec/0007` 的自然中文用户反馈文案（禁止在 L1 横幅裸露 `gRPC Error (...)` 英文堆栈）。
String formatActionFailureForUser(
  String actionLabel, {
  String? rawMessage,
  int? grpcStatusCode,
}) {
  final msg = (rawMessage ?? '').trim();
  final lower = msg.toLowerCase();
  if (lower.contains('ai-managed') || lower.contains('take over control')) {
    return '当前子对话正由上级智能体协同推进，请先点击顶部「接管对话」后再操作。';
  }
  if (lower.contains('active turn is running') &&
      lower.contains('interrupt_if_running')) {
    return '当前仍有回复正在生成，请勾选「中断当前回合并交还」或先停止生成。';
  }
  if (lower.contains('external uncommitted') || lower.contains('drift')) {
    return '检测到工作区存在未提交的外部改动，请先确认覆盖选项后再执行回退。';
  }
  if (grpcStatusCode != null) {
    switch (grpcStatusCode) {
      case 4: // DEADLINE_EXCEEDED
        return '$actionLabel超时，请检查网络后重试。';
      case 7: // PERMISSION_DENIED
        return '$actionLabel被拒绝，请确认当前权限状态。';
      case 9: // FAILED_PRECONDITION
        final hasChinese = RegExp(r'[\u4e00-\u9fff]').hasMatch(msg);
        return hasChinese ? '$actionLabel未完成：$msg' : '$actionLabel条件已变更，正在同步最新状态，请稍后重试。';
      case 12: // UNIMPLEMENTED
        return '远端电脑守护进程版本较旧，暂不支持「$actionLabel」，请升级电脑端后重试。';
      case 14: // UNAVAILABLE
        return '与远端电脑的连接暂时中断，重连后请重试。';
      case 16: // UNAUTHENTICATED
        return '登录状态已失效，请重新验证设备凭据。';
    }
  }
  final hasChinese = RegExp(r'[\u4e00-\u9fff]').hasMatch(msg);
  if (hasChinese && !lower.startsWith('grpc error')) {
    return '$actionLabel失败：$msg';
  }
  return '$actionLabel未成功，请稍后重试。';
}
