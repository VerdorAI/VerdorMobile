/// 快捷终端执行（`design/0104`）纯 Dart 领域模型、能力协商、围栏解析与高危命令检测（零 Flutter 依赖）。
///
/// 依据 `design/0104`、`plan/0109` 与 `spec/0007`：
/// - 定义握手能力位 [kCapabilityQuickShellV1] 与检测辅助函数，老版内核未宣告时客户端静默隐藏入口；
/// - 定义 [QuickShellStatus]、[QuickShellContinuationPhase] 与 [QuickShellTranscriptSnapshot] 纯 Dart 模型；
/// - 提供与 `MarkdownRenderer` 共享的围栏闭合状态（[ParsedMarkdownCodeFence.isFenceClosed]）
///   与标准 Shell 语言白名单校验；
/// - 提供远端高危/破坏性命令与隐藏控制字符（BiDi / 零宽字符）检测，辅助移动端执行前弹出轻量确认单。
library;

/// 远端 Daemon 握手能力位：声明支持 `design/0104` 快捷终端执行与只读溯源协议。
const String kCapabilityQuickShellV1 = 'quick_shell.v1';

/// 判断远端握手能力列表 [capabilities] 是否宣告支持快捷终端执行。
bool supportsQuickShellCapability(Iterable<String> capabilities) {
  return capabilities.contains(kCapabilityQuickShellV1);
}

/// 允许展示「运行」按钮的标准 Shell 围栏语言白名单（全小写归一化）。
const Set<String> kQuickShellRunnableLanguages = <String>{
  'bash',
  'sh',
  'shell',
  'zsh',
  'fish',
  'powershell',
  'pwsh',
  'cmd',
  'console',
};

/// 判断 Markdown 代码块语言标签 [rawLanguage] 是否属于允许快捷运行的标准 Shell 语言。
///
/// 空标签、默认占位 `'code'` 以及非 Shell 语言（如 `python`、`dart`、`js`、`sql`）一律返回 `false`。
bool isQuickShellRunnableLanguage(String rawLanguage) {
  final trimmed = rawLanguage.trim().toLowerCase();
  if (trimmed.isEmpty) {
    return false;
  }
  final firstToken = trimmed.split(RegExp(r'\s+')).first;
  return kQuickShellRunnableLanguages.contains(firstToken);
}

/// 快捷终端任务运行状态（纯 Dart，映射 `verdor.core.v1.TaskStatus`）。
enum QuickShellStatus {
  /// 命令正在远端单命令 PTY 中运行。
  running,

  /// 命令已自然退出（结合 `exitCode` 区分成功与非零退出）。
  exited,

  /// 命令被用户主动停止或进程组查杀。
  killed,

  /// 启动或运行过程中发生系统失败。
  failed,

  /// 任务已取消。
  cancelled,

  /// 状态未知（如守护进程重启后收敛）。
  unknown;

  /// 是否仍在运行中。
  bool get isRunning => this == QuickShellStatus.running;

  /// 是否已进入终态。
  bool get isTerminal => this != QuickShellStatus.running;
}

/// 快捷终端执行完毕后的助手接续状态（纯 Dart，映射 `QuickShellContinuationState`）。
enum QuickShellContinuationPhase {
  /// 仅本地运行，未触发助手接续。
  none,

  /// 等待命令自然结束后自动触发助手接续。
  pendingExit,

  /// 命令已完结，已入队等待当前助手回合结束后接续。
  queued,

  /// 已触发助手接续回合。
  continued,

  /// 用户主动强停或异常重启，已取消自动接续。
  cancelled,
}

/// 快捷终端清洗后纯文本日志查询结果（映射 `GetQuickShellTranscriptResponse`）。
final class QuickShellTranscriptSnapshot {
  /// 构造快捷终端清洗日志快照。
  const QuickShellTranscriptSnapshot({
    required this.taskId,
    required this.content,
    this.startLine = 0,
    this.endLine = 0,
    this.totalLines = 0,
    this.totalBytes = 0,
    this.truncated = false,
    this.rawLogRolled = false,
    this.binaryOmitted = false,
    this.transcriptDisplayPath = '',
  });

  /// 关联后台任务 ID。
  final String taskId;

  /// 返回的纯 UTF-8 清洗日志片段。
  final String content;

  /// 本次返回内容的起始行号（1-based）。
  final int startLine;

  /// 本次返回内容的结束行号（1-based）。
  final int endLine;

  /// 日志总行数。
  final int totalLines;

  /// 日志总字节数。
  final int totalBytes;

  /// 是否受单次字节上限截断。
  final bool truncated;

  /// 原始 ANSI 日志是否发生过滚存覆盖。
  final bool rawLogRolled;

  /// 是否因检测到二进制内容而省略纯文本日志。
  final bool binaryOmitted;

  /// 脱敏后的展示路径（仅辅助说明）。
  final String transcriptDisplayPath;
}

/// 解析出的单个 Markdown 围栏代码块结构（纯 Dart，与 `MarkdownRenderer` 共享闭合判据）。
final class ParsedMarkdownCodeFence {
  /// 构造围栏代码块结构。
  const ParsedMarkdownCodeFence({
    required this.language,
    required this.code,
    required this.isFenceClosed,
    required this.blockIndex,
  });

  /// 声明语言标签（无标签时归一化为 `'code'`）。
  final String language;

  /// 围栏内部代码正文。
  final String code;

  /// 是否已扫描到对应的闭合围栏（`i < lines.length`）；流式未闭合时为 `false`。
  final bool isFenceClosed;

  /// 当前文档中该围栏代码块的 0-based 确定性序号。
  final int blockIndex;

  /// 综合流式状态、闭合状态、节点能力与语言白名单，判断是否应展示「运行」按钮。
  bool canRunQuickShell({
    required bool isStreaming,
    required bool canRunShellCodeBlock,
  }) {
    return !isStreaming &&
        isFenceClosed &&
        canRunShellCodeBlock &&
        isQuickShellRunnableLanguage(language) &&
        code.trim().isNotEmpty;
  }
}

/// 解析 Markdown 文本中的全部围栏代码块并精确记录闭合标志 [ParsedMarkdownCodeFence.isFenceClosed]。
///
/// 采用与 `MarkdownRenderer` 完全一致的逐行围栏扫描语义：
/// 当扫描到闭合 ```` ``` ```` 时 `i < lines.length`，即 `isFenceClosed = true`；
/// 若扫描至文本末尾仍未出现闭合围栏，则 `isFenceClosed = false`。
List<ParsedMarkdownCodeFence> parseMarkdownCodeFences(String raw) {
  final lines = raw.split('\n');
  final fences = <ParsedMarkdownCodeFence>[];
  var i = 0;
  var fenceIndex = 0;

  while (i < lines.length) {
    final trimmed = lines[i].trim();
    if (!trimmed.startsWith('```')) {
      i++;
      continue;
    }
    final lang = trimmed.substring(3).trim();
    final codeBuf = StringBuffer();
    i++;
    while (i < lines.length && !lines[i].trim().startsWith('```')) {
      if (codeBuf.isNotEmpty) {
        codeBuf.writeln();
      }
      codeBuf.write(lines[i]);
      i++;
    }
    final isFenceClosed = i < lines.length;
    if (isFenceClosed) {
      i++;
    }
    fences.add(
      ParsedMarkdownCodeFence(
        language: lang.isEmpty ? 'code' : lang,
        code: codeBuf.toString(),
        isFenceClosed: isFenceClosed,
        blockIndex: fenceIndex++,
      ),
    );
  }
  return List<ParsedMarkdownCodeFence>.unmodifiable(fences);
}

/// 远端快捷终端命令风险评估结果（供移动端执行前轻量确认单使用）。
final class QuickShellRiskAssessment {
  /// 构造命令风险评估结果。
  const QuickShellRiskAssessment({
    required this.isHighRisk,
    required this.hasHiddenCharacters,
    required this.isConsoleSnippet,
    required this.reasons,
  });

  /// 是否命中高危破坏性或提权模式。
  final bool isHighRisk;

  /// 是否包含 BiDi 双向覆盖或零宽不可见控制字符。
  final bool hasHiddenCharacters;

  /// 是否源自 `console` 混合提示符围栏（恒需用户核对）。
  final bool isConsoleSnippet;

  /// 面向用户的自然中文风险提示列表（符合 `spec/0007`）。
  final List<String> reasons;

  /// 是否需要在执行前弹出移动端轻量确认单。
  bool get requiresConfirmation =>
      isHighRisk || hasHiddenCharacters || isConsoleSnippet;
}

/// 检测 [command] 是否包含双向文本覆盖（BiDi）或零宽不可见字符。
bool hasSuspiciousHiddenChars(String command) {
  return _suspiciousHiddenCharsRe.hasMatch(command);
}

/// 判断 [command] 是否命中远端高危破坏性或提权命令模式。
bool isHighRiskShellCommand(String command) {
  return assessQuickShellCommandRisk(command).isHighRisk;
}

/// 对即将发往远端电脑执行的 Shell 命令进行风险评估。
QuickShellRiskAssessment assessQuickShellCommandRisk(
  String command, {
  String language = '',
}) {
  final reasons = <String>[];
  final hidden = hasSuspiciousHiddenChars(command);
  if (hidden) {
    reasons.add('命令包含隐藏控制字符或方向覆盖符，请核对明文后再执行。');
  }

  final normalizedLang = language.trim().toLowerCase();
  final isConsole =
      normalizedLang == 'console' || normalizedLang == 'terminal';
  if (isConsole) {
    reasons.add('该代码段为终端交互示例，已为你提取命令行，请确认无误后执行。');
  }

  var highRisk = false;
  for (final rule in _highRiskRules) {
    if (rule.pattern.hasMatch(command)) {
      highRisk = true;
      if (!reasons.contains(rule.reason)) {
        reasons.add(rule.reason);
      }
    }
  }

  return QuickShellRiskAssessment(
    isHighRisk: highRisk,
    hasHiddenCharacters: hidden,
    isConsoleSnippet: isConsole,
    reasons: List<String>.unmodifiable(reasons),
  );
}

/// 从 `console` 围栏中剥离常见的提示符前缀（`$ ` / `% ` / `> `），优先保留可执行命令行。
///
/// 若文本中不包含带提示符的行，则返回原样去首尾空白的命令。
String stripConsolePromptLines(String raw) {
  final lines = raw.split('\n');
  final promptCommands = <String>[];
  for (final line in lines) {
    final trimmed = line.trim();
    final match = _consolePromptLineRe.firstMatch(trimmed);
    if (match != null) {
      final cmd = match.group(1)?.trim() ?? '';
      if (cmd.isNotEmpty) {
        promptCommands.add(cmd);
      }
    }
  }
  if (promptCommands.isNotEmpty) {
    return promptCommands.join('\n');
  }
  return raw.trim();
}

// ==============================
// 私有高危模式规则与隐藏字符正则
// ==============================

final RegExp _suspiciousHiddenCharsRe = RegExp(
  r'[\u200B-\u200F\u202A-\u202E\u2066-\u2069\uFEFF]',
);

final RegExp _consolePromptLineRe = RegExp(r'^(?:\$|%|>|#)\s+(.+)$');

final class _HighRiskRule {
  const _HighRiskRule(this.pattern, this.reason);

  final RegExp pattern; // 匹配特定高危命令结构的正则表达式。
  final String reason; // 面向用户的自然中文风险说明。
}

final List<_HighRiskRule> _highRiskRules = <_HighRiskRule>[
  _HighRiskRule(
    RegExp(
      r'(^|[;&|\s])rm\s+[^\n]*(-[a-zA-Z]*r[a-zA-Z]*f|-[a-zA-Z]*f[a-zA-Z]*r|--force\b.*--recursive\b|--recursive\b.*--force\b)',
    ),
    '包含递归强制删除（rm -rf）操作，删除后无法恢复。',
  ),
  _HighRiskRule(
    RegExp(r'(^|[;&|\s])rm\s+[^\n]*(\s/\S*|\s\.\./|\s~(/|\s|$))'),
    '包含跨目录或根目录删除操作，请确认目标路径安全。',
  ),
  _HighRiskRule(
    RegExp(
      r'(^|[;&|\s])git\s+push\s+[^\n]*(--force\b|--force-with-lease\b|(?<=\s)-f(\s|$))',
    ),
    '包含强制推送代码（git push --force），可能覆盖远端提交历史。',
  ),
  _HighRiskRule(
    RegExp(r'(^|[;&|\s])git\s+reset\s+[^\n]*--hard\b'),
    '包含工作区硬重置（git reset --hard），将丢弃未提交改动。',
  ),
  _HighRiskRule(
    RegExp(r'(^|[;&|\s])git\s+clean\s+[^\n]*-[a-zA-Z]*f'),
    '包含强制清理未跟踪文件（git clean -f），删除后无法恢复。',
  ),
  _HighRiskRule(
    RegExp(r'(^|[;&|\s])sudo(\s|$)'),
    '包含管理员提权（sudo）操作，将在远端主机以高权限运行。',
  ),
  _HighRiskRule(
    RegExp(r'(^|[;&|\s])(mkfs(\.[a-z0-9]+)?\b|dd\s+if=)'),
    '包含底层磁盘格式化或原始块写入（mkfs / dd）操作。',
  ),
  _HighRiskRule(
    RegExp(r'(^|[;&|\s])chmod\s+[^\n]*(-R\s+777|777\s+-R|0?777\b)'),
    '包含放开全部读写执行权限（chmod 777）操作。',
  ),
  _HighRiskRule(
    RegExp(r'(curl|wget)\s+[^\n|]*\|\s*(sudo\s+)?(sh|bash|zsh|fish)\b'),
    '包含直接下载并执行远端脚本（管道注入 Shell）操作。',
  ),
  _HighRiskRule(
    RegExp(
      r'(^|[;&|\s])Remove-Item\s+[^\n]*(-Recurse[^\n]*-Force|-Force[^\n]*-Recurse)',
      caseSensitive: false,
    ),
    '包含 PowerShell 递归强制删除操作，删除后无法恢复。',
  ),
  _HighRiskRule(
    RegExp(r'(^|[;&|\s])(shutdown|reboot|poweroff|halt)(\s|$)'),
    '包含远端主机关机或重启指令。',
  ),
  _HighRiskRule(
    RegExp(
      r'\b(DROP\s+(TABLE|DATABASE)|TRUNCATE\s+TABLE)\b',
      caseSensitive: false,
    ),
    '包含不可逆的数据库删表或删库语句。',
  ),
];
