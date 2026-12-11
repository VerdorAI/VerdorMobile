/// 移动端仓储抽象层（仅向 `features/` 暴露强类型领域数据，屏蔽底层 Stub 细节）。
library;

import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

/// 首页会话列表中的单条会话概要。
class SessionSummary {
  /// 构造会话概要。
  const SessionSummary({
    required this.sessionId,
    required this.projectName,
    required this.branchName,
    required this.deviceId,
    this.workspaceRoot = '',
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    this.isRunning = false,
    this.hasPendingApproval = false,
  });

  /// 会话唯一标识。
  final String sessionId;

  /// 所属项目名称。
  final String projectName;

  /// 当前分支名。
  final String branchName;

  /// 所属远端设备标识。
  final String deviceId;

  /// 工作区根路径（供 Diff、文件列表与终端操作）。
  final String workspaceRoot;

  /// 会话标题。
  final String title;

  /// 简洁进度副标。
  final String subtitle;

  /// 时间或状态标签（如「进行中」「2 小时前」「待审批」）。
  final String timeLabel;

  /// 是否正在后台生成或执行任务。
  final bool isRunning;

  /// 是否存在待用户拍板的审批项。
  final bool hasPendingApproval;
}

/// 节点与会话只读/交互仓储接口（Wave 1 接入真实 gRPC Stub 实现）。
abstract interface class MobileWorkspaceRepository {
  /// 获取已配对设备档案列表。
  List<EndpointProfile> listDevices();

  /// 获取当前设备下的会话摘要列表。
  List<SessionSummary> listSessions();

  /// 获取跨设备待决审批队列。
  List<PendingApproval> listApprovals();

  /// 获取指定会话的初始时间线节点。
  List<TimelineItem> getInitialTimeline(String sessionId);

  /// 获取当前工作区的变更 Diff 列表。
  List<DiffFileModel> listChangedFiles();
}
