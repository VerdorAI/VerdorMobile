/// 声明式扩展卡片（SDUI）、结构化提问与三模态回退领域模型（纯 Dart）。
///
/// 依据 `design/0018`、`design/0043`、`design/0091` 与 `spec/0013`：
/// 移动端严禁引入嵌入式 WebView 渲染第三方插件 HTML，统一消费白名单声明式模型。
library;

import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';

/// 三模态工作区回退模式（对齐 `design/0043`）。
enum RollbackMode {
  /// 同时回退对话上下文与工作区文件。
  chatAndFiles,

  /// 仅回退对话记录，保留当前已改文件。
  chatOnly,

  /// 仅还原工作区文件，保留对话记录。
  filesOnly,
}

/// 声明式扩展卡片关键指标项。
class SduiMetric {
  /// 构造指标项。
  const SduiMetric({required this.label, required this.value});

  /// 指标名称（如「耗时」）。
  final String label;

  /// 指标数值（如「1分42秒」）。
  final String value;
}

/// 声明式扩展卡片模型（如构建流水线、测试进度与通用序列帧扩展视图）。
class SduiCardModel {
  /// 构造声明式卡片模型。
  const SduiCardModel({
    required this.id,
    required this.title,
    required this.progressPercent,
    required this.metrics,
    this.logLines = const <String>[],
    this.nodes = const <SduiViewNodeModel>[],
  });

  /// 卡片唯一标识。
  final String id;

  /// 卡片标题。
  final String title;

  /// 进度百分比（`0`–`100`）。
  final int progressPercent;

  /// 关键指标列表。
  final List<SduiMetric> metrics;

  /// 可选折叠日志行。
  final List<String> logLines;

  /// 可选内嵌白名单声明式子节点列表（兼容 `sprite_sheet` 与 `open_window` 按钮）。
  final List<SduiViewNodeModel> nodes;
}

/// 移动端单栏 Unified Diff 单行数据模型。
enum DiffLineKind {
  /// 上下文未变更行。
  context,

  /// 新增行。
  added,

  /// 删除行。
  removed,
}

/// Unified Diff 单行条目。
class DiffLineModel {
  /// 构造 Diff 行模型。
  const DiffLineModel({
    required this.lineNumber,
    required this.kind,
    required this.content,
  });

  /// 文件行号。
  final int lineNumber;

  /// 变更类型。
  final DiffLineKind kind;

  /// 代码文本。
  final String content;
}

/// 单文件变更 Diff 摘要。
class DiffFileModel {
  /// 构造文件变更模型。
  const DiffFileModel({
    required this.fileName,
    required this.relativePath,
    required this.additions,
    required this.deletions,
    required this.lines,
  });

  /// 短文件名（用于顶部切换胶囊）。
  final String fileName;

  /// 项目内相对路径。
  final String relativePath;

  /// 新增行数。
  final int additions;

  /// 删除行数。
  final int deletions;

  /// 逐行变更内容。
  final List<DiffLineModel> lines;
}
