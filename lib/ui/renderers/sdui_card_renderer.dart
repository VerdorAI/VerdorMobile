/// 声明式扩展卡片（SDUI）与通用白名单节点树渲染器（纯 `widgets.dart`，零 WebView）。
///
/// 依据 `design/0018`、`design/0083`、`design/0091` 与 `spec/0013`：
/// - 在标准卡片表面上以安全白名单原语渲染进度条、指标列与折叠日志；
/// - 兼容渲染 `kind == 'sprite_sheet'` 通用序列帧节点与 `actionKind == 'open_window'` /
///   `actionKind == 'close_window'` 独立窗口交互动作回调；
/// - 提供通用 [SduiNodeTreeRenderer] 供 `PluginWindowPage` 渲染表单输入、按钮与语义视图。
library;

import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/ui/renderers/sdui_sprite_sheet_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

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

/// 通用声明式白名单节点树渲染器（支持 `sprite_sheet`、`open_window` 与原生表单输入）。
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
    switch (node.kind) {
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
        final toneColor = _resolveToneColor(t, node.tone);
        return Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: toneColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(MobileRadii.micro),
            ),
            child: Text(
              badgeText,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: toneColor,
              ),
            ),
          ),
        );

      case 'stat':
      case 'kv':
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              node.label,
              style: TextStyle(fontSize: 12.5, color: t.mutedForeground),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                node.text,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _resolveToneColor(t, node.tone),
                ),
              ),
            ),
          ],
        );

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
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: node.children.map(_buildNode).toList(growable: false),
        );

      case 'text':
      case 'markdown':
      case 'code':
        final content = node.text.isNotEmpty ? node.text : node.label;
        return Text(
          content,
          style: TextStyle(
            fontSize: node.kind == 'code' ? 12 : 13,
            height: 1.5,
            fontFamily: node.kind == 'code' ? 'monospace' : null,
            color: _resolveToneColor(t, node.tone),
          ),
        );

      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (node.label.isNotEmpty) ...<Widget>[
              Text(
                node.label,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: t.foreground,
                ),
              ),
              const SizedBox(height: 6),
            ],
            for (var i = 0; i < node.children.length; i++) ...<Widget>[
              if (i > 0) const SizedBox(height: 8),
              _buildNode(node.children[i]),
            ],
          ],
        );
    }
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
      'primary' => t.primary,
      'muted' => t.mutedForeground,
      'amber' => t.amber,
      'done' => t.done,
      'destructive' => t.destructive,
      _ => t.foreground,
    };
  }
}
