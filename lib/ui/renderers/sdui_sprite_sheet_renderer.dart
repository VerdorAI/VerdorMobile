/// 通用 2D 网格序列帧渲染原语（纯 `package:flutter/widgets.dart`，零 WebView）。
///
/// 依据 `design/0091`、`spec/0013` 与 `spec/0020`：
/// - 基于 [CustomPaint]（`canvas.drawImageRect` + [FilterQuality.none]）精准裁切图集网格；
/// - 依据当前解析轨道每帧毫秒时长以单次 [Timer] 精准切帧，禁止持续无条件 `Ticker` 轮询；
/// - 支持 `maxCycles` 多轮自动沉降 `fallbackTrack` × `durationScale`、横向拖拽实时切轨、
///   `$host.activityState` 声明式切轨、`reducedMotion` 首帧定格零定时器与 `paused` 后台完全停表。
library;

import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 通用声明式 2D 网格序列帧图集渲染组件。
///
/// 严守 `lib/ui/` 分层边界：仅依赖 `package:flutter/widgets.dart`、纯 Dart 领域规格
/// [SduiSpriteSheetSpec] 与主题令牌 [PaperInkTokens]，由外部通过属性注入已解码的
/// [ui.Image] 与状态上下文。`didUpdateWidget` 中响应规格/轨道/减动效/暂停状态变更并重算
/// 切帧定时器，`dispose` 时保证彻底取消单次 [Timer] 零泄漏。
class SduiSpriteSheetRenderer extends StatefulWidget {
  /// 构造通用序列帧图集渲染组件。
  const SduiSpriteSheetRenderer({
    super.key,
    required this.spec,
    required this.tokens,
    this.image,
    this.hostActivity = const HostActivitySnapshot(),
    this.viewState = const <String, Object?>{},
    this.dragDirection = SpriteDragDirection.none,
    this.explicitTrack,
    this.reducedMotion = false,
    this.paused = false,
    this.width,
    this.height,
    this.onTrackResolved,
  });

  /// 序列帧图集与轨道定义规格。
  final SduiSpriteSheetSpec spec;

  /// 当前生效主题令牌（用于图集未就绪时的占位表面）。
  final PaperInkTokens tokens;

  /// 已解码的图集位图；为 `null` 时展示轻量占位框架而不抛异常。
  final ui.Image? image;

  /// 脱敏 `$host` 工作台活动态快照。
  final HostActivitySnapshot hostActivity;

  /// 当前视图状态映射（供非 `$host.*` 轨道绑定读取）。
  final Map<String, Object?> viewState;

  /// 当前横向拖拽方向覆写。
  final SpriteDragDirection dragDirection;

  /// 可选显式指定的轨道名覆写。
  final String? explicitTrack;

  /// 是否启用减动效模式（为 `true` 时定格首帧且零定时器）。
  final bool reducedMotion;

  /// 是否处于后台暂停态（为 `true` 时立即取消定时器且零唤醒）。
  final bool paused;

  /// 可选外框逻辑宽度（缺省取规格声明或单元格比例）。
  final double? width;

  /// 可选外框逻辑高度（缺省取规格声明或单元格比例）。
  final double? height;

  /// 每次解析出最新有效轨道时触发的观察回调。
  final ValueChanged<ResolvedSpriteTrack>? onTrackResolved;

  @override
  State<SduiSpriteSheetRenderer> createState() =>
      SduiSpriteSheetRendererState();
}

/// [SduiSpriteSheetRenderer] 的公开状态类（便于测试核验帧序号、沉降态与零定时器停表）。
class SduiSpriteSheetRendererState extends State<SduiSpriteSheetRenderer> {
  Timer? _frameTimer;
  int _frameIndex = 0;
  int _completedCycles = 0;
  String _lastBaseTrackName = '';
  late ResolvedSpriteTrack _resolved;

  /// 当前是否存在活跃的帧切换定时器（后台暂停与减动效下恒为 `false`）。
  bool get hasActiveTimer => _frameTimer?.isActive ?? false;

  /// 当前渲染中的帧索引（从 `0` 开始）。
  int get currentFrameIndex => _frameIndex;

  /// 当前已完成的完整循环轮数。
  int get completedCycles => _completedCycles;

  /// 当前解析生效的轨道快照。
  ResolvedSpriteTrack get resolvedTrack => _resolved;

  @override
  void initState() {
    super.initState();
    _recomputeTrack(resetCycleIfTrackChanged: true);
    _syncTimer();
  }

  @override
  void didUpdateWidget(covariant SduiSpriteSheetRenderer oldWidget) {
    super.didUpdateWidget(oldWidget);
    final prevTrack = _resolved.trackName;
    final prevSettled = _resolved.settled;
    final prevFrozen = _resolved.freezeFirstFrame;
    final prevPaused = oldWidget.paused;

    _recomputeTrack(resetCycleIfTrackChanged: true);

    final trackChanged =
        prevTrack != _resolved.trackName ||
        prevSettled != _resolved.settled ||
        prevFrozen != _resolved.freezeFirstFrame ||
        prevPaused != widget.paused ||
        oldWidget.reducedMotion != widget.reducedMotion;
    if (trackChanged) {
      _syncTimer();
    }
  }

  @override
  void dispose() {
    _cancelTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final targetWidth =
        widget.width ??
        widget.spec.displayWidth ??
        widget.spec.cellWidth.toDouble().clamp(40.0, 180.0);
    final targetHeight =
        widget.height ??
        widget.spec.displayHeight ??
        widget.spec.cellHeight.toDouble().clamp(40.0, 180.0);

    final img = widget.image;
    if (img == null) {
      return SizedBox(
        width: targetWidth,
        height: targetHeight,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: widget.tokens.secondary,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
            border: Border.all(color: widget.tokens.border),
          ),
          child: Center(
            child: Text(
              _resolved.trackName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w500,
                color: widget.tokens.mutedForeground,
              ),
            ),
          ),
        ),
      );
    }

    final frameCol = _frameIndex % _resolved.spec.frameCount;
    final col = frameCol.clamp(0, widget.spec.columns - 1);
    final row = _resolved.spec.row.clamp(0, widget.spec.rows - 1);

    return SizedBox(
      width: targetWidth,
      height: targetHeight,
      child: CustomPaint(
        painter: _SpriteSheetPainter(
          image: img,
          cellWidth: widget.spec.cellWidth,
          cellHeight: widget.spec.cellHeight,
          col: col,
          row: row,
        ),
      ),
    );
  }

  // ==============================
  // 私有单次定时器帧调度与轨道刷新
  // ==============================

  void _recomputeTrack({required bool resetCycleIfTrackChanged}) {
    final probe = resolveSpriteSheetTrack(
      spec: widget.spec,
      host: widget.hostActivity,
      viewState: widget.viewState,
      dragDirection: widget.dragDirection,
      completedCycles: _completedCycles,
      explicitTrack: widget.explicitTrack,
      reducedMotionOverride: widget.reducedMotion,
    );

    if (resetCycleIfTrackChanged && probe.baseTrackName != _lastBaseTrackName) {
      _lastBaseTrackName = probe.baseTrackName;
      _completedCycles = 0;
      _frameIndex = 0;
      _resolved = resolveSpriteSheetTrack(
        spec: widget.spec,
        host: widget.hostActivity,
        viewState: widget.viewState,
        dragDirection: widget.dragDirection,
        completedCycles: 0,
        explicitTrack: widget.explicitTrack,
        reducedMotionOverride: widget.reducedMotion,
      );
    } else {
      _resolved = probe;
      if (_resolved.freezeFirstFrame) {
        _frameIndex = 0;
      } else if (_frameIndex >= _resolved.spec.frameCount) {
        _frameIndex = 0;
      }
    }

    widget.onTrackResolved?.call(_resolved);
  }

  void _syncTimer() {
    _cancelTimer();
    if (widget.paused ||
        _resolved.freezeFirstFrame ||
        _resolved.spec.frameCount <= 1) {
      return;
    }
    final delayMs = _resolved.frameDurationMs(_frameIndex);
    _frameTimer = Timer(Duration(milliseconds: delayMs), _handleTick);
  }

  void _handleTick() {
    _frameTimer = null;
    if (!mounted || widget.paused || _resolved.freezeFirstFrame) {
      return;
    }

    setState(() {
      final nextFrame = _frameIndex + 1;
      if (nextFrame >= _resolved.spec.frameCount) {
        _frameIndex = 0;
        if (!_resolved.isDragOverride) {
          _completedCycles++;
          _recomputeTrack(resetCycleIfTrackChanged: false);
        }
      } else {
        _frameIndex = nextFrame;
      }
    });

    _syncTimer();
  }

  void _cancelTimer() {
    _frameTimer?.cancel();
    _frameTimer = null;
  }
}

class _SpriteSheetPainter extends CustomPainter {
  const _SpriteSheetPainter({
    required this.image,
    required this.cellWidth,
    required this.cellHeight,
    required this.col,
    required this.row,
  });

  final ui.Image image; // 已解码的序列帧整图位图。
  final int cellWidth; // 单格逻辑裁切像素宽。
  final int cellHeight; // 单格逻辑裁切像素高。
  final int col; // 当前渲染帧在网格中的列索引（从 0 起）。
  final int row; // 当前渲染帧在网格中的行索引（从 0 起）。

  @override
  void paint(Canvas canvas, Size size) {
    final src = Rect.fromLTWH(
      (col * cellWidth).toDouble(),
      (row * cellHeight).toDouble(),
      cellWidth.toDouble(),
      cellHeight.toDouble(),
    );
    final dst = Offset.zero & size;
    final paint = Paint()
      ..filterQuality = FilterQuality.none
      ..isAntiAlias = false;
    canvas.drawImageRect(image, src, dst, paint);
  }

  @override
  bool shouldRepaint(covariant _SpriteSheetPainter oldDelegate) {
    return oldDelegate.image != image ||
        oldDelegate.col != col ||
        oldDelegate.row != row ||
        oldDelegate.cellWidth != cellWidth ||
        oldDelegate.cellHeight != cellHeight;
  }
}
