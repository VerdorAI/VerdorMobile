/// 声明式扩展卡片（SDUI）、只读紧凑时间线详情解析器与通用白名单节点树渲染器（纯 `widgets.dart`，零 WebView）。
///
/// 依据 `design/0018`、`design/0083`、`design/0091`、`design/0097` 与 `spec/0013`：
/// - 在标准卡片表面上以安全白名单原语渲染进度条、指标列与折叠日志；
/// - 兼容渲染 `kind == 'sprite_sheet'` 通用序列帧节点与 `actionKind == 'open_window'` /
///   `actionKind == 'close_window'` 独立窗口交互动作回调；
/// - 提供通用 [SduiNodeTreeRenderer]（支持 `kv`/`kv_list`、`progress`、`list`、`table` 与横向 `stack`）
///   及时间线专用只读白名单解析器 [parseCompactTimelineSduiNodes] 与 [CompactTimelineSduiRenderer]
///   （严格限制 10 项只读原语、剥离全部交互按钮/输入与数据切片键、递归深度 `<= 3`、节点总数 `<= 24`）。
library;

import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/ui/renderers/sdui_sprite_sheet_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 开放插件时间线紧凑 SDUI 详情区允许的 10 项只读白名单原语集合（`design/0097`）。
const Set<String> compactTimelineSduiAllowedKinds = <String>{
  'stack',
  'divider',
  'text',
  'badge',
  'kv',
  'stat',
  'progress',
  'markdown',
  'list',
  'table',
};

/// 紧凑时间线 SDUI 允许的最大递归嵌套层数（`design/0097`）。
const int compactTimelineSduiMaxDepth = 3;

/// 紧凑时间线 SDUI 允许的最大节点总数（`design/0097`）。
const int compactTimelineSduiMaxNodes = 24;

/// 紧凑时间线只读 `list` 允许的最大行数（`design/0097`）。
const int compactTimelineSduiMaxListRows = 12;

/// 紧凑时间线只读 `table` 允许的最大列数（`design/0097`）。
const int compactTimelineSduiMaxTableColumns = 4;

/// 紧凑时间线只读 `table` 允许的最大行数（`design/0097`）。
const int compactTimelineSduiMaxTableRows = 10;

/// 解析并二次净化开放插件时间线动作卡的 `compact_sdui_json` 只读节点列表（`design/0097`）。
///
/// 严格执行四项安全硬约束：
/// - 仅保留 [compactTimelineSduiAllowedKinds] 中的 10 项只读原语（兼容别名 `kv_list -> kv`），
///   自动剥离 `button`、`input`、`select`、`search`、`sprite_sheet`、`diff_viewer` 等全部非白名单节点；
/// - 强制清零所有节点的 `stateKey`、`actionId`、`actionKind`、`actionPayload` 及 `props` 内
///   `data_key`/`action_*`/`visible_when`/`mermaidField` 等隐式拉取或交互属性；
/// - 限制最大递归深度 `<= 3` 层、节点总数 `<= 24` 个，`list` 截断至 `<= 12` 行，
///   `table` 截断至 `<= 4` 列 × `10` 行；
/// - 任何非法或空白 JSON 均静默返回空不可变列表，绝不抛出异常。
List<SduiViewNodeModel> parseCompactTimelineSduiNodes(String rawJson) {
  final trimmed = rawJson.trim();
  if (trimmed.isEmpty) {
    return const <SduiViewNodeModel>[];
  }
  final Object? decoded;
  try {
    decoded = jsonDecode(trimmed);
  } catch (_) {
    return const <SduiViewNodeModel>[];
  }

  final rawList = switch (decoded) {
    final List<dynamic> list => list,
    final Map<dynamic, dynamic> map => <dynamic>[map],
    _ => const <dynamic>[],
  };
  if (rawList.isEmpty) {
    return const <SduiViewNodeModel>[];
  }

  final budget = _CompactSduiBudget(compactTimelineSduiMaxNodes);
  final out = <SduiViewNodeModel>[];
  for (var i = 0; i < rawList.length; i++) {
    if (budget.exhausted) {
      break;
    }
    final item = rawList[i];
    if (item is! Map<dynamic, dynamic>) {
      continue;
    }
    final parsed = _parseCompactSduiNode(
      item,
      depth: 1,
      budget: budget,
      fallbackId: 'compact_$i',
    );
    if (parsed != null) {
      out.add(parsed);
    }
  }
  return List<SduiViewNodeModel>.unmodifiable(out);
}

/// 开放插件时间线专用的物理断网只读紧凑 SDUI 详情渲染组件（`design/0097`）。
///
/// 以 `readOnly: true` 驱动 [SduiNodeTreeRenderer]，禁止触发任何网络数据拉取、输入焦点或按钮动作，
/// 并在 `maxHeight` 上限内提供平稳局部滚动。
class CompactTimelineSduiRenderer extends StatelessWidget {
  /// 构造只读紧凑 SDUI 详情渲染器。
  const CompactTimelineSduiRenderer({
    super.key,
    required this.tokens,
    required this.nodes,
    this.maxHeight = 260,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 已通过 [parseCompactTimelineSduiNodes] 净化的只读节点列表。
  final List<SduiViewNodeModel> nodes;

  /// 展开详情区域的最大逻辑高度（默认 `260dp`）。
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    if (nodes.isEmpty) {
      return const SizedBox.shrink();
    }
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: SingleChildScrollView(
        child: SduiNodeTreeRenderer(
          tokens: tokens,
          nodes: nodes,
          readOnly: true,
        ),
      ),
    );
  }
}

/// 声明式扩展卡片渲染组件。
class SduiCardRenderer extends StatefulWidget {
  /// 构造声明式扩展卡片。
  const SduiCardRenderer({
    super.key,
    required this.tokens,
    required this.card,
    this.spriteImages = const <String, ui.Image>{},
    this.hostActivity = const HostActivitySnapshot(),
    this.reducedMotion = false,
    this.paused = false,
    this.onOpenWindow,
    this.onCloseWindow,
    this.onInvokeAction,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 声明式卡片数据模型。
  final SduiCardModel card;

  /// 按 `assetPath` 索引的已解码序列帧位图映射。
  final Map<String, ui.Image> spriteImages;

  /// 宿主脱敏 `$host` 活动态快照。
  final HostActivitySnapshot hostActivity;

  /// 是否开启减动效。
  final bool reducedMotion;

  /// 是否处于后台暂停态。
  final bool paused;

  /// 节点声明 `actionKind == 'open_window'` 时触发的开窗回调。
  final ValueChanged<SduiOpenWindowAction>? onOpenWindow;

  /// 节点声明 `actionKind == 'close_window'` 时触发的关窗回调。
  final ValueChanged<String>? onCloseWindow;

  /// 常规插件动作点击回调（参数依次为 `actionId` 与序列化 JSON 载荷）。
  final void Function(String actionId, String payloadJson)? onInvokeAction;

  @override
  State<SduiCardRenderer> createState() => _SduiCardRendererState();
}

/// 通用声明式白名单节点树渲染器（支持 `sprite_sheet`、`open_window`、原生表单输入与紧凑只读模式）。
class SduiNodeTreeRenderer extends StatefulWidget {
  /// 构造声明式节点树渲染器。
  const SduiNodeTreeRenderer({
    super.key,
    required this.tokens,
    required this.nodes,
    this.viewState = const <String, Object?>{},
    this.spriteImages = const <String, ui.Image>{},
    this.hostActivity = const HostActivitySnapshot(),
    this.reducedMotion = false,
    this.paused = false,
    this.readOnly = false,
    this.onOpenWindow,
    this.onCloseWindow,
    this.onInvokeAction,
    this.onInputChanged,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 待渲染的声明式节点列表。
  final List<SduiViewNodeModel> nodes;

  /// 当前视图状态对象（用于表单初始值与轨道绑定求值）。
  final Map<String, Object?> viewState;

  /// 按 `assetPath` 索引的已解码图集位图映射。
  final Map<String, ui.Image> spriteImages;

  /// 脱敏 `$host` 活动态快照。
  final HostActivitySnapshot hostActivity;

  /// 是否开启减动效。
  final bool reducedMotion;

  /// 是否处于后台暂停态。
  final bool paused;

  /// 是否处于时间线紧凑只读模式（为 `true` 时禁用所有按钮、输入框、序列帧与点击回调）。
  final bool readOnly;

  /// `actionKind == 'open_window'` 触发回调。
  final ValueChanged<SduiOpenWindowAction>? onOpenWindow;

  /// `actionKind == 'close_window'` 触发回调。
  final ValueChanged<String>? onCloseWindow;

  /// 常规插件动作触发回调。
  final void Function(String actionId, String payloadJson)? onInvokeAction;

  /// 表单输入框文本变更回调（字段键名与最新值）。
  final void Function(String fieldKey, String value)? onInputChanged;

  @override
  State<SduiNodeTreeRenderer> createState() => _SduiNodeTreeRendererState();
}

// ==============================
// 私有声明式卡片与节点树渲染状态
// ==============================

class _SduiCardRendererState extends State<SduiCardRenderer> {
  bool _logExpanded = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final progress = (widget.card.progressPercent.clamp(0, 100)) / 100.0;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                widget.card.title,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: t.foreground,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: t.emphasisSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.micro),
                ),
                child: Text(
                  '${widget.card.progressPercent}%',
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w600,
                    color: t.emphasis,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          ClipRRect(
            borderRadius: BorderRadius.circular(MobileRadii.pill),
            child: SizedBox(
              height: 4,
              child: Stack(
                children: <Widget>[
                  Container(color: t.border),
                  FractionallySizedBox(
                    widthFactor: progress,
                    child: Container(color: t.primary),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: widget.card.metrics
                    .map(
                      (m) => Padding(
                        padding: const EdgeInsets.only(right: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              m.label,
                              style: TextStyle(
                                fontSize: 12,
                                color: t.mutedForeground,
                              ),
                            ),
                            Text(
                              m.value,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: t.foreground,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(growable: false),
              ),
              if (widget.card.logLines.isNotEmpty)
                GestureDetector(
                  onTap: () => setState(() => _logExpanded = !_logExpanded),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _logExpanded ? t.emphasisSoft : t.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Text(
                      _logExpanded ? '收起日志' : '查看日志',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: _logExpanded ? t.emphasis : t.foreground,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (widget.card.nodes.isNotEmpty) ...<Widget>[
            const SizedBox(height: 12),
            SduiNodeTreeRenderer(
              tokens: t,
              nodes: widget.card.nodes,
              spriteImages: widget.spriteImages,
              hostActivity: widget.hostActivity,
              reducedMotion: widget.reducedMotion,
              paused: widget.paused,
              onOpenWindow: widget.onOpenWindow,
              onCloseWindow: widget.onCloseWindow,
              onInvokeAction: widget.onInvokeAction,
            ),
          ],
          if (_logExpanded)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: t.sidebar,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: t.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.card.logLines
                    .map(
                      (line) => Text(
                        line,
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.5,
                          fontFamily: 'monospace',
                          color: t.mutedForeground,
                        ),
                      ),
                    )
                    .toList(growable: false),
              ),
            ),
        ],
      ),
    );
  }
}

class _SduiNodeTreeRendererState extends State<SduiNodeTreeRenderer> {
  final Map<String, TextEditingController> _inputControllers =
      <String, TextEditingController>{};
  final Map<String, FocusNode> _inputFocusNodes = <String, FocusNode>{};

  @override
  void dispose() {
    for (final ctrl in _inputControllers.values) {
      ctrl.dispose();
    }
    for (final node in _inputFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (var i = 0; i < widget.nodes.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(height: 8),
          _buildNode(widget.nodes[i]),
        ],
      ],
    );
  }

  Widget _buildNode(SduiViewNodeModel node) {
    final t = widget.tokens;
    final normalizedKind = _normalizeNodeKind(node.kind);
    if (widget.readOnly &&
        !compactTimelineSduiAllowedKinds.contains(normalizedKind)) {
      return const SizedBox.shrink();
    }

    switch (normalizedKind) {
      case 'sprite_sheet':
        final spec =
            node.spriteSheet ?? SduiSpriteSheetSpec.fromJson(node.props);
        return Align(
          alignment: Alignment.centerLeft,
          child: SduiSpriteSheetRenderer(
            key: ValueKey<String>('sdui_sprite_${node.id}'),
            spec: spec,
            image: widget.spriteImages[spec.assetPath],
            tokens: t,
            hostActivity: widget.hostActivity,
            viewState: widget.viewState,
            reducedMotion: widget.reducedMotion,
            paused: widget.paused,
          ),
        );

      case 'divider':
        return Container(height: 1, color: t.borderSubtle);

      case 'badge':
        final badgeText = node.text.isNotEmpty ? node.text : node.label;
        final (bg, fg) = _resolveBadgeColors(t, node.tone);
        return Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(MobileRadii.micro),
            ),
            child: Text(
              badgeText,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ),
        );

      case 'stat':
        return _buildStatNode(node, t);

      case 'kv':
        return _buildKvNode(node, t);

      case 'progress':
        return _buildProgressNode(node, t);

      case 'list':
        return _buildListNode(node, t);

      case 'table':
        return _buildTableNode(node, t);

      case 'button':
        final title = node.label.isNotEmpty ? node.label : node.text;
        final isPrimary = node.tone == 'primary';
        final isDestructive = node.tone == 'destructive';
        return GestureDetector(
          key: ValueKey<String>('sdui_button_${node.id}'),
          behavior: HitTestBehavior.opaque,
          onTap: () => _handleNodeAction(node),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isPrimary
                  ? t.primary
                  : (isDestructive ? t.destructiveSoft : t.secondary),
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(color: isPrimary ? t.primary : t.border),
            ),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isPrimary
                    ? t.primaryForeground
                    : (isDestructive ? t.destructive : t.foreground),
              ),
            ),
          ),
        );

      case 'input':
      case 'text_input':
        return _buildInputNode(node, t);

      case 'row':
        return _buildHorizontalChildren(node, t);

      case 'stack':
        final dir = (node.props['direction']?.toString() ?? 'col')
            .trim()
            .toLowerCase();
        if (dir == 'row' || dir == 'horizontal') {
          return _buildHorizontalChildren(node, t);
        }
        return _buildVerticalChildren(node, t);

      case 'text':
      case 'markdown':
      case 'code':
        final content = node.text.isNotEmpty ? node.text : node.label;
        return Text(
          content,
          style: TextStyle(
            fontSize: normalizedKind == 'code' ? 12 : 12.5,
            height: 1.48,
            fontFamily: normalizedKind == 'code' ? 'monospace' : null,
            color: _resolveToneColor(t, node.tone),
          ),
        );

      default:
        return _buildVerticalChildren(node, t);
    }
  }

  Widget _buildHorizontalChildren(SduiViewNodeModel node, PaperInkTokens t) {
    final wrap = Wrap(
      spacing: 8,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: node.children.map(_buildNode).toList(growable: false),
    );
    if (node.label.isEmpty) {
      return wrap;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          node.label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: t.mutedForeground,
          ),
        ),
        const SizedBox(height: 5),
        wrap,
      ],
    );
  }

  Widget _buildVerticalChildren(SduiViewNodeModel node, PaperInkTokens t) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (node.label.isNotEmpty) ...<Widget>[
          Text(
            node.label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 6),
        ],
        for (var i = 0; i < node.children.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(height: 6),
          _buildNode(node.children[i]),
        ],
      ],
    );
  }

  Widget _buildStatNode(SduiViewNodeModel node, PaperInkTokens t) {
    final valueText = node.text.isNotEmpty
        ? node.text
        : (node.props['value']?.toString().trim() ?? '');
    final trendText = node.props['trend']?.toString().trim() ?? '';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (node.label.isNotEmpty)
            Text(
              node.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
            ),
          if (valueText.isNotEmpty) ...<Widget>[
            if (node.label.isNotEmpty) const SizedBox(height: 3),
            Text(
              valueText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 15,
                fontFamily: 'monospace',
                fontWeight: FontWeight.w700,
                color: _resolveToneColor(t, node.tone),
              ),
            ),
          ],
          if (trendText.isNotEmpty) ...<Widget>[
            const SizedBox(height: 2),
            Text(
              trendText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: t.mutedForeground),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildKvNode(SduiViewNodeModel node, PaperInkTokens t) {
    final rawItems = node.props['items'];
    final entries = <({String key, String value})>[];
    if (rawItems is List<dynamic>) {
      for (final item in rawItems) {
        if (item is Map<dynamic, dynamic>) {
          final k =
              (item['key'] ?? item['label'] ?? '').toString().trim();
          final v =
              (item['value'] ?? item['text'] ?? '').toString().trim();
          if (k.isNotEmpty || v.isNotEmpty) {
            entries.add((key: k, value: v));
          }
        }
      }
    }
    if (entries.isEmpty) {
      final fallbackVal = node.text.isNotEmpty
          ? node.text
          : (node.props['value']?.toString().trim() ?? '');
      if (node.label.isNotEmpty || fallbackVal.isNotEmpty) {
        entries.add((key: node.label, value: fallbackVal));
      }
    }
    if (entries.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (var i = 0; i < entries.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (entries[i].key.isNotEmpty) ...<Widget>[
                Text(
                  entries[i].key,
                  style: TextStyle(fontSize: 12, color: t.mutedForeground),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Text(
                  entries[i].value,
                  textAlign: entries[i].key.isNotEmpty
                      ? TextAlign.right
                      : TextAlign.left,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w500,
                    color: _resolveToneColor(t, node.tone),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildProgressNode(SduiViewNodeModel node, PaperInkTokens t) {
    final rawVal =
        _readDouble(node.props['percent']) ??
        _readDouble(node.props['value']) ??
        (!widget.readOnly && node.stateKey.isNotEmpty
            ? _readDouble(widget.viewState[node.stateKey])
            : null) ??
        _readDouble(node.text) ??
        0.0;
    final rawMax = _readDouble(node.props['max']) ?? 100.0;
    final safeMax = rawMax > 0 ? rawMax : 100.0;
    final fraction = (rawVal / safeMax).clamp(0.0, 1.0);
    final pct = (fraction * 100).round();
    final fillColor = switch (node.tone.trim().toLowerCase()) {
      'done' => t.done,
      'amber' => t.amber,
      'destructive' => t.destructive,
      'primary' => t.primary,
      _ => t.emphasis,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Text(
                node.label.isNotEmpty ? node.label : '进度',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, color: t.mutedForeground),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$pct%',
              style: TextStyle(
                fontSize: 11.5,
                fontFamily: 'monospace',
                fontWeight: FontWeight.w600,
                color: fillColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(MobileRadii.pill),
          child: SizedBox(
            height: 4,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                ColoredBox(color: t.border),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: fraction,
                    child: ColoredBox(color: fillColor),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildListNode(SduiViewNodeModel node, PaperInkTokens t) {
    final dynamic rawStateItems =
        !widget.readOnly && node.stateKey.isNotEmpty
            ? widget.viewState[node.stateKey]
            : null;
    final dynamic rawItems =
        rawStateItems is List<dynamic> ? rawStateItems : node.props['items'];
    final items = <Map<dynamic, dynamic>>[];
    if (rawItems is List<dynamic>) {
      final limit = widget.readOnly
          ? compactTimelineSduiMaxListRows
          : rawItems.length;
      for (var i = 0; i < rawItems.length && items.length < limit; i++) {
        final entry = rawItems[i];
        if (entry is Map<dynamic, dynamic>) {
          items.add(entry);
        } else if (entry != null) {
          items.add(<String, dynamic>{'title': entry.toString()});
        }
      }
    }

    if (items.isEmpty) {
      if (node.children.isNotEmpty) {
        return _buildVerticalChildren(node, t);
      }
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (node.label.isNotEmpty) ...<Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                node.label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: t.mutedForeground,
                ),
              ),
              Text(
                '${items.length}',
                style: TextStyle(
                  fontSize: 11,
                  fontFamily: 'monospace',
                  color: t.mutedForeground,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
        ],
        for (var i = 0; i < items.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(height: 5),
          _buildListRow(node, items[i], t),
        ],
      ],
    );
  }

  Widget _buildListRow(
    SduiViewNodeModel node,
    Map<dynamic, dynamic> item,
    PaperInkTokens t,
  ) {
    final number = item['number']?.toString().trim() ?? '';
    final title =
        (item['title'] ?? item['label'] ?? item['name'] ?? item['id'] ?? '')
            .toString()
            .trim();
    final subtitle = (item['subtitle'] ?? item['detail'] ?? '')
        .toString()
        .trim();
    final badge = (item['badge'] ?? item['status'] ?? '').toString().trim();
    final badgeTone = (item['badgeTone'] ?? item['tone'] ?? 'muted')
        .toString()
        .trim();
    final (badgeBg, badgeFg) = _resolveBadgeColors(t, badgeTone);

    final rowBox = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              if (number.isNotEmpty) ...<Widget>[
                Text(
                  '#$number',
                  style: TextStyle(
                    fontSize: 11,
                    fontFamily: 'monospace',
                    color: t.mutedForeground,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: t.foreground,
                  ),
                ),
              ),
              if (badge.isNotEmpty) ...<Widget>[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(MobileRadii.micro),
                  ),
                  child: Text(
                    badge,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: badgeFg,
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (subtitle.isNotEmpty) ...<Widget>[
            const SizedBox(height: 3),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: t.mutedForeground),
            ),
          ],
        ],
      ),
    );

    if (widget.readOnly || node.actionId.isEmpty) {
      return rowBox;
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => widget.onInvokeAction?.call(
        node.actionId,
        jsonEncode(
          item.map<String, dynamic>((k, v) => MapEntry(k.toString(), v)),
        ),
      ),
      child: rowBox,
    );
  }

  Widget _buildTableNode(SduiViewNodeModel node, PaperInkTokens t) {
    final dynamic rawStateRows =
        !widget.readOnly && node.stateKey.isNotEmpty
            ? widget.viewState[node.stateKey]
            : null;
    final dynamic rawRows =
        rawStateRows is List<dynamic> ? rawStateRows : node.props['rows'];
    final colLimit = widget.readOnly ? compactTimelineSduiMaxTableColumns : 8;

    final columns = <({String key, String label})>[];
    final rawCols = node.props['columns'];
    var hasHeaderLabels = false;
    if (rawCols is List<dynamic>) {
      for (var i = 0; i < rawCols.length && columns.length < colLimit; i++) {
        final col = rawCols[i];
        if (col is Map<dynamic, dynamic>) {
          final key = (col['key'] ?? col['id'] ?? '').toString().trim();
          final label = (col['label'] ?? col['title'] ?? key).toString().trim();
          if (key.isNotEmpty || label.isNotEmpty) {
            final resolvedKey = key.isNotEmpty ? key : label;
            final resolvedLabel = label.isNotEmpty ? label : resolvedKey;
            columns.add((key: resolvedKey, label: resolvedLabel));
            hasHeaderLabels = true;
          }
        } else if (col != null && col.toString().trim().isNotEmpty) {
          final k = col.toString().trim();
          columns.add((key: k, label: k));
          hasHeaderLabels = true;
        }
      }
    }
    if (columns.isEmpty && rawRows is List<dynamic>) {
      for (final r in rawRows) {
        if (r is Map<dynamic, dynamic> && r.isNotEmpty) {
          for (final key in r.keys.take(colLimit)) {
            final k = key.toString();
            columns.add((key: k, label: k));
          }
          hasHeaderLabels = true;
          break;
        }
        if (r is List<dynamic> && r.isNotEmpty) {
          final count = r.length < colLimit ? r.length : colLimit;
          for (var c = 0; c < count; c++) {
            columns.add((key: '$c', label: ''));
          }
          break;
        }
      }
    }
    if (columns.isEmpty) {
      return const SizedBox.shrink();
    }

    final rows = <List<String>>[];
    if (rawRows is List<dynamic>) {
      final rowLimit = widget.readOnly
          ? compactTimelineSduiMaxTableRows
          : rawRows.length;
      for (var i = 0; i < rawRows.length && rows.length < rowLimit; i++) {
        final r = rawRows[i];
        if (r is Map<dynamic, dynamic>) {
          final mapped = r.map<String, String>(
            (k, v) =>
                MapEntry(k.toString(), v == null ? '' : v.toString().trim()),
          );
          rows.add(
            List<String>.generate(
              columns.length,
              (c) => mapped[columns[c].key] ?? '',
              growable: false,
            ),
          );
        } else if (r is List<dynamic>) {
          rows.add(
            List<String>.generate(
              columns.length,
              (c) => (c < r.length && r[c] != null)
                  ? r[c].toString().trim()
                  : '',
              growable: false,
            ),
          );
        }
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (node.label.isNotEmpty) ...<Widget>[
          Text(
            node.label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 5),
        ],
        Container(
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
            border: Border.all(color: t.border),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(MobileRadii.ctrl - 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (hasHeaderLabels)
                  Container(
                    color: t.sidebar,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    child: Row(
                      children: <Widget>[
                        for (var c = 0; c < columns.length; c++)
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(left: c > 0 ? 6 : 0),
                              child: Text(
                                columns[c].label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: t.mutedForeground,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                for (var r = 0; r < rows.length; r++)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: (hasHeaderLabels || r > 0)
                          ? Border(top: BorderSide(color: t.borderSubtle))
                          : null,
                    ),
                    child: Row(
                      children: <Widget>[
                        for (var c = 0; c < columns.length; c++)
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(left: c > 0 ? 6 : 0),
                              child: Text(
                                rows[r][c],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: t.foreground,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInputNode(SduiViewNodeModel node, PaperInkTokens t) {
    final fieldKey = node.stateKey.isNotEmpty ? node.stateKey : node.id;
    final ctrl = _inputControllers.putIfAbsent(
      fieldKey,
      () => TextEditingController(
        text: widget.viewState[fieldKey]?.toString() ?? node.text,
      ),
    );
    final focusNode = _inputFocusNodes.putIfAbsent(fieldKey, FocusNode.new);
    final placeholder =
        node.props['placeholder']?.toString() ??
        (node.label.isNotEmpty ? '输入${node.label}' : '请输入内容');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (node.label.isNotEmpty) ...<Widget>[
          Text(
            node.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 5),
        ],
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => focusNode.requestFocus(),
          child: Container(
            key: ValueKey<String>('sdui_input_$fieldKey'),
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 11),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: t.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(color: t.input),
            ),
            child: Stack(
              alignment: Alignment.centerLeft,
              children: <Widget>[
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: ctrl,
                  builder: (_, val, _) {
                    if (val.text.isNotEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Text(
                      placeholder,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13, color: t.mutedForeground),
                    );
                  },
                ),
                EditableText(
                  controller: ctrl,
                  focusNode: focusNode,
                  style: TextStyle(fontSize: 13, color: t.foreground),
                  cursorColor: t.primary,
                  backgroundCursorColor: t.border,
                  selectionColor: t.emphasisSoft,
                  onChanged: (val) =>
                      widget.onInputChanged?.call(fieldKey, val),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _handleNodeAction(SduiViewNodeModel node) {
    final kind = node.actionKind.trim().toLowerCase();
    if (kind == 'open_window') {
      final openAction = SduiOpenWindowAction.fromPayload(
        payload: node.actionPayload,
        fallbackActionId: node.actionId.isNotEmpty ? node.actionId : node.id,
      );
      widget.onOpenWindow?.call(openAction);
      return;
    }
    if (kind == 'close_window') {
      final windowKey =
          node.actionPayload['windowKey']?.toString() ??
          node.actionPayload['window_key']?.toString() ??
          node.actionId;
      widget.onCloseWindow?.call(windowKey);
      return;
    }
    final actionId = node.actionId.isNotEmpty ? node.actionId : node.id;
    widget.onInvokeAction?.call(actionId, jsonEncode(node.actionPayload));
  }

  Color _resolveToneColor(PaperInkTokens t, String tone) {
    return switch (tone.trim().toLowerCase()) {
      'primary' => t.emphasis,
      'muted' => t.mutedForeground,
      'amber' => t.amber,
      'done' => t.done,
      'destructive' => t.destructive,
      _ => t.foreground,
    };
  }

  (Color background, Color foreground) _resolveBadgeColors(
    PaperInkTokens t,
    String tone,
  ) {
    return switch (tone.trim().toLowerCase()) {
      'primary' => (t.emphasisSoft, t.emphasis),
      'amber' => (t.amberSoft, t.amber),
      'done' => (t.doneSoft, t.done),
      'destructive' => (t.destructiveSoft, t.destructive),
      'muted' => (t.secondary, t.mutedForeground),
      _ => (t.secondary, t.foreground),
    };
  }
}

// ==============================
// 私有紧凑只读 SDUI 净化解析辅助
// ==============================

class _CompactSduiBudget {
  _CompactSduiBudget(this.remaining);

  int remaining;

  bool get exhausted => remaining <= 0;

  void consume() {
    remaining -= 1;
  }
}

const Set<String> _blockedCompactSduiPropKeys = <String>{
  'data_key',
  'datakey',
  'action_id',
  'actionid',
  'action_kind',
  'actionkind',
  'action_payload_json',
  'actionpayloadjson',
  'state_key',
  'statekey',
  'visible_when',
  'visiblewhen',
  'disabled_when',
  'disabledwhen',
  'mermaidfield',
  'mermaid_field',
  'load_more_action',
  'cursor',
  'has_more',
};

String _normalizeNodeKind(String raw) {
  final lowered = raw.trim().toLowerCase();
  if (lowered == 'kv_list') {
    return 'kv';
  }
  return lowered;
}

SduiViewNodeModel? _parseCompactSduiNode(
  Map<dynamic, dynamic> raw, {
  required int depth,
  required _CompactSduiBudget budget,
  required String fallbackId,
}) {
  if (depth > compactTimelineSduiMaxDepth || budget.exhausted) {
    return null;
  }
  final normalizedKind = _normalizeNodeKind((raw['kind'] ?? '').toString());
  if (!compactTimelineSduiAllowedKinds.contains(normalizedKind)) {
    return null;
  }
  budget.consume();

  final idRaw = (raw['id'] ?? '').toString().trim();
  final id = idRaw.isNotEmpty ? idRaw : fallbackId;
  final label = (raw['label'] ?? '').toString().trim();
  final text = (raw['text'] ?? '').toString().trim();
  final tone = _normalizeCompactTone((raw['tone'] ?? '').toString());
  final sanitizedProps = _sanitizeCompactProps(
    normalizedKind,
    _extractNodeProps(raw),
  );

  final children = <SduiViewNodeModel>[];
  final rawChildren = raw['children'];
  if (depth < compactTimelineSduiMaxDepth && rawChildren is List<dynamic>) {
    for (var i = 0; i < rawChildren.length; i++) {
      if (budget.exhausted) {
        break;
      }
      final child = rawChildren[i];
      if (child is! Map<dynamic, dynamic>) {
        continue;
      }
      final parsedChild = _parseCompactSduiNode(
        child,
        depth: depth + 1,
        budget: budget,
        fallbackId: '${id}_$i',
      );
      if (parsedChild != null) {
        children.add(parsedChild);
      }
    }
  }

  return SduiViewNodeModel(
    id: id,
    kind: normalizedKind,
    label: label,
    text: text,
    tone: tone,
    props: Map<String, dynamic>.unmodifiable(sanitizedProps),
    children: List<SduiViewNodeModel>.unmodifiable(children),
  );
}

Map<String, dynamic> _extractNodeProps(Map<dynamic, dynamic> raw) {
  final out = <String, dynamic>{};
  final rawPropsJson = raw['propsJson'] ?? raw['props_json'];
  if (rawPropsJson is String && rawPropsJson.trim().isNotEmpty) {
    try {
      final decoded = jsonDecode(rawPropsJson);
      if (decoded is Map<dynamic, dynamic>) {
        for (final entry in decoded.entries) {
          out[entry.key.toString()] = entry.value;
        }
      }
    } catch (_) {}
  } else if (rawPropsJson is Map<dynamic, dynamic>) {
    for (final entry in rawPropsJson.entries) {
      out[entry.key.toString()] = entry.value;
    }
  }
  final directProps = raw['props'];
  if (directProps is Map<dynamic, dynamic>) {
    for (final entry in directProps.entries) {
      out[entry.key.toString()] = entry.value;
    }
  }
  return out;
}

Map<String, dynamic> _sanitizeCompactProps(
  String kind,
  Map<String, dynamic> rawProps,
) {
  final clean = <String, dynamic>{};
  for (final entry in rawProps.entries) {
    final key = entry.key;
    if (_blockedCompactSduiPropKeys.contains(key.toLowerCase())) {
      continue;
    }
    clean[key] = entry.value;
  }

  if (kind == 'stack') {
    final rawDir = (clean['direction'] ?? 'col').toString().trim().toLowerCase();
    clean['direction'] = (rawDir == 'row' || rawDir == 'horizontal')
        ? 'row'
        : 'col';
  } else if (kind == 'list' && clean['items'] is List<dynamic>) {
    clean['items'] = (clean['items'] as List<dynamic>)
        .take(compactTimelineSduiMaxListRows)
        .toList(growable: false);
  } else if (kind == 'table') {
    if (clean['columns'] is List<dynamic>) {
      clean['columns'] = (clean['columns'] as List<dynamic>)
          .take(compactTimelineSduiMaxTableColumns)
          .toList(growable: false);
    }
    if (clean['rows'] is List<dynamic>) {
      clean['rows'] = (clean['rows'] as List<dynamic>)
          .take(compactTimelineSduiMaxTableRows)
          .map(
            (row) => row is List<dynamic>
                ? row
                      .take(compactTimelineSduiMaxTableColumns)
                      .toList(growable: false)
                : row,
          )
          .toList(growable: false);
    }
  }
  return clean;
}

String _normalizeCompactTone(String raw) {
  return switch (raw.trim().toLowerCase()) {
    'primary' => 'primary',
    'muted' => 'muted',
    'amber' => 'amber',
    'done' => 'done',
    'destructive' => 'destructive',
    _ => 'default',
  };
}

double? _readDouble(Object? raw) {
  if (raw is double) {
    return raw.isFinite ? raw : null;
  }
  if (raw is num) {
    return raw.toDouble();
  }
  if (raw is String) {
    return double.tryParse(raw.trim());
  }
  return null;
}
