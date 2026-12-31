// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/notice.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'browser.pbenum.dart' as $4;
import 'common.pb.dart' as $1;
import 'computer.pbenum.dart' as $5;
import 'node.pb.dart' as $3;
import 'plugin.pb.dart' as $2;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class WatchNoticesRequest extends $pb.GeneratedMessage {
  factory WatchNoticesRequest({
    $fixnum.Int64? afterNoticeId,
    $core.String? expectedDaemonEpoch,
  }) {
    final result = WatchNoticesRequest._();
    if (afterNoticeId != null) result.afterNoticeId = afterNoticeId;
    if (expectedDaemonEpoch != null)
      result.expectedDaemonEpoch = expectedDaemonEpoch;
    return result;
  }

  WatchNoticesRequest._();

  factory WatchNoticesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchNoticesRequest()..mergeFromBuffer(data, registry);
  factory WatchNoticesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchNoticesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchNoticesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WatchNoticesRequest.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'afterNoticeId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'expectedDaemonEpoch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchNoticesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchNoticesRequest copyWith(void Function(WatchNoticesRequest) updates) =>
      super.copyWith((message) => updates(message as WatchNoticesRequest))
          as WatchNoticesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use WatchNoticesRequest() / WatchNoticesRequest.new instead')
  static WatchNoticesRequest create() => WatchNoticesRequest._();
  static $pb.GeneratedMessage $_createMessage() => WatchNoticesRequest._();
  @$core.override
  WatchNoticesRequest createEmptyInstance() => WatchNoticesRequest._();
  @$core.pragma('dart2js:noInline')
  static WatchNoticesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchNoticesRequest>(
          WatchNoticesRequest.$_createMessage);
  static WatchNoticesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get afterNoticeId => $_getI64(0);
  @$pb.TagNumber(1)
  set afterNoticeId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAfterNoticeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAfterNoticeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get expectedDaemonEpoch => $_getSZ(1);
  @$pb.TagNumber(2)
  set expectedDaemonEpoch($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedDaemonEpoch() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedDaemonEpoch() => $_clearField(2);
}

enum NoticeFrame_Payload {
  heartbeat,
  sessionChanged,
  approvalPending,
  approvalResolved,
  backgroundTask,
  daemonStatus,
  pluginStateChanged,
  pluginUiEffect,
  pluginViewPatched,
  workspaceFsChanged,
  projectTopologyChanged,
  subSessionChanged,
  daemonUpdate,
  repoDescription,
  repoRenameProposal,
  quotaThreshold,
  noticeGap,
  configChanged,
  harnessCatalogChanged,
  repoLibraryChanged,
  browserControlState,
  pluginActionApproval,
  computerControlState,
  sessionRightSideChanged,
  automationChanged,
  artifactChanged,
  directEndpointsChanged,
  pluginWindowCommand,
  notSet
}

class NoticeFrame extends $pb.GeneratedMessage {
  factory NoticeFrame({
    $fixnum.Int64? noticeId,
    $fixnum.Int64? timestampUnixMs,
    NoticeHeartbeat? heartbeat,
    SessionChangedNotice? sessionChanged,
    ApprovalPendingNotice? approvalPending,
    ApprovalResolvedNotice? approvalResolved,
    BackgroundTaskNotice? backgroundTask,
    DaemonStatusNotice? daemonStatus,
    PluginStateChangedNotice? pluginStateChanged,
    PluginUiEffectNotice? pluginUiEffect,
    PluginViewPatchedNotice? pluginViewPatched,
    WorkspaceFsChangedNotice? workspaceFsChanged,
    ProjectTopologyChangedNotice? projectTopologyChanged,
    SubSessionChangedNotice? subSessionChanged,
    DaemonUpdateNotice? daemonUpdate,
    RepoDescriptionNotice? repoDescription,
    RepoRenameProposalNotice? repoRenameProposal,
    QuotaThresholdNotice? quotaThreshold,
    NoticeGapEvent? noticeGap,
    ConfigChangedNotice? configChanged,
    HarnessCatalogChangedNotice? harnessCatalogChanged,
    RepoLibraryChangedNotice? repoLibraryChanged,
    BrowserControlStateNotice? browserControlState,
    PluginActionApprovalNotice? pluginActionApproval,
    ComputerControlStateNotice? computerControlState,
    SessionRightSideChangedNotice? sessionRightSideChanged,
    AutomationChangedNotice? automationChanged,
    ArtifactChangedNotice? artifactChanged,
    DirectEndpointsChangedNotice? directEndpointsChanged,
    PluginWindowCommandNotice? pluginWindowCommand,
  }) {
    final result = NoticeFrame._();
    if (noticeId != null) result.noticeId = noticeId;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    if (heartbeat != null) result.heartbeat = heartbeat;
    if (sessionChanged != null) result.sessionChanged = sessionChanged;
    if (approvalPending != null) result.approvalPending = approvalPending;
    if (approvalResolved != null) result.approvalResolved = approvalResolved;
    if (backgroundTask != null) result.backgroundTask = backgroundTask;
    if (daemonStatus != null) result.daemonStatus = daemonStatus;
    if (pluginStateChanged != null)
      result.pluginStateChanged = pluginStateChanged;
    if (pluginUiEffect != null) result.pluginUiEffect = pluginUiEffect;
    if (pluginViewPatched != null) result.pluginViewPatched = pluginViewPatched;
    if (workspaceFsChanged != null)
      result.workspaceFsChanged = workspaceFsChanged;
    if (projectTopologyChanged != null)
      result.projectTopologyChanged = projectTopologyChanged;
    if (subSessionChanged != null) result.subSessionChanged = subSessionChanged;
    if (daemonUpdate != null) result.daemonUpdate = daemonUpdate;
    if (repoDescription != null) result.repoDescription = repoDescription;
    if (repoRenameProposal != null)
      result.repoRenameProposal = repoRenameProposal;
    if (quotaThreshold != null) result.quotaThreshold = quotaThreshold;
    if (noticeGap != null) result.noticeGap = noticeGap;
    if (configChanged != null) result.configChanged = configChanged;
    if (harnessCatalogChanged != null)
      result.harnessCatalogChanged = harnessCatalogChanged;
    if (repoLibraryChanged != null)
      result.repoLibraryChanged = repoLibraryChanged;
    if (browserControlState != null)
      result.browserControlState = browserControlState;
    if (pluginActionApproval != null)
      result.pluginActionApproval = pluginActionApproval;
    if (computerControlState != null)
      result.computerControlState = computerControlState;
    if (sessionRightSideChanged != null)
      result.sessionRightSideChanged = sessionRightSideChanged;
    if (automationChanged != null) result.automationChanged = automationChanged;
    if (artifactChanged != null) result.artifactChanged = artifactChanged;
    if (directEndpointsChanged != null)
      result.directEndpointsChanged = directEndpointsChanged;
    if (pluginWindowCommand != null)
      result.pluginWindowCommand = pluginWindowCommand;
    return result;
  }

  NoticeFrame._();

  factory NoticeFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoticeFrame()..mergeFromBuffer(data, registry);
  factory NoticeFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoticeFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, NoticeFrame_Payload>
      _NoticeFrame_PayloadByTag = {
    10: NoticeFrame_Payload.heartbeat,
    11: NoticeFrame_Payload.sessionChanged,
    12: NoticeFrame_Payload.approvalPending,
    13: NoticeFrame_Payload.approvalResolved,
    14: NoticeFrame_Payload.backgroundTask,
    15: NoticeFrame_Payload.daemonStatus,
    16: NoticeFrame_Payload.pluginStateChanged,
    17: NoticeFrame_Payload.pluginUiEffect,
    18: NoticeFrame_Payload.pluginViewPatched,
    19: NoticeFrame_Payload.workspaceFsChanged,
    20: NoticeFrame_Payload.projectTopologyChanged,
    21: NoticeFrame_Payload.subSessionChanged,
    22: NoticeFrame_Payload.daemonUpdate,
    23: NoticeFrame_Payload.repoDescription,
    24: NoticeFrame_Payload.repoRenameProposal,
    25: NoticeFrame_Payload.quotaThreshold,
    26: NoticeFrame_Payload.noticeGap,
    27: NoticeFrame_Payload.configChanged,
    28: NoticeFrame_Payload.harnessCatalogChanged,
    29: NoticeFrame_Payload.repoLibraryChanged,
    30: NoticeFrame_Payload.browserControlState,
    31: NoticeFrame_Payload.pluginActionApproval,
    32: NoticeFrame_Payload.computerControlState,
    33: NoticeFrame_Payload.sessionRightSideChanged,
    34: NoticeFrame_Payload.automationChanged,
    35: NoticeFrame_Payload.artifactChanged,
    36: NoticeFrame_Payload.directEndpointsChanged,
    37: NoticeFrame_Payload.pluginWindowCommand,
    0: NoticeFrame_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NoticeFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: NoticeFrame.$_createMessage)
    ..oo(0, [
      10,
      11,
      12,
      13,
      14,
      15,
      16,
      17,
      18,
      19,
      20,
      21,
      22,
      23,
      24,
      25,
      26,
      27,
      28,
      29,
      30,
      31,
      32,
      33,
      34,
      35,
      36,
      37
    ])
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'noticeId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(2, _omitFieldNames ? '' : 'timestampUnixMs')
    ..aOM<NoticeHeartbeat>(10, _omitFieldNames ? '' : 'heartbeat',
        subBuilder: NoticeHeartbeat.$_createMessage)
    ..aOM<SessionChangedNotice>(11, _omitFieldNames ? '' : 'sessionChanged',
        subBuilder: SessionChangedNotice.$_createMessage)
    ..aOM<ApprovalPendingNotice>(12, _omitFieldNames ? '' : 'approvalPending',
        subBuilder: ApprovalPendingNotice.$_createMessage)
    ..aOM<ApprovalResolvedNotice>(13, _omitFieldNames ? '' : 'approvalResolved',
        subBuilder: ApprovalResolvedNotice.$_createMessage)
    ..aOM<BackgroundTaskNotice>(14, _omitFieldNames ? '' : 'backgroundTask',
        subBuilder: BackgroundTaskNotice.$_createMessage)
    ..aOM<DaemonStatusNotice>(15, _omitFieldNames ? '' : 'daemonStatus',
        subBuilder: DaemonStatusNotice.$_createMessage)
    ..aOM<PluginStateChangedNotice>(
        16, _omitFieldNames ? '' : 'pluginStateChanged',
        subBuilder: PluginStateChangedNotice.$_createMessage)
    ..aOM<PluginUiEffectNotice>(17, _omitFieldNames ? '' : 'pluginUiEffect',
        subBuilder: PluginUiEffectNotice.$_createMessage)
    ..aOM<PluginViewPatchedNotice>(
        18, _omitFieldNames ? '' : 'pluginViewPatched',
        subBuilder: PluginViewPatchedNotice.$_createMessage)
    ..aOM<WorkspaceFsChangedNotice>(
        19, _omitFieldNames ? '' : 'workspaceFsChanged',
        subBuilder: WorkspaceFsChangedNotice.$_createMessage)
    ..aOM<ProjectTopologyChangedNotice>(
        20, _omitFieldNames ? '' : 'projectTopologyChanged',
        subBuilder: ProjectTopologyChangedNotice.$_createMessage)
    ..aOM<SubSessionChangedNotice>(
        21, _omitFieldNames ? '' : 'subSessionChanged',
        subBuilder: SubSessionChangedNotice.$_createMessage)
    ..aOM<DaemonUpdateNotice>(22, _omitFieldNames ? '' : 'daemonUpdate',
        subBuilder: DaemonUpdateNotice.$_createMessage)
    ..aOM<RepoDescriptionNotice>(23, _omitFieldNames ? '' : 'repoDescription',
        subBuilder: RepoDescriptionNotice.$_createMessage)
    ..aOM<RepoRenameProposalNotice>(
        24, _omitFieldNames ? '' : 'repoRenameProposal',
        subBuilder: RepoRenameProposalNotice.$_createMessage)
    ..aOM<QuotaThresholdNotice>(25, _omitFieldNames ? '' : 'quotaThreshold',
        subBuilder: QuotaThresholdNotice.$_createMessage)
    ..aOM<NoticeGapEvent>(26, _omitFieldNames ? '' : 'noticeGap',
        subBuilder: NoticeGapEvent.$_createMessage)
    ..aOM<ConfigChangedNotice>(27, _omitFieldNames ? '' : 'configChanged',
        subBuilder: ConfigChangedNotice.$_createMessage)
    ..aOM<HarnessCatalogChangedNotice>(
        28, _omitFieldNames ? '' : 'harnessCatalogChanged',
        subBuilder: HarnessCatalogChangedNotice.$_createMessage)
    ..aOM<RepoLibraryChangedNotice>(
        29, _omitFieldNames ? '' : 'repoLibraryChanged',
        subBuilder: RepoLibraryChangedNotice.$_createMessage)
    ..aOM<BrowserControlStateNotice>(
        30, _omitFieldNames ? '' : 'browserControlState',
        subBuilder: BrowserControlStateNotice.$_createMessage)
    ..aOM<PluginActionApprovalNotice>(
        31, _omitFieldNames ? '' : 'pluginActionApproval',
        subBuilder: PluginActionApprovalNotice.$_createMessage)
    ..aOM<ComputerControlStateNotice>(
        32, _omitFieldNames ? '' : 'computerControlState',
        subBuilder: ComputerControlStateNotice.$_createMessage)
    ..aOM<SessionRightSideChangedNotice>(
        33, _omitFieldNames ? '' : 'sessionRightSideChanged',
        subBuilder: SessionRightSideChangedNotice.$_createMessage)
    ..aOM<AutomationChangedNotice>(
        34, _omitFieldNames ? '' : 'automationChanged',
        subBuilder: AutomationChangedNotice.$_createMessage)
    ..aOM<ArtifactChangedNotice>(35, _omitFieldNames ? '' : 'artifactChanged',
        subBuilder: ArtifactChangedNotice.$_createMessage)
    ..aOM<DirectEndpointsChangedNotice>(
        36, _omitFieldNames ? '' : 'directEndpointsChanged',
        subBuilder: DirectEndpointsChangedNotice.$_createMessage)
    ..aOM<PluginWindowCommandNotice>(
        37, _omitFieldNames ? '' : 'pluginWindowCommand',
        subBuilder: PluginWindowCommandNotice.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoticeFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoticeFrame copyWith(void Function(NoticeFrame) updates) =>
      super.copyWith((message) => updates(message as NoticeFrame))
          as NoticeFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NoticeFrame() / NoticeFrame.new instead')
  static NoticeFrame create() => NoticeFrame._();
  static $pb.GeneratedMessage $_createMessage() => NoticeFrame._();
  @$core.override
  NoticeFrame createEmptyInstance() => NoticeFrame._();
  @$core.pragma('dart2js:noInline')
  static NoticeFrame getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NoticeFrame>(
          NoticeFrame.$_createMessage);
  static NoticeFrame? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(23)
  @$pb.TagNumber(24)
  @$pb.TagNumber(25)
  @$pb.TagNumber(26)
  @$pb.TagNumber(27)
  @$pb.TagNumber(28)
  @$pb.TagNumber(29)
  @$pb.TagNumber(30)
  @$pb.TagNumber(31)
  @$pb.TagNumber(32)
  @$pb.TagNumber(33)
  @$pb.TagNumber(34)
  @$pb.TagNumber(35)
  @$pb.TagNumber(36)
  @$pb.TagNumber(37)
  NoticeFrame_Payload whichPayload() =>
      _NoticeFrame_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(23)
  @$pb.TagNumber(24)
  @$pb.TagNumber(25)
  @$pb.TagNumber(26)
  @$pb.TagNumber(27)
  @$pb.TagNumber(28)
  @$pb.TagNumber(29)
  @$pb.TagNumber(30)
  @$pb.TagNumber(31)
  @$pb.TagNumber(32)
  @$pb.TagNumber(33)
  @$pb.TagNumber(34)
  @$pb.TagNumber(35)
  @$pb.TagNumber(36)
  @$pb.TagNumber(37)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $fixnum.Int64 get noticeId => $_getI64(0);
  @$pb.TagNumber(1)
  set noticeId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNoticeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearNoticeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get timestampUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimestampUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimestampUnixMs() => $_clearField(2);

  @$pb.TagNumber(10)
  NoticeHeartbeat get heartbeat => $_getN(2);
  @$pb.TagNumber(10)
  set heartbeat(NoticeHeartbeat value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasHeartbeat() => $_has(2);
  @$pb.TagNumber(10)
  void clearHeartbeat() => $_clearField(10);
  @$pb.TagNumber(10)
  NoticeHeartbeat ensureHeartbeat() => $_ensure(2);

  @$pb.TagNumber(11)
  SessionChangedNotice get sessionChanged => $_getN(3);
  @$pb.TagNumber(11)
  set sessionChanged(SessionChangedNotice value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasSessionChanged() => $_has(3);
  @$pb.TagNumber(11)
  void clearSessionChanged() => $_clearField(11);
  @$pb.TagNumber(11)
  SessionChangedNotice ensureSessionChanged() => $_ensure(3);

  @$pb.TagNumber(12)
  ApprovalPendingNotice get approvalPending => $_getN(4);
  @$pb.TagNumber(12)
  set approvalPending(ApprovalPendingNotice value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasApprovalPending() => $_has(4);
  @$pb.TagNumber(12)
  void clearApprovalPending() => $_clearField(12);
  @$pb.TagNumber(12)
  ApprovalPendingNotice ensureApprovalPending() => $_ensure(4);

  @$pb.TagNumber(13)
  ApprovalResolvedNotice get approvalResolved => $_getN(5);
  @$pb.TagNumber(13)
  set approvalResolved(ApprovalResolvedNotice value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasApprovalResolved() => $_has(5);
  @$pb.TagNumber(13)
  void clearApprovalResolved() => $_clearField(13);
  @$pb.TagNumber(13)
  ApprovalResolvedNotice ensureApprovalResolved() => $_ensure(5);

  @$pb.TagNumber(14)
  BackgroundTaskNotice get backgroundTask => $_getN(6);
  @$pb.TagNumber(14)
  set backgroundTask(BackgroundTaskNotice value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasBackgroundTask() => $_has(6);
  @$pb.TagNumber(14)
  void clearBackgroundTask() => $_clearField(14);
  @$pb.TagNumber(14)
  BackgroundTaskNotice ensureBackgroundTask() => $_ensure(6);

  @$pb.TagNumber(15)
  DaemonStatusNotice get daemonStatus => $_getN(7);
  @$pb.TagNumber(15)
  set daemonStatus(DaemonStatusNotice value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasDaemonStatus() => $_has(7);
  @$pb.TagNumber(15)
  void clearDaemonStatus() => $_clearField(15);
  @$pb.TagNumber(15)
  DaemonStatusNotice ensureDaemonStatus() => $_ensure(7);

  @$pb.TagNumber(16)
  PluginStateChangedNotice get pluginStateChanged => $_getN(8);
  @$pb.TagNumber(16)
  set pluginStateChanged(PluginStateChangedNotice value) =>
      $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasPluginStateChanged() => $_has(8);
  @$pb.TagNumber(16)
  void clearPluginStateChanged() => $_clearField(16);
  @$pb.TagNumber(16)
  PluginStateChangedNotice ensurePluginStateChanged() => $_ensure(8);

  @$pb.TagNumber(17)
  PluginUiEffectNotice get pluginUiEffect => $_getN(9);
  @$pb.TagNumber(17)
  set pluginUiEffect(PluginUiEffectNotice value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasPluginUiEffect() => $_has(9);
  @$pb.TagNumber(17)
  void clearPluginUiEffect() => $_clearField(17);
  @$pb.TagNumber(17)
  PluginUiEffectNotice ensurePluginUiEffect() => $_ensure(9);

  @$pb.TagNumber(18)
  PluginViewPatchedNotice get pluginViewPatched => $_getN(10);
  @$pb.TagNumber(18)
  set pluginViewPatched(PluginViewPatchedNotice value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasPluginViewPatched() => $_has(10);
  @$pb.TagNumber(18)
  void clearPluginViewPatched() => $_clearField(18);
  @$pb.TagNumber(18)
  PluginViewPatchedNotice ensurePluginViewPatched() => $_ensure(10);

  @$pb.TagNumber(19)
  WorkspaceFsChangedNotice get workspaceFsChanged => $_getN(11);
  @$pb.TagNumber(19)
  set workspaceFsChanged(WorkspaceFsChangedNotice value) =>
      $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasWorkspaceFsChanged() => $_has(11);
  @$pb.TagNumber(19)
  void clearWorkspaceFsChanged() => $_clearField(19);
  @$pb.TagNumber(19)
  WorkspaceFsChangedNotice ensureWorkspaceFsChanged() => $_ensure(11);

  @$pb.TagNumber(20)
  ProjectTopologyChangedNotice get projectTopologyChanged => $_getN(12);
  @$pb.TagNumber(20)
  set projectTopologyChanged(ProjectTopologyChangedNotice value) =>
      $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasProjectTopologyChanged() => $_has(12);
  @$pb.TagNumber(20)
  void clearProjectTopologyChanged() => $_clearField(20);
  @$pb.TagNumber(20)
  ProjectTopologyChangedNotice ensureProjectTopologyChanged() => $_ensure(12);

  @$pb.TagNumber(21)
  SubSessionChangedNotice get subSessionChanged => $_getN(13);
  @$pb.TagNumber(21)
  set subSessionChanged(SubSessionChangedNotice value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasSubSessionChanged() => $_has(13);
  @$pb.TagNumber(21)
  void clearSubSessionChanged() => $_clearField(21);
  @$pb.TagNumber(21)
  SubSessionChangedNotice ensureSubSessionChanged() => $_ensure(13);

  @$pb.TagNumber(22)
  DaemonUpdateNotice get daemonUpdate => $_getN(14);
  @$pb.TagNumber(22)
  set daemonUpdate(DaemonUpdateNotice value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasDaemonUpdate() => $_has(14);
  @$pb.TagNumber(22)
  void clearDaemonUpdate() => $_clearField(22);
  @$pb.TagNumber(22)
  DaemonUpdateNotice ensureDaemonUpdate() => $_ensure(14);

  @$pb.TagNumber(23)
  RepoDescriptionNotice get repoDescription => $_getN(15);
  @$pb.TagNumber(23)
  set repoDescription(RepoDescriptionNotice value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasRepoDescription() => $_has(15);
  @$pb.TagNumber(23)
  void clearRepoDescription() => $_clearField(23);
  @$pb.TagNumber(23)
  RepoDescriptionNotice ensureRepoDescription() => $_ensure(15);

  @$pb.TagNumber(24)
  RepoRenameProposalNotice get repoRenameProposal => $_getN(16);
  @$pb.TagNumber(24)
  set repoRenameProposal(RepoRenameProposalNotice value) =>
      $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasRepoRenameProposal() => $_has(16);
  @$pb.TagNumber(24)
  void clearRepoRenameProposal() => $_clearField(24);
  @$pb.TagNumber(24)
  RepoRenameProposalNotice ensureRepoRenameProposal() => $_ensure(16);

  @$pb.TagNumber(25)
  QuotaThresholdNotice get quotaThreshold => $_getN(17);
  @$pb.TagNumber(25)
  set quotaThreshold(QuotaThresholdNotice value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasQuotaThreshold() => $_has(17);
  @$pb.TagNumber(25)
  void clearQuotaThreshold() => $_clearField(25);
  @$pb.TagNumber(25)
  QuotaThresholdNotice ensureQuotaThreshold() => $_ensure(17);

  @$pb.TagNumber(26)
  NoticeGapEvent get noticeGap => $_getN(18);
  @$pb.TagNumber(26)
  set noticeGap(NoticeGapEvent value) => $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasNoticeGap() => $_has(18);
  @$pb.TagNumber(26)
  void clearNoticeGap() => $_clearField(26);
  @$pb.TagNumber(26)
  NoticeGapEvent ensureNoticeGap() => $_ensure(18);

  @$pb.TagNumber(27)
  ConfigChangedNotice get configChanged => $_getN(19);
  @$pb.TagNumber(27)
  set configChanged(ConfigChangedNotice value) => $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasConfigChanged() => $_has(19);
  @$pb.TagNumber(27)
  void clearConfigChanged() => $_clearField(27);
  @$pb.TagNumber(27)
  ConfigChangedNotice ensureConfigChanged() => $_ensure(19);

  @$pb.TagNumber(28)
  HarnessCatalogChangedNotice get harnessCatalogChanged => $_getN(20);
  @$pb.TagNumber(28)
  set harnessCatalogChanged(HarnessCatalogChangedNotice value) =>
      $_setField(28, value);
  @$pb.TagNumber(28)
  $core.bool hasHarnessCatalogChanged() => $_has(20);
  @$pb.TagNumber(28)
  void clearHarnessCatalogChanged() => $_clearField(28);
  @$pb.TagNumber(28)
  HarnessCatalogChangedNotice ensureHarnessCatalogChanged() => $_ensure(20);

  @$pb.TagNumber(29)
  RepoLibraryChangedNotice get repoLibraryChanged => $_getN(21);
  @$pb.TagNumber(29)
  set repoLibraryChanged(RepoLibraryChangedNotice value) =>
      $_setField(29, value);
  @$pb.TagNumber(29)
  $core.bool hasRepoLibraryChanged() => $_has(21);
  @$pb.TagNumber(29)
  void clearRepoLibraryChanged() => $_clearField(29);
  @$pb.TagNumber(29)
  RepoLibraryChangedNotice ensureRepoLibraryChanged() => $_ensure(21);

  @$pb.TagNumber(30)
  BrowserControlStateNotice get browserControlState => $_getN(22);
  @$pb.TagNumber(30)
  set browserControlState(BrowserControlStateNotice value) =>
      $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasBrowserControlState() => $_has(22);
  @$pb.TagNumber(30)
  void clearBrowserControlState() => $_clearField(30);
  @$pb.TagNumber(30)
  BrowserControlStateNotice ensureBrowserControlState() => $_ensure(22);

  @$pb.TagNumber(31)
  PluginActionApprovalNotice get pluginActionApproval => $_getN(23);
  @$pb.TagNumber(31)
  set pluginActionApproval(PluginActionApprovalNotice value) =>
      $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasPluginActionApproval() => $_has(23);
  @$pb.TagNumber(31)
  void clearPluginActionApproval() => $_clearField(31);
  @$pb.TagNumber(31)
  PluginActionApprovalNotice ensurePluginActionApproval() => $_ensure(23);

  @$pb.TagNumber(32)
  ComputerControlStateNotice get computerControlState => $_getN(24);
  @$pb.TagNumber(32)
  set computerControlState(ComputerControlStateNotice value) =>
      $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasComputerControlState() => $_has(24);
  @$pb.TagNumber(32)
  void clearComputerControlState() => $_clearField(32);
  @$pb.TagNumber(32)
  ComputerControlStateNotice ensureComputerControlState() => $_ensure(24);

  @$pb.TagNumber(33)
  SessionRightSideChangedNotice get sessionRightSideChanged => $_getN(25);
  @$pb.TagNumber(33)
  set sessionRightSideChanged(SessionRightSideChangedNotice value) =>
      $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasSessionRightSideChanged() => $_has(25);
  @$pb.TagNumber(33)
  void clearSessionRightSideChanged() => $_clearField(33);
  @$pb.TagNumber(33)
  SessionRightSideChangedNotice ensureSessionRightSideChanged() => $_ensure(25);

  @$pb.TagNumber(34)
  AutomationChangedNotice get automationChanged => $_getN(26);
  @$pb.TagNumber(34)
  set automationChanged(AutomationChangedNotice value) => $_setField(34, value);
  @$pb.TagNumber(34)
  $core.bool hasAutomationChanged() => $_has(26);
  @$pb.TagNumber(34)
  void clearAutomationChanged() => $_clearField(34);
  @$pb.TagNumber(34)
  AutomationChangedNotice ensureAutomationChanged() => $_ensure(26);

  @$pb.TagNumber(35)
  ArtifactChangedNotice get artifactChanged => $_getN(27);
  @$pb.TagNumber(35)
  set artifactChanged(ArtifactChangedNotice value) => $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasArtifactChanged() => $_has(27);
  @$pb.TagNumber(35)
  void clearArtifactChanged() => $_clearField(35);
  @$pb.TagNumber(35)
  ArtifactChangedNotice ensureArtifactChanged() => $_ensure(27);

  @$pb.TagNumber(36)
  DirectEndpointsChangedNotice get directEndpointsChanged => $_getN(28);
  @$pb.TagNumber(36)
  set directEndpointsChanged(DirectEndpointsChangedNotice value) =>
      $_setField(36, value);
  @$pb.TagNumber(36)
  $core.bool hasDirectEndpointsChanged() => $_has(28);
  @$pb.TagNumber(36)
  void clearDirectEndpointsChanged() => $_clearField(36);
  @$pb.TagNumber(36)
  DirectEndpointsChangedNotice ensureDirectEndpointsChanged() => $_ensure(28);

  @$pb.TagNumber(37)
  PluginWindowCommandNotice get pluginWindowCommand => $_getN(29);
  @$pb.TagNumber(37)
  set pluginWindowCommand(PluginWindowCommandNotice value) =>
      $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasPluginWindowCommand() => $_has(29);
  @$pb.TagNumber(37)
  void clearPluginWindowCommand() => $_clearField(37);
  @$pb.TagNumber(37)
  PluginWindowCommandNotice ensurePluginWindowCommand() => $_ensure(29);
}

class ConfigChangedNotice extends $pb.GeneratedMessage {
  factory ConfigChangedNotice({
    $core.String? scope,
    $fixnum.Int64? revision,
  }) {
    final result = ConfigChangedNotice._();
    if (scope != null) result.scope = scope;
    if (revision != null) result.revision = revision;
    return result;
  }

  ConfigChangedNotice._();

  factory ConfigChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConfigChangedNotice()..mergeFromBuffer(data, registry);
  factory ConfigChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConfigChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConfigChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ConfigChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scope')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfigChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfigChangedNotice copyWith(void Function(ConfigChangedNotice) updates) =>
      super.copyWith((message) => updates(message as ConfigChangedNotice))
          as ConfigChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ConfigChangedNotice() / ConfigChangedNotice.new instead')
  static ConfigChangedNotice create() => ConfigChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() => ConfigChangedNotice._();
  @$core.override
  ConfigChangedNotice createEmptyInstance() => ConfigChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static ConfigChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConfigChangedNotice>(
          ConfigChangedNotice.$_createMessage);
  static ConfigChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scope => $_getSZ(0);
  @$pb.TagNumber(1)
  set scope($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScope() => $_has(0);
  @$pb.TagNumber(1)
  void clearScope() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);
}

class HarnessCatalogChangedNotice extends $pb.GeneratedMessage {
  factory HarnessCatalogChangedNotice({
    $core.String? providerId,
    $core.String? action,
    $core.String? accountId,
  }) {
    final result = HarnessCatalogChangedNotice._();
    if (providerId != null) result.providerId = providerId;
    if (action != null) result.action = action;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  HarnessCatalogChangedNotice._();

  factory HarnessCatalogChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessCatalogChangedNotice()..mergeFromBuffer(data, registry);
  factory HarnessCatalogChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessCatalogChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessCatalogChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessCatalogChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'action')
    ..aOS(3, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessCatalogChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessCatalogChangedNotice copyWith(
          void Function(HarnessCatalogChangedNotice) updates) =>
      super.copyWith(
              (message) => updates(message as HarnessCatalogChangedNotice))
          as HarnessCatalogChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use HarnessCatalogChangedNotice() / HarnessCatalogChangedNotice.new instead')
  static HarnessCatalogChangedNotice create() =>
      HarnessCatalogChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() =>
      HarnessCatalogChangedNotice._();
  @$core.override
  HarnessCatalogChangedNotice createEmptyInstance() =>
      HarnessCatalogChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static HarnessCatalogChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HarnessCatalogChangedNotice>(
          HarnessCatalogChangedNotice.$_createMessage);
  static HarnessCatalogChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get action => $_getSZ(1);
  @$pb.TagNumber(2)
  set action($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get accountId => $_getSZ(2);
  @$pb.TagNumber(3)
  set accountId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountId() => $_clearField(3);
}

class RepoLibraryChangedNotice extends $pb.GeneratedMessage {
  factory RepoLibraryChangedNotice({
    $core.String? repoId,
    $core.String? action,
  }) {
    final result = RepoLibraryChangedNotice._();
    if (repoId != null) result.repoId = repoId;
    if (action != null) result.action = action;
    return result;
  }

  RepoLibraryChangedNotice._();

  factory RepoLibraryChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoLibraryChangedNotice()..mergeFromBuffer(data, registry);
  factory RepoLibraryChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoLibraryChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RepoLibraryChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RepoLibraryChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..aOS(2, _omitFieldNames ? '' : 'action')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoLibraryChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoLibraryChangedNotice copyWith(
          void Function(RepoLibraryChangedNotice) updates) =>
      super.copyWith((message) => updates(message as RepoLibraryChangedNotice))
          as RepoLibraryChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RepoLibraryChangedNotice() / RepoLibraryChangedNotice.new instead')
  static RepoLibraryChangedNotice create() => RepoLibraryChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() => RepoLibraryChangedNotice._();
  @$core.override
  RepoLibraryChangedNotice createEmptyInstance() =>
      RepoLibraryChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static RepoLibraryChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RepoLibraryChangedNotice>(
          RepoLibraryChangedNotice.$_createMessage);
  static RepoLibraryChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get action => $_getSZ(1);
  @$pb.TagNumber(2)
  set action($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);
}

/// Confirmation is a user action. The proposal ID is never returned to the model.
class RepoRenameProposalNotice extends $pb.GeneratedMessage {
  factory RepoRenameProposalNotice({
    $core.String? sessionId,
    $core.String? repoId,
    $core.String? proposalId,
    $fixnum.Int64? revision,
    $core.String? currentName,
    $core.String? suggestedName,
    $fixnum.Int64? expiresUnixMs,
  }) {
    final result = RepoRenameProposalNotice._();
    if (sessionId != null) result.sessionId = sessionId;
    if (repoId != null) result.repoId = repoId;
    if (proposalId != null) result.proposalId = proposalId;
    if (revision != null) result.revision = revision;
    if (currentName != null) result.currentName = currentName;
    if (suggestedName != null) result.suggestedName = suggestedName;
    if (expiresUnixMs != null) result.expiresUnixMs = expiresUnixMs;
    return result;
  }

  RepoRenameProposalNotice._();

  factory RepoRenameProposalNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoRenameProposalNotice()..mergeFromBuffer(data, registry);
  factory RepoRenameProposalNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoRenameProposalNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RepoRenameProposalNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RepoRenameProposalNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'repoId')
    ..aOS(3, _omitFieldNames ? '' : 'proposalId')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(5, _omitFieldNames ? '' : 'currentName')
    ..aOS(6, _omitFieldNames ? '' : 'suggestedName')
    ..aInt64(7, _omitFieldNames ? '' : 'expiresUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoRenameProposalNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoRenameProposalNotice copyWith(
          void Function(RepoRenameProposalNotice) updates) =>
      super.copyWith((message) => updates(message as RepoRenameProposalNotice))
          as RepoRenameProposalNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RepoRenameProposalNotice() / RepoRenameProposalNotice.new instead')
  static RepoRenameProposalNotice create() => RepoRenameProposalNotice._();
  static $pb.GeneratedMessage $_createMessage() => RepoRenameProposalNotice._();
  @$core.override
  RepoRenameProposalNotice createEmptyInstance() =>
      RepoRenameProposalNotice._();
  @$core.pragma('dart2js:noInline')
  static RepoRenameProposalNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RepoRenameProposalNotice>(
          RepoRenameProposalNotice.$_createMessage);
  static RepoRenameProposalNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get repoId => $_getSZ(1);
  @$pb.TagNumber(2)
  set repoId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRepoId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRepoId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get proposalId => $_getSZ(2);
  @$pb.TagNumber(3)
  set proposalId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProposalId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProposalId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get revision => $_getI64(3);
  @$pb.TagNumber(4)
  set revision($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRevision() => $_has(3);
  @$pb.TagNumber(4)
  void clearRevision() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get currentName => $_getSZ(4);
  @$pb.TagNumber(5)
  set currentName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCurrentName() => $_has(4);
  @$pb.TagNumber(5)
  void clearCurrentName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get suggestedName => $_getSZ(5);
  @$pb.TagNumber(6)
  set suggestedName($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSuggestedName() => $_has(5);
  @$pb.TagNumber(6)
  void clearSuggestedName() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get expiresUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set expiresUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExpiresUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpiresUnixMs() => $_clearField(7);
}

class RepoDescriptionNotice extends $pb.GeneratedMessage {
  factory RepoDescriptionNotice({
    $core.String? repoId,
    $core.bool? updated,
  }) {
    final result = RepoDescriptionNotice._();
    if (repoId != null) result.repoId = repoId;
    if (updated != null) result.updated = updated;
    return result;
  }

  RepoDescriptionNotice._();

  factory RepoDescriptionNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoDescriptionNotice()..mergeFromBuffer(data, registry);
  factory RepoDescriptionNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoDescriptionNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RepoDescriptionNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RepoDescriptionNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..aOB(2, _omitFieldNames ? '' : 'updated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoDescriptionNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoDescriptionNotice copyWith(
          void Function(RepoDescriptionNotice) updates) =>
      super.copyWith((message) => updates(message as RepoDescriptionNotice))
          as RepoDescriptionNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RepoDescriptionNotice() / RepoDescriptionNotice.new instead')
  static RepoDescriptionNotice create() => RepoDescriptionNotice._();
  static $pb.GeneratedMessage $_createMessage() => RepoDescriptionNotice._();
  @$core.override
  RepoDescriptionNotice createEmptyInstance() => RepoDescriptionNotice._();
  @$core.pragma('dart2js:noInline')
  static RepoDescriptionNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RepoDescriptionNotice>(
          RepoDescriptionNotice.$_createMessage);
  static RepoDescriptionNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get updated => $_getBF(1);
  @$pb.TagNumber(2)
  set updated($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdated() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdated() => $_clearField(2);
}

class NoticeHeartbeat extends $pb.GeneratedMessage {
  factory NoticeHeartbeat({
    $core.String? daemonEpoch,
    $1.StreamRecoveryInfo? recovery,
  }) {
    final result = NoticeHeartbeat._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (recovery != null) result.recovery = recovery;
    return result;
  }

  NoticeHeartbeat._();

  factory NoticeHeartbeat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoticeHeartbeat()..mergeFromBuffer(data, registry);
  factory NoticeHeartbeat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoticeHeartbeat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NoticeHeartbeat',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: NoticeHeartbeat.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonEpoch')
    ..aOM<$1.StreamRecoveryInfo>(2, _omitFieldNames ? '' : 'recovery',
        subBuilder: $1.StreamRecoveryInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoticeHeartbeat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoticeHeartbeat copyWith(void Function(NoticeHeartbeat) updates) =>
      super.copyWith((message) => updates(message as NoticeHeartbeat))
          as NoticeHeartbeat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NoticeHeartbeat() / NoticeHeartbeat.new instead')
  static NoticeHeartbeat create() => NoticeHeartbeat._();
  static $pb.GeneratedMessage $_createMessage() => NoticeHeartbeat._();
  @$core.override
  NoticeHeartbeat createEmptyInstance() => NoticeHeartbeat._();
  @$core.pragma('dart2js:noInline')
  static NoticeHeartbeat getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NoticeHeartbeat>(
          NoticeHeartbeat.$_createMessage);
  static NoticeHeartbeat? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonEpoch => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonEpoch($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonEpoch() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.StreamRecoveryInfo get recovery => $_getN(1);
  @$pb.TagNumber(2)
  set recovery($1.StreamRecoveryInfo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRecovery() => $_has(1);
  @$pb.TagNumber(2)
  void clearRecovery() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.StreamRecoveryInfo ensureRecovery() => $_ensure(1);
}

class NoticeGapEvent extends $pb.GeneratedMessage {
  factory NoticeGapEvent({
    $fixnum.Int64? requestedAfterNoticeId,
    $fixnum.Int64? earliestAvailableNoticeId,
    $fixnum.Int64? latestNoticeId,
    $core.String? reason,
    $core.Iterable<$core.String>? requiredResyncDomains,
    $1.StreamRecoveryInfo? recovery,
  }) {
    final result = NoticeGapEvent._();
    if (requestedAfterNoticeId != null)
      result.requestedAfterNoticeId = requestedAfterNoticeId;
    if (earliestAvailableNoticeId != null)
      result.earliestAvailableNoticeId = earliestAvailableNoticeId;
    if (latestNoticeId != null) result.latestNoticeId = latestNoticeId;
    if (reason != null) result.reason = reason;
    if (requiredResyncDomains != null)
      result.requiredResyncDomains.addAll(requiredResyncDomains);
    if (recovery != null) result.recovery = recovery;
    return result;
  }

  NoticeGapEvent._();

  factory NoticeGapEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoticeGapEvent()..mergeFromBuffer(data, registry);
  factory NoticeGapEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoticeGapEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NoticeGapEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: NoticeGapEvent.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'requestedAfterNoticeId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'earliestAvailableNoticeId',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'latestNoticeId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'reason')
    ..pPS(5, _omitFieldNames ? '' : 'requiredResyncDomains')
    ..aOM<$1.StreamRecoveryInfo>(6, _omitFieldNames ? '' : 'recovery',
        subBuilder: $1.StreamRecoveryInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoticeGapEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoticeGapEvent copyWith(void Function(NoticeGapEvent) updates) =>
      super.copyWith((message) => updates(message as NoticeGapEvent))
          as NoticeGapEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NoticeGapEvent() / NoticeGapEvent.new instead')
  static NoticeGapEvent create() => NoticeGapEvent._();
  static $pb.GeneratedMessage $_createMessage() => NoticeGapEvent._();
  @$core.override
  NoticeGapEvent createEmptyInstance() => NoticeGapEvent._();
  @$core.pragma('dart2js:noInline')
  static NoticeGapEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NoticeGapEvent>(
          NoticeGapEvent.$_createMessage);
  static NoticeGapEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get requestedAfterNoticeId => $_getI64(0);
  @$pb.TagNumber(1)
  set requestedAfterNoticeId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestedAfterNoticeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestedAfterNoticeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get earliestAvailableNoticeId => $_getI64(1);
  @$pb.TagNumber(2)
  set earliestAvailableNoticeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEarliestAvailableNoticeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEarliestAvailableNoticeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get latestNoticeId => $_getI64(2);
  @$pb.TagNumber(3)
  set latestNoticeId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLatestNoticeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearLatestNoticeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reason => $_getSZ(3);
  @$pb.TagNumber(4)
  set reason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearReason() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get requiredResyncDomains => $_getList(4);

  @$pb.TagNumber(6)
  $1.StreamRecoveryInfo get recovery => $_getN(5);
  @$pb.TagNumber(6)
  set recovery($1.StreamRecoveryInfo value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasRecovery() => $_has(5);
  @$pb.TagNumber(6)
  void clearRecovery() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.StreamRecoveryInfo ensureRecovery() => $_ensure(5);
}

class SessionChangedNotice extends $pb.GeneratedMessage {
  factory SessionChangedNotice({
    $core.String? sessionId,
    $core.String? action,
    $core.String? title,
    $1.TurnStatus? turnStatus,
    $fixnum.Int64? latestSeq,
    $core.String? spawnedBySessionId,
    $core.String? previewSummary,
    $core.String? errorSummary,
    $core.bool? waitingForDecision,
    $1.SessionForegroundPhase? foregroundPhase,
    $1.SessionEditDiffSummary? editDiff,
  }) {
    final result = SessionChangedNotice._();
    if (sessionId != null) result.sessionId = sessionId;
    if (action != null) result.action = action;
    if (title != null) result.title = title;
    if (turnStatus != null) result.turnStatus = turnStatus;
    if (latestSeq != null) result.latestSeq = latestSeq;
    if (spawnedBySessionId != null)
      result.spawnedBySessionId = spawnedBySessionId;
    if (previewSummary != null) result.previewSummary = previewSummary;
    if (errorSummary != null) result.errorSummary = errorSummary;
    if (waitingForDecision != null)
      result.waitingForDecision = waitingForDecision;
    if (foregroundPhase != null) result.foregroundPhase = foregroundPhase;
    if (editDiff != null) result.editDiff = editDiff;
    return result;
  }

  SessionChangedNotice._();

  factory SessionChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionChangedNotice()..mergeFromBuffer(data, registry);
  factory SessionChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'action')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aE<$1.TurnStatus>(4, _omitFieldNames ? '' : 'turnStatus',
        enumValues: $1.TurnStatus.values)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'latestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(6, _omitFieldNames ? '' : 'spawnedBySessionId')
    ..aOS(7, _omitFieldNames ? '' : 'previewSummary')
    ..aOS(8, _omitFieldNames ? '' : 'errorSummary')
    ..aOB(9, _omitFieldNames ? '' : 'waitingForDecision')
    ..aE<$1.SessionForegroundPhase>(
        10, _omitFieldNames ? '' : 'foregroundPhase',
        enumValues: $1.SessionForegroundPhase.values)
    ..aOM<$1.SessionEditDiffSummary>(11, _omitFieldNames ? '' : 'editDiff',
        subBuilder: $1.SessionEditDiffSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionChangedNotice copyWith(void Function(SessionChangedNotice) updates) =>
      super.copyWith((message) => updates(message as SessionChangedNotice))
          as SessionChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionChangedNotice() / SessionChangedNotice.new instead')
  static SessionChangedNotice create() => SessionChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() => SessionChangedNotice._();
  @$core.override
  SessionChangedNotice createEmptyInstance() => SessionChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static SessionChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionChangedNotice>(
          SessionChangedNotice.$_createMessage);
  static SessionChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get action => $_getSZ(1);
  @$pb.TagNumber(2)
  set action($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.TurnStatus get turnStatus => $_getN(3);
  @$pb.TagNumber(4)
  set turnStatus($1.TurnStatus value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTurnStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearTurnStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get latestSeq => $_getI64(4);
  @$pb.TagNumber(5)
  set latestSeq($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLatestSeq() => $_has(4);
  @$pb.TagNumber(5)
  void clearLatestSeq() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get spawnedBySessionId => $_getSZ(5);
  @$pb.TagNumber(6)
  set spawnedBySessionId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSpawnedBySessionId() => $_has(5);
  @$pb.TagNumber(6)
  void clearSpawnedBySessionId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get previewSummary => $_getSZ(6);
  @$pb.TagNumber(7)
  set previewSummary($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPreviewSummary() => $_has(6);
  @$pb.TagNumber(7)
  void clearPreviewSummary() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get errorSummary => $_getSZ(7);
  @$pb.TagNumber(8)
  set errorSummary($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasErrorSummary() => $_has(7);
  @$pb.TagNumber(8)
  void clearErrorSummary() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get waitingForDecision => $_getBF(8);
  @$pb.TagNumber(9)
  set waitingForDecision($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasWaitingForDecision() => $_has(8);
  @$pb.TagNumber(9)
  void clearWaitingForDecision() => $_clearField(9);

  @$pb.TagNumber(10)
  $1.SessionForegroundPhase get foregroundPhase => $_getN(9);
  @$pb.TagNumber(10)
  set foregroundPhase($1.SessionForegroundPhase value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasForegroundPhase() => $_has(9);
  @$pb.TagNumber(10)
  void clearForegroundPhase() => $_clearField(10);

  @$pb.TagNumber(11)
  $1.SessionEditDiffSummary get editDiff => $_getN(10);
  @$pb.TagNumber(11)
  set editDiff($1.SessionEditDiffSummary value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasEditDiff() => $_has(10);
  @$pb.TagNumber(11)
  void clearEditDiff() => $_clearField(11);
  @$pb.TagNumber(11)
  $1.SessionEditDiffSummary ensureEditDiff() => $_ensure(10);
}

class SessionRightSideChangedNotice extends $pb.GeneratedMessage {
  factory SessionRightSideChangedNotice({
    $core.String? sessionId,
    $fixnum.Int64? revision,
    $core.String? updatedByClientId,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = SessionRightSideChangedNotice._();
    if (sessionId != null) result.sessionId = sessionId;
    if (revision != null) result.revision = revision;
    if (updatedByClientId != null) result.updatedByClientId = updatedByClientId;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  SessionRightSideChangedNotice._();

  factory SessionRightSideChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRightSideChangedNotice()..mergeFromBuffer(data, registry);
  factory SessionRightSideChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRightSideChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRightSideChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionRightSideChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'updatedByClientId')
    ..aInt64(4, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRightSideChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRightSideChangedNotice copyWith(
          void Function(SessionRightSideChangedNotice) updates) =>
      super.copyWith(
              (message) => updates(message as SessionRightSideChangedNotice))
          as SessionRightSideChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionRightSideChangedNotice() / SessionRightSideChangedNotice.new instead')
  static SessionRightSideChangedNotice create() =>
      SessionRightSideChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() =>
      SessionRightSideChangedNotice._();
  @$core.override
  SessionRightSideChangedNotice createEmptyInstance() =>
      SessionRightSideChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static SessionRightSideChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRightSideChangedNotice>(
          SessionRightSideChangedNotice.$_createMessage);
  static SessionRightSideChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get updatedByClientId => $_getSZ(2);
  @$pb.TagNumber(3)
  set updatedByClientId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUpdatedByClientId() => $_has(2);
  @$pb.TagNumber(3)
  void clearUpdatedByClientId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get updatedUnixMs => $_getI64(3);
  @$pb.TagNumber(4)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUpdatedUnixMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearUpdatedUnixMs() => $_clearField(4);
}

class ApprovalPendingNotice extends $pb.GeneratedMessage {
  factory ApprovalPendingNotice({
    $core.String? sessionId,
    $core.String? approvalId,
    $core.String? toolCallId,
    $core.String? toolName,
    $core.String? summary,
    $core.String? originSessionId,
    $core.String? parentSessionId,
    $core.bool? expandsParentScope,
    $core.String? subagentId,
    $core.String? subagentTitle,
    $core.String? interactionKind,
    $1.HarnessKind? originHarnessKind,
    $core.String? originModelId,
    $core.String? originTitle,
    $core.String? decisionContext,
  }) {
    final result = ApprovalPendingNotice._();
    if (sessionId != null) result.sessionId = sessionId;
    if (approvalId != null) result.approvalId = approvalId;
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (summary != null) result.summary = summary;
    if (originSessionId != null) result.originSessionId = originSessionId;
    if (parentSessionId != null) result.parentSessionId = parentSessionId;
    if (expandsParentScope != null)
      result.expandsParentScope = expandsParentScope;
    if (subagentId != null) result.subagentId = subagentId;
    if (subagentTitle != null) result.subagentTitle = subagentTitle;
    if (interactionKind != null) result.interactionKind = interactionKind;
    if (originHarnessKind != null) result.originHarnessKind = originHarnessKind;
    if (originModelId != null) result.originModelId = originModelId;
    if (originTitle != null) result.originTitle = originTitle;
    if (decisionContext != null) result.decisionContext = decisionContext;
    return result;
  }

  ApprovalPendingNotice._();

  factory ApprovalPendingNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalPendingNotice()..mergeFromBuffer(data, registry);
  factory ApprovalPendingNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalPendingNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalPendingNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ApprovalPendingNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'approvalId')
    ..aOS(3, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(4, _omitFieldNames ? '' : 'toolName')
    ..aOS(5, _omitFieldNames ? '' : 'summary')
    ..aOS(6, _omitFieldNames ? '' : 'originSessionId')
    ..aOS(7, _omitFieldNames ? '' : 'parentSessionId')
    ..aOB(8, _omitFieldNames ? '' : 'expandsParentScope')
    ..aOS(9, _omitFieldNames ? '' : 'subagentId')
    ..aOS(10, _omitFieldNames ? '' : 'subagentTitle')
    ..aOS(11, _omitFieldNames ? '' : 'interactionKind')
    ..aE<$1.HarnessKind>(12, _omitFieldNames ? '' : 'originHarnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOS(13, _omitFieldNames ? '' : 'originModelId')
    ..aOS(14, _omitFieldNames ? '' : 'originTitle')
    ..aOS(15, _omitFieldNames ? '' : 'decisionContext')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalPendingNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalPendingNotice copyWith(
          void Function(ApprovalPendingNotice) updates) =>
      super.copyWith((message) => updates(message as ApprovalPendingNotice))
          as ApprovalPendingNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ApprovalPendingNotice() / ApprovalPendingNotice.new instead')
  static ApprovalPendingNotice create() => ApprovalPendingNotice._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalPendingNotice._();
  @$core.override
  ApprovalPendingNotice createEmptyInstance() => ApprovalPendingNotice._();
  @$core.pragma('dart2js:noInline')
  static ApprovalPendingNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApprovalPendingNotice>(
          ApprovalPendingNotice.$_createMessage);
  static ApprovalPendingNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get approvalId => $_getSZ(1);
  @$pb.TagNumber(2)
  set approvalId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasApprovalId() => $_has(1);
  @$pb.TagNumber(2)
  void clearApprovalId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get toolCallId => $_getSZ(2);
  @$pb.TagNumber(3)
  set toolCallId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToolCallId() => $_has(2);
  @$pb.TagNumber(3)
  void clearToolCallId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get toolName => $_getSZ(3);
  @$pb.TagNumber(4)
  set toolName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasToolName() => $_has(3);
  @$pb.TagNumber(4)
  void clearToolName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get summary => $_getSZ(4);
  @$pb.TagNumber(5)
  set summary($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSummary() => $_has(4);
  @$pb.TagNumber(5)
  void clearSummary() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get originSessionId => $_getSZ(5);
  @$pb.TagNumber(6)
  set originSessionId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOriginSessionId() => $_has(5);
  @$pb.TagNumber(6)
  void clearOriginSessionId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get parentSessionId => $_getSZ(6);
  @$pb.TagNumber(7)
  set parentSessionId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasParentSessionId() => $_has(6);
  @$pb.TagNumber(7)
  void clearParentSessionId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get expandsParentScope => $_getBF(7);
  @$pb.TagNumber(8)
  set expandsParentScope($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasExpandsParentScope() => $_has(7);
  @$pb.TagNumber(8)
  void clearExpandsParentScope() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get subagentId => $_getSZ(8);
  @$pb.TagNumber(9)
  set subagentId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSubagentId() => $_has(8);
  @$pb.TagNumber(9)
  void clearSubagentId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get subagentTitle => $_getSZ(9);
  @$pb.TagNumber(10)
  set subagentTitle($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSubagentTitle() => $_has(9);
  @$pb.TagNumber(10)
  void clearSubagentTitle() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get interactionKind => $_getSZ(10);
  @$pb.TagNumber(11)
  set interactionKind($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasInteractionKind() => $_has(10);
  @$pb.TagNumber(11)
  void clearInteractionKind() => $_clearField(11);

  @$pb.TagNumber(12)
  $1.HarnessKind get originHarnessKind => $_getN(11);
  @$pb.TagNumber(12)
  set originHarnessKind($1.HarnessKind value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasOriginHarnessKind() => $_has(11);
  @$pb.TagNumber(12)
  void clearOriginHarnessKind() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get originModelId => $_getSZ(12);
  @$pb.TagNumber(13)
  set originModelId($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasOriginModelId() => $_has(12);
  @$pb.TagNumber(13)
  void clearOriginModelId() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get originTitle => $_getSZ(13);
  @$pb.TagNumber(14)
  set originTitle($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasOriginTitle() => $_has(13);
  @$pb.TagNumber(14)
  void clearOriginTitle() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get decisionContext => $_getSZ(14);
  @$pb.TagNumber(15)
  set decisionContext($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasDecisionContext() => $_has(14);
  @$pb.TagNumber(15)
  void clearDecisionContext() => $_clearField(15);
}

class ApprovalResolvedNotice extends $pb.GeneratedMessage {
  factory ApprovalResolvedNotice({
    $core.String? sessionId,
    $core.String? approvalId,
    $1.ApprovalDecisionKind? decision,
    $core.String? resolvedByClientId,
  }) {
    final result = ApprovalResolvedNotice._();
    if (sessionId != null) result.sessionId = sessionId;
    if (approvalId != null) result.approvalId = approvalId;
    if (decision != null) result.decision = decision;
    if (resolvedByClientId != null)
      result.resolvedByClientId = resolvedByClientId;
    return result;
  }

  ApprovalResolvedNotice._();

  factory ApprovalResolvedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalResolvedNotice()..mergeFromBuffer(data, registry);
  factory ApprovalResolvedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalResolvedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalResolvedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ApprovalResolvedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'approvalId')
    ..aE<$1.ApprovalDecisionKind>(3, _omitFieldNames ? '' : 'decision',
        enumValues: $1.ApprovalDecisionKind.values)
    ..aOS(4, _omitFieldNames ? '' : 'resolvedByClientId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalResolvedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalResolvedNotice copyWith(
          void Function(ApprovalResolvedNotice) updates) =>
      super.copyWith((message) => updates(message as ApprovalResolvedNotice))
          as ApprovalResolvedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ApprovalResolvedNotice() / ApprovalResolvedNotice.new instead')
  static ApprovalResolvedNotice create() => ApprovalResolvedNotice._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalResolvedNotice._();
  @$core.override
  ApprovalResolvedNotice createEmptyInstance() => ApprovalResolvedNotice._();
  @$core.pragma('dart2js:noInline')
  static ApprovalResolvedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApprovalResolvedNotice>(
          ApprovalResolvedNotice.$_createMessage);
  static ApprovalResolvedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get approvalId => $_getSZ(1);
  @$pb.TagNumber(2)
  set approvalId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasApprovalId() => $_has(1);
  @$pb.TagNumber(2)
  void clearApprovalId() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.ApprovalDecisionKind get decision => $_getN(2);
  @$pb.TagNumber(3)
  set decision($1.ApprovalDecisionKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDecision() => $_has(2);
  @$pb.TagNumber(3)
  void clearDecision() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get resolvedByClientId => $_getSZ(3);
  @$pb.TagNumber(4)
  set resolvedByClientId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasResolvedByClientId() => $_has(3);
  @$pb.TagNumber(4)
  void clearResolvedByClientId() => $_clearField(4);
}

class BackgroundTaskNotice extends $pb.GeneratedMessage {
  factory BackgroundTaskNotice({
    $core.String? taskId,
    $core.String? sessionId,
    $core.String? workspaceRoot,
    $1.TaskScope? scope,
    $1.TaskStatus? status,
    $core.String? title,
  }) {
    final result = BackgroundTaskNotice._();
    if (taskId != null) result.taskId = taskId;
    if (sessionId != null) result.sessionId = sessionId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (scope != null) result.scope = scope;
    if (status != null) result.status = status;
    if (title != null) result.title = title;
    return result;
  }

  BackgroundTaskNotice._();

  factory BackgroundTaskNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundTaskNotice()..mergeFromBuffer(data, registry);
  factory BackgroundTaskNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundTaskNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundTaskNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BackgroundTaskNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<$1.TaskScope>(4, _omitFieldNames ? '' : 'scope',
        enumValues: $1.TaskScope.values)
    ..aE<$1.TaskStatus>(5, _omitFieldNames ? '' : 'status',
        enumValues: $1.TaskStatus.values)
    ..aOS(6, _omitFieldNames ? '' : 'title')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskNotice copyWith(void Function(BackgroundTaskNotice) updates) =>
      super.copyWith((message) => updates(message as BackgroundTaskNotice))
          as BackgroundTaskNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BackgroundTaskNotice() / BackgroundTaskNotice.new instead')
  static BackgroundTaskNotice create() => BackgroundTaskNotice._();
  static $pb.GeneratedMessage $_createMessage() => BackgroundTaskNotice._();
  @$core.override
  BackgroundTaskNotice createEmptyInstance() => BackgroundTaskNotice._();
  @$core.pragma('dart2js:noInline')
  static BackgroundTaskNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundTaskNotice>(
          BackgroundTaskNotice.$_createMessage);
  static BackgroundTaskNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workspaceRoot => $_getSZ(2);
  @$pb.TagNumber(3)
  set workspaceRoot($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkspaceRoot() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkspaceRoot() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.TaskScope get scope => $_getN(3);
  @$pb.TagNumber(4)
  set scope($1.TaskScope value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasScope() => $_has(3);
  @$pb.TagNumber(4)
  void clearScope() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.TaskStatus get status => $_getN(4);
  @$pb.TagNumber(5)
  set status($1.TaskStatus value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasStatus() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatus() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get title => $_getSZ(5);
  @$pb.TagNumber(6)
  set title($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTitle() => $_has(5);
  @$pb.TagNumber(6)
  void clearTitle() => $_clearField(6);
}

class DaemonStatusNotice extends $pb.GeneratedMessage {
  factory DaemonStatusNotice({
    $core.String? daemonEpoch,
    $core.String? level,
    $core.String? message,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = DaemonStatusNotice._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (level != null) result.level = level;
    if (message != null) result.message = message;
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    return result;
  }

  DaemonStatusNotice._();

  factory DaemonStatusNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DaemonStatusNotice()..mergeFromBuffer(data, registry);
  factory DaemonStatusNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DaemonStatusNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DaemonStatusNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DaemonStatusNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonEpoch')
    ..aOS(2, _omitFieldNames ? '' : 'level')
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..aOS(4, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'DaemonStatusNotice.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaemonStatusNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaemonStatusNotice copyWith(void Function(DaemonStatusNotice) updates) =>
      super.copyWith((message) => updates(message as DaemonStatusNotice))
          as DaemonStatusNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DaemonStatusNotice() / DaemonStatusNotice.new instead')
  static DaemonStatusNotice create() => DaemonStatusNotice._();
  static $pb.GeneratedMessage $_createMessage() => DaemonStatusNotice._();
  @$core.override
  DaemonStatusNotice createEmptyInstance() => DaemonStatusNotice._();
  @$core.pragma('dart2js:noInline')
  static DaemonStatusNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DaemonStatusNotice>(
          DaemonStatusNotice.$_createMessage);
  static DaemonStatusNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonEpoch => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonEpoch($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonEpoch() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get level => $_getSZ(1);
  @$pb.TagNumber(2)
  set level($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLevel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLevel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get errorReason => $_getSZ(3);
  @$pb.TagNumber(4)
  set errorReason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasErrorReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearErrorReason() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get errorMetadata => $_getMap(4);
}

class PluginStateChangedNotice extends $pb.GeneratedMessage {
  factory PluginStateChangedNotice({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $2.PluginLifecycleState? state,
    $core.bool? trusted,
    $core.bool? enabled,
    $core.String? reason,
    $core.String? manifestHash,
    $fixnum.Int64? grantRevision,
    $core.String? severity,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = PluginStateChangedNotice._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (state != null) result.state = state;
    if (trusted != null) result.trusted = trusted;
    if (enabled != null) result.enabled = enabled;
    if (reason != null) result.reason = reason;
    if (manifestHash != null) result.manifestHash = manifestHash;
    if (grantRevision != null) result.grantRevision = grantRevision;
    if (severity != null) result.severity = severity;
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    return result;
  }

  PluginStateChangedNotice._();

  factory PluginStateChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginStateChangedNotice()..mergeFromBuffer(data, registry);
  factory PluginStateChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginStateChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginStateChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginStateChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<$2.PluginLifecycleState>(3, _omitFieldNames ? '' : 'state',
        enumValues: $2.PluginLifecycleState.values)
    ..aOB(4, _omitFieldNames ? '' : 'trusted')
    ..aOB(5, _omitFieldNames ? '' : 'enabled')
    ..aOS(6, _omitFieldNames ? '' : 'reason')
    ..aOS(7, _omitFieldNames ? '' : 'manifestHash')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'grantRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(9, _omitFieldNames ? '' : 'severity')
    ..aOS(10, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(11, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'PluginStateChangedNotice.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginStateChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginStateChangedNotice copyWith(
          void Function(PluginStateChangedNotice) updates) =>
      super.copyWith((message) => updates(message as PluginStateChangedNotice))
          as PluginStateChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginStateChangedNotice() / PluginStateChangedNotice.new instead')
  static PluginStateChangedNotice create() => PluginStateChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() => PluginStateChangedNotice._();
  @$core.override
  PluginStateChangedNotice createEmptyInstance() =>
      PluginStateChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static PluginStateChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginStateChangedNotice>(
          PluginStateChangedNotice.$_createMessage);
  static PluginStateChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $2.PluginLifecycleState get state => $_getN(2);
  @$pb.TagNumber(3)
  set state($2.PluginLifecycleState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get trusted => $_getBF(3);
  @$pb.TagNumber(4)
  set trusted($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTrusted() => $_has(3);
  @$pb.TagNumber(4)
  void clearTrusted() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get enabled => $_getBF(4);
  @$pb.TagNumber(5)
  set enabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get reason => $_getSZ(5);
  @$pb.TagNumber(6)
  set reason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearReason() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get manifestHash => $_getSZ(6);
  @$pb.TagNumber(7)
  set manifestHash($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasManifestHash() => $_has(6);
  @$pb.TagNumber(7)
  void clearManifestHash() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get grantRevision => $_getI64(7);
  @$pb.TagNumber(8)
  set grantRevision($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasGrantRevision() => $_has(7);
  @$pb.TagNumber(8)
  void clearGrantRevision() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get severity => $_getSZ(8);
  @$pb.TagNumber(9)
  set severity($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSeverity() => $_has(8);
  @$pb.TagNumber(9)
  void clearSeverity() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get errorReason => $_getSZ(9);
  @$pb.TagNumber(10)
  set errorReason($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasErrorReason() => $_has(9);
  @$pb.TagNumber(10)
  void clearErrorReason() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbMap<$core.String, $core.String> get errorMetadata => $_getMap(10);
}

class PluginActionApprovalNotice extends $pb.GeneratedMessage {
  factory PluginActionApprovalNotice({
    $2.PluginActionApprovalInfo? approval,
  }) {
    final result = PluginActionApprovalNotice._();
    if (approval != null) result.approval = approval;
    return result;
  }

  PluginActionApprovalNotice._();

  factory PluginActionApprovalNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActionApprovalNotice()..mergeFromBuffer(data, registry);
  factory PluginActionApprovalNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActionApprovalNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginActionApprovalNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginActionApprovalNotice.$_createMessage)
    ..aOM<$2.PluginActionApprovalInfo>(1, _omitFieldNames ? '' : 'approval',
        subBuilder: $2.PluginActionApprovalInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActionApprovalNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActionApprovalNotice copyWith(
          void Function(PluginActionApprovalNotice) updates) =>
      super.copyWith(
              (message) => updates(message as PluginActionApprovalNotice))
          as PluginActionApprovalNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginActionApprovalNotice() / PluginActionApprovalNotice.new instead')
  static PluginActionApprovalNotice create() => PluginActionApprovalNotice._();
  static $pb.GeneratedMessage $_createMessage() =>
      PluginActionApprovalNotice._();
  @$core.override
  PluginActionApprovalNotice createEmptyInstance() =>
      PluginActionApprovalNotice._();
  @$core.pragma('dart2js:noInline')
  static PluginActionApprovalNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginActionApprovalNotice>(
          PluginActionApprovalNotice.$_createMessage);
  static PluginActionApprovalNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $2.PluginActionApprovalInfo get approval => $_getN(0);
  @$pb.TagNumber(1)
  set approval($2.PluginActionApprovalInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasApproval() => $_has(0);
  @$pb.TagNumber(1)
  void clearApproval() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.PluginActionApprovalInfo ensureApproval() => $_ensure(0);
}

class PluginUiEffectNotice extends $pb.GeneratedMessage {
  factory PluginUiEffectNotice({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? viewId,
    $core.bool? openTab,
    $core.bool? openSheet,
    $core.bool? closeSheet,
    $core.bool? refreshView,
    $core.String? focusItemId,
    $core.String? toastMessage,
    $core.String? toastLevel,
    $2.PluginUiNavigateTarget? navigateTarget,
    $core.bool? refreshBoardStatus,
    $core.String? sessionId,
    $core.bool? refreshActivation,
  }) {
    final result = PluginUiEffectNotice._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (viewId != null) result.viewId = viewId;
    if (openTab != null) result.openTab = openTab;
    if (openSheet != null) result.openSheet = openSheet;
    if (closeSheet != null) result.closeSheet = closeSheet;
    if (refreshView != null) result.refreshView = refreshView;
    if (focusItemId != null) result.focusItemId = focusItemId;
    if (toastMessage != null) result.toastMessage = toastMessage;
    if (toastLevel != null) result.toastLevel = toastLevel;
    if (navigateTarget != null) result.navigateTarget = navigateTarget;
    if (refreshBoardStatus != null)
      result.refreshBoardStatus = refreshBoardStatus;
    if (sessionId != null) result.sessionId = sessionId;
    if (refreshActivation != null) result.refreshActivation = refreshActivation;
    return result;
  }

  PluginUiEffectNotice._();

  factory PluginUiEffectNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginUiEffectNotice()..mergeFromBuffer(data, registry);
  factory PluginUiEffectNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginUiEffectNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginUiEffectNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginUiEffectNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'viewId')
    ..aOB(4, _omitFieldNames ? '' : 'openTab')
    ..aOB(5, _omitFieldNames ? '' : 'openSheet')
    ..aOB(6, _omitFieldNames ? '' : 'closeSheet')
    ..aOB(7, _omitFieldNames ? '' : 'refreshView')
    ..aOS(8, _omitFieldNames ? '' : 'focusItemId')
    ..aOS(9, _omitFieldNames ? '' : 'toastMessage')
    ..aOS(10, _omitFieldNames ? '' : 'toastLevel')
    ..aOM<$2.PluginUiNavigateTarget>(
        11, _omitFieldNames ? '' : 'navigateTarget',
        subBuilder: $2.PluginUiNavigateTarget.$_createMessage)
    ..aOB(12, _omitFieldNames ? '' : 'refreshBoardStatus')
    ..aOS(13, _omitFieldNames ? '' : 'sessionId')
    ..aOB(14, _omitFieldNames ? '' : 'refreshActivation')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginUiEffectNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginUiEffectNotice copyWith(void Function(PluginUiEffectNotice) updates) =>
      super.copyWith((message) => updates(message as PluginUiEffectNotice))
          as PluginUiEffectNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginUiEffectNotice() / PluginUiEffectNotice.new instead')
  static PluginUiEffectNotice create() => PluginUiEffectNotice._();
  static $pb.GeneratedMessage $_createMessage() => PluginUiEffectNotice._();
  @$core.override
  PluginUiEffectNotice createEmptyInstance() => PluginUiEffectNotice._();
  @$core.pragma('dart2js:noInline')
  static PluginUiEffectNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginUiEffectNotice>(
          PluginUiEffectNotice.$_createMessage);
  static PluginUiEffectNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get viewId => $_getSZ(2);
  @$pb.TagNumber(3)
  set viewId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasViewId() => $_has(2);
  @$pb.TagNumber(3)
  void clearViewId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get openTab => $_getBF(3);
  @$pb.TagNumber(4)
  set openTab($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOpenTab() => $_has(3);
  @$pb.TagNumber(4)
  void clearOpenTab() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get openSheet => $_getBF(4);
  @$pb.TagNumber(5)
  set openSheet($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOpenSheet() => $_has(4);
  @$pb.TagNumber(5)
  void clearOpenSheet() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get closeSheet => $_getBF(5);
  @$pb.TagNumber(6)
  set closeSheet($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCloseSheet() => $_has(5);
  @$pb.TagNumber(6)
  void clearCloseSheet() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get refreshView => $_getBF(6);
  @$pb.TagNumber(7)
  set refreshView($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRefreshView() => $_has(6);
  @$pb.TagNumber(7)
  void clearRefreshView() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get focusItemId => $_getSZ(7);
  @$pb.TagNumber(8)
  set focusItemId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFocusItemId() => $_has(7);
  @$pb.TagNumber(8)
  void clearFocusItemId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get toastMessage => $_getSZ(8);
  @$pb.TagNumber(9)
  set toastMessage($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasToastMessage() => $_has(8);
  @$pb.TagNumber(9)
  void clearToastMessage() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get toastLevel => $_getSZ(9);
  @$pb.TagNumber(10)
  set toastLevel($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasToastLevel() => $_has(9);
  @$pb.TagNumber(10)
  void clearToastLevel() => $_clearField(10);

  @$pb.TagNumber(11)
  $2.PluginUiNavigateTarget get navigateTarget => $_getN(10);
  @$pb.TagNumber(11)
  set navigateTarget($2.PluginUiNavigateTarget value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasNavigateTarget() => $_has(10);
  @$pb.TagNumber(11)
  void clearNavigateTarget() => $_clearField(11);
  @$pb.TagNumber(11)
  $2.PluginUiNavigateTarget ensureNavigateTarget() => $_ensure(10);

  @$pb.TagNumber(12)
  $core.bool get refreshBoardStatus => $_getBF(11);
  @$pb.TagNumber(12)
  set refreshBoardStatus($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasRefreshBoardStatus() => $_has(11);
  @$pb.TagNumber(12)
  void clearRefreshBoardStatus() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get sessionId => $_getSZ(12);
  @$pb.TagNumber(13)
  set sessionId($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSessionId() => $_has(12);
  @$pb.TagNumber(13)
  void clearSessionId() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get refreshActivation => $_getBF(13);
  @$pb.TagNumber(14)
  set refreshActivation($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRefreshActivation() => $_has(13);
  @$pb.TagNumber(14)
  void clearRefreshActivation() => $_clearField(14);
}

class PluginViewPatchedNotice extends $pb.GeneratedMessage {
  factory PluginViewPatchedNotice({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? viewId,
    $core.Iterable<$2.PluginViewPatch>? patches,
  }) {
    final result = PluginViewPatchedNotice._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (viewId != null) result.viewId = viewId;
    if (patches != null) result.patches.addAll(patches);
    return result;
  }

  PluginViewPatchedNotice._();

  factory PluginViewPatchedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginViewPatchedNotice()..mergeFromBuffer(data, registry);
  factory PluginViewPatchedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginViewPatchedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginViewPatchedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginViewPatchedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'viewId')
    ..pPM<$2.PluginViewPatch>(4, _omitFieldNames ? '' : 'patches',
        subBuilder: $2.PluginViewPatch.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginViewPatchedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginViewPatchedNotice copyWith(
          void Function(PluginViewPatchedNotice) updates) =>
      super.copyWith((message) => updates(message as PluginViewPatchedNotice))
          as PluginViewPatchedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginViewPatchedNotice() / PluginViewPatchedNotice.new instead')
  static PluginViewPatchedNotice create() => PluginViewPatchedNotice._();
  static $pb.GeneratedMessage $_createMessage() => PluginViewPatchedNotice._();
  @$core.override
  PluginViewPatchedNotice createEmptyInstance() => PluginViewPatchedNotice._();
  @$core.pragma('dart2js:noInline')
  static PluginViewPatchedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginViewPatchedNotice>(
          PluginViewPatchedNotice.$_createMessage);
  static PluginViewPatchedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get viewId => $_getSZ(2);
  @$pb.TagNumber(3)
  set viewId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasViewId() => $_has(2);
  @$pb.TagNumber(3)
  void clearViewId() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$2.PluginViewPatch> get patches => $_getList(3);
}

class WorkspaceFsChangedNotice extends $pb.GeneratedMessage {
  factory WorkspaceFsChangedNotice({
    $core.String? workspaceRoot,
    $core.Iterable<$core.String>? changedDirs,
    $core.bool? gitChanged,
  }) {
    final result = WorkspaceFsChangedNotice._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (changedDirs != null) result.changedDirs.addAll(changedDirs);
    if (gitChanged != null) result.gitChanged = gitChanged;
    return result;
  }

  WorkspaceFsChangedNotice._();

  factory WorkspaceFsChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceFsChangedNotice()..mergeFromBuffer(data, registry);
  factory WorkspaceFsChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceFsChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WorkspaceFsChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WorkspaceFsChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..pPS(2, _omitFieldNames ? '' : 'changedDirs')
    ..aOB(3, _omitFieldNames ? '' : 'gitChanged')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceFsChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceFsChangedNotice copyWith(
          void Function(WorkspaceFsChangedNotice) updates) =>
      super.copyWith((message) => updates(message as WorkspaceFsChangedNotice))
          as WorkspaceFsChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WorkspaceFsChangedNotice() / WorkspaceFsChangedNotice.new instead')
  static WorkspaceFsChangedNotice create() => WorkspaceFsChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() => WorkspaceFsChangedNotice._();
  @$core.override
  WorkspaceFsChangedNotice createEmptyInstance() =>
      WorkspaceFsChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static WorkspaceFsChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WorkspaceFsChangedNotice>(
          WorkspaceFsChangedNotice.$_createMessage);
  static WorkspaceFsChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get changedDirs => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get gitChanged => $_getBF(2);
  @$pb.TagNumber(3)
  set gitChanged($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGitChanged() => $_has(2);
  @$pb.TagNumber(3)
  void clearGitChanged() => $_clearField(3);
}

class ProjectTopologyChangedNotice extends $pb.GeneratedMessage {
  factory ProjectTopologyChangedNotice({
    $core.String? projectId,
    $core.String? action,
    $core.String? mountId,
    $core.String? mountAlias,
    $core.String? activeTargetPath,
    $core.String? activeWorktreeBranch,
    $core.String? layoutMode,
    $core.bool? isWorktree,
  }) {
    final result = ProjectTopologyChangedNotice._();
    if (projectId != null) result.projectId = projectId;
    if (action != null) result.action = action;
    if (mountId != null) result.mountId = mountId;
    if (mountAlias != null) result.mountAlias = mountAlias;
    if (activeTargetPath != null) result.activeTargetPath = activeTargetPath;
    if (activeWorktreeBranch != null)
      result.activeWorktreeBranch = activeWorktreeBranch;
    if (layoutMode != null) result.layoutMode = layoutMode;
    if (isWorktree != null) result.isWorktree = isWorktree;
    return result;
  }

  ProjectTopologyChangedNotice._();

  factory ProjectTopologyChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectTopologyChangedNotice()..mergeFromBuffer(data, registry);
  factory ProjectTopologyChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectTopologyChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectTopologyChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ProjectTopologyChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'action')
    ..aOS(3, _omitFieldNames ? '' : 'mountId')
    ..aOS(4, _omitFieldNames ? '' : 'mountAlias')
    ..aOS(5, _omitFieldNames ? '' : 'activeTargetPath')
    ..aOS(6, _omitFieldNames ? '' : 'activeWorktreeBranch')
    ..aOS(7, _omitFieldNames ? '' : 'layoutMode')
    ..aOB(8, _omitFieldNames ? '' : 'isWorktree')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectTopologyChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectTopologyChangedNotice copyWith(
          void Function(ProjectTopologyChangedNotice) updates) =>
      super.copyWith(
              (message) => updates(message as ProjectTopologyChangedNotice))
          as ProjectTopologyChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ProjectTopologyChangedNotice() / ProjectTopologyChangedNotice.new instead')
  static ProjectTopologyChangedNotice create() =>
      ProjectTopologyChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() =>
      ProjectTopologyChangedNotice._();
  @$core.override
  ProjectTopologyChangedNotice createEmptyInstance() =>
      ProjectTopologyChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static ProjectTopologyChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProjectTopologyChangedNotice>(
          ProjectTopologyChangedNotice.$_createMessage);
  static ProjectTopologyChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get action => $_getSZ(1);
  @$pb.TagNumber(2)
  set action($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get mountId => $_getSZ(2);
  @$pb.TagNumber(3)
  set mountId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMountId() => $_has(2);
  @$pb.TagNumber(3)
  void clearMountId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get mountAlias => $_getSZ(3);
  @$pb.TagNumber(4)
  set mountAlias($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMountAlias() => $_has(3);
  @$pb.TagNumber(4)
  void clearMountAlias() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get activeTargetPath => $_getSZ(4);
  @$pb.TagNumber(5)
  set activeTargetPath($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasActiveTargetPath() => $_has(4);
  @$pb.TagNumber(5)
  void clearActiveTargetPath() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get activeWorktreeBranch => $_getSZ(5);
  @$pb.TagNumber(6)
  set activeWorktreeBranch($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasActiveWorktreeBranch() => $_has(5);
  @$pb.TagNumber(6)
  void clearActiveWorktreeBranch() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get layoutMode => $_getSZ(6);
  @$pb.TagNumber(7)
  set layoutMode($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLayoutMode() => $_has(6);
  @$pb.TagNumber(7)
  void clearLayoutMode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isWorktree => $_getBF(7);
  @$pb.TagNumber(8)
  set isWorktree($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsWorktree() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsWorktree() => $_clearField(8);
}

class SubSessionChangedNotice extends $pb.GeneratedMessage {
  factory SubSessionChangedNotice({
    $core.String? sessionId,
    $core.String? parentSessionId,
    $core.String? action,
    $core.String? subsessionState,
    $core.String? title,
    $1.SessionControlMode? controlMode,
    $1.HarnessKind? harnessKind,
    $core.String? modelId,
  }) {
    final result = SubSessionChangedNotice._();
    if (sessionId != null) result.sessionId = sessionId;
    if (parentSessionId != null) result.parentSessionId = parentSessionId;
    if (action != null) result.action = action;
    if (subsessionState != null) result.subsessionState = subsessionState;
    if (title != null) result.title = title;
    if (controlMode != null) result.controlMode = controlMode;
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (modelId != null) result.modelId = modelId;
    return result;
  }

  SubSessionChangedNotice._();

  factory SubSessionChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubSessionChangedNotice()..mergeFromBuffer(data, registry);
  factory SubSessionChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubSessionChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubSessionChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SubSessionChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'parentSessionId')
    ..aOS(3, _omitFieldNames ? '' : 'action')
    ..aOS(4, _omitFieldNames ? '' : 'subsessionState')
    ..aOS(5, _omitFieldNames ? '' : 'title')
    ..aE<$1.SessionControlMode>(6, _omitFieldNames ? '' : 'controlMode',
        enumValues: $1.SessionControlMode.values)
    ..aE<$1.HarnessKind>(7, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOS(8, _omitFieldNames ? '' : 'modelId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubSessionChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubSessionChangedNotice copyWith(
          void Function(SubSessionChangedNotice) updates) =>
      super.copyWith((message) => updates(message as SubSessionChangedNotice))
          as SubSessionChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubSessionChangedNotice() / SubSessionChangedNotice.new instead')
  static SubSessionChangedNotice create() => SubSessionChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() => SubSessionChangedNotice._();
  @$core.override
  SubSessionChangedNotice createEmptyInstance() => SubSessionChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static SubSessionChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubSessionChangedNotice>(
          SubSessionChangedNotice.$_createMessage);
  static SubSessionChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get parentSessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set parentSessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasParentSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearParentSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get action => $_getSZ(2);
  @$pb.TagNumber(3)
  set action($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAction() => $_has(2);
  @$pb.TagNumber(3)
  void clearAction() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get subsessionState => $_getSZ(3);
  @$pb.TagNumber(4)
  set subsessionState($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSubsessionState() => $_has(3);
  @$pb.TagNumber(4)
  void clearSubsessionState() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get title => $_getSZ(4);
  @$pb.TagNumber(5)
  set title($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearTitle() => $_clearField(5);

  @$pb.TagNumber(6)
  $1.SessionControlMode get controlMode => $_getN(5);
  @$pb.TagNumber(6)
  set controlMode($1.SessionControlMode value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasControlMode() => $_has(5);
  @$pb.TagNumber(6)
  void clearControlMode() => $_clearField(6);

  @$pb.TagNumber(7)
  $1.HarnessKind get harnessKind => $_getN(6);
  @$pb.TagNumber(7)
  set harnessKind($1.HarnessKind value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasHarnessKind() => $_has(6);
  @$pb.TagNumber(7)
  void clearHarnessKind() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get modelId => $_getSZ(7);
  @$pb.TagNumber(8)
  set modelId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasModelId() => $_has(7);
  @$pb.TagNumber(8)
  void clearModelId() => $_clearField(8);
}

class DaemonUpdateNotice extends $pb.GeneratedMessage {
  factory DaemonUpdateNotice({
    $core.String? daemonEpoch,
    $3.DaemonUpdateStage? stage,
    $core.String? targetVersion,
    $core.String? triggeredByClientId,
    $core.String? message,
  }) {
    final result = DaemonUpdateNotice._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (stage != null) result.stage = stage;
    if (targetVersion != null) result.targetVersion = targetVersion;
    if (triggeredByClientId != null)
      result.triggeredByClientId = triggeredByClientId;
    if (message != null) result.message = message;
    return result;
  }

  DaemonUpdateNotice._();

  factory DaemonUpdateNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DaemonUpdateNotice()..mergeFromBuffer(data, registry);
  factory DaemonUpdateNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DaemonUpdateNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DaemonUpdateNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DaemonUpdateNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonEpoch')
    ..aE<$3.DaemonUpdateStage>(2, _omitFieldNames ? '' : 'stage',
        enumValues: $3.DaemonUpdateStage.values)
    ..aOS(3, _omitFieldNames ? '' : 'targetVersion')
    ..aOS(4, _omitFieldNames ? '' : 'triggeredByClientId')
    ..aOS(5, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaemonUpdateNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaemonUpdateNotice copyWith(void Function(DaemonUpdateNotice) updates) =>
      super.copyWith((message) => updates(message as DaemonUpdateNotice))
          as DaemonUpdateNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DaemonUpdateNotice() / DaemonUpdateNotice.new instead')
  static DaemonUpdateNotice create() => DaemonUpdateNotice._();
  static $pb.GeneratedMessage $_createMessage() => DaemonUpdateNotice._();
  @$core.override
  DaemonUpdateNotice createEmptyInstance() => DaemonUpdateNotice._();
  @$core.pragma('dart2js:noInline')
  static DaemonUpdateNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DaemonUpdateNotice>(
          DaemonUpdateNotice.$_createMessage);
  static DaemonUpdateNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonEpoch => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonEpoch($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonEpoch() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.DaemonUpdateStage get stage => $_getN(1);
  @$pb.TagNumber(2)
  set stage($3.DaemonUpdateStage value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStage() => $_has(1);
  @$pb.TagNumber(2)
  void clearStage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get targetVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set targetVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get triggeredByClientId => $_getSZ(3);
  @$pb.TagNumber(4)
  set triggeredByClientId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTriggeredByClientId() => $_has(3);
  @$pb.TagNumber(4)
  void clearTriggeredByClientId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get message => $_getSZ(4);
  @$pb.TagNumber(5)
  set message($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMessage() => $_has(4);
  @$pb.TagNumber(5)
  void clearMessage() => $_clearField(5);
}

/// QuotaThresholdNotice notifies clients once per reset cycle when a provider window crosses warning/critical watermarks.
class QuotaThresholdNotice extends $pb.GeneratedMessage {
  factory QuotaThresholdNotice({
    $core.String? providerId,
    $core.String? displayName,
    $core.String? windowId,
    $core.double? usedPercent,
    $fixnum.Int64? resetsAtUnixMs,
    $core.String? level,
    $core.String? accountId,
    $core.String? accountLabel,
  }) {
    final result = QuotaThresholdNotice._();
    if (providerId != null) result.providerId = providerId;
    if (displayName != null) result.displayName = displayName;
    if (windowId != null) result.windowId = windowId;
    if (usedPercent != null) result.usedPercent = usedPercent;
    if (resetsAtUnixMs != null) result.resetsAtUnixMs = resetsAtUnixMs;
    if (level != null) result.level = level;
    if (accountId != null) result.accountId = accountId;
    if (accountLabel != null) result.accountLabel = accountLabel;
    return result;
  }

  QuotaThresholdNotice._();

  factory QuotaThresholdNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuotaThresholdNotice()..mergeFromBuffer(data, registry);
  factory QuotaThresholdNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuotaThresholdNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QuotaThresholdNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: QuotaThresholdNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'windowId')
    ..aD(4, _omitFieldNames ? '' : 'usedPercent')
    ..aInt64(5, _omitFieldNames ? '' : 'resetsAtUnixMs')
    ..aOS(6, _omitFieldNames ? '' : 'level')
    ..aOS(7, _omitFieldNames ? '' : 'accountId')
    ..aOS(8, _omitFieldNames ? '' : 'accountLabel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuotaThresholdNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuotaThresholdNotice copyWith(void Function(QuotaThresholdNotice) updates) =>
      super.copyWith((message) => updates(message as QuotaThresholdNotice))
          as QuotaThresholdNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QuotaThresholdNotice() / QuotaThresholdNotice.new instead')
  static QuotaThresholdNotice create() => QuotaThresholdNotice._();
  static $pb.GeneratedMessage $_createMessage() => QuotaThresholdNotice._();
  @$core.override
  QuotaThresholdNotice createEmptyInstance() => QuotaThresholdNotice._();
  @$core.pragma('dart2js:noInline')
  static QuotaThresholdNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QuotaThresholdNotice>(
          QuotaThresholdNotice.$_createMessage);
  static QuotaThresholdNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get windowId => $_getSZ(2);
  @$pb.TagNumber(3)
  set windowId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWindowId() => $_has(2);
  @$pb.TagNumber(3)
  void clearWindowId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get usedPercent => $_getN(3);
  @$pb.TagNumber(4)
  set usedPercent($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUsedPercent() => $_has(3);
  @$pb.TagNumber(4)
  void clearUsedPercent() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get resetsAtUnixMs => $_getI64(4);
  @$pb.TagNumber(5)
  set resetsAtUnixMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasResetsAtUnixMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearResetsAtUnixMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get level => $_getSZ(5);
  @$pb.TagNumber(6)
  set level($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLevel() => $_has(5);
  @$pb.TagNumber(6)
  void clearLevel() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get accountId => $_getSZ(6);
  @$pb.TagNumber(7)
  set accountId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAccountId() => $_has(6);
  @$pb.TagNumber(7)
  void clearAccountId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get accountLabel => $_getSZ(7);
  @$pb.TagNumber(8)
  set accountLabel($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAccountLabel() => $_has(7);
  @$pb.TagNumber(8)
  void clearAccountLabel() => $_clearField(8);
}

/// BrowserControlStateNotice broadcasts privacy-minimized built-in browser control transitions.
class BrowserControlStateNotice extends $pb.GeneratedMessage {
  factory BrowserControlStateNotice({
    $core.String? sessionId,
    $core.String? tabId,
    $4.BrowserControlState? controlState,
    $fixnum.Int64? controlEpoch,
    $fixnum.Int64? stateRevision,
    $core.String? displayHost,
    $core.String? pauseReason,
  }) {
    final result = BrowserControlStateNotice._();
    if (sessionId != null) result.sessionId = sessionId;
    if (tabId != null) result.tabId = tabId;
    if (controlState != null) result.controlState = controlState;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (stateRevision != null) result.stateRevision = stateRevision;
    if (displayHost != null) result.displayHost = displayHost;
    if (pauseReason != null) result.pauseReason = pauseReason;
    return result;
  }

  BrowserControlStateNotice._();

  factory BrowserControlStateNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserControlStateNotice()..mergeFromBuffer(data, registry);
  factory BrowserControlStateNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserControlStateNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserControlStateNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserControlStateNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'tabId')
    ..aE<$4.BrowserControlState>(3, _omitFieldNames ? '' : 'controlState',
        enumValues: $4.BrowserControlState.values)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'stateRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(6, _omitFieldNames ? '' : 'displayHost')
    ..aOS(7, _omitFieldNames ? '' : 'pauseReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserControlStateNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserControlStateNotice copyWith(
          void Function(BrowserControlStateNotice) updates) =>
      super.copyWith((message) => updates(message as BrowserControlStateNotice))
          as BrowserControlStateNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BrowserControlStateNotice() / BrowserControlStateNotice.new instead')
  static BrowserControlStateNotice create() => BrowserControlStateNotice._();
  static $pb.GeneratedMessage $_createMessage() =>
      BrowserControlStateNotice._();
  @$core.override
  BrowserControlStateNotice createEmptyInstance() =>
      BrowserControlStateNotice._();
  @$core.pragma('dart2js:noInline')
  static BrowserControlStateNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserControlStateNotice>(
          BrowserControlStateNotice.$_createMessage);
  static BrowserControlStateNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get tabId => $_getSZ(1);
  @$pb.TagNumber(2)
  set tabId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTabId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTabId() => $_clearField(2);

  @$pb.TagNumber(3)
  $4.BrowserControlState get controlState => $_getN(2);
  @$pb.TagNumber(3)
  set controlState($4.BrowserControlState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasControlState() => $_has(2);
  @$pb.TagNumber(3)
  void clearControlState() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get controlEpoch => $_getI64(3);
  @$pb.TagNumber(4)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasControlEpoch() => $_has(3);
  @$pb.TagNumber(4)
  void clearControlEpoch() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get stateRevision => $_getI64(4);
  @$pb.TagNumber(5)
  set stateRevision($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStateRevision() => $_has(4);
  @$pb.TagNumber(5)
  void clearStateRevision() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get displayHost => $_getSZ(5);
  @$pb.TagNumber(6)
  set displayHost($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDisplayHost() => $_has(5);
  @$pb.TagNumber(6)
  void clearDisplayHost() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get pauseReason => $_getSZ(6);
  @$pb.TagNumber(7)
  set pauseReason($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPauseReason() => $_has(6);
  @$pb.TagNumber(7)
  void clearPauseReason() => $_clearField(7);
}

/// ComputerControlStateNotice broadcasts redacted metadata-only Computer Use lease transitions.
class ComputerControlStateNotice extends $pb.GeneratedMessage {
  factory ComputerControlStateNotice({
    $core.String? leaseId,
    $core.String? sessionId,
    $core.String? turnId,
    $5.ComputerControlState? state,
    $fixnum.Int64? controlEpoch,
    $core.String? targetAlias,
    $core.String? reason,
    $fixnum.Int64? stateRevision,
  }) {
    final result = ComputerControlStateNotice._();
    if (leaseId != null) result.leaseId = leaseId;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (state != null) result.state = state;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (targetAlias != null) result.targetAlias = targetAlias;
    if (reason != null) result.reason = reason;
    if (stateRevision != null) result.stateRevision = stateRevision;
    return result;
  }

  ComputerControlStateNotice._();

  factory ComputerControlStateNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerControlStateNotice()..mergeFromBuffer(data, registry);
  factory ComputerControlStateNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerControlStateNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerControlStateNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerControlStateNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'leaseId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'turnId')
    ..aE<$5.ComputerControlState>(4, _omitFieldNames ? '' : 'state',
        enumValues: $5.ComputerControlState.values)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(6, _omitFieldNames ? '' : 'targetAlias')
    ..aOS(7, _omitFieldNames ? '' : 'reason')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'stateRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerControlStateNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerControlStateNotice copyWith(
          void Function(ComputerControlStateNotice) updates) =>
      super.copyWith(
              (message) => updates(message as ComputerControlStateNotice))
          as ComputerControlStateNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComputerControlStateNotice() / ComputerControlStateNotice.new instead')
  static ComputerControlStateNotice create() => ComputerControlStateNotice._();
  static $pb.GeneratedMessage $_createMessage() =>
      ComputerControlStateNotice._();
  @$core.override
  ComputerControlStateNotice createEmptyInstance() =>
      ComputerControlStateNotice._();
  @$core.pragma('dart2js:noInline')
  static ComputerControlStateNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerControlStateNotice>(
          ComputerControlStateNotice.$_createMessage);
  static ComputerControlStateNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get leaseId => $_getSZ(0);
  @$pb.TagNumber(1)
  set leaseId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLeaseId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLeaseId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get turnId => $_getSZ(2);
  @$pb.TagNumber(3)
  set turnId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnId() => $_clearField(3);

  @$pb.TagNumber(4)
  $5.ComputerControlState get state => $_getN(3);
  @$pb.TagNumber(4)
  set state($5.ComputerControlState value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasState() => $_has(3);
  @$pb.TagNumber(4)
  void clearState() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get controlEpoch => $_getI64(4);
  @$pb.TagNumber(5)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasControlEpoch() => $_has(4);
  @$pb.TagNumber(5)
  void clearControlEpoch() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get targetAlias => $_getSZ(5);
  @$pb.TagNumber(6)
  set targetAlias($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTargetAlias() => $_has(5);
  @$pb.TagNumber(6)
  void clearTargetAlias() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get reason => $_getSZ(6);
  @$pb.TagNumber(7)
  set reason($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReason() => $_has(6);
  @$pb.TagNumber(7)
  void clearReason() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get stateRevision => $_getI64(7);
  @$pb.TagNumber(8)
  set stateRevision($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStateRevision() => $_has(7);
  @$pb.TagNumber(8)
  void clearStateRevision() => $_clearField(8);
}

/// AutomationChangedNotice broadcasts lightweight schedule/run state changes without prompt or secret payloads.
class AutomationChangedNotice extends $pb.GeneratedMessage {
  factory AutomationChangedNotice({
    $core.String? scheduleId,
    $core.String? runId,
    $core.String? action,
    $fixnum.Int64? revision,
    $core.String? state,
    $core.String? scheduleTitle,
    $core.String? sessionId,
  }) {
    final result = AutomationChangedNotice._();
    if (scheduleId != null) result.scheduleId = scheduleId;
    if (runId != null) result.runId = runId;
    if (action != null) result.action = action;
    if (revision != null) result.revision = revision;
    if (state != null) result.state = state;
    if (scheduleTitle != null) result.scheduleTitle = scheduleTitle;
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  AutomationChangedNotice._();

  factory AutomationChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationChangedNotice()..mergeFromBuffer(data, registry);
  factory AutomationChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scheduleId')
    ..aOS(2, _omitFieldNames ? '' : 'runId')
    ..aOS(3, _omitFieldNames ? '' : 'action')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(5, _omitFieldNames ? '' : 'state')
    ..aOS(6, _omitFieldNames ? '' : 'scheduleTitle')
    ..aOS(7, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationChangedNotice copyWith(
          void Function(AutomationChangedNotice) updates) =>
      super.copyWith((message) => updates(message as AutomationChangedNotice))
          as AutomationChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutomationChangedNotice() / AutomationChangedNotice.new instead')
  static AutomationChangedNotice create() => AutomationChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() => AutomationChangedNotice._();
  @$core.override
  AutomationChangedNotice createEmptyInstance() => AutomationChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static AutomationChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationChangedNotice>(
          AutomationChangedNotice.$_createMessage);
  static AutomationChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scheduleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scheduleId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScheduleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScheduleId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get runId => $_getSZ(1);
  @$pb.TagNumber(2)
  set runId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRunId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRunId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get action => $_getSZ(2);
  @$pb.TagNumber(3)
  set action($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAction() => $_has(2);
  @$pb.TagNumber(3)
  void clearAction() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get revision => $_getI64(3);
  @$pb.TagNumber(4)
  set revision($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRevision() => $_has(3);
  @$pb.TagNumber(4)
  void clearRevision() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get state => $_getSZ(4);
  @$pb.TagNumber(5)
  set state($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasState() => $_has(4);
  @$pb.TagNumber(5)
  void clearState() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get scheduleTitle => $_getSZ(5);
  @$pb.TagNumber(6)
  set scheduleTitle($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasScheduleTitle() => $_has(5);
  @$pb.TagNumber(6)
  void clearScheduleTitle() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sessionId => $_getSZ(6);
  @$pb.TagNumber(7)
  set sessionId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSessionId() => $_has(6);
  @$pb.TagNumber(7)
  void clearSessionId() => $_clearField(7);
}

/// ArtifactChangedNotice broadcasts lightweight artifact metadata/seen watermark changes without blob bytes.
class ArtifactChangedNotice extends $pb.GeneratedMessage {
  factory ArtifactChangedNotice({
    $core.String? artifactId,
    $core.String? projectId,
    $core.String? sessionId,
    $core.String? action,
    $core.String? typeName,
    $core.String? title,
    $fixnum.Int64? headVersion,
    $fixnum.Int64? seenVersion,
  }) {
    final result = ArtifactChangedNotice._();
    if (artifactId != null) result.artifactId = artifactId;
    if (projectId != null) result.projectId = projectId;
    if (sessionId != null) result.sessionId = sessionId;
    if (action != null) result.action = action;
    if (typeName != null) result.typeName = typeName;
    if (title != null) result.title = title;
    if (headVersion != null) result.headVersion = headVersion;
    if (seenVersion != null) result.seenVersion = seenVersion;
    return result;
  }

  ArtifactChangedNotice._();

  factory ArtifactChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactChangedNotice()..mergeFromBuffer(data, registry);
  factory ArtifactChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactChangedNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..aOS(2, _omitFieldNames ? '' : 'projectId')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'action')
    ..aOS(5, _omitFieldNames ? '' : 'typeName')
    ..aOS(6, _omitFieldNames ? '' : 'title')
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'headVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'seenVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactChangedNotice copyWith(
          void Function(ArtifactChangedNotice) updates) =>
      super.copyWith((message) => updates(message as ArtifactChangedNotice))
          as ArtifactChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArtifactChangedNotice() / ArtifactChangedNotice.new instead')
  static ArtifactChangedNotice create() => ArtifactChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactChangedNotice._();
  @$core.override
  ArtifactChangedNotice createEmptyInstance() => ArtifactChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static ArtifactChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtifactChangedNotice>(
          ArtifactChangedNotice.$_createMessage);
  static ArtifactChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get projectId => $_getSZ(1);
  @$pb.TagNumber(2)
  set projectId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProjectId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProjectId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get action => $_getSZ(3);
  @$pb.TagNumber(4)
  set action($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAction() => $_has(3);
  @$pb.TagNumber(4)
  void clearAction() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get typeName => $_getSZ(4);
  @$pb.TagNumber(5)
  set typeName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTypeName() => $_has(4);
  @$pb.TagNumber(5)
  void clearTypeName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get title => $_getSZ(5);
  @$pb.TagNumber(6)
  set title($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTitle() => $_has(5);
  @$pb.TagNumber(6)
  void clearTitle() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get headVersion => $_getI64(6);
  @$pb.TagNumber(7)
  set headVersion($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHeadVersion() => $_has(6);
  @$pb.TagNumber(7)
  void clearHeadVersion() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get seenVersion => $_getI64(7);
  @$pb.TagNumber(8)
  set seenVersion($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSeenVersion() => $_has(7);
  @$pb.TagNumber(8)
  void clearSeenVersion() => $_clearField(8);
}

/// DirectEndpointsChangedNotice broadcasts updated candidate direct endpoints and leaf cert fingerprint over E2EE.
class DirectEndpointsChangedNotice extends $pb.GeneratedMessage {
  factory DirectEndpointsChangedNotice({
    $core.Iterable<$3.DirectEndpointInfo>? directEndpoints,
    $core.String? certSha256,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = DirectEndpointsChangedNotice._();
    if (directEndpoints != null) result.directEndpoints.addAll(directEndpoints);
    if (certSha256 != null) result.certSha256 = certSha256;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  DirectEndpointsChangedNotice._();

  factory DirectEndpointsChangedNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectEndpointsChangedNotice()..mergeFromBuffer(data, registry);
  factory DirectEndpointsChangedNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectEndpointsChangedNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DirectEndpointsChangedNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DirectEndpointsChangedNotice.$_createMessage)
    ..pPM<$3.DirectEndpointInfo>(1, _omitFieldNames ? '' : 'directEndpoints',
        subBuilder: $3.DirectEndpointInfo.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'certSha256')
    ..aInt64(3, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectEndpointsChangedNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectEndpointsChangedNotice copyWith(
          void Function(DirectEndpointsChangedNotice) updates) =>
      super.copyWith(
              (message) => updates(message as DirectEndpointsChangedNotice))
          as DirectEndpointsChangedNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DirectEndpointsChangedNotice() / DirectEndpointsChangedNotice.new instead')
  static DirectEndpointsChangedNotice create() =>
      DirectEndpointsChangedNotice._();
  static $pb.GeneratedMessage $_createMessage() =>
      DirectEndpointsChangedNotice._();
  @$core.override
  DirectEndpointsChangedNotice createEmptyInstance() =>
      DirectEndpointsChangedNotice._();
  @$core.pragma('dart2js:noInline')
  static DirectEndpointsChangedNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DirectEndpointsChangedNotice>(
          DirectEndpointsChangedNotice.$_createMessage);
  static DirectEndpointsChangedNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$3.DirectEndpointInfo> get directEndpoints => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get certSha256 => $_getSZ(1);
  @$pb.TagNumber(2)
  set certSha256($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCertSha256() => $_has(1);
  @$pb.TagNumber(2)
  void clearCertSha256() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get updatedUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUpdatedUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearUpdatedUnixMs() => $_clearField(3);
}

/// PluginWindowCommandNotice dispatches host.window@v1 open/update/close commands to connected client hosts (design/0091).
class PluginWindowCommandNotice extends $pb.GeneratedMessage {
  factory PluginWindowCommandNotice({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? sessionId,
    $core.String? op,
    $core.String? windowKey,
    $core.String? preset,
    $core.String? blueprintKey,
    $core.String? title,
    $core.String? viewId,
    $core.String? entry,
    $core.String? stateJson,
    $core.int? preferredWidth,
    $core.int? preferredHeight,
    $core.bool? alwaysOnTop,
    $core.bool? resizable,
    $core.bool? userInitiated,
    $core.bool? visible,
    $2.PluginWindowSummary? summary,
    $core.bool? refreshView,
  }) {
    final result = PluginWindowCommandNotice._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (sessionId != null) result.sessionId = sessionId;
    if (op != null) result.op = op;
    if (windowKey != null) result.windowKey = windowKey;
    if (preset != null) result.preset = preset;
    if (blueprintKey != null) result.blueprintKey = blueprintKey;
    if (title != null) result.title = title;
    if (viewId != null) result.viewId = viewId;
    if (entry != null) result.entry = entry;
    if (stateJson != null) result.stateJson = stateJson;
    if (preferredWidth != null) result.preferredWidth = preferredWidth;
    if (preferredHeight != null) result.preferredHeight = preferredHeight;
    if (alwaysOnTop != null) result.alwaysOnTop = alwaysOnTop;
    if (resizable != null) result.resizable = resizable;
    if (userInitiated != null) result.userInitiated = userInitiated;
    if (visible != null) result.visible = visible;
    if (summary != null) result.summary = summary;
    if (refreshView != null) result.refreshView = refreshView;
    return result;
  }

  PluginWindowCommandNotice._();

  factory PluginWindowCommandNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowCommandNotice()..mergeFromBuffer(data, registry);
  factory PluginWindowCommandNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowCommandNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginWindowCommandNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginWindowCommandNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'op')
    ..aOS(5, _omitFieldNames ? '' : 'windowKey')
    ..aOS(6, _omitFieldNames ? '' : 'preset')
    ..aOS(7, _omitFieldNames ? '' : 'blueprintKey')
    ..aOS(8, _omitFieldNames ? '' : 'title')
    ..aOS(9, _omitFieldNames ? '' : 'viewId')
    ..aOS(10, _omitFieldNames ? '' : 'entry')
    ..aOS(11, _omitFieldNames ? '' : 'stateJson')
    ..aI(12, _omitFieldNames ? '' : 'preferredWidth',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(13, _omitFieldNames ? '' : 'preferredHeight',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(14, _omitFieldNames ? '' : 'alwaysOnTop')
    ..aOB(15, _omitFieldNames ? '' : 'resizable')
    ..aOB(16, _omitFieldNames ? '' : 'userInitiated')
    ..aOB(17, _omitFieldNames ? '' : 'visible')
    ..aOM<$2.PluginWindowSummary>(18, _omitFieldNames ? '' : 'summary',
        subBuilder: $2.PluginWindowSummary.$_createMessage)
    ..aOB(19, _omitFieldNames ? '' : 'refreshView')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowCommandNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowCommandNotice copyWith(
          void Function(PluginWindowCommandNotice) updates) =>
      super.copyWith((message) => updates(message as PluginWindowCommandNotice))
          as PluginWindowCommandNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginWindowCommandNotice() / PluginWindowCommandNotice.new instead')
  static PluginWindowCommandNotice create() => PluginWindowCommandNotice._();
  static $pb.GeneratedMessage $_createMessage() =>
      PluginWindowCommandNotice._();
  @$core.override
  PluginWindowCommandNotice createEmptyInstance() =>
      PluginWindowCommandNotice._();
  @$core.pragma('dart2js:noInline')
  static PluginWindowCommandNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginWindowCommandNotice>(
          PluginWindowCommandNotice.$_createMessage);
  static PluginWindowCommandNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get op => $_getSZ(3);
  @$pb.TagNumber(4)
  set op($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOp() => $_has(3);
  @$pb.TagNumber(4)
  void clearOp() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get windowKey => $_getSZ(4);
  @$pb.TagNumber(5)
  set windowKey($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWindowKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearWindowKey() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get preset => $_getSZ(5);
  @$pb.TagNumber(6)
  set preset($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPreset() => $_has(5);
  @$pb.TagNumber(6)
  void clearPreset() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get blueprintKey => $_getSZ(6);
  @$pb.TagNumber(7)
  set blueprintKey($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasBlueprintKey() => $_has(6);
  @$pb.TagNumber(7)
  void clearBlueprintKey() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get title => $_getSZ(7);
  @$pb.TagNumber(8)
  set title($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTitle() => $_has(7);
  @$pb.TagNumber(8)
  void clearTitle() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get viewId => $_getSZ(8);
  @$pb.TagNumber(9)
  set viewId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasViewId() => $_has(8);
  @$pb.TagNumber(9)
  void clearViewId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get entry => $_getSZ(9);
  @$pb.TagNumber(10)
  set entry($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasEntry() => $_has(9);
  @$pb.TagNumber(10)
  void clearEntry() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get stateJson => $_getSZ(10);
  @$pb.TagNumber(11)
  set stateJson($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasStateJson() => $_has(10);
  @$pb.TagNumber(11)
  void clearStateJson() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get preferredWidth => $_getIZ(11);
  @$pb.TagNumber(12)
  set preferredWidth($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasPreferredWidth() => $_has(11);
  @$pb.TagNumber(12)
  void clearPreferredWidth() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get preferredHeight => $_getIZ(12);
  @$pb.TagNumber(13)
  set preferredHeight($core.int value) => $_setUnsignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasPreferredHeight() => $_has(12);
  @$pb.TagNumber(13)
  void clearPreferredHeight() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get alwaysOnTop => $_getBF(13);
  @$pb.TagNumber(14)
  set alwaysOnTop($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasAlwaysOnTop() => $_has(13);
  @$pb.TagNumber(14)
  void clearAlwaysOnTop() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get resizable => $_getBF(14);
  @$pb.TagNumber(15)
  set resizable($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasResizable() => $_has(14);
  @$pb.TagNumber(15)
  void clearResizable() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get userInitiated => $_getBF(15);
  @$pb.TagNumber(16)
  set userInitiated($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasUserInitiated() => $_has(15);
  @$pb.TagNumber(16)
  void clearUserInitiated() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.bool get visible => $_getBF(16);
  @$pb.TagNumber(17)
  set visible($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(17)
  $core.bool hasVisible() => $_has(16);
  @$pb.TagNumber(17)
  void clearVisible() => $_clearField(17);

  @$pb.TagNumber(18)
  $2.PluginWindowSummary get summary => $_getN(17);
  @$pb.TagNumber(18)
  set summary($2.PluginWindowSummary value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasSummary() => $_has(17);
  @$pb.TagNumber(18)
  void clearSummary() => $_clearField(18);
  @$pb.TagNumber(18)
  $2.PluginWindowSummary ensureSummary() => $_ensure(17);

  @$pb.TagNumber(19)
  $core.bool get refreshView => $_getBF(18);
  @$pb.TagNumber(19)
  set refreshView($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasRefreshView() => $_has(18);
  @$pb.TagNumber(19)
  void clearRefreshView() => $_clearField(19);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
