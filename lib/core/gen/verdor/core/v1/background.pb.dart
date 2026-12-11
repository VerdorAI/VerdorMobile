// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/background.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'common.pbenum.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class BackgroundTaskSummary extends $pb.GeneratedMessage {
  factory BackgroundTaskSummary({
    $core.String? taskId,
    $core.String? sessionId,
    $core.String? workspaceRoot,
    $1.TaskScope? scope,
    $1.TaskStatus? status,
    $core.String? title,
    $core.String? kind,
    $core.String? command,
    $core.int? cols,
    $core.int? rows,
    $core.int? exitCode,
    $core.String? viewportOwnerClientId,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = BackgroundTaskSummary._();
    if (taskId != null) result.taskId = taskId;
    if (sessionId != null) result.sessionId = sessionId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (scope != null) result.scope = scope;
    if (status != null) result.status = status;
    if (title != null) result.title = title;
    if (kind != null) result.kind = kind;
    if (command != null) result.command = command;
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    if (exitCode != null) result.exitCode = exitCode;
    if (viewportOwnerClientId != null)
      result.viewportOwnerClientId = viewportOwnerClientId;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  BackgroundTaskSummary._();

  factory BackgroundTaskSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundTaskSummary()..mergeFromBuffer(data, registry);
  factory BackgroundTaskSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundTaskSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundTaskSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BackgroundTaskSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<$1.TaskScope>(4, _omitFieldNames ? '' : 'scope',
        enumValues: $1.TaskScope.values)
    ..aE<$1.TaskStatus>(5, _omitFieldNames ? '' : 'status',
        enumValues: $1.TaskStatus.values)
    ..aOS(6, _omitFieldNames ? '' : 'title')
    ..aOS(7, _omitFieldNames ? '' : 'kind')
    ..aOS(8, _omitFieldNames ? '' : 'command')
    ..aI(9, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(10, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..aI(11, _omitFieldNames ? '' : 'exitCode')
    ..aOS(12, _omitFieldNames ? '' : 'viewportOwnerClientId')
    ..aInt64(13, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(14, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskSummary copyWith(
          void Function(BackgroundTaskSummary) updates) =>
      super.copyWith((message) => updates(message as BackgroundTaskSummary))
          as BackgroundTaskSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BackgroundTaskSummary() / BackgroundTaskSummary.new instead')
  static BackgroundTaskSummary create() => BackgroundTaskSummary._();
  static $pb.GeneratedMessage $_createMessage() => BackgroundTaskSummary._();
  @$core.override
  BackgroundTaskSummary createEmptyInstance() => BackgroundTaskSummary._();
  @$core.pragma('dart2js:noInline')
  static BackgroundTaskSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundTaskSummary>(
          BackgroundTaskSummary.$_createMessage);
  static BackgroundTaskSummary? _defaultInstance;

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

  @$pb.TagNumber(7)
  $core.String get kind => $_getSZ(6);
  @$pb.TagNumber(7)
  set kind($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasKind() => $_has(6);
  @$pb.TagNumber(7)
  void clearKind() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get command => $_getSZ(7);
  @$pb.TagNumber(8)
  set command($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCommand() => $_has(7);
  @$pb.TagNumber(8)
  void clearCommand() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get cols => $_getIZ(8);
  @$pb.TagNumber(9)
  set cols($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCols() => $_has(8);
  @$pb.TagNumber(9)
  void clearCols() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get rows => $_getIZ(9);
  @$pb.TagNumber(10)
  set rows($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasRows() => $_has(9);
  @$pb.TagNumber(10)
  void clearRows() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get exitCode => $_getIZ(10);
  @$pb.TagNumber(11)
  set exitCode($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasExitCode() => $_has(10);
  @$pb.TagNumber(11)
  void clearExitCode() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get viewportOwnerClientId => $_getSZ(11);
  @$pb.TagNumber(12)
  set viewportOwnerClientId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasViewportOwnerClientId() => $_has(11);
  @$pb.TagNumber(12)
  void clearViewportOwnerClientId() => $_clearField(12);

  @$pb.TagNumber(13)
  $fixnum.Int64 get createdUnixMs => $_getI64(12);
  @$pb.TagNumber(13)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedUnixMs() => $_has(12);
  @$pb.TagNumber(13)
  void clearCreatedUnixMs() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get updatedUnixMs => $_getI64(13);
  @$pb.TagNumber(14)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdatedUnixMs() => $_has(13);
  @$pb.TagNumber(14)
  void clearUpdatedUnixMs() => $_clearField(14);
}

class CreateUserTerminalRequest extends $pb.GeneratedMessage {
  factory CreateUserTerminalRequest({
    $core.String? workspaceRoot,
    $core.String? shell,
    $core.int? cols,
    $core.int? rows,
    $core.String? title,
  }) {
    final result = CreateUserTerminalRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (shell != null) result.shell = shell;
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    if (title != null) result.title = title;
    return result;
  }

  CreateUserTerminalRequest._();

  factory CreateUserTerminalRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUserTerminalRequest()..mergeFromBuffer(data, registry);
  factory CreateUserTerminalRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUserTerminalRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateUserTerminalRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateUserTerminalRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'shell')
    ..aI(3, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'title')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUserTerminalRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUserTerminalRequest copyWith(
          void Function(CreateUserTerminalRequest) updates) =>
      super.copyWith((message) => updates(message as CreateUserTerminalRequest))
          as CreateUserTerminalRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateUserTerminalRequest() / CreateUserTerminalRequest.new instead')
  static CreateUserTerminalRequest create() => CreateUserTerminalRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateUserTerminalRequest._();
  @$core.override
  CreateUserTerminalRequest createEmptyInstance() =>
      CreateUserTerminalRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateUserTerminalRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateUserTerminalRequest>(
          CreateUserTerminalRequest.$_createMessage);
  static CreateUserTerminalRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get shell => $_getSZ(1);
  @$pb.TagNumber(2)
  set shell($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShell() => $_has(1);
  @$pb.TagNumber(2)
  void clearShell() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get cols => $_getIZ(2);
  @$pb.TagNumber(3)
  set cols($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCols() => $_has(2);
  @$pb.TagNumber(3)
  void clearCols() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get rows => $_getIZ(3);
  @$pb.TagNumber(4)
  set rows($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRows() => $_has(3);
  @$pb.TagNumber(4)
  void clearRows() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get title => $_getSZ(4);
  @$pb.TagNumber(5)
  set title($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearTitle() => $_clearField(5);
}

class CreateUserTerminalResponse extends $pb.GeneratedMessage {
  factory CreateUserTerminalResponse({
    BackgroundTaskSummary? task,
  }) {
    final result = CreateUserTerminalResponse._();
    if (task != null) result.task = task;
    return result;
  }

  CreateUserTerminalResponse._();

  factory CreateUserTerminalResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUserTerminalResponse()..mergeFromBuffer(data, registry);
  factory CreateUserTerminalResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUserTerminalResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateUserTerminalResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateUserTerminalResponse.$_createMessage)
    ..aOM<BackgroundTaskSummary>(1, _omitFieldNames ? '' : 'task',
        subBuilder: BackgroundTaskSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUserTerminalResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUserTerminalResponse copyWith(
          void Function(CreateUserTerminalResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CreateUserTerminalResponse))
          as CreateUserTerminalResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateUserTerminalResponse() / CreateUserTerminalResponse.new instead')
  static CreateUserTerminalResponse create() => CreateUserTerminalResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateUserTerminalResponse._();
  @$core.override
  CreateUserTerminalResponse createEmptyInstance() =>
      CreateUserTerminalResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateUserTerminalResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateUserTerminalResponse>(
          CreateUserTerminalResponse.$_createMessage);
  static CreateUserTerminalResponse? _defaultInstance;

  @$pb.TagNumber(1)
  BackgroundTaskSummary get task => $_getN(0);
  @$pb.TagNumber(1)
  set task(BackgroundTaskSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTask() => $_has(0);
  @$pb.TagNumber(1)
  void clearTask() => $_clearField(1);
  @$pb.TagNumber(1)
  BackgroundTaskSummary ensureTask() => $_ensure(0);
}

class ListBackgroundTasksRequest extends $pb.GeneratedMessage {
  factory ListBackgroundTasksRequest({
    $core.String? sessionId,
    $core.String? workspaceRoot,
    $1.TaskScope? scope,
  }) {
    final result = ListBackgroundTasksRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (scope != null) result.scope = scope;
    return result;
  }

  ListBackgroundTasksRequest._();

  factory ListBackgroundTasksRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListBackgroundTasksRequest()..mergeFromBuffer(data, registry);
  factory ListBackgroundTasksRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListBackgroundTasksRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListBackgroundTasksRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListBackgroundTasksRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<$1.TaskScope>(3, _omitFieldNames ? '' : 'scope',
        enumValues: $1.TaskScope.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBackgroundTasksRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBackgroundTasksRequest copyWith(
          void Function(ListBackgroundTasksRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListBackgroundTasksRequest))
          as ListBackgroundTasksRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListBackgroundTasksRequest() / ListBackgroundTasksRequest.new instead')
  static ListBackgroundTasksRequest create() => ListBackgroundTasksRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListBackgroundTasksRequest._();
  @$core.override
  ListBackgroundTasksRequest createEmptyInstance() =>
      ListBackgroundTasksRequest._();
  @$core.pragma('dart2js:noInline')
  static ListBackgroundTasksRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListBackgroundTasksRequest>(
          ListBackgroundTasksRequest.$_createMessage);
  static ListBackgroundTasksRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.TaskScope get scope => $_getN(2);
  @$pb.TagNumber(3)
  set scope($1.TaskScope value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasScope() => $_has(2);
  @$pb.TagNumber(3)
  void clearScope() => $_clearField(3);
}

class ListBackgroundTasksResponse extends $pb.GeneratedMessage {
  factory ListBackgroundTasksResponse({
    $core.Iterable<BackgroundTaskSummary>? tasks,
  }) {
    final result = ListBackgroundTasksResponse._();
    if (tasks != null) result.tasks.addAll(tasks);
    return result;
  }

  ListBackgroundTasksResponse._();

  factory ListBackgroundTasksResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListBackgroundTasksResponse()..mergeFromBuffer(data, registry);
  factory ListBackgroundTasksResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListBackgroundTasksResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListBackgroundTasksResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListBackgroundTasksResponse.$_createMessage)
    ..pPM<BackgroundTaskSummary>(1, _omitFieldNames ? '' : 'tasks',
        subBuilder: BackgroundTaskSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBackgroundTasksResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBackgroundTasksResponse copyWith(
          void Function(ListBackgroundTasksResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListBackgroundTasksResponse))
          as ListBackgroundTasksResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListBackgroundTasksResponse() / ListBackgroundTasksResponse.new instead')
  static ListBackgroundTasksResponse create() =>
      ListBackgroundTasksResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListBackgroundTasksResponse._();
  @$core.override
  ListBackgroundTasksResponse createEmptyInstance() =>
      ListBackgroundTasksResponse._();
  @$core.pragma('dart2js:noInline')
  static ListBackgroundTasksResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListBackgroundTasksResponse>(
          ListBackgroundTasksResponse.$_createMessage);
  static ListBackgroundTasksResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BackgroundTaskSummary> get tasks => $_getList(0);
}

class WatchBackgroundRequest extends $pb.GeneratedMessage {
  factory WatchBackgroundRequest({
    $core.String? taskId,
    $fixnum.Int64? afterOffset,
  }) {
    final result = WatchBackgroundRequest._();
    if (taskId != null) result.taskId = taskId;
    if (afterOffset != null) result.afterOffset = afterOffset;
    return result;
  }

  WatchBackgroundRequest._();

  factory WatchBackgroundRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchBackgroundRequest()..mergeFromBuffer(data, registry);
  factory WatchBackgroundRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchBackgroundRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchBackgroundRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WatchBackgroundRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'afterOffset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchBackgroundRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchBackgroundRequest copyWith(
          void Function(WatchBackgroundRequest) updates) =>
      super.copyWith((message) => updates(message as WatchBackgroundRequest))
          as WatchBackgroundRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WatchBackgroundRequest() / WatchBackgroundRequest.new instead')
  static WatchBackgroundRequest create() => WatchBackgroundRequest._();
  static $pb.GeneratedMessage $_createMessage() => WatchBackgroundRequest._();
  @$core.override
  WatchBackgroundRequest createEmptyInstance() => WatchBackgroundRequest._();
  @$core.pragma('dart2js:noInline')
  static WatchBackgroundRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchBackgroundRequest>(
          WatchBackgroundRequest.$_createMessage);
  static WatchBackgroundRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get afterOffset => $_getI64(1);
  @$pb.TagNumber(2)
  set afterOffset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAfterOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearAfterOffset() => $_clearField(2);
}

enum BackgroundServerFrame_Event {
  ptyOutput,
  ptyResized,
  taskStateChanged,
  viewportOwnerChanged,
  heartbeat,
  notSet
}

class BackgroundServerFrame extends $pb.GeneratedMessage {
  factory BackgroundServerFrame({
    $core.String? taskId,
    $fixnum.Int64? offset,
    $fixnum.Int64? timestampUnixMs,
    PtyOutputEvent? ptyOutput,
    PtyResizedEvent? ptyResized,
    TaskStateChangedEvent? taskStateChanged,
    ViewportOwnerChangedEvent? viewportOwnerChanged,
    BackgroundHeartbeatEvent? heartbeat,
  }) {
    final result = BackgroundServerFrame._();
    if (taskId != null) result.taskId = taskId;
    if (offset != null) result.offset = offset;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    if (ptyOutput != null) result.ptyOutput = ptyOutput;
    if (ptyResized != null) result.ptyResized = ptyResized;
    if (taskStateChanged != null) result.taskStateChanged = taskStateChanged;
    if (viewportOwnerChanged != null)
      result.viewportOwnerChanged = viewportOwnerChanged;
    if (heartbeat != null) result.heartbeat = heartbeat;
    return result;
  }

  BackgroundServerFrame._();

  factory BackgroundServerFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundServerFrame()..mergeFromBuffer(data, registry);
  factory BackgroundServerFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundServerFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, BackgroundServerFrame_Event>
      _BackgroundServerFrame_EventByTag = {
    10: BackgroundServerFrame_Event.ptyOutput,
    11: BackgroundServerFrame_Event.ptyResized,
    12: BackgroundServerFrame_Event.taskStateChanged,
    13: BackgroundServerFrame_Event.viewportOwnerChanged,
    14: BackgroundServerFrame_Event.heartbeat,
    0: BackgroundServerFrame_Event.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundServerFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BackgroundServerFrame.$_createMessage)
    ..oo(0, [10, 11, 12, 13, 14])
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'offset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(3, _omitFieldNames ? '' : 'timestampUnixMs')
    ..aOM<PtyOutputEvent>(10, _omitFieldNames ? '' : 'ptyOutput',
        subBuilder: PtyOutputEvent.$_createMessage)
    ..aOM<PtyResizedEvent>(11, _omitFieldNames ? '' : 'ptyResized',
        subBuilder: PtyResizedEvent.$_createMessage)
    ..aOM<TaskStateChangedEvent>(12, _omitFieldNames ? '' : 'taskStateChanged',
        subBuilder: TaskStateChangedEvent.$_createMessage)
    ..aOM<ViewportOwnerChangedEvent>(
        13, _omitFieldNames ? '' : 'viewportOwnerChanged',
        subBuilder: ViewportOwnerChangedEvent.$_createMessage)
    ..aOM<BackgroundHeartbeatEvent>(14, _omitFieldNames ? '' : 'heartbeat',
        subBuilder: BackgroundHeartbeatEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundServerFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundServerFrame copyWith(
          void Function(BackgroundServerFrame) updates) =>
      super.copyWith((message) => updates(message as BackgroundServerFrame))
          as BackgroundServerFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BackgroundServerFrame() / BackgroundServerFrame.new instead')
  static BackgroundServerFrame create() => BackgroundServerFrame._();
  static $pb.GeneratedMessage $_createMessage() => BackgroundServerFrame._();
  @$core.override
  BackgroundServerFrame createEmptyInstance() => BackgroundServerFrame._();
  @$core.pragma('dart2js:noInline')
  static BackgroundServerFrame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundServerFrame>(
          BackgroundServerFrame.$_createMessage);
  static BackgroundServerFrame? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  BackgroundServerFrame_Event whichEvent() =>
      _BackgroundServerFrame_EventByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  void clearEvent() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get offset => $_getI64(1);
  @$pb.TagNumber(2)
  set offset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get timestampUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimestampUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimestampUnixMs() => $_clearField(3);

  @$pb.TagNumber(10)
  PtyOutputEvent get ptyOutput => $_getN(3);
  @$pb.TagNumber(10)
  set ptyOutput(PtyOutputEvent value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasPtyOutput() => $_has(3);
  @$pb.TagNumber(10)
  void clearPtyOutput() => $_clearField(10);
  @$pb.TagNumber(10)
  PtyOutputEvent ensurePtyOutput() => $_ensure(3);

  @$pb.TagNumber(11)
  PtyResizedEvent get ptyResized => $_getN(4);
  @$pb.TagNumber(11)
  set ptyResized(PtyResizedEvent value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasPtyResized() => $_has(4);
  @$pb.TagNumber(11)
  void clearPtyResized() => $_clearField(11);
  @$pb.TagNumber(11)
  PtyResizedEvent ensurePtyResized() => $_ensure(4);

  @$pb.TagNumber(12)
  TaskStateChangedEvent get taskStateChanged => $_getN(5);
  @$pb.TagNumber(12)
  set taskStateChanged(TaskStateChangedEvent value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasTaskStateChanged() => $_has(5);
  @$pb.TagNumber(12)
  void clearTaskStateChanged() => $_clearField(12);
  @$pb.TagNumber(12)
  TaskStateChangedEvent ensureTaskStateChanged() => $_ensure(5);

  @$pb.TagNumber(13)
  ViewportOwnerChangedEvent get viewportOwnerChanged => $_getN(6);
  @$pb.TagNumber(13)
  set viewportOwnerChanged(ViewportOwnerChangedEvent value) =>
      $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasViewportOwnerChanged() => $_has(6);
  @$pb.TagNumber(13)
  void clearViewportOwnerChanged() => $_clearField(13);
  @$pb.TagNumber(13)
  ViewportOwnerChangedEvent ensureViewportOwnerChanged() => $_ensure(6);

  @$pb.TagNumber(14)
  BackgroundHeartbeatEvent get heartbeat => $_getN(7);
  @$pb.TagNumber(14)
  set heartbeat(BackgroundHeartbeatEvent value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasHeartbeat() => $_has(7);
  @$pb.TagNumber(14)
  void clearHeartbeat() => $_clearField(14);
  @$pb.TagNumber(14)
  BackgroundHeartbeatEvent ensureHeartbeat() => $_ensure(7);
}

class PtyOutputEvent extends $pb.GeneratedMessage {
  factory PtyOutputEvent({
    $core.List<$core.int>? data,
  }) {
    final result = PtyOutputEvent._();
    if (data != null) result.data = data;
    return result;
  }

  PtyOutputEvent._();

  factory PtyOutputEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PtyOutputEvent()..mergeFromBuffer(data, registry);
  factory PtyOutputEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PtyOutputEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PtyOutputEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PtyOutputEvent.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PtyOutputEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PtyOutputEvent copyWith(void Function(PtyOutputEvent) updates) =>
      super.copyWith((message) => updates(message as PtyOutputEvent))
          as PtyOutputEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PtyOutputEvent() / PtyOutputEvent.new instead')
  static PtyOutputEvent create() => PtyOutputEvent._();
  static $pb.GeneratedMessage $_createMessage() => PtyOutputEvent._();
  @$core.override
  PtyOutputEvent createEmptyInstance() => PtyOutputEvent._();
  @$core.pragma('dart2js:noInline')
  static PtyOutputEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PtyOutputEvent>(
          PtyOutputEvent.$_createMessage);
  static PtyOutputEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get data => $_getN(0);
  @$pb.TagNumber(1)
  set data($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);
}

class PtyResizedEvent extends $pb.GeneratedMessage {
  factory PtyResizedEvent({
    $core.int? cols,
    $core.int? rows,
    $core.String? ownerClientId,
  }) {
    final result = PtyResizedEvent._();
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    if (ownerClientId != null) result.ownerClientId = ownerClientId;
    return result;
  }

  PtyResizedEvent._();

  factory PtyResizedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PtyResizedEvent()..mergeFromBuffer(data, registry);
  factory PtyResizedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PtyResizedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PtyResizedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PtyResizedEvent.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'ownerClientId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PtyResizedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PtyResizedEvent copyWith(void Function(PtyResizedEvent) updates) =>
      super.copyWith((message) => updates(message as PtyResizedEvent))
          as PtyResizedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PtyResizedEvent() / PtyResizedEvent.new instead')
  static PtyResizedEvent create() => PtyResizedEvent._();
  static $pb.GeneratedMessage $_createMessage() => PtyResizedEvent._();
  @$core.override
  PtyResizedEvent createEmptyInstance() => PtyResizedEvent._();
  @$core.pragma('dart2js:noInline')
  static PtyResizedEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PtyResizedEvent>(
          PtyResizedEvent.$_createMessage);
  static PtyResizedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cols => $_getIZ(0);
  @$pb.TagNumber(1)
  set cols($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCols() => $_has(0);
  @$pb.TagNumber(1)
  void clearCols() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get rows => $_getIZ(1);
  @$pb.TagNumber(2)
  set rows($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRows() => $_has(1);
  @$pb.TagNumber(2)
  void clearRows() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get ownerClientId => $_getSZ(2);
  @$pb.TagNumber(3)
  set ownerClientId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOwnerClientId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOwnerClientId() => $_clearField(3);
}

class TaskStateChangedEvent extends $pb.GeneratedMessage {
  factory TaskStateChangedEvent({
    $1.TaskStatus? status,
    $core.int? exitCode,
    $core.String? message,
  }) {
    final result = TaskStateChangedEvent._();
    if (status != null) result.status = status;
    if (exitCode != null) result.exitCode = exitCode;
    if (message != null) result.message = message;
    return result;
  }

  TaskStateChangedEvent._();

  factory TaskStateChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskStateChangedEvent()..mergeFromBuffer(data, registry);
  factory TaskStateChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskStateChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskStateChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TaskStateChangedEvent.$_createMessage)
    ..aE<$1.TaskStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $1.TaskStatus.values)
    ..aI(2, _omitFieldNames ? '' : 'exitCode')
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskStateChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskStateChangedEvent copyWith(
          void Function(TaskStateChangedEvent) updates) =>
      super.copyWith((message) => updates(message as TaskStateChangedEvent))
          as TaskStateChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TaskStateChangedEvent() / TaskStateChangedEvent.new instead')
  static TaskStateChangedEvent create() => TaskStateChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() => TaskStateChangedEvent._();
  @$core.override
  TaskStateChangedEvent createEmptyInstance() => TaskStateChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static TaskStateChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaskStateChangedEvent>(
          TaskStateChangedEvent.$_createMessage);
  static TaskStateChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $1.TaskStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status($1.TaskStatus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get exitCode => $_getIZ(1);
  @$pb.TagNumber(2)
  set exitCode($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExitCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearExitCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);
}

class ViewportOwnerChangedEvent extends $pb.GeneratedMessage {
  factory ViewportOwnerChangedEvent({
    $core.String? ownerClientId,
    $core.int? cols,
    $core.int? rows,
  }) {
    final result = ViewportOwnerChangedEvent._();
    if (ownerClientId != null) result.ownerClientId = ownerClientId;
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    return result;
  }

  ViewportOwnerChangedEvent._();

  factory ViewportOwnerChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViewportOwnerChangedEvent()..mergeFromBuffer(data, registry);
  factory ViewportOwnerChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViewportOwnerChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ViewportOwnerChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ViewportOwnerChangedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ownerClientId')
    ..aI(2, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViewportOwnerChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViewportOwnerChangedEvent copyWith(
          void Function(ViewportOwnerChangedEvent) updates) =>
      super.copyWith((message) => updates(message as ViewportOwnerChangedEvent))
          as ViewportOwnerChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ViewportOwnerChangedEvent() / ViewportOwnerChangedEvent.new instead')
  static ViewportOwnerChangedEvent create() => ViewportOwnerChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      ViewportOwnerChangedEvent._();
  @$core.override
  ViewportOwnerChangedEvent createEmptyInstance() =>
      ViewportOwnerChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static ViewportOwnerChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ViewportOwnerChangedEvent>(
          ViewportOwnerChangedEvent.$_createMessage);
  static ViewportOwnerChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ownerClientId => $_getSZ(0);
  @$pb.TagNumber(1)
  set ownerClientId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOwnerClientId() => $_has(0);
  @$pb.TagNumber(1)
  void clearOwnerClientId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get cols => $_getIZ(1);
  @$pb.TagNumber(2)
  set cols($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCols() => $_has(1);
  @$pb.TagNumber(2)
  void clearCols() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get rows => $_getIZ(2);
  @$pb.TagNumber(3)
  set rows($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRows() => $_has(2);
  @$pb.TagNumber(3)
  void clearRows() => $_clearField(3);
}

class BackgroundHeartbeatEvent extends $pb.GeneratedMessage {
  factory BackgroundHeartbeatEvent({
    $core.String? daemonEpoch,
    $fixnum.Int64? latestOffset,
  }) {
    final result = BackgroundHeartbeatEvent._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (latestOffset != null) result.latestOffset = latestOffset;
    return result;
  }

  BackgroundHeartbeatEvent._();

  factory BackgroundHeartbeatEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundHeartbeatEvent()..mergeFromBuffer(data, registry);
  factory BackgroundHeartbeatEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackgroundHeartbeatEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundHeartbeatEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BackgroundHeartbeatEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonEpoch')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'latestOffset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundHeartbeatEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundHeartbeatEvent copyWith(
          void Function(BackgroundHeartbeatEvent) updates) =>
      super.copyWith((message) => updates(message as BackgroundHeartbeatEvent))
          as BackgroundHeartbeatEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BackgroundHeartbeatEvent() / BackgroundHeartbeatEvent.new instead')
  static BackgroundHeartbeatEvent create() => BackgroundHeartbeatEvent._();
  static $pb.GeneratedMessage $_createMessage() => BackgroundHeartbeatEvent._();
  @$core.override
  BackgroundHeartbeatEvent createEmptyInstance() =>
      BackgroundHeartbeatEvent._();
  @$core.pragma('dart2js:noInline')
  static BackgroundHeartbeatEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundHeartbeatEvent>(
          BackgroundHeartbeatEvent.$_createMessage);
  static BackgroundHeartbeatEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonEpoch => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonEpoch($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonEpoch() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get latestOffset => $_getI64(1);
  @$pb.TagNumber(2)
  set latestOffset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatestOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatestOffset() => $_clearField(2);
}

enum ControlBackgroundRequest_Action {
  writePtyInput,
  resizePty,
  claimViewport,
  killTask,
  notSet
}

class ControlBackgroundRequest extends $pb.GeneratedMessage {
  factory ControlBackgroundRequest({
    $core.String? taskId,
    WritePtyInputAction? writePtyInput,
    ResizePtyAction? resizePty,
    ClaimViewportAction? claimViewport,
    KillTaskAction? killTask,
  }) {
    final result = ControlBackgroundRequest._();
    if (taskId != null) result.taskId = taskId;
    if (writePtyInput != null) result.writePtyInput = writePtyInput;
    if (resizePty != null) result.resizePty = resizePty;
    if (claimViewport != null) result.claimViewport = claimViewport;
    if (killTask != null) result.killTask = killTask;
    return result;
  }

  ControlBackgroundRequest._();

  factory ControlBackgroundRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlBackgroundRequest()..mergeFromBuffer(data, registry);
  factory ControlBackgroundRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlBackgroundRequest()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ControlBackgroundRequest_Action>
      _ControlBackgroundRequest_ActionByTag = {
    10: ControlBackgroundRequest_Action.writePtyInput,
    11: ControlBackgroundRequest_Action.resizePty,
    12: ControlBackgroundRequest_Action.claimViewport,
    13: ControlBackgroundRequest_Action.killTask,
    0: ControlBackgroundRequest_Action.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ControlBackgroundRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ControlBackgroundRequest.$_createMessage)
    ..oo(0, [10, 11, 12, 13])
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aOM<WritePtyInputAction>(10, _omitFieldNames ? '' : 'writePtyInput',
        subBuilder: WritePtyInputAction.$_createMessage)
    ..aOM<ResizePtyAction>(11, _omitFieldNames ? '' : 'resizePty',
        subBuilder: ResizePtyAction.$_createMessage)
    ..aOM<ClaimViewportAction>(12, _omitFieldNames ? '' : 'claimViewport',
        subBuilder: ClaimViewportAction.$_createMessage)
    ..aOM<KillTaskAction>(13, _omitFieldNames ? '' : 'killTask',
        subBuilder: KillTaskAction.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlBackgroundRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlBackgroundRequest copyWith(
          void Function(ControlBackgroundRequest) updates) =>
      super.copyWith((message) => updates(message as ControlBackgroundRequest))
          as ControlBackgroundRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ControlBackgroundRequest() / ControlBackgroundRequest.new instead')
  static ControlBackgroundRequest create() => ControlBackgroundRequest._();
  static $pb.GeneratedMessage $_createMessage() => ControlBackgroundRequest._();
  @$core.override
  ControlBackgroundRequest createEmptyInstance() =>
      ControlBackgroundRequest._();
  @$core.pragma('dart2js:noInline')
  static ControlBackgroundRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ControlBackgroundRequest>(
          ControlBackgroundRequest.$_createMessage);
  static ControlBackgroundRequest? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  ControlBackgroundRequest_Action whichAction() =>
      _ControlBackgroundRequest_ActionByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  void clearAction() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(10)
  WritePtyInputAction get writePtyInput => $_getN(1);
  @$pb.TagNumber(10)
  set writePtyInput(WritePtyInputAction value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasWritePtyInput() => $_has(1);
  @$pb.TagNumber(10)
  void clearWritePtyInput() => $_clearField(10);
  @$pb.TagNumber(10)
  WritePtyInputAction ensureWritePtyInput() => $_ensure(1);

  @$pb.TagNumber(11)
  ResizePtyAction get resizePty => $_getN(2);
  @$pb.TagNumber(11)
  set resizePty(ResizePtyAction value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasResizePty() => $_has(2);
  @$pb.TagNumber(11)
  void clearResizePty() => $_clearField(11);
  @$pb.TagNumber(11)
  ResizePtyAction ensureResizePty() => $_ensure(2);

  @$pb.TagNumber(12)
  ClaimViewportAction get claimViewport => $_getN(3);
  @$pb.TagNumber(12)
  set claimViewport(ClaimViewportAction value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasClaimViewport() => $_has(3);
  @$pb.TagNumber(12)
  void clearClaimViewport() => $_clearField(12);
  @$pb.TagNumber(12)
  ClaimViewportAction ensureClaimViewport() => $_ensure(3);

  @$pb.TagNumber(13)
  KillTaskAction get killTask => $_getN(4);
  @$pb.TagNumber(13)
  set killTask(KillTaskAction value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasKillTask() => $_has(4);
  @$pb.TagNumber(13)
  void clearKillTask() => $_clearField(13);
  @$pb.TagNumber(13)
  KillTaskAction ensureKillTask() => $_ensure(4);
}

class WritePtyInputAction extends $pb.GeneratedMessage {
  factory WritePtyInputAction({
    $core.List<$core.int>? data,
  }) {
    final result = WritePtyInputAction._();
    if (data != null) result.data = data;
    return result;
  }

  WritePtyInputAction._();

  factory WritePtyInputAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WritePtyInputAction()..mergeFromBuffer(data, registry);
  factory WritePtyInputAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WritePtyInputAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WritePtyInputAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WritePtyInputAction.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WritePtyInputAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WritePtyInputAction copyWith(void Function(WritePtyInputAction) updates) =>
      super.copyWith((message) => updates(message as WritePtyInputAction))
          as WritePtyInputAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use WritePtyInputAction() / WritePtyInputAction.new instead')
  static WritePtyInputAction create() => WritePtyInputAction._();
  static $pb.GeneratedMessage $_createMessage() => WritePtyInputAction._();
  @$core.override
  WritePtyInputAction createEmptyInstance() => WritePtyInputAction._();
  @$core.pragma('dart2js:noInline')
  static WritePtyInputAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WritePtyInputAction>(
          WritePtyInputAction.$_createMessage);
  static WritePtyInputAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get data => $_getN(0);
  @$pb.TagNumber(1)
  set data($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);
}

class ResizePtyAction extends $pb.GeneratedMessage {
  factory ResizePtyAction({
    $core.int? cols,
    $core.int? rows,
  }) {
    final result = ResizePtyAction._();
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    return result;
  }

  ResizePtyAction._();

  factory ResizePtyAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResizePtyAction()..mergeFromBuffer(data, registry);
  factory ResizePtyAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResizePtyAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResizePtyAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResizePtyAction.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResizePtyAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResizePtyAction copyWith(void Function(ResizePtyAction) updates) =>
      super.copyWith((message) => updates(message as ResizePtyAction))
          as ResizePtyAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResizePtyAction() / ResizePtyAction.new instead')
  static ResizePtyAction create() => ResizePtyAction._();
  static $pb.GeneratedMessage $_createMessage() => ResizePtyAction._();
  @$core.override
  ResizePtyAction createEmptyInstance() => ResizePtyAction._();
  @$core.pragma('dart2js:noInline')
  static ResizePtyAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResizePtyAction>(
          ResizePtyAction.$_createMessage);
  static ResizePtyAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cols => $_getIZ(0);
  @$pb.TagNumber(1)
  set cols($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCols() => $_has(0);
  @$pb.TagNumber(1)
  void clearCols() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get rows => $_getIZ(1);
  @$pb.TagNumber(2)
  set rows($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRows() => $_has(1);
  @$pb.TagNumber(2)
  void clearRows() => $_clearField(2);
}

class ClaimViewportAction extends $pb.GeneratedMessage {
  factory ClaimViewportAction({
    $core.int? cols,
    $core.int? rows,
  }) {
    final result = ClaimViewportAction._();
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    return result;
  }

  ClaimViewportAction._();

  factory ClaimViewportAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClaimViewportAction()..mergeFromBuffer(data, registry);
  factory ClaimViewportAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClaimViewportAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClaimViewportAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ClaimViewportAction.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClaimViewportAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClaimViewportAction copyWith(void Function(ClaimViewportAction) updates) =>
      super.copyWith((message) => updates(message as ClaimViewportAction))
          as ClaimViewportAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ClaimViewportAction() / ClaimViewportAction.new instead')
  static ClaimViewportAction create() => ClaimViewportAction._();
  static $pb.GeneratedMessage $_createMessage() => ClaimViewportAction._();
  @$core.override
  ClaimViewportAction createEmptyInstance() => ClaimViewportAction._();
  @$core.pragma('dart2js:noInline')
  static ClaimViewportAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClaimViewportAction>(
          ClaimViewportAction.$_createMessage);
  static ClaimViewportAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cols => $_getIZ(0);
  @$pb.TagNumber(1)
  set cols($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCols() => $_has(0);
  @$pb.TagNumber(1)
  void clearCols() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get rows => $_getIZ(1);
  @$pb.TagNumber(2)
  set rows($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRows() => $_has(1);
  @$pb.TagNumber(2)
  void clearRows() => $_clearField(2);
}

class KillTaskAction extends $pb.GeneratedMessage {
  factory KillTaskAction({
    $core.bool? force,
  }) {
    final result = KillTaskAction._();
    if (force != null) result.force = force;
    return result;
  }

  KillTaskAction._();

  factory KillTaskAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KillTaskAction()..mergeFromBuffer(data, registry);
  factory KillTaskAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KillTaskAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KillTaskAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: KillTaskAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'force')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KillTaskAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KillTaskAction copyWith(void Function(KillTaskAction) updates) =>
      super.copyWith((message) => updates(message as KillTaskAction))
          as KillTaskAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KillTaskAction() / KillTaskAction.new instead')
  static KillTaskAction create() => KillTaskAction._();
  static $pb.GeneratedMessage $_createMessage() => KillTaskAction._();
  @$core.override
  KillTaskAction createEmptyInstance() => KillTaskAction._();
  @$core.pragma('dart2js:noInline')
  static KillTaskAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KillTaskAction>(
          KillTaskAction.$_createMessage);
  static KillTaskAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get force => $_getBF(0);
  @$pb.TagNumber(1)
  set force($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasForce() => $_has(0);
  @$pb.TagNumber(1)
  void clearForce() => $_clearField(1);
}

class ControlBackgroundResponse extends $pb.GeneratedMessage {
  factory ControlBackgroundResponse({
    $core.bool? ok,
    $core.String? message,
    BackgroundTaskSummary? task,
  }) {
    final result = ControlBackgroundResponse._();
    if (ok != null) result.ok = ok;
    if (message != null) result.message = message;
    if (task != null) result.task = task;
    return result;
  }

  ControlBackgroundResponse._();

  factory ControlBackgroundResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlBackgroundResponse()..mergeFromBuffer(data, registry);
  factory ControlBackgroundResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ControlBackgroundResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ControlBackgroundResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ControlBackgroundResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..aOM<BackgroundTaskSummary>(3, _omitFieldNames ? '' : 'task',
        subBuilder: BackgroundTaskSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlBackgroundResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ControlBackgroundResponse copyWith(
          void Function(ControlBackgroundResponse) updates) =>
      super.copyWith((message) => updates(message as ControlBackgroundResponse))
          as ControlBackgroundResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ControlBackgroundResponse() / ControlBackgroundResponse.new instead')
  static ControlBackgroundResponse create() => ControlBackgroundResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ControlBackgroundResponse._();
  @$core.override
  ControlBackgroundResponse createEmptyInstance() =>
      ControlBackgroundResponse._();
  @$core.pragma('dart2js:noInline')
  static ControlBackgroundResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ControlBackgroundResponse>(
          ControlBackgroundResponse.$_createMessage);
  static ControlBackgroundResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  BackgroundTaskSummary get task => $_getN(2);
  @$pb.TagNumber(3)
  set task(BackgroundTaskSummary value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTask() => $_has(2);
  @$pb.TagNumber(3)
  void clearTask() => $_clearField(3);
  @$pb.TagNumber(3)
  BackgroundTaskSummary ensureTask() => $_ensure(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
