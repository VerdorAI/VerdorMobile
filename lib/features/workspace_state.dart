/// 移动端核心工作区 Riverpod v3 响应式状态与初始演示仓储。
///
/// 依据 `design/0018`：所有纯计算（时间线 `seq` 归并、审批 `First-Decision-Wins`）
/// 一律委托 `lib/domain/` 执行，Provider 仅承载响应式状态快照与指令派发。
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

/// 移动端全局交互状态快照。
class MobileWorkspaceState {
  /// 构造工作区状态快照。
  const MobileWorkspaceState({
    required this.devices,
    required this.activeDeviceId,
    required this.sessions,
    required this.approvals,
    required this.timeline,
    required this.changedFiles,
    required this.liveCards,
    this.biometricRequiredForHighRisk = true,
    this.followSystemTheme = true,
  });

  /// 已配对设备列表。
  final List<EndpointProfile> devices;

  /// 当前选中的远端设备 ID。
  final String activeDeviceId;

  /// 当前设备下可见会话摘要列表。
  final List<SessionSummary> sessions;

  /// 跨设备待决与已决审批列表。
  final List<PendingApproval> approvals;

  /// 当前会话的时间线节点列表。
  final List<TimelineItem> timeline;

  /// 当前工作区变更文件 Diff 列表。
  final List<DiffFileModel> changedFiles;

  /// 后台进行中的声明式实况任务卡片。
  final List<SduiCardModel> liveCards;

  /// 高危审批是否启用系统生物识别确认。
  final bool biometricRequiredForHighRisk;

  /// 外观是否跟随系统深浅色。
  final bool followSystemTheme;

  /// 当前活跃设备档案。
  EndpointProfile get activeDevice => devices.firstWhere(
    (d) => d.daemonId == activeDeviceId,
    orElse: () => devices.first,
  );

  /// 跨设备仍待用户拍板的审批数量。
  int get pendingApprovalCount => ApprovalCoordinator.countPending(approvals);

  /// 返回局部字段更新后的新快照。
  MobileWorkspaceState copyWith({
    String? activeDeviceId,
    List<PendingApproval>? approvals,
    List<TimelineItem>? timeline,
    bool? biometricRequiredForHighRisk,
    bool? followSystemTheme,
  }) {
    return MobileWorkspaceState(
      devices: devices,
      activeDeviceId: activeDeviceId ?? this.activeDeviceId,
      sessions: sessions,
      approvals: approvals ?? this.approvals,
      timeline: timeline ?? this.timeline,
      changedFiles: changedFiles,
      liveCards: liveCards,
      biometricRequiredForHighRisk:
          biometricRequiredForHighRisk ?? this.biometricRequiredForHighRisk,
      followSystemTheme: followSystemTheme ?? this.followSystemTheme,
    );
  }
}

/// 移动端主状态控制器（Wave 1 将仓储替换为真实 gRPC 流实现）。
class MobileWorkspaceNotifier extends Notifier<MobileWorkspaceState> {
  @override
  MobileWorkspaceState build() {
    return const MobileWorkspaceState(
      devices: <EndpointProfile>[
        EndpointProfile(
          daemonId: 'mbp-studio',
          displayName: 'MacBook Pro',
          routeMode: ConnectionRouteMode.directTls,
          endpoint: '100.64.0.12:4820',
          pinnedFingerprintHex: 'a4f9-02c8-91be-7d30',
          latencyMs: 4,
          projectCount: 2,
        ),
        EndpointProfile(
          daemonId: 'linux-box',
          displayName: '工作室 Linux',
          routeMode: ConnectionRouteMode.hubZkRelay,
          endpoint: 'hub.verdor.dev',
          pinnedFingerprintHex: '7c21-e804-41aa-90f3',
          latencyMs: 28,
          projectCount: 3,
        ),
      ],
      activeDeviceId: 'mbp-studio',
      sessions: <SessionSummary>[
        SessionSummary(
          sessionId: 's1',
          projectName: '幽篁后端',
          branchName: 'main',
          deviceId: 'mbp-studio',
          title: '重构支付回调与重试策略',
          subtitle: '等待确认测试命令 · 3 处变更',
          timeLabel: '进行中',
          isRunning: true,
          hasPendingApproval: true,
        ),
        SessionSummary(
          sessionId: 's2',
          projectName: '幽篁后端',
          branchName: 'main',
          deviceId: 'mbp-studio',
          title: '排查连接池偶发超时',
          subtitle: '已定位空闲回收阈值问题',
          timeLabel: '2 小时前',
        ),
        SessionSummary(
          sessionId: 's4',
          projectName: '幽篁桌面端',
          branchName: 'feat/mobile',
          deviceId: 'mbp-studio',
          title: '生产镜像发布前检查',
          subtitle: '需确认推送镜像标签',
          timeLabel: '待审批',
          hasPendingApproval: true,
        ),
      ],
      approvals: <PendingApproval>[
        PendingApproval(
          approvalId: 'a1',
          sessionId: 's1',
          deviceName: 'MacBook Pro',
          projectName: '幽篁后端',
          title: '运行支付模块单元测试',
          commandPreview: 'go test -race ./internal/payment/...',
        ),
        PendingApproval(
          approvalId: 'a2',
          sessionId: 's4',
          deviceName: 'MacBook Pro',
          projectName: '幽篁桌面端',
          title: '推送预发布构建镜像',
          commandPreview: 'docker push ghcr.io/verdor/app:rc-12',
          requiresBiometric: true,
        ),
      ],
      timeline: <TimelineItem>[
        UserMessageItem(
          seq: 1,
          id: 'u1',
          text: '检查支付回调的幂等校验，补齐单测并验证。',
        ),
        ProcessTraceGroupItem(
          seq: 2,
          id: 'p1',
          summary: '已查阅 3 个文件',
          steps: <String>[
            '读取 internal/payment/callback.go',
            '读取 internal/payment/retry.go',
            '读取 internal/payment/callback_test.go',
          ],
        ),
        AssistantMarkdownItem(
          seq: 3,
          id: 'm1',
          markdown:
              '已定位两处并发重入边界：重复到达的回调在写库前缺少订单级互斥锁，且终态判断漏掉了退款完成态。已补齐幂等锁与并发单元测试：',
          codeTitle: 'callback.go',
          codeSnippet:
              'unlock, err := h.locker.Acquire(ctx, evt.OrderID)\n'
              'if err != nil {\n'
              '  return ErrDuplicateCallback\n'
              '}\n'
              'defer unlock()',
        ),
      ],
      changedFiles: <DiffFileModel>[
        DiffFileModel(
          fileName: 'callback.go',
          relativePath: 'internal/payment/callback.go',
          additions: 32,
          deletions: 8,
          lines: <DiffLineModel>[
            DiffLineModel(
              lineNumber: 41,
              kind: DiffLineKind.context,
              content: 'func (h *Handler) HandleCallback(ctx Context, evt Event) error {',
            ),
            DiffLineModel(
              lineNumber: 42,
              kind: DiffLineKind.removed,
              content: '  if h.store.Exists(evt.OrderID) { return nil }',
            ),
            DiffLineModel(
              lineNumber: 43,
              kind: DiffLineKind.added,
              content: '  unlock, err := h.locker.Acquire(ctx, evt.OrderID)',
            ),
            DiffLineModel(
              lineNumber: 44,
              kind: DiffLineKind.added,
              content: '  if err != nil { return ErrDuplicateCallback }',
            ),
            DiffLineModel(
              lineNumber: 45,
              kind: DiffLineKind.added,
              content: '  defer unlock()',
            ),
            DiffLineModel(
              lineNumber: 46,
              kind: DiffLineKind.context,
              content: '  return h.applyTransition(ctx, evt)',
            ),
          ],
        ),
        DiffFileModel(
          fileName: 'callback_test.go',
          relativePath: 'internal/payment/callback_test.go',
          additions: 10,
          deletions: 4,
          lines: <DiffLineModel>[
            DiffLineModel(
              lineNumber: 18,
              kind: DiffLineKind.context,
              content: 'func TestCallbackConcurrentIdempotency(t *testing.T) {',
            ),
            DiffLineModel(
              lineNumber: 19,
              kind: DiffLineKind.added,
              content: '  require.Equal(t, 1, ledger.ApplyCount())',
            ),
          ],
        ),
      ],
      liveCards: <SduiCardModel>[
        SduiCardModel(
          id: 'live-1',
          title: '单元测试 · payment 模块',
          progressPercent: 72,
          metrics: <SduiMetric>[
            SduiMetric(label: '耗时', value: '1分42秒'),
            SduiMetric(label: '通过率', value: '98%'),
          ],
          logLines: <String>[
            '[14:12:04] compile verdor/internal/payment ok',
            '[14:12:09] race detector pass (18/25)',
          ],
        ),
      ],
    );
  }

  /// 切换当前活跃远端设备。
  void selectDevice(String daemonId) {
    state = state.copyWith(activeDeviceId: daemonId);
  }

  /// 对指定审批项执行本地允许或拒绝裁决。
  void decideApproval(String approvalId, {required bool allow}) {
    state = state.copyWith(
      approvals: ApprovalCoordinator.applyLocalDecision(
        state.approvals,
        approvalId: approvalId,
        allow: allow,
      ),
    );
  }

  /// 向当前会话追加一条用户新消息（通过 [TimelineReducer] 保持 `seq` 单调）。
  void sendUserMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return;
    }
    final nextSeq = TimelineReducer.latestSeq(state.timeline) + 1;
    state = state.copyWith(
      timeline: TimelineReducer.merge(
        state.timeline,
        <TimelineItem>[
          UserMessageItem(
            seq: nextSeq,
            id: 'u-$nextSeq',
            text: trimmed,
          ),
        ],
      ),
    );
  }

  /// 切换高危操作生物识别确认开关。
  void setBiometricRequired(bool value) {
    state = state.copyWith(biometricRequiredForHighRisk: value);
  }

  /// 切换外观是否跟随系统深浅色。
  void setFollowSystemTheme(bool value) {
    state = state.copyWith(followSystemTheme: value);
  }
}

/// 全局工作区状态 Provider。
final NotifierProvider<MobileWorkspaceNotifier, MobileWorkspaceState>
mobileWorkspaceProvider =
    NotifierProvider<MobileWorkspaceNotifier, MobileWorkspaceState>(
      MobileWorkspaceNotifier.new,
    );
