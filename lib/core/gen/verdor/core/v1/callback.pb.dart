// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/callback.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'callback.pbenum.dart';
import 'workspace.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'callback.pbenum.dart';

class SubscribeCallbacksRequest extends $pb.GeneratedMessage {
  factory SubscribeCallbacksRequest({
    $core.String? sessionId,
    $core.Iterable<CallbackTopic>? topics,
    $core.String? clientId,
    $core.Iterable<$core.String>? workspaceRoots,
  }) {
    final result = SubscribeCallbacksRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (topics != null) result.topics.addAll(topics);
    if (clientId != null) result.clientId = clientId;
    if (workspaceRoots != null) result.workspaceRoots.addAll(workspaceRoots);
    return result;
  }

  SubscribeCallbacksRequest._();

  factory SubscribeCallbacksRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeCallbacksRequest()..mergeFromBuffer(data, registry);
  factory SubscribeCallbacksRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeCallbacksRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscribeCallbacksRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SubscribeCallbacksRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..pc<CallbackTopic>(2, _omitFieldNames ? '' : 'topics', $pb.PbFieldType.KE,
        valueOf: CallbackTopic.valueOf,
        enumValues: CallbackTopic.values,
        defaultEnumValue: CallbackTopic.CALLBACK_TOPIC_UNSPECIFIED)
    ..aOS(3, _omitFieldNames ? '' : 'clientId')
    ..pPS(4, _omitFieldNames ? '' : 'workspaceRoots')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeCallbacksRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeCallbacksRequest copyWith(
          void Function(SubscribeCallbacksRequest) updates) =>
      super.copyWith((message) => updates(message as SubscribeCallbacksRequest))
          as SubscribeCallbacksRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubscribeCallbacksRequest() / SubscribeCallbacksRequest.new instead')
  static SubscribeCallbacksRequest create() => SubscribeCallbacksRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SubscribeCallbacksRequest._();
  @$core.override
  SubscribeCallbacksRequest createEmptyInstance() =>
      SubscribeCallbacksRequest._();
  @$core.pragma('dart2js:noInline')
  static SubscribeCallbacksRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscribeCallbacksRequest>(
          SubscribeCallbacksRequest.$_createMessage);
  static SubscribeCallbacksRequest? _defaultInstance;

  /// Optional session scope filter; empty subscribes to callbacks across all sessions on this node.
  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  /// Optional topic allowlist; empty subscribes to all callback topics.
  @$pb.TagNumber(2)
  $pb.PbList<CallbackTopic> get topics => $_getList(1);

  /// Optional client instance identifier for diagnostics.
  @$pb.TagNumber(3)
  $core.String get clientId => $_getSZ(2);
  @$pb.TagNumber(3)
  set clientId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClientId() => $_has(2);
  @$pb.TagNumber(3)
  void clearClientId() => $_clearField(3);

  /// Optional workspace root allowlist for workspace-scoped callback topics; empty subscribes to all workspaces.
  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get workspaceRoots => $_getList(3);
}

enum CallbackFrame_Payload {
  heartbeat,
  toolEditProgress,
  workspaceDiffChanged,
  notSet
}

class CallbackFrame extends $pb.GeneratedMessage {
  factory CallbackFrame({
    $fixnum.Int64? callbackId,
    $fixnum.Int64? timestampUnixMs,
    $core.String? sessionId,
    $core.String? turnId,
    CallbackTopic? topic,
    CallbackHeartbeat? heartbeat,
    ToolEditProgressCallback? toolEditProgress,
    WorkspaceDiffChangedCallback? workspaceDiffChanged,
  }) {
    final result = CallbackFrame._();
    if (callbackId != null) result.callbackId = callbackId;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (topic != null) result.topic = topic;
    if (heartbeat != null) result.heartbeat = heartbeat;
    if (toolEditProgress != null) result.toolEditProgress = toolEditProgress;
    if (workspaceDiffChanged != null)
      result.workspaceDiffChanged = workspaceDiffChanged;
    return result;
  }

  CallbackFrame._();

  factory CallbackFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallbackFrame()..mergeFromBuffer(data, registry);
  factory CallbackFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallbackFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, CallbackFrame_Payload>
      _CallbackFrame_PayloadByTag = {
    10: CallbackFrame_Payload.heartbeat,
    11: CallbackFrame_Payload.toolEditProgress,
    12: CallbackFrame_Payload.workspaceDiffChanged,
    0: CallbackFrame_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CallbackFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CallbackFrame.$_createMessage)
    ..oo(0, [10, 11, 12])
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'callbackId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(2, _omitFieldNames ? '' : 'timestampUnixMs')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'turnId')
    ..aE<CallbackTopic>(5, _omitFieldNames ? '' : 'topic',
        enumValues: CallbackTopic.values)
    ..aOM<CallbackHeartbeat>(10, _omitFieldNames ? '' : 'heartbeat',
        subBuilder: CallbackHeartbeat.$_createMessage)
    ..aOM<ToolEditProgressCallback>(
        11, _omitFieldNames ? '' : 'toolEditProgress',
        subBuilder: ToolEditProgressCallback.$_createMessage)
    ..aOM<WorkspaceDiffChangedCallback>(
        12, _omitFieldNames ? '' : 'workspaceDiffChanged',
        subBuilder: WorkspaceDiffChangedCallback.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallbackFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallbackFrame copyWith(void Function(CallbackFrame) updates) =>
      super.copyWith((message) => updates(message as CallbackFrame))
          as CallbackFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CallbackFrame() / CallbackFrame.new instead')
  static CallbackFrame create() => CallbackFrame._();
  static $pb.GeneratedMessage $_createMessage() => CallbackFrame._();
  @$core.override
  CallbackFrame createEmptyInstance() => CallbackFrame._();
  @$core.pragma('dart2js:noInline')
  static CallbackFrame getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CallbackFrame>(
          CallbackFrame.$_createMessage);
  static CallbackFrame? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  CallbackFrame_Payload whichPayload() =>
      _CallbackFrame_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $fixnum.Int64 get callbackId => $_getI64(0);
  @$pb.TagNumber(1)
  set callbackId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCallbackId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallbackId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get timestampUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimestampUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimestampUnixMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get turnId => $_getSZ(3);
  @$pb.TagNumber(4)
  set turnId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTurnId() => $_has(3);
  @$pb.TagNumber(4)
  void clearTurnId() => $_clearField(4);

  @$pb.TagNumber(5)
  CallbackTopic get topic => $_getN(4);
  @$pb.TagNumber(5)
  set topic(CallbackTopic value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasTopic() => $_has(4);
  @$pb.TagNumber(5)
  void clearTopic() => $_clearField(5);

  @$pb.TagNumber(10)
  CallbackHeartbeat get heartbeat => $_getN(5);
  @$pb.TagNumber(10)
  set heartbeat(CallbackHeartbeat value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasHeartbeat() => $_has(5);
  @$pb.TagNumber(10)
  void clearHeartbeat() => $_clearField(10);
  @$pb.TagNumber(10)
  CallbackHeartbeat ensureHeartbeat() => $_ensure(5);

  @$pb.TagNumber(11)
  ToolEditProgressCallback get toolEditProgress => $_getN(6);
  @$pb.TagNumber(11)
  set toolEditProgress(ToolEditProgressCallback value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasToolEditProgress() => $_has(6);
  @$pb.TagNumber(11)
  void clearToolEditProgress() => $_clearField(11);
  @$pb.TagNumber(11)
  ToolEditProgressCallback ensureToolEditProgress() => $_ensure(6);

  @$pb.TagNumber(12)
  WorkspaceDiffChangedCallback get workspaceDiffChanged => $_getN(7);
  @$pb.TagNumber(12)
  set workspaceDiffChanged(WorkspaceDiffChangedCallback value) =>
      $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasWorkspaceDiffChanged() => $_has(7);
  @$pb.TagNumber(12)
  void clearWorkspaceDiffChanged() => $_clearField(12);
  @$pb.TagNumber(12)
  WorkspaceDiffChangedCallback ensureWorkspaceDiffChanged() => $_ensure(7);
}

class CallbackHeartbeat extends $pb.GeneratedMessage {
  factory CallbackHeartbeat({
    $core.String? daemonEpoch,
  }) {
    final result = CallbackHeartbeat._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    return result;
  }

  CallbackHeartbeat._();

  factory CallbackHeartbeat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallbackHeartbeat()..mergeFromBuffer(data, registry);
  factory CallbackHeartbeat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallbackHeartbeat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CallbackHeartbeat',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CallbackHeartbeat.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonEpoch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallbackHeartbeat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallbackHeartbeat copyWith(void Function(CallbackHeartbeat) updates) =>
      super.copyWith((message) => updates(message as CallbackHeartbeat))
          as CallbackHeartbeat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CallbackHeartbeat() / CallbackHeartbeat.new instead')
  static CallbackHeartbeat create() => CallbackHeartbeat._();
  static $pb.GeneratedMessage $_createMessage() => CallbackHeartbeat._();
  @$core.override
  CallbackHeartbeat createEmptyInstance() => CallbackHeartbeat._();
  @$core.pragma('dart2js:noInline')
  static CallbackHeartbeat getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CallbackHeartbeat>(
          CallbackHeartbeat.$_createMessage);
  static CallbackHeartbeat? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonEpoch => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonEpoch($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonEpoch() => $_clearField(1);
}

/// ToolEditProgressCallback carries throttled live progress for long-running file write/edit
/// tool argument streaming (elapsed >= 300ms, emitted every ~350ms), allowing frontends to
/// drive live diff counters and bounded incremental previews without bloating SQLite.
class ToolEditProgressCallback extends $pb.GeneratedMessage {
  factory ToolEditProgressCallback({
    $core.String? toolCallId,
    $core.String? toolName,
    $core.String? subagentId,
    $core.String? targetPath,
    $core.int? addedLines,
    $core.int? removedLines,
    $fixnum.Int64? streamedBytes,
    $fixnum.Int64? elapsedMs,
    $core.String? previewSnippet,
    $core.bool? previewTruncated,
  }) {
    final result = ToolEditProgressCallback._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (subagentId != null) result.subagentId = subagentId;
    if (targetPath != null) result.targetPath = targetPath;
    if (addedLines != null) result.addedLines = addedLines;
    if (removedLines != null) result.removedLines = removedLines;
    if (streamedBytes != null) result.streamedBytes = streamedBytes;
    if (elapsedMs != null) result.elapsedMs = elapsedMs;
    if (previewSnippet != null) result.previewSnippet = previewSnippet;
    if (previewTruncated != null) result.previewTruncated = previewTruncated;
    return result;
  }

  ToolEditProgressCallback._();

  factory ToolEditProgressCallback.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolEditProgressCallback()..mergeFromBuffer(data, registry);
  factory ToolEditProgressCallback.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolEditProgressCallback()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ToolEditProgressCallback',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ToolEditProgressCallback.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(2, _omitFieldNames ? '' : 'toolName')
    ..aOS(3, _omitFieldNames ? '' : 'subagentId')
    ..aOS(4, _omitFieldNames ? '' : 'targetPath')
    ..aI(5, _omitFieldNames ? '' : 'addedLines', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'removedLines',
        fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'streamedBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(8, _omitFieldNames ? '' : 'elapsedMs')
    ..aOS(9, _omitFieldNames ? '' : 'previewSnippet')
    ..aOB(10, _omitFieldNames ? '' : 'previewTruncated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolEditProgressCallback clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolEditProgressCallback copyWith(
          void Function(ToolEditProgressCallback) updates) =>
      super.copyWith((message) => updates(message as ToolEditProgressCallback))
          as ToolEditProgressCallback;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ToolEditProgressCallback() / ToolEditProgressCallback.new instead')
  static ToolEditProgressCallback create() => ToolEditProgressCallback._();
  static $pb.GeneratedMessage $_createMessage() => ToolEditProgressCallback._();
  @$core.override
  ToolEditProgressCallback createEmptyInstance() =>
      ToolEditProgressCallback._();
  @$core.pragma('dart2js:noInline')
  static ToolEditProgressCallback getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ToolEditProgressCallback>(
          ToolEditProgressCallback.$_createMessage);
  static ToolEditProgressCallback? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get toolCallId => $_getSZ(0);
  @$pb.TagNumber(1)
  set toolCallId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToolCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearToolCallId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get toolName => $_getSZ(1);
  @$pb.TagNumber(2)
  set toolName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToolName() => $_has(1);
  @$pb.TagNumber(2)
  void clearToolName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get subagentId => $_getSZ(2);
  @$pb.TagNumber(3)
  set subagentId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubagentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubagentId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get targetPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set targetPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get addedLines => $_getIZ(4);
  @$pb.TagNumber(5)
  set addedLines($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAddedLines() => $_has(4);
  @$pb.TagNumber(5)
  void clearAddedLines() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get removedLines => $_getIZ(5);
  @$pb.TagNumber(6)
  set removedLines($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRemovedLines() => $_has(5);
  @$pb.TagNumber(6)
  void clearRemovedLines() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get streamedBytes => $_getI64(6);
  @$pb.TagNumber(7)
  set streamedBytes($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStreamedBytes() => $_has(6);
  @$pb.TagNumber(7)
  void clearStreamedBytes() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get elapsedMs => $_getI64(7);
  @$pb.TagNumber(8)
  set elapsedMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasElapsedMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearElapsedMs() => $_clearField(8);

  /// Bounded incremental preview snippet (<= 8KB UTF-8) of the latest streamed content or patch.
  @$pb.TagNumber(9)
  $core.String get previewSnippet => $_getSZ(8);
  @$pb.TagNumber(9)
  set previewSnippet($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPreviewSnippet() => $_has(8);
  @$pb.TagNumber(9)
  void clearPreviewSnippet() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get previewTruncated => $_getBF(9);
  @$pb.TagNumber(10)
  set previewTruncated($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasPreviewTruncated() => $_has(9);
  @$pb.TagNumber(10)
  void clearPreviewTruncated() => $_clearField(10);
}

/// WorkspaceDiffFileUpdate carries a single file's incremental Git change metadata and optional
/// bounded unified diff payload so active diff viewers can patch only the affected file in place
/// without wiping or globally refreshing the workspace diff cache.
class WorkspaceDiffFileUpdate extends $pb.GeneratedMessage {
  factory WorkspaceDiffFileUpdate({
    $core.String? relativePath,
    $core.bool? staged,
    $core.bool? removed,
    $1.GitFileChange? change,
    $1.GetFileDiffResponse? diff,
    $core.bool? diffOmitted,
  }) {
    final result = WorkspaceDiffFileUpdate._();
    if (relativePath != null) result.relativePath = relativePath;
    if (staged != null) result.staged = staged;
    if (removed != null) result.removed = removed;
    if (change != null) result.change = change;
    if (diff != null) result.diff = diff;
    if (diffOmitted != null) result.diffOmitted = diffOmitted;
    return result;
  }

  WorkspaceDiffFileUpdate._();

  factory WorkspaceDiffFileUpdate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceDiffFileUpdate()..mergeFromBuffer(data, registry);
  factory WorkspaceDiffFileUpdate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceDiffFileUpdate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WorkspaceDiffFileUpdate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WorkspaceDiffFileUpdate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'relativePath')
    ..aOB(2, _omitFieldNames ? '' : 'staged')
    ..aOB(3, _omitFieldNames ? '' : 'removed')
    ..aOM<$1.GitFileChange>(4, _omitFieldNames ? '' : 'change',
        subBuilder: $1.GitFileChange.$_createMessage)
    ..aOM<$1.GetFileDiffResponse>(5, _omitFieldNames ? '' : 'diff',
        subBuilder: $1.GetFileDiffResponse.$_createMessage)
    ..aOB(6, _omitFieldNames ? '' : 'diffOmitted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceDiffFileUpdate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceDiffFileUpdate copyWith(
          void Function(WorkspaceDiffFileUpdate) updates) =>
      super.copyWith((message) => updates(message as WorkspaceDiffFileUpdate))
          as WorkspaceDiffFileUpdate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WorkspaceDiffFileUpdate() / WorkspaceDiffFileUpdate.new instead')
  static WorkspaceDiffFileUpdate create() => WorkspaceDiffFileUpdate._();
  static $pb.GeneratedMessage $_createMessage() => WorkspaceDiffFileUpdate._();
  @$core.override
  WorkspaceDiffFileUpdate createEmptyInstance() => WorkspaceDiffFileUpdate._();
  @$core.pragma('dart2js:noInline')
  static WorkspaceDiffFileUpdate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WorkspaceDiffFileUpdate>(
          WorkspaceDiffFileUpdate.$_createMessage);
  static WorkspaceDiffFileUpdate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get relativePath => $_getSZ(0);
  @$pb.TagNumber(1)
  set relativePath($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRelativePath() => $_has(0);
  @$pb.TagNumber(1)
  void clearRelativePath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get staged => $_getBF(1);
  @$pb.TagNumber(2)
  set staged($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStaged() => $_has(1);
  @$pb.TagNumber(2)
  void clearStaged() => $_clearField(2);

  /// True when the file is no longer dirty in this staged/unstaged slot (reverted, committed, or moved).
  @$pb.TagNumber(3)
  $core.bool get removed => $_getBF(2);
  @$pb.TagNumber(3)
  set removed($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRemoved() => $_has(2);
  @$pb.TagNumber(3)
  void clearRemoved() => $_clearField(3);

  /// Latest authoritative GitFileChange entry for this path when still present; omitted when removed=true.
  @$pb.TagNumber(4)
  $1.GitFileChange get change => $_getN(3);
  @$pb.TagNumber(4)
  set change($1.GitFileChange value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasChange() => $_has(3);
  @$pb.TagNumber(4)
  void clearChange() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.GitFileChange ensureChange() => $_ensure(3);

  /// Optional bounded inline unified diff computed by daemon; when omitted and removed=false,
  /// active viewers incrementally re-fetch GetFileDiff only for this path.
  @$pb.TagNumber(5)
  $1.GetFileDiffResponse get diff => $_getN(4);
  @$pb.TagNumber(5)
  set diff($1.GetFileDiffResponse value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasDiff() => $_has(4);
  @$pb.TagNumber(5)
  void clearDiff() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.GetFileDiffResponse ensureDiff() => $_ensure(4);

  /// True when diff was intentionally omitted (e.g., batch or byte budget exceeded).
  @$pb.TagNumber(6)
  $core.bool get diffOmitted => $_getBF(5);
  @$pb.TagNumber(6)
  set diffOmitted($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDiffOmitted() => $_has(5);
  @$pb.TagNumber(6)
  void clearDiffOmitted() => $_clearField(6);
}

/// WorkspaceDiffChangedCallback streams incremental workspace file/Git diff changes over CallbackService,
/// enabling active diff viewers to patch individual files in place without global refresh or missed edits.
class WorkspaceDiffChangedCallback extends $pb.GeneratedMessage {
  factory WorkspaceDiffChangedCallback({
    $core.String? workspaceRoot,
    $fixnum.Int64? revision,
    $core.bool? gitMetaChanged,
    $core.Iterable<$core.String>? changedPaths,
    $core.Iterable<WorkspaceDiffFileUpdate>? fileUpdates,
    $core.bool? overflow,
    $core.String? branch,
    $core.String? headCommit,
    $core.int? ahead,
    $core.int? behind,
    $core.bool? hasGitSummary,
  }) {
    final result = WorkspaceDiffChangedCallback._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (revision != null) result.revision = revision;
    if (gitMetaChanged != null) result.gitMetaChanged = gitMetaChanged;
    if (changedPaths != null) result.changedPaths.addAll(changedPaths);
    if (fileUpdates != null) result.fileUpdates.addAll(fileUpdates);
    if (overflow != null) result.overflow = overflow;
    if (branch != null) result.branch = branch;
    if (headCommit != null) result.headCommit = headCommit;
    if (ahead != null) result.ahead = ahead;
    if (behind != null) result.behind = behind;
    if (hasGitSummary != null) result.hasGitSummary = hasGitSummary;
    return result;
  }

  WorkspaceDiffChangedCallback._();

  factory WorkspaceDiffChangedCallback.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceDiffChangedCallback()..mergeFromBuffer(data, registry);
  factory WorkspaceDiffChangedCallback.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceDiffChangedCallback()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WorkspaceDiffChangedCallback',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WorkspaceDiffChangedCallback.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'gitMetaChanged')
    ..pPS(4, _omitFieldNames ? '' : 'changedPaths')
    ..pPM<WorkspaceDiffFileUpdate>(5, _omitFieldNames ? '' : 'fileUpdates',
        subBuilder: WorkspaceDiffFileUpdate.$_createMessage)
    ..aOB(6, _omitFieldNames ? '' : 'overflow')
    ..aOS(7, _omitFieldNames ? '' : 'branch')
    ..aOS(8, _omitFieldNames ? '' : 'headCommit')
    ..aI(9, _omitFieldNames ? '' : 'ahead')
    ..aI(10, _omitFieldNames ? '' : 'behind')
    ..aOB(11, _omitFieldNames ? '' : 'hasGitSummary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceDiffChangedCallback clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceDiffChangedCallback copyWith(
          void Function(WorkspaceDiffChangedCallback) updates) =>
      super.copyWith(
              (message) => updates(message as WorkspaceDiffChangedCallback))
          as WorkspaceDiffChangedCallback;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WorkspaceDiffChangedCallback() / WorkspaceDiffChangedCallback.new instead')
  static WorkspaceDiffChangedCallback create() =>
      WorkspaceDiffChangedCallback._();
  static $pb.GeneratedMessage $_createMessage() =>
      WorkspaceDiffChangedCallback._();
  @$core.override
  WorkspaceDiffChangedCallback createEmptyInstance() =>
      WorkspaceDiffChangedCallback._();
  @$core.pragma('dart2js:noInline')
  static WorkspaceDiffChangedCallback getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WorkspaceDiffChangedCallback>(
          WorkspaceDiffChangedCallback.$_createMessage);
  static WorkspaceDiffChangedCallback? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  /// Monotonically increasing revision per workspace_root inside the current daemon epoch.
  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);

  /// True when Git metadata (HEAD, branch, refs, commit, merge, or watcher overflow) changed and
  /// clients should silently reconcile git status (SWR) without wiping unchanged cached diffs.
  @$pb.TagNumber(3)
  $core.bool get gitMetaChanged => $_getBF(2);
  @$pb.TagNumber(3)
  set gitMetaChanged($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGitMetaChanged() => $_has(2);
  @$pb.TagNumber(3)
  void clearGitMetaChanged() => $_clearField(3);

  /// Deduplicated workspace-relative paths directly observed changing in this batch.
  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get changedPaths => $_getList(3);

  /// Per-file incremental diff updates (bounded to avoid oversized frames).
  @$pb.TagNumber(5)
  $pb.PbList<WorkspaceDiffFileUpdate> get fileUpdates => $_getList(4);

  /// True when changed_paths exceeded the batch cap or the OS watcher reported an overflow.
  @$pb.TagNumber(6)
  $core.bool get overflow => $_getBF(5);
  @$pb.TagNumber(6)
  set overflow($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOverflow() => $_has(5);
  @$pb.TagNumber(6)
  void clearOverflow() => $_clearField(6);

  /// Latest branch/head/ahead/behind summary when available from git status reconciliation.
  @$pb.TagNumber(7)
  $core.String get branch => $_getSZ(6);
  @$pb.TagNumber(7)
  set branch($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasBranch() => $_has(6);
  @$pb.TagNumber(7)
  void clearBranch() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get headCommit => $_getSZ(7);
  @$pb.TagNumber(8)
  set headCommit($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHeadCommit() => $_has(7);
  @$pb.TagNumber(8)
  void clearHeadCommit() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get ahead => $_getIZ(8);
  @$pb.TagNumber(9)
  set ahead($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAhead() => $_has(8);
  @$pb.TagNumber(9)
  void clearAhead() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get behind => $_getIZ(9);
  @$pb.TagNumber(10)
  set behind($core.int value) => $_setSignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasBehind() => $_has(9);
  @$pb.TagNumber(10)
  void clearBehind() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get hasGitSummary => $_getBF(10);
  @$pb.TagNumber(11)
  set hasGitSummary($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasHasGitSummary() => $_has(10);
  @$pb.TagNumber(11)
  void clearHasGitSummary() => $_clearField(11);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
