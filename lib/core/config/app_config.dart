/// VerdorMobile 全局构建期常量与响应式断点配置。
///
/// 依据 `design/0018` 确立移动单栏与折叠屏/平板双栏切换阈值，
/// 避免各视图层硬编码魔数。
library;

/// 移动端全局配置常量与三端响应式断点阈值。
abstract final class AppConfig {
  /// 当前客户端支持的 `verdor.core.v1` 协议主版本标识。
  static const String coreProtocolVersion = 'verdor.core.v1';

  /// 当前客户端支持的 `verdor.hub.v1` 控制面协议版本标识。
  static const String hubProtocolVersion = 'verdor.hub.v1';

  /// 紧凑手机单栏布局上限（逻辑宽 `< 600dp`）。
  static const double compactBreakpoint = 600;

  /// 中等宽屏双栏起步阈值（逻辑宽 `>= 600dp`）。
  static const double mediumBreakpoint = 600;

  /// 展开态平板 / 折叠屏全双栏阈值（逻辑宽 `>= 840dp`）。
  static const double expandedBreakpoint = 840;

  /// Daemon 内存环形事件缓冲上限（超出则触发全量快照水合）。
  static const int daemonRingBufferCapacity = 2048;
}
