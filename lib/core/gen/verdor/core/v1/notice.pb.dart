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

import 'common.pbenum.dart' as $2;
import 'node.pbenum.dart' as $3;
import 'plugin.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class WatchNoticesRequest extends $pb.GeneratedMessage {
  factory WatchNoticesRequest({
    $fixnum.Int64? afterNoticeId,
  }) {
    final result = WatchNoticesRequest._();
    if (afterNoticeId != null) result.afterNoticeId = afterNoticeId;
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
    0: NoticeFrame_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NoticeFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: NoticeFrame.$_createMessage)
    ..oo(0, [10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24])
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
  }) {
    final result = NoticeHeartbeat._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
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
}

class SessionChangedNotice extends $pb.GeneratedMessage {
  factory SessionChangedNotice({
    $core.String? sessionId,
    $core.String? action,
    $core.String? title,
    $2.TurnStatus? turnStatus,
    $fixnum.Int64? latestSeq,
  }) {
    final result = SessionChangedNotice._();
    if (sessionId != null) result.sessionId = sessionId;
    if (action != null) result.action = action;
    if (title != null) result.title = title;
    if (turnStatus != null) result.turnStatus = turnStatus;
    if (latestSeq != null) result.latestSeq = latestSeq;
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
    ..aE<$2.TurnStatus>(4, _omitFieldNames ? '' : 'turnStatus',
        enumValues: $2.TurnStatus.values)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'latestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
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
  $2.TurnStatus get turnStatus => $_getN(3);
  @$pb.TagNumber(4)
  set turnStatus($2.TurnStatus value) => $_setField(4, value);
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
}

class ApprovalResolvedNotice extends $pb.GeneratedMessage {
  factory ApprovalResolvedNotice({
    $core.String? sessionId,
    $core.String? approvalId,
    $2.ApprovalDecisionKind? decision,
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
    ..aE<$2.ApprovalDecisionKind>(3, _omitFieldNames ? '' : 'decision',
        enumValues: $2.ApprovalDecisionKind.values)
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
  $2.ApprovalDecisionKind get decision => $_getN(2);
  @$pb.TagNumber(3)
  set decision($2.ApprovalDecisionKind value) => $_setField(3, value);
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
    $2.TaskScope? scope,
    $2.TaskStatus? status,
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
    ..aE<$2.TaskScope>(4, _omitFieldNames ? '' : 'scope',
        enumValues: $2.TaskScope.values)
    ..aE<$2.TaskStatus>(5, _omitFieldNames ? '' : 'status',
        enumValues: $2.TaskStatus.values)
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
  $2.TaskScope get scope => $_getN(3);
  @$pb.TagNumber(4)
  set scope($2.TaskScope value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasScope() => $_has(3);
  @$pb.TagNumber(4)
  void clearScope() => $_clearField(4);

  @$pb.TagNumber(5)
  $2.TaskStatus get status => $_getN(4);
  @$pb.TagNumber(5)
  set status($2.TaskStatus value) => $_setField(5, value);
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
  }) {
    final result = DaemonStatusNotice._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (level != null) result.level = level;
    if (message != null) result.message = message;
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
}

class PluginStateChangedNotice extends $pb.GeneratedMessage {
  factory PluginStateChangedNotice({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $1.PluginLifecycleState? state,
    $core.bool? trusted,
    $core.bool? enabled,
    $core.String? reason,
    $core.String? manifestHash,
  }) {
    final result = PluginStateChangedNotice._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (state != null) result.state = state;
    if (trusted != null) result.trusted = trusted;
    if (enabled != null) result.enabled = enabled;
    if (reason != null) result.reason = reason;
    if (manifestHash != null) result.manifestHash = manifestHash;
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
    ..aE<$1.PluginLifecycleState>(3, _omitFieldNames ? '' : 'state',
        enumValues: $1.PluginLifecycleState.values)
    ..aOB(4, _omitFieldNames ? '' : 'trusted')
    ..aOB(5, _omitFieldNames ? '' : 'enabled')
    ..aOS(6, _omitFieldNames ? '' : 'reason')
    ..aOS(7, _omitFieldNames ? '' : 'manifestHash')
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
  $1.PluginLifecycleState get state => $_getN(2);
  @$pb.TagNumber(3)
  set state($1.PluginLifecycleState value) => $_setField(3, value);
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
}

class PluginViewPatchedNotice extends $pb.GeneratedMessage {
  factory PluginViewPatchedNotice({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? viewId,
    $core.Iterable<$1.PluginViewPatch>? patches,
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
    ..pPM<$1.PluginViewPatch>(4, _omitFieldNames ? '' : 'patches',
        subBuilder: $1.PluginViewPatch.$_createMessage)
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
  $pb.PbList<$1.PluginViewPatch> get patches => $_getList(3);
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
}

class SubSessionChangedNotice extends $pb.GeneratedMessage {
  factory SubSessionChangedNotice({
    $core.String? sessionId,
    $core.String? parentSessionId,
    $core.String? action,
    $core.String? subsessionState,
    $core.String? title,
  }) {
    final result = SubSessionChangedNotice._();
    if (sessionId != null) result.sessionId = sessionId;
    if (parentSessionId != null) result.parentSessionId = parentSessionId;
    if (action != null) result.action = action;
    if (subsessionState != null) result.subsessionState = subsessionState;
    if (title != null) result.title = title;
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

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
