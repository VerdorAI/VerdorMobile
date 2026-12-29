/// 开放插件独立窗口、右侧注册视图、悬浮表面与通用序列帧图集领域模型（100% 纯 Dart，零 Flutter 依赖）。
///
/// 依据 `design/0091`、`design/0097`、`spec/0005` 与 `spec/0013`：
/// - 保持平台 100% 领域中立，不引入任何宠物私有协议或具体业务耦合；
/// - 定义通用 2D 网格序列帧规格 [SduiSpriteSheetSpec] 与纯函数轨道解析器
///   [resolveSpriteSheetTrack]，支持 `$host.activityState` 声明式切轨、
///   `maxCycles` 多轮自动沉降（`fallbackTrack` × `durationScale`）、横向拖拽切轨
///   与减动效（`reducedMotion`）首帧定格；
/// - 定义 `ui.window@v1` 蓝图模型 [PluginWindowBlueprintModel]、右侧面板注册视图模型
///   [PluginRegisteredViewModel]（含 `*` 通配与 `{param}` 模板匹配器 [matchPluginRegisteredView]）、
///   紧凑脱敏摘要 [PluginWindowSummaryModel]、指令模型 [PluginWindowCommandModel]
///   与通用 SDUI 节点树模型 [SduiViewDocumentModel]，可在纯 Dart 环境毫秒级单测。
library;

/// 宿主工作台聚合脱敏活动态枚举（按优先级 `waiting > failed > review > running > idle`）。
enum HostActivityState {
  /// 当前无活跃任务或待办提醒。
  idle('idle'),

  /// 至少有一个会话正在运行中。
  running('running'),

  /// 存在未读完成结果待用户审阅。
  review('review'),

  /// 近期存在失败回合待关注。
  failed('failed'),

  /// 存在待用户拍板的跨端安全审批。
  waiting('waiting');

  /// 绑定枚举值与跨端 SDUI 协议字符串 [wireValue]。
  const HostActivityState(this.wireValue);

  /// 跨端 SDUI 协议约定的小写字符串标识。
  final String wireValue;

  /// 将协议字符串解析为 [HostActivityState]；未知值安全回退为 [HostActivityState.idle]。
  static HostActivityState fromWireValue(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final value in values) {
      if (value.wireValue == normalized) {
        return value;
      }
    }
    return HostActivityState.idle;
  }
}

/// 注入 SDUI 只读上下文的脱敏 `$host` 活动态快照（零路径与提示词泄露）。
class HostActivitySnapshot {
  /// 构造 `$host` 脱敏活动态快照。
  const HostActivitySnapshot({
    this.activityState = HostActivityState.idle,
    this.pendingApprovalCount = 0,
    this.runningSessionCount = 0,
    this.reducedMotion = false,
  });

  /// 按 `waiting > failed > review > running > idle` 优先级从聚合计数归约快照。
  factory HostActivitySnapshot.derive({
    int pendingApprovalCount = 0,
    int runningSessionCount = 0,
    bool hasFailedSession = false,
    bool hasUnreadCompletion = false,
    bool reducedMotion = false,
  }) {
    final safePending = pendingApprovalCount < 0 ? 0 : pendingApprovalCount;
    final safeRunning = runningSessionCount < 0 ? 0 : runningSessionCount;
    final HostActivityState resolvedState;
    if (safePending > 0) {
      resolvedState = HostActivityState.waiting;
    } else if (hasFailedSession) {
      resolvedState = HostActivityState.failed;
    } else if (hasUnreadCompletion) {
      resolvedState = HostActivityState.review;
    } else if (safeRunning > 0) {
      resolvedState = HostActivityState.running;
    } else {
      resolvedState = HostActivityState.idle;
    }
    return HostActivitySnapshot(
      activityState: resolvedState,
      pendingApprovalCount: safePending,
      runningSessionCount: safeRunning,
      reducedMotion: reducedMotion,
    );
  }

  /// 当前聚合活动态。
  final HostActivityState activityState;

  /// 当前待决审批条数。
  final int pendingApprovalCount;

  /// 当前运行中会话数。
  final int runningSessionCount;

  /// 宿主是否启用减动效偏好。
  final bool reducedMotion;

  /// 解析受控只读 `$host.*` 键名；非白名单键恒返回 `null`。
  Object? resolveHostKey(String key) {
    return switch (key.trim()) {
      r'$host.activityState' => activityState.wireValue,
      r'$host.pendingApprovalCount' => pendingApprovalCount,
      r'$host.runningSessionCount' => runningSessionCount,
      r'$host.reducedMotion' => reducedMotion,
      _ => null,
    };
  }
}

/// 拖拽交互过程中的水平移动方向。
enum SpriteDragDirection {
  /// 未处于拖拽态或水平位移未达阈值。
  none,

  /// 向左拖动（`dx <= -thresholdDp`）。
  left,

  /// 向右拖动（`dx >= thresholdDp`）。
  right,
}

/// 通用 2D 网格序列帧单条命名动画轨道规格。
class SduiSpriteSheetTrackSpec {
  /// 构造单条序列帧轨道规格。
  const SduiSpriteSheetTrackSpec({
    required this.name,
    required this.row,
    required this.frameCount,
    this.durationsMs = const <int>[140],
    this.maxCycles,
    this.fallbackTrack,
    this.durationScale = 1.0,
  });

  /// 从 JSON 映射解析轨道规格（兼容 camelCase 与 snake_case 键名）。
  factory SduiSpriteSheetTrackSpec.fromJson(
    String name,
    Map<String, dynamic> json,
  ) {
    final rawRow = _asInt(json['row']) ?? 0;
    final rawFrames =
        _asInt(json['frameCount']) ??
        _asInt(json['frame_count']) ??
        _asInt(json['frames']) ??
        1;
    final rawDurations = json['durationsMs'] ?? json['durations_ms'];
    final parsedDurations = <int>[];
    if (rawDurations is List<dynamic>) {
      for (final item in rawDurations) {
        final ms = _asInt(item);
        if (ms != null && ms > 0) {
          parsedDurations.add(ms);
        }
      }
    } else {
      final singleMs =
          _asInt(json['frameDurationMs']) ??
          _asInt(json['frame_duration_ms']) ??
          _asInt(json['durationMs']) ??
          _asInt(json['duration_ms']);
      if (singleMs != null && singleMs > 0) {
        parsedDurations.add(singleMs);
      }
    }
    final maxCycles = _asInt(json['maxCycles']) ?? _asInt(json['max_cycles']);
    final fallback =
        _asNonEmptyString(json['fallbackTrack']) ??
        _asNonEmptyString(json['fallback_track']);
    final rawScale =
        _asDouble(json['durationScale']) ??
        _asDouble(json['duration_scale']) ??
        1.0;

    return SduiSpriteSheetTrackSpec(
      name: name,
      row: rawRow < 0 ? 0 : rawRow,
      frameCount: rawFrames < 1 ? 1 : rawFrames,
      durationsMs: parsedDurations.isEmpty
          ? const <int>[140]
          : List<int>.unmodifiable(parsedDurations),
      maxCycles: (maxCycles != null && maxCycles > 0) ? maxCycles : null,
      fallbackTrack: fallback,
      durationScale: rawScale.isFinite && rawScale > 0 ? rawScale : 1.0,
    );
  }

  /// 轨道唯一名称（如 `idle`、`working`、`running-left`）。
  final String name;

  /// 图集网格所在行号（从 `0` 开始）。
  final int row;

  /// 该轨道有效帧数（`>= 1`）。
  final int frameCount;

  /// 每帧时长表（毫秒）；若长度小于 [frameCount]，按模索引循环复用。
  final List<int> durationsMs;

  /// 连续播放上限轮数；达到该轮数后自动沉降至 [fallbackTrack]。
  final int? maxCycles;

  /// 播放满 [maxCycles] 轮后沉降的目标轨道名。
  final String? fallbackTrack;

  /// 沉降后应用于帧时长的倍率系数（如 `6.0` 表示慢速待机）。
  final double durationScale;

  /// 计算第 [frameIndex] 帧在给定倍率 [scale] 下的毫秒时长（钳制下限 `16ms`）。
  int durationMsForFrame(int frameIndex, {double scale = 1.0}) {
    final safeScale = scale.isFinite && scale > 0 ? scale : 1.0;
    final base = durationsMs.isEmpty
        ? 140
        : durationsMs[frameIndex.abs() % durationsMs.length];
    final scaled = (base * safeScale).round();
    return scaled < 16 ? 16 : scaled;
  }
}

/// 声明式状态切轨绑定规则（支持 `$host.activityState` 与视图状态键）。
class SduiSpriteSheetTrackBinding {
  /// 构造状态切轨绑定规则。
  const SduiSpriteSheetTrackBinding({
    required this.stateKey,
    this.trackMap = const <String, String>{},
    this.defaultTrack = 'idle',
  });

  /// 从 JSON 映射解析状态绑定规则。
  factory SduiSpriteSheetTrackBinding.fromJson(Map<String, dynamic> json) {
    final stateKey =
        _asNonEmptyString(json['stateKey']) ??
        _asNonEmptyString(json['state_key']) ??
        r'$host.activityState';
    final rawMap = json['trackMap'] ?? json['track_map'];
    final map = <String, String>{};
    if (rawMap is Map<dynamic, dynamic>) {
      for (final entry in rawMap.entries) {
        final k = entry.key.toString().trim();
        final v = entry.value?.toString().trim() ?? '';
        if (k.isNotEmpty && v.isNotEmpty) {
          map[k] = v;
        }
      }
    }
    final defaultTrack =
        _asNonEmptyString(json['defaultTrack']) ??
        _asNonEmptyString(json['default_track']) ??
        'idle';
    return SduiSpriteSheetTrackBinding(
      stateKey: stateKey,
      trackMap: Map<String, String>.unmodifiable(map),
      defaultTrack: defaultTrack,
    );
  }

  /// 绑定的状态键（如 `$host.activityState` 或 `state.mood`）。
  final String stateKey;

  /// 状态值到目标轨道名的映射表。
  final Map<String, String> trackMap;

  /// 状态值未命中映射表时的兜底轨道名。
  final String defaultTrack;
}

/// 拖拽期间横向位移覆写轨道配置。
class SduiSpriteSheetDragOverrides {
  /// 构造拖拽切轨配置。
  const SduiSpriteSheetDragOverrides({
    this.leftTrack = 'running-left',
    this.rightTrack = 'running-right',
    this.thresholdDp = 4.0,
  });

  /// 从 JSON 映射解析拖拽切轨配置。
  factory SduiSpriteSheetDragOverrides.fromJson(Map<String, dynamic> json) {
    final left =
        _asNonEmptyString(json['left']) ??
        _asNonEmptyString(json['leftTrack']) ??
        _asNonEmptyString(json['left_track']) ??
        'running-left';
    final right =
        _asNonEmptyString(json['right']) ??
        _asNonEmptyString(json['rightTrack']) ??
        _asNonEmptyString(json['right_track']) ??
        'running-right';
    final threshold =
        _asDouble(json['thresholdDp']) ??
        _asDouble(json['threshold_dp']) ??
        _asDouble(json['thresholdPx']) ??
        4.0;
    return SduiSpriteSheetDragOverrides(
      leftTrack: left,
      rightTrack: right,
      thresholdDp: threshold.isFinite && threshold > 0 ? threshold : 4.0,
    );
  }

  /// 向左拖动时激活的轨道名。
  final String leftTrack;

  /// 向右拖动时激活的轨道名。
  final String rightTrack;

  /// 触发横向切轨的最小位移阈值（逻辑像素，默认 `4.0dp`）。
  final double thresholdDp;
}

/// 通用 2D 网格序列帧节点规格模型（对齐 `design/0091` `sprite_sheet` 原语）。
class SduiSpriteSheetSpec {
  /// 构造通用序列帧图集规格。
  const SduiSpriteSheetSpec({
    required this.assetPath,
    required this.columns,
    required this.rows,
    required this.cellWidth,
    required this.cellHeight,
    required this.tracks,
    this.defaultTrack = 'idle',
    this.trackBinding,
    this.dragOverrideTracks,
    this.displayWidth,
    this.displayHeight,
  });

  /// 从 `PluginViewNode.props_json` 反序列化后的映射构造规格。
  factory SduiSpriteSheetSpec.fromJson(Map<String, dynamic> json) {
    final assetPath =
        _asNonEmptyString(json['assetPath']) ??
        _asNonEmptyString(json['asset_path']) ??
        _asNonEmptyString(json['src']) ??
        '';
    final columns = (_asInt(json['columns']) ?? _asInt(json['cols']) ?? 1)
        .clamp(1, 128);
    final rows = (_asInt(json['rows']) ?? 1).clamp(1, 128);
    final cellWidth =
        (_asInt(json['cellWidth']) ?? _asInt(json['cell_width']) ?? 64).clamp(
          1,
          4096,
        );
    final cellHeight =
        (_asInt(json['cellHeight']) ?? _asInt(json['cell_height']) ?? 64).clamp(
          1,
          4096,
        );
    final rawTracks = json['tracks'];
    final tracks = <String, SduiSpriteSheetTrackSpec>{};
    if (rawTracks is Map<dynamic, dynamic>) {
      for (final entry in rawTracks.entries) {
        final name = entry.key.toString().trim();
        if (name.isEmpty || entry.value is! Map<dynamic, dynamic>) {
          continue;
        }
        tracks[name] = SduiSpriteSheetTrackSpec.fromJson(
          name,
          _castStringMap(entry.value as Map<dynamic, dynamic>),
        );
      }
    }
    if (tracks.isEmpty) {
      tracks['idle'] = SduiSpriteSheetTrackSpec(
        name: 'idle',
        row: 0,
        frameCount: columns,
      );
    }

    final defaultTrack =
        _asNonEmptyString(json['defaultTrack']) ??
        _asNonEmptyString(json['default_track']) ??
        (tracks.containsKey('idle') ? 'idle' : tracks.keys.first);

    final rawBinding = json['trackBinding'] ?? json['track_binding'];
    final trackBinding = rawBinding is Map<dynamic, dynamic>
        ? SduiSpriteSheetTrackBinding.fromJson(_castStringMap(rawBinding))
        : null;

    final rawDrag = json['dragOverrideTracks'] ?? json['drag_override_tracks'];
    final dragOverrides = rawDrag is Map<dynamic, dynamic>
        ? SduiSpriteSheetDragOverrides.fromJson(_castStringMap(rawDrag))
        : null;

    final displayWidth =
        _asDouble(json['displayWidth']) ??
        _asDouble(json['display_width']) ??
        _asDouble(json['width']);
    final displayHeight =
        _asDouble(json['displayHeight']) ??
        _asDouble(json['display_height']) ??
        _asDouble(json['height']);

    return SduiSpriteSheetSpec(
      assetPath: assetPath,
      columns: columns,
      rows: rows,
      cellWidth: cellWidth,
      cellHeight: cellHeight,
      tracks: Map<String, SduiSpriteSheetTrackSpec>.unmodifiable(tracks),
      defaultTrack: defaultTrack,
      trackBinding: trackBinding,
      dragOverrideTracks: dragOverrides,
      displayWidth: (displayWidth != null && displayWidth > 0)
          ? displayWidth
          : null,
      displayHeight: (displayHeight != null && displayHeight > 0)
          ? displayHeight
          : null,
    );
  }

  /// 插件沙盒相对图集路径（如 `spritesheet.webp`）。
  final String assetPath;

  /// 图集列数。
  final int columns;

  /// 图集行数。
  final int rows;

  /// 单帧单元格像素宽度。
  final int cellWidth;

  /// 单帧单元格像素高度。
  final int cellHeight;

  /// 按轨道名索引的动画轨道定义表。
  final Map<String, SduiSpriteSheetTrackSpec> tracks;

  /// 默认兜底轨道名。
  final String defaultTrack;

  /// 可选的状态绑定切轨规则。
  final SduiSpriteSheetTrackBinding? trackBinding;

  /// 可选的横向拖拽覆写轨道规则。
  final SduiSpriteSheetDragOverrides? dragOverrideTracks;

  /// 可选逻辑展示宽度（dp）。
  final double? displayWidth;

  /// 可选逻辑展示高度（dp）。
  final double? displayHeight;
}

/// 纯函数轨道解析器的输出快照。
class ResolvedSpriteTrack {
  /// 构造已解析的播放轨道快照。
  const ResolvedSpriteTrack({
    required this.baseTrackName,
    required this.trackName,
    required this.spec,
    required this.durationScale,
    required this.settled,
    required this.freezeFirstFrame,
    required this.isDragOverride,
  });

  /// 沉降前的逻辑基准轨道名（用于检测状态变化重置循环计数）。
  final String baseTrackName;

  /// 最终生效播放的轨道名。
  final String trackName;

  /// 最终生效的轨道规格。
  final SduiSpriteSheetTrackSpec spec;

  /// 最终生效的帧时长倍率（常规为 `1.0`，沉降后取原轨道 [SduiSpriteSheetTrackSpec.durationScale]）。
  final double durationScale;

  /// 当前是否已因满 [SduiSpriteSheetTrackSpec.maxCycles] 轮进入沉降慢速态。
  final bool settled;

  /// 是否应因 `reducedMotion` 定格于首帧且禁用定时器。
  final bool freezeFirstFrame;

  /// 当前是否由横向拖拽实时覆写轨道。
  final bool isDragOverride;

  /// 计算最终轨道在 [frameIndex] 处的有效毫秒帧时长。
  int frameDurationMs(int frameIndex) =>
      spec.durationMsForFrame(frameIndex, scale: durationScale);
}

/// 纯函数序列帧轨道解析器（支持拖拽切轨、`$host.activityState` 切轨、多轮沉降与减动效）。
///
/// 优先级顺序：
/// 1. 拖拽方向覆写（[dragDirection] 非 [SpriteDragDirection.none] 且命中
///    [SduiSpriteSheetSpec.dragOverrideTracks]）；
/// 2. 显式轨道覆写（[explicitTrack]）；
/// 3. 状态绑定切轨（[SduiSpriteSheetSpec.trackBinding]，自动求值 `$host.*` 或 [viewState]）；
/// 4. 默认轨道 [SduiSpriteSheetSpec.defaultTrack]。
///
/// 非拖拽态下，若基准轨道声明了 `maxCycles` 且 `completedCycles >= maxCycles`，
/// 则自动沉降至 `fallbackTrack` 并应用原轨道的 `durationScale`。
ResolvedSpriteTrack resolveSpriteSheetTrack({
  required SduiSpriteSheetSpec spec,
  HostActivitySnapshot host = const HostActivitySnapshot(),
  Map<String, Object?> viewState = const <String, Object?>{},
  SpriteDragDirection dragDirection = SpriteDragDirection.none,
  int completedCycles = 0,
  String? explicitTrack,
  bool reducedMotionOverride = false,
}) {
  final freeze = host.reducedMotion || reducedMotionOverride;
  final fallbackDefault = _pickExistingTrack(spec, spec.defaultTrack);

  // 1. 拖拽水平位移实时覆写轨道（优先级高于状态绑定与轮次沉降）。
  if (dragDirection != SpriteDragDirection.none &&
      spec.dragOverrideTracks != null) {
    final dragTarget = dragDirection == SpriteDragDirection.left
        ? spec.dragOverrideTracks!.leftTrack
        : spec.dragOverrideTracks!.rightTrack;
    final matchedDrag = spec.tracks[dragTarget];
    if (matchedDrag != null) {
      return ResolvedSpriteTrack(
        baseTrackName: matchedDrag.name,
        trackName: matchedDrag.name,
        spec: matchedDrag,
        durationScale: 1.0,
        settled: false,
        freezeFirstFrame: freeze,
        isDragOverride: true,
      );
    }
  }

  // 2. 显式轨道或声明式 trackBinding 解析基准轨道。
  String desiredName = fallbackDefault.name;
  if (explicitTrack != null && spec.tracks.containsKey(explicitTrack)) {
    desiredName = explicitTrack;
  } else if (spec.trackBinding != null) {
    final binding = spec.trackBinding!;
    final resolvedVal = _resolveBindingValue(
      stateKey: binding.stateKey,
      host: host,
      viewState: viewState,
    );
    final mapped = resolvedVal != null ? binding.trackMap[resolvedVal] : null;
    if (mapped != null && spec.tracks.containsKey(mapped)) {
      desiredName = mapped;
    } else if (spec.tracks.containsKey(binding.defaultTrack)) {
      desiredName = binding.defaultTrack;
    }
  }

  final baseTrack = _pickExistingTrack(spec, desiredName);
  final maxCycles = baseTrack.maxCycles;
  if (maxCycles != null && maxCycles > 0 && completedCycles >= maxCycles) {
    final settledName = baseTrack.fallbackTrack ?? spec.defaultTrack;
    final settledTrack = _pickExistingTrack(spec, settledName);
    final scale = baseTrack.durationScale > 0 ? baseTrack.durationScale : 1.0;
    return ResolvedSpriteTrack(
      baseTrackName: baseTrack.name,
      trackName: settledTrack.name,
      spec: settledTrack,
      durationScale: scale,
      settled: true,
      freezeFirstFrame: freeze,
      isDragOverride: false,
    );
  }

  return ResolvedSpriteTrack(
    baseTrackName: baseTrack.name,
    trackName: baseTrack.name,
    spec: baseTrack,
    durationScale: 1.0,
    settled: false,
    freezeFirstFrame: freeze,
    isDragOverride: false,
  );
}

/// 独立窗口预设形态（`panel` 独立新界面面板 / `overlay` 自由悬浮表面）。
enum PluginWindowPreset {
  /// 独立可交互新界面面板（手机端全屏二级页 / 平板宽屏浮动副面板）。
  panel('panel'),

  /// 轻量伴生悬浮挂件（手机前景贴边浮标 / 后台实况胶囊）。
  overlay('overlay');

  /// 绑定枚举值与窗口预设协议字符串 [wireValue]。
  const PluginWindowPreset(this.wireValue);

  /// 协议传输小写标识。
  final String wireValue;

  /// 从协议字符串解析预设形态（缺省回退为 [PluginWindowPreset.panel]）。
  static PluginWindowPreset fromWireValue(String? raw) {
    return (raw ?? '').trim().toLowerCase() == 'overlay'
        ? PluginWindowPreset.overlay
        : PluginWindowPreset.panel;
  }
}

/// 移动端窗口映射策略枚举（严禁 `html` WebView）。
enum PluginWindowPlatformMode {
  /// 使用纯声明式 `ui.sdui@v1` 视图原生渲染。
  declarative('declarative'),

  /// 内嵌在工作台面板中承载。
  inWorkbench('in_workbench'),

  /// 仅展示紧凑状态徽标。
  badge('badge'),

  /// 在移动端显式隐藏该窗口蓝图。
  hidden('hidden');

  /// 绑定枚举值与移动端窗口映射模式协议字符串 [wireValue]。
  const PluginWindowPlatformMode(this.wireValue);

  /// 协议传输小写标识。
  final String wireValue;

  /// 从协议字符串解析移动端呈现模式。
  static PluginWindowPlatformMode fromWireValue(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final value in values) {
      if (value.wireValue == normalized) {
        return value;
      }
    }
    return PluginWindowPlatformMode.declarative;
  }
}

/// `host.window@v1` 下发至客户端的窗口生命周期指令类型。
enum PluginWindowCommandOp {
  /// 打开或激活目标窗口。
  open('open'),

  /// 增量更新已打开窗口的标题、可见性或紧凑摘要。
  update('update'),

  /// 关闭目标窗口。
  close('close');

  /// 绑定枚举值与窗口控制指令协议字符串 [wireValue]。
  const PluginWindowCommandOp(this.wireValue);

  /// 协议传输小写标识。
  final String wireValue;

  /// 从协议字符串解析操作类型；未知值回退为 [PluginWindowCommandOp.update]。
  static PluginWindowCommandOp fromWireValue(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final value in values) {
      if (value.wireValue == normalized) {
        return value;
      }
    }
    return PluginWindowCommandOp.update;
  }
}

/// 插件独立窗口紧凑脱敏状态摘要（供浮标徽标与退后台系统实况胶囊消费）。
class PluginWindowSummaryModel {
  /// 构造紧凑窗口状态摘要。
  const PluginWindowSummaryModel({
    this.tone = 'default',
    this.title = '',
    this.subtitle = '',
    this.badgeCount = 0,
    this.targetSessionId = '',
  });

  /// 语义色调（`default` / `primary` / `muted` / `amber` / `done` / `destructive`）。
  final String tone;

  /// 主标题（纯文本脱敏摘要）。
  final String title;

  /// 副标题（纯文本脱敏状态说明）。
  final String subtitle;

  /// 可选计数角标。
  final int badgeCount;

  /// 点击跳转目标会话 ID（可为空）。
  final String targetSessionId;

  /// 是否属于需用户关注的告警语义态。
  bool get isWarning => tone == 'amber' || tone == 'destructive';

  /// 生成适用于实况胶囊的紧凑徽标文案。
  String get effectiveBadgeLabel {
    if (badgeCount > 0) {
      return isWarning ? '$badgeCount 项待关注' : '$badgeCount 项更新';
    }
    return switch (tone) {
      'amber' => '待确认',
      'destructive' => '需处理',
      'done' => '已完成',
      'primary' => '运行中',
      _ => '在线',
    };
  }
}

/// `ui.window@v1` 静态窗口蓝图领域模型。
class PluginWindowBlueprintModel {
  /// 构造插件窗口蓝图领域模型。
  const PluginWindowBlueprintModel({
    required this.pluginId,
    required this.pluginDisplayName,
    required this.windowKey,
    required this.preset,
    this.title = '',
    this.icon = '',
    this.autoOpenOnEnable = false,
    this.allowPopOutFromTab = false,
    this.uiMode = 'declarative',
    this.viewId = 'main',
    this.staticViewPath = '',
    this.defaultWidth = 0,
    this.defaultHeight = 0,
    this.resizable = true,
    this.snapToEdge = true,
    this.popoverEnabled = false,
    this.popoverViewId = '',
    this.mobileMode = PluginWindowPlatformMode.declarative,
    this.mobileViewId = '',
    this.mobileStaticViewPath = '',
    this.liveCapsuleSync = false,
  });

  /// 所属插件 ID。
  final String pluginId;

  /// 所属插件面向用户的展示名称（由可信宿主绘制，不可伪造）。
  final String pluginDisplayName;

  /// 蓝图键名（如 `mascot`、`wardrobe`）。
  final String windowKey;

  /// 窗口预设形态（`panel` 或 `overlay`）。
  final PluginWindowPreset preset;

  /// 窗口标题。
  final String title;

  /// 可选图标标识。
  final String icon;

  /// 插件启用时是否默认展示。
  final bool autoOpenOnEnable;

  /// 桌面端右侧栏是否允许拆出。
  final bool allowPopOutFromTab;

  /// 桌面渲染档位（`declarative` / `html`）。
  final String uiMode;

  /// 默认 SDUI 视图 ID。
  final String viewId;

  /// 静态 `assets` 视图路径。
  final String staticViewPath;

  /// 默认逻辑宽度（像素）。
  final int defaultWidth;

  /// 默认逻辑高度（像素）。
  final int defaultHeight;

  /// 是否允许拉伸缩放。
  final bool resizable;

  /// 悬浮挂件松手后是否吸附屏边。
  final bool snapToEdge;

  /// 是否允许点击呼出附属无头弹出卡。
  final bool popoverEnabled;

  /// 附属弹出卡对应的视图 ID。
  final String popoverViewId;

  /// 移动端映射模式。
  final PluginWindowPlatformMode mobileMode;

  /// 移动端专属声明式回退视图 ID。
  final String mobileViewId;

  /// 移动端专属静态视图路径。
  final String mobileStaticViewPath;

  /// 退后台时是否将摘要同步至系统级实况胶囊。
  final bool liveCapsuleSync;

  /// 面向用户的有效标题（优先 [title]，次选 [pluginDisplayName]）。
  String get displayTitle => title.trim().isNotEmpty
      ? title.trim()
      : (pluginDisplayName.trim().isNotEmpty
            ? pluginDisplayName.trim()
            : pluginId);

  /// 移动端实际请求的声明式 `viewId`（严禁加载桌面 HTML）。
  String get effectiveMobileViewId {
    if (mobileViewId.trim().isNotEmpty) {
      return mobileViewId.trim();
    }
    if (viewId.trim().isNotEmpty) {
      return viewId.trim();
    }
    return 'main';
  }

  /// 当前蓝图是否在移动端可见。
  bool get isMobileVisible => mobileMode != PluginWindowPlatformMode.hidden;
}

/// 插件右侧面板注册视图蓝图领域模型（对齐 `PluginInfo.right_side.registered_views`，`design/0097`）。
class PluginRegisteredViewModel {
  /// 构造右侧面板已注册视图蓝图模型。
  const PluginRegisteredViewModel({
    required this.viewId,
    this.slot = 'compact',
    this.title = '',
    this.skeletonKind = '',
    this.staleAfterMs = 0,
    this.optimisticTitleTemplate = '',
    this.optimisticSubtitleTemplate = '',
  });

  /// 注册的视图标识或通配蓝图（如 `main`、`pr-*`、`issue-{id}`）。
  final String viewId;

  /// 目标承载槽位（`compact` 或 `sheet`）。
  final String slot;

  /// 视图默认展示标题。
  final String title;

  /// 骨架屏类型提示（如 `compact_list`、`code_review`、`document`）。
  final String skeletonKind;

  /// 视图缓存过期时间（毫秒）。
  final int staleAfterMs;

  /// 乐观展开主标题模板。
  final String optimisticTitleTemplate;

  /// 乐观展开副标题模板。
  final String optimisticSubtitleTemplate;
}

/// 视图标识匹配最大长度上限（防止超长输入触发异常匹配开销）。
const int maxRegisteredViewIdLength = 128;

/// 插件运行时生命周期状态枚举（100% 纯 Dart，零 Protobuf 依赖）。
enum PluginDescriptorLifecycleState {
  /// 未声明或旧版守护进程未返回状态。
  unspecified('unspecified'),

  /// 插件已就绪，可正常响应交互动作。
  ready('ready'),

  /// 插件当前处于停止/休眠态，允许按需唤醒。
  stopped('stopped'),

  /// 插件未获宿主信任，交互动作须降级为只读。
  untrusted('untrusted'),

  /// 插件已停用，交互动作须降级为只读。
  disabled('disabled'),

  /// 插件加载或运行异常，交互动作须降级为只读。
  error('error');

  /// 绑定枚举值与规范小写协议标识 [wireValue]。
  const PluginDescriptorLifecycleState(this.wireValue);

  /// 规范小写协议标识。
  final String wireValue;

  /// 是否属于应阻断交互并降级只读的异常、停用或未信任态。
  bool get isBlocked =>
      this == PluginDescriptorLifecycleState.error ||
      this == PluginDescriptorLifecycleState.disabled ||
      this == PluginDescriptorLifecycleState.untrusted;

  /// 将字符串解析为 [PluginDescriptorLifecycleState]；未知值安全回退为 [unspecified]。
  static PluginDescriptorLifecycleState fromWireValue(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final value in values) {
      if (value.wireValue == normalized) {
        return value;
      }
    }
    return PluginDescriptorLifecycleState.unspecified;
  }
}

/// 按 `design/0097` 统一规则匹配开放插件已注册右侧视图蓝图（纯函数，Fail-Closed）。
///
/// 匹配规则：
/// 1. 无论 [registeredViews] 是否为空，只要 [rightSideRegistered] 为 `false` 直接返回 `null`；
/// 2. 对 [targetViewId] 限长 `<= 128` 字符防回溯；
/// 3. 若 [registeredViews] 为空，仅放行 `'main'`；
/// 4. 精确匹配优先；其次支持任意位置 `*` 通配、`{param}` 与 `{{param}}` 占位符及其组合匹配（每处动态段须非空，拒绝纯 `*` 通配）。
PluginRegisteredViewModel? matchPluginRegisteredView({
  required List<PluginRegisteredViewModel> registeredViews,
  required String targetViewId,
  bool rightSideRegistered = false,
  String rightSideTitle = '',
}) {
  if (!rightSideRegistered) {
    return null;
  }
  final target = targetViewId.trim();
  if (target.isEmpty || target.length > maxRegisteredViewIdLength) {
    return null;
  }

  if (registeredViews.isEmpty) {
    if (target == 'main') {
      return PluginRegisteredViewModel(
        viewId: 'main',
        slot: 'compact',
        title: rightSideTitle.trim(),
      );
    }
    return null;
  }

  for (final view in registeredViews) {
    final pattern = view.viewId.trim();
    if (pattern.isEmpty || _isPureWildcardPattern(pattern)) {
      continue;
    }
    if (pattern == target) {
      return view;
    }
  }

  for (final view in registeredViews) {
    final pattern = view.viewId.trim();
    if (pattern.isEmpty || _isPureWildcardPattern(pattern)) {
      continue;
    }
    if (_matchesDynamicViewPattern(pattern, target)) {
      return view;
    }
  }
  return null;
}

/// 单个已启用插件及其窗口蓝图、右侧注册视图与权限的聚合描述模型。
class PluginDescriptorModel {
  /// 构造插件描述模型。
  const PluginDescriptorModel({
    required this.pluginId,
    required this.displayName,
    this.description = '',
    this.enabled = false,
    this.trusted = false,
    this.requiresPermissionReview = false,
    this.lifecycleState = PluginDescriptorLifecycleState.unspecified,
    this.abilitiesProvides = const <String>[],
    this.grantedPermissions = const <String>[],
    this.rightSideRegistered = false,
    this.rightSideTitle = '',
    this.registeredViews = const <PluginRegisteredViewModel>[],
    this.windows = const <PluginWindowBlueprintModel>[],
  });

  /// 插件唯一 ID。
  final String pluginId;

  /// 面向用户的插件名称。
  final String displayName;

  /// 插件简要说明。
  final String description;

  /// 当前是否已启用。
  final bool enabled;

  /// 当前是否已受信任。
  final bool trusted;

  /// 插件是否存在待人工复核的新增敏感权限声明（为 `true` 时交互须降级只读）。
  final bool requiresPermissionReview;

  /// 插件运行时生命周期状态（纯 Dart 枚举，零 Protobuf 依赖）。
  final PluginDescriptorLifecycleState lifecycleState;

  /// 插件声明提供的开放能力列表。
  final List<String> abilitiesProvides;

  /// 宿主已授予该插件的权限列表（如 `ui:navigate`）。
  final List<String> grantedPermissions;

  /// 插件是否声明注册了右侧面板（`right_side.register`）。
  final bool rightSideRegistered;

  /// 插件右侧面板默认标题（`right_side.title`）。
  final String rightSideTitle;

  /// 插件在右侧面板注册的声明式视图蓝图列表（含 `*` 通配蓝图）。
  final List<PluginRegisteredViewModel> registeredViews;

  /// 插件声明的 `ui.window@v1` 窗口蓝图列表。
  final List<PluginWindowBlueprintModel> windows;

  /// 当前插件是否处于已启用、受信任、无需权限复审且非错误/停用/未信任态的可交互状态。
  bool get isActionable =>
      enabled &&
      trusted &&
      !requiresPermissionReview &&
      !lifecycleState.isBlocked;

  /// 当前插件是否具备可渲染的独立窗口能力（`ui.window@v1`）。
  bool get hasWindowAbility =>
      abilitiesProvides.contains('ui.window@v1') || windows.isNotEmpty;

  /// 当前插件是否提供右侧面板视图能力（`ui.right_side@v1`）。
  bool get hasRightSideAbility =>
      abilitiesProvides.contains('ui.right_side@v1');

  /// 当前插件是否提供声明式交互视图与动作能力（`ui.sdui@v1`）。
  bool get hasSduiAbility => abilitiesProvides.contains('ui.sdui@v1');

  /// 判断宿主是否已向该插件授予指定 [permission] 权限。
  bool hasPermission(String permission) =>
      grantedPermissions.contains(permission.trim());

  /// 按 `design/0097` 规则校验并匹配目标动态 [targetViewId] 对应的右侧已注册视图蓝图。
  PluginRegisteredViewModel? matchRegisteredView(String targetViewId) =>
      matchPluginRegisteredView(
        registeredViews: registeredViews,
        targetViewId: targetViewId,
        rightSideRegistered: rightSideRegistered,
        rightSideTitle: rightSideTitle,
      );

  /// 按精确 `windowKey` 查找已声明的独立窗口蓝图（Fail-Closed，绝不回落至首项）。
  PluginWindowBlueprintModel? findWindowBlueprint(String windowKey) {
    final target = windowKey.trim();
    if (target.isEmpty) {
      return null;
    }
    for (final bp in windows) {
      if (bp.windowKey == target) {
        return bp;
      }
    }
    return null;
  }
}

/// 服务端经 `NoticeFrame #37` 派发的独立窗口控制指令模型。
class PluginWindowCommandModel {
  /// 构造窗口控制指令模型。
  const PluginWindowCommandModel({
    required this.pluginId,
    this.workspaceRoot = '',
    this.sessionId = '',
    required this.op,
    required this.windowKey,
    this.preset = PluginWindowPreset.panel,
    this.blueprintKey = '',
    this.title = '',
    this.viewId = '',
    this.stateJson = '',
    this.preferredWidth = 0,
    this.preferredHeight = 0,
    this.userInitiated = false,
    this.visible,
    this.summary,
    this.refreshView = false,
  });

  /// 目标插件 ID。
  final String pluginId;

  /// 关联工作区根路径。
  final String workspaceRoot;

  /// 关联会话 ID。
  final String sessionId;

  /// 操作类型（打开 / 更新 / 关闭）。
  final PluginWindowCommandOp op;

  /// 目标窗口实例键。
  final String windowKey;

  /// 目标窗口形态预设。
  final PluginWindowPreset preset;

  /// 可选静态蓝图键。
  final String blueprintKey;

  /// 可选窗口标题覆写。
  final String title;

  /// 可选视图 ID 覆写。
  final String viewId;

  /// 可选初始注入状态 JSON。
  final String stateJson;

  /// 建议逻辑宽度。
  final int preferredWidth;

  /// 建议逻辑高度。
  final int preferredHeight;

  /// 是否源自用户显式点击手势。
  final bool userInitiated;

  /// 可选显隐覆写。
  final bool? visible;

  /// 可选紧凑状态摘要。
  final PluginWindowSummaryModel? summary;

  /// 是否要求客户端立即刷新视图内容。
  final bool refreshView;
}

/// `actionKind == 'open_window'` 触发的声明式开窗请求载荷。
class SduiOpenWindowAction {
  /// 构造声明式开窗动作载荷。
  const SduiOpenWindowAction({
    required this.windowKey,
    this.preset = PluginWindowPreset.panel,
    this.blueprintKey = '',
    this.title = '',
    this.viewId = '',
    this.stateJson = '',
  });

  /// 从 SDUI `action_payload_json` 解析开窗动作（缺省窗口键回退 [fallbackActionId]）。
  factory SduiOpenWindowAction.fromPayload({
    required Map<String, dynamic> payload,
    String fallbackActionId = '',
  }) {
    final key =
        _asNonEmptyString(payload['windowKey']) ??
        _asNonEmptyString(payload['window_key']) ??
        fallbackActionId;
    return SduiOpenWindowAction(
      windowKey: key.isNotEmpty ? key : 'main',
      preset: PluginWindowPreset.fromWireValue(
        _asNonEmptyString(payload['preset']),
      ),
      blueprintKey:
          _asNonEmptyString(payload['blueprintKey']) ??
          _asNonEmptyString(payload['blueprint_key']) ??
          '',
      title: _asNonEmptyString(payload['title']) ?? '',
      viewId:
          _asNonEmptyString(payload['viewId']) ??
          _asNonEmptyString(payload['view_id']) ??
          '',
      stateJson: _asNonEmptyString(payload['stateJson']) ?? '',
    );
  }

  /// 目标窗口实例键。
  final String windowKey;

  /// 目标窗口形态预设。
  final PluginWindowPreset preset;

  /// 可选静态蓝图键。
  final String blueprintKey;

  /// 可选标题覆写。
  final String title;

  /// 可选视图 ID 覆写。
  final String viewId;

  /// 可选状态 JSON 字符串。
  final String stateJson;
}

/// 通用声明式 SDUI 视图节点领域模型（纯 Dart，供跨层安全渲染）。
class SduiViewNodeModel {
  /// 构造声明式 SDUI 节点模型。
  const SduiViewNodeModel({
    required this.id,
    required this.kind,
    this.label = '',
    this.text = '',
    this.tone = 'default',
    this.stateKey = '',
    this.actionId = '',
    this.actionKind = '',
    this.actionPayload = const <String, dynamic>{},
    this.props = const <String, dynamic>{},
    this.spriteSheet,
    this.children = const <SduiViewNodeModel>[],
  });

  /// 节点唯一标识。
  final String id;

  /// 组件类型（如 `stack`、`row`、`text`、`badge`、`stat`、`button`、`input`、`sprite_sheet`）。
  final String kind;

  /// 节点标题或按钮标签。
  final String label;

  /// 节点正文或数值文本。
  final String text;

  /// 语义色调（`default` / `primary` / `muted` / `amber` / `done` / `destructive`）。
  final String tone;

  /// 可选绑定的状态键（如表单输入框字段键）。
  final String stateKey;

  /// 交互动作 ID。
  final String actionId;

  /// 交互动作类型（如 `call_plugin_action`、`open_window`、`close_window`）。
  final String actionKind;

  /// 解析后的动作载荷映射。
  final Map<String, dynamic> actionPayload;

  /// 解析后的扩展属性映射。
  final Map<String, dynamic> props;

  /// 当 `kind == 'sprite_sheet'` 时解析好的序列帧规格。
  final SduiSpriteSheetSpec? spriteSheet;

  /// 子节点列表。
  final List<SduiViewNodeModel> children;
}

/// 通用声明式 SDUI 视图文档领域模型。
class SduiViewDocumentModel {
  /// 构造声明式视图文档模型。
  const SduiViewDocumentModel({
    required this.pluginId,
    required this.viewId,
    this.layoutHash = '',
    this.dataRev = 0,
    this.title = '',
    this.subtitle = '',
    this.state = const <String, Object?>{},
    this.root,
    this.footerActions = const <SduiViewNodeModel>[],
    this.windowSummary,
  });

  /// 所属插件 ID。
  final String pluginId;

  /// 视图唯一标识。
  final String viewId;

  /// 布局结构哈希。
  final String layoutHash;

  /// 数据修订号。
  final int dataRev;

  /// 视图标题。
  final String title;

  /// 视图副标题。
  final String subtitle;

  /// 解析后的视图状态对象。
  final Map<String, Object?> state;

  /// 根节点树。
  final SduiViewNodeModel? root;

  /// 底部固定操作节点列表。
  final List<SduiViewNodeModel> footerActions;

  /// 可选紧凑脱敏状态摘要（`PluginViewDocument #12`）。
  final PluginWindowSummaryModel? windowSummary;

  /// 生成局部更新后的声明式视图文档副本。
  SduiViewDocumentModel copyWith({
    String? layoutHash,
    int? dataRev,
    String? title,
    String? subtitle,
    Map<String, Object?>? state,
    SduiViewNodeModel? root,
    List<SduiViewNodeModel>? footerActions,
    PluginWindowSummaryModel? windowSummary,
  }) {
    return SduiViewDocumentModel(
      pluginId: pluginId,
      viewId: viewId,
      layoutHash: layoutHash ?? this.layoutHash,
      dataRev: dataRev ?? this.dataRev,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      state: state ?? this.state,
      root: root ?? this.root,
      footerActions: footerActions ?? this.footerActions,
      windowSummary: windowSummary ?? this.windowSummary,
    );
  }

  /// 深度优先查找首个 `kind == 'sprite_sheet'` 节点规格（供浮标舞台直取）。
  SduiSpriteSheetSpec? findFirstSpriteSheet() {
    SduiSpriteSheetSpec? walk(SduiViewNodeModel? node) {
      if (node == null) {
        return null;
      }
      if (node.kind == 'sprite_sheet' && node.spriteSheet != null) {
        return node.spriteSheet;
      }
      for (final child in node.children) {
        final found = walk(child);
        if (found != null) {
          return found;
        }
      }
      return null;
    }

    return walk(root);
  }
}

/// 上报至 Daemon `ReportPluginWindowState` 的单条已打开窗口快照。
class PluginOpenWindowReport {
  /// 构造已打开窗口上报快照。
  const PluginOpenWindowReport({
    required this.windowKey,
    required this.preset,
    required this.title,
    this.visible = true,
    this.focused = false,
    this.alwaysOnTop = false,
    this.logicalWidth = 0,
    this.logicalHeight = 0,
  });

  /// 窗口实例键。
  final String windowKey;

  /// 窗口预设形态。
  final PluginWindowPreset preset;

  /// 窗口标题。
  final String title;

  /// 当前是否处于可见态。
  final bool visible;

  /// 当前是否持有输入焦点。
  final bool focused;

  /// 当前是否置顶。
  final bool alwaysOnTop;

  /// 当前逻辑宽度（像素）。
  final int logicalWidth;

  /// 当前逻辑高度（像素）。
  final int logicalHeight;
}

// ==============================
// 私有 JSON 归一化、视图模板匹配与状态键解析辅助
// ==============================

final RegExp _viewPatternTokenRe = RegExp(r'\{\{[^{}]+\}\}|\{[^{}]+\}|\*+');

bool _isPureWildcardPattern(String pattern) =>
    pattern.isNotEmpty && pattern.replaceAll('*', '').isEmpty;

/// 线性时间匹配含 `{{param}}`、`{param}` 与任意位置 `*` 的视图蓝图（零指数回溯）。
bool _matchesDynamicViewPattern(String pattern, String target) {
  if (_isPureWildcardPattern(pattern)) {
    return false;
  }
  final tokens = _viewPatternTokenRe
      .allMatches(pattern)
      .toList(growable: false);
  if (tokens.isEmpty) {
    return false;
  }
  final leading = pattern.substring(0, tokens.first.start);
  final trailing = pattern.substring(tokens.last.end);
  if (leading.isNotEmpty && !target.startsWith(leading)) {
    return false;
  }
  if (trailing.isNotEmpty && !target.endsWith(trailing)) {
    return false;
  }
  var pos = leading.length;
  final endLimit = target.length - trailing.length;
  if (endLimit < pos) {
    return false;
  }
  for (var i = 1; i < tokens.length; i++) {
    final literal = pattern.substring(tokens[i - 1].end, tokens[i].start);
    final searchStart = pos + 1;
    if (searchStart > endLimit) {
      return false;
    }
    if (literal.isEmpty) {
      pos = searchStart;
      continue;
    }
    final found = target.indexOf(literal, searchStart);
    if (found < 0 || found + literal.length > endLimit) {
      return false;
    }
    pos = found + literal.length;
  }
  return pos + 1 <= endLimit;
}

SduiSpriteSheetTrackSpec _pickExistingTrack(
  SduiSpriteSheetSpec spec,
  String preferredName,
) {
  final exact = spec.tracks[preferredName];
  if (exact != null) {
    return exact;
  }
  final fallback = spec.tracks[spec.defaultTrack];
  if (fallback != null) {
    return fallback;
  }
  return spec.tracks.values.first;
}

String? _resolveBindingValue({
  required String stateKey,
  required HostActivitySnapshot host,
  required Map<String, Object?> viewState,
}) {
  final trimmed = stateKey.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  if (trimmed.startsWith(r'$host.')) {
    final value = host.resolveHostKey(trimmed);
    return value?.toString();
  }
  final normalized = trimmed.startsWith('state.')
      ? trimmed.substring('state.'.length)
      : trimmed;
  final segments = normalized
      .split('.')
      .where((segment) => segment.isNotEmpty)
      .toList(growable: false);
  if (segments.isEmpty) {
    return null;
  }
  Object? cursor = viewState;
  for (final segment in segments) {
    if (cursor is Map<Object?, Object?>) {
      cursor = cursor[segment];
    } else {
      return null;
    }
  }
  return cursor?.toString();
}

int? _asInt(Object? raw) {
  if (raw is int) {
    return raw;
  }
  if (raw is num) {
    return raw.toInt();
  }
  if (raw is String) {
    return int.tryParse(raw.trim());
  }
  return null;
}

double? _asDouble(Object? raw) {
  if (raw is double) {
    return raw;
  }
  if (raw is num) {
    return raw.toDouble();
  }
  if (raw is String) {
    return double.tryParse(raw.trim());
  }
  return null;
}

String? _asNonEmptyString(Object? raw) {
  if (raw is String) {
    final trimmed = raw.trim();
    if (trimmed.isNotEmpty) {
      return trimmed;
    }
  }
  return null;
}

Map<String, dynamic> _castStringMap(Map<dynamic, dynamic> raw) {
  final out = <String, dynamic>{};
  for (final entry in raw.entries) {
    out[entry.key.toString()] = entry.value;
  }
  return out;
}
