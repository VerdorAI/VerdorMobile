// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/project.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'project.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'project.pbenum.dart';

/// WorkspacePreset 是已登记项目的有序选择，不关联投影或工作树。
class WorkspacePreset extends $pb.GeneratedMessage {
  factory WorkspacePreset({
    $core.String? workspaceId,
    $core.String? name,
    $core.Iterable<$core.String>? repoIds,
    $fixnum.Int64? revision,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    $core.String? description,
    $core.bool? pinned,
  }) {
    final result = WorkspacePreset._();
    if (workspaceId != null) result.workspaceId = workspaceId;
    if (name != null) result.name = name;
    if (repoIds != null) result.repoIds.addAll(repoIds);
    if (revision != null) result.revision = revision;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (description != null) result.description = description;
    if (pinned != null) result.pinned = pinned;
    return result;
  }

  WorkspacePreset._();

  factory WorkspacePreset.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspacePreset()..mergeFromBuffer(data, registry);
  factory WorkspacePreset.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspacePreset()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WorkspacePreset',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WorkspacePreset.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..pPS(3, _omitFieldNames ? '' : 'repoIds')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(5, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(6, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aOS(7, _omitFieldNames ? '' : 'description')
    ..aOB(8, _omitFieldNames ? '' : 'pinned')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspacePreset clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspacePreset copyWith(void Function(WorkspacePreset) updates) =>
      super.copyWith((message) => updates(message as WorkspacePreset))
          as WorkspacePreset;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkspacePreset() / WorkspacePreset.new instead')
  static WorkspacePreset create() => WorkspacePreset._();
  static $pb.GeneratedMessage $_createMessage() => WorkspacePreset._();
  @$core.override
  WorkspacePreset createEmptyInstance() => WorkspacePreset._();
  @$core.pragma('dart2js:noInline')
  static WorkspacePreset getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkspacePreset>(
          WorkspacePreset.$_createMessage);
  static WorkspacePreset? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get repoIds => $_getList(2);

  @$pb.TagNumber(4)
  $fixnum.Int64 get revision => $_getI64(3);
  @$pb.TagNumber(4)
  set revision($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRevision() => $_has(3);
  @$pb.TagNumber(4)
  void clearRevision() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get createdUnixMs => $_getI64(4);
  @$pb.TagNumber(5)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCreatedUnixMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreatedUnixMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get updatedUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUpdatedUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearUpdatedUnixMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(6);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(6);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get pinned => $_getBF(7);
  @$pb.TagNumber(8)
  set pinned($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPinned() => $_has(7);
  @$pb.TagNumber(8)
  void clearPinned() => $_clearField(8);
}

class ListWorkspacePresetsRequest extends $pb.GeneratedMessage {
  factory ListWorkspacePresetsRequest() => ListWorkspacePresetsRequest._();

  ListWorkspacePresetsRequest._();

  factory ListWorkspacePresetsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListWorkspacePresetsRequest()..mergeFromBuffer(data, registry);
  factory ListWorkspacePresetsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListWorkspacePresetsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListWorkspacePresetsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListWorkspacePresetsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorkspacePresetsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorkspacePresetsRequest copyWith(
          void Function(ListWorkspacePresetsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListWorkspacePresetsRequest))
          as ListWorkspacePresetsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListWorkspacePresetsRequest() / ListWorkspacePresetsRequest.new instead')
  static ListWorkspacePresetsRequest create() =>
      ListWorkspacePresetsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListWorkspacePresetsRequest._();
  @$core.override
  ListWorkspacePresetsRequest createEmptyInstance() =>
      ListWorkspacePresetsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListWorkspacePresetsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListWorkspacePresetsRequest>(
          ListWorkspacePresetsRequest.$_createMessage);
  static ListWorkspacePresetsRequest? _defaultInstance;
}

class ListWorkspacePresetsResponse extends $pb.GeneratedMessage {
  factory ListWorkspacePresetsResponse({
    $core.Iterable<WorkspacePreset>? presets,
  }) {
    final result = ListWorkspacePresetsResponse._();
    if (presets != null) result.presets.addAll(presets);
    return result;
  }

  ListWorkspacePresetsResponse._();

  factory ListWorkspacePresetsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListWorkspacePresetsResponse()..mergeFromBuffer(data, registry);
  factory ListWorkspacePresetsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListWorkspacePresetsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListWorkspacePresetsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListWorkspacePresetsResponse.$_createMessage)
    ..pPM<WorkspacePreset>(1, _omitFieldNames ? '' : 'presets',
        subBuilder: WorkspacePreset.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorkspacePresetsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorkspacePresetsResponse copyWith(
          void Function(ListWorkspacePresetsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListWorkspacePresetsResponse))
          as ListWorkspacePresetsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListWorkspacePresetsResponse() / ListWorkspacePresetsResponse.new instead')
  static ListWorkspacePresetsResponse create() =>
      ListWorkspacePresetsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListWorkspacePresetsResponse._();
  @$core.override
  ListWorkspacePresetsResponse createEmptyInstance() =>
      ListWorkspacePresetsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListWorkspacePresetsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListWorkspacePresetsResponse>(
          ListWorkspacePresetsResponse.$_createMessage);
  static ListWorkspacePresetsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WorkspacePreset> get presets => $_getList(0);
}

class SaveWorkspacePresetRequest extends $pb.GeneratedMessage {
  factory SaveWorkspacePresetRequest({
    $core.String? workspaceId,
    $fixnum.Int64? expectedRevision,
    $core.String? name,
    $core.Iterable<$core.String>? repoIds,
    $core.String? description,
    $core.bool? pinned,
  }) {
    final result = SaveWorkspacePresetRequest._();
    if (workspaceId != null) result.workspaceId = workspaceId;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    if (name != null) result.name = name;
    if (repoIds != null) result.repoIds.addAll(repoIds);
    if (description != null) result.description = description;
    if (pinned != null) result.pinned = pinned;
    return result;
  }

  SaveWorkspacePresetRequest._();

  factory SaveWorkspacePresetRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveWorkspacePresetRequest()..mergeFromBuffer(data, registry);
  factory SaveWorkspacePresetRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveWorkspacePresetRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SaveWorkspacePresetRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SaveWorkspacePresetRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..pPS(4, _omitFieldNames ? '' : 'repoIds')
    ..aOS(5, _omitFieldNames ? '' : 'description')
    ..aOB(6, _omitFieldNames ? '' : 'pinned')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveWorkspacePresetRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveWorkspacePresetRequest copyWith(
          void Function(SaveWorkspacePresetRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SaveWorkspacePresetRequest))
          as SaveWorkspacePresetRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SaveWorkspacePresetRequest() / SaveWorkspacePresetRequest.new instead')
  static SaveWorkspacePresetRequest create() => SaveWorkspacePresetRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SaveWorkspacePresetRequest._();
  @$core.override
  SaveWorkspacePresetRequest createEmptyInstance() =>
      SaveWorkspacePresetRequest._();
  @$core.pragma('dart2js:noInline')
  static SaveWorkspacePresetRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SaveWorkspacePresetRequest>(
          SaveWorkspacePresetRequest.$_createMessage);
  static SaveWorkspacePresetRequest? _defaultInstance;

  /// 新建时 ID 留空，版本为 0；编辑时携带上次读取的版本。
  @$pb.TagNumber(1)
  $core.String get workspaceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expectedRevision => $_getI64(1);
  @$pb.TagNumber(2)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedRevision() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get repoIds => $_getList(3);

  @$pb.TagNumber(5)
  $core.String get description => $_getSZ(4);
  @$pb.TagNumber(5)
  set description($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDescription() => $_has(4);
  @$pb.TagNumber(5)
  void clearDescription() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get pinned => $_getBF(5);
  @$pb.TagNumber(6)
  set pinned($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPinned() => $_has(5);
  @$pb.TagNumber(6)
  void clearPinned() => $_clearField(6);
}

class SaveWorkspacePresetResponse extends $pb.GeneratedMessage {
  factory SaveWorkspacePresetResponse({
    WorkspacePreset? preset,
  }) {
    final result = SaveWorkspacePresetResponse._();
    if (preset != null) result.preset = preset;
    return result;
  }

  SaveWorkspacePresetResponse._();

  factory SaveWorkspacePresetResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveWorkspacePresetResponse()..mergeFromBuffer(data, registry);
  factory SaveWorkspacePresetResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveWorkspacePresetResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SaveWorkspacePresetResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SaveWorkspacePresetResponse.$_createMessage)
    ..aOM<WorkspacePreset>(1, _omitFieldNames ? '' : 'preset',
        subBuilder: WorkspacePreset.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveWorkspacePresetResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveWorkspacePresetResponse copyWith(
          void Function(SaveWorkspacePresetResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SaveWorkspacePresetResponse))
          as SaveWorkspacePresetResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SaveWorkspacePresetResponse() / SaveWorkspacePresetResponse.new instead')
  static SaveWorkspacePresetResponse create() =>
      SaveWorkspacePresetResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SaveWorkspacePresetResponse._();
  @$core.override
  SaveWorkspacePresetResponse createEmptyInstance() =>
      SaveWorkspacePresetResponse._();
  @$core.pragma('dart2js:noInline')
  static SaveWorkspacePresetResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SaveWorkspacePresetResponse>(
          SaveWorkspacePresetResponse.$_createMessage);
  static SaveWorkspacePresetResponse? _defaultInstance;

  @$pb.TagNumber(1)
  WorkspacePreset get preset => $_getN(0);
  @$pb.TagNumber(1)
  set preset(WorkspacePreset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPreset() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreset() => $_clearField(1);
  @$pb.TagNumber(1)
  WorkspacePreset ensurePreset() => $_ensure(0);
}

class DeleteWorkspacePresetRequest extends $pb.GeneratedMessage {
  factory DeleteWorkspacePresetRequest({
    $core.String? workspaceId,
    $fixnum.Int64? expectedRevision,
  }) {
    final result = DeleteWorkspacePresetRequest._();
    if (workspaceId != null) result.workspaceId = workspaceId;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    return result;
  }

  DeleteWorkspacePresetRequest._();

  factory DeleteWorkspacePresetRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteWorkspacePresetRequest()..mergeFromBuffer(data, registry);
  factory DeleteWorkspacePresetRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteWorkspacePresetRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteWorkspacePresetRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteWorkspacePresetRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteWorkspacePresetRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteWorkspacePresetRequest copyWith(
          void Function(DeleteWorkspacePresetRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteWorkspacePresetRequest))
          as DeleteWorkspacePresetRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteWorkspacePresetRequest() / DeleteWorkspacePresetRequest.new instead')
  static DeleteWorkspacePresetRequest create() =>
      DeleteWorkspacePresetRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteWorkspacePresetRequest._();
  @$core.override
  DeleteWorkspacePresetRequest createEmptyInstance() =>
      DeleteWorkspacePresetRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteWorkspacePresetRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteWorkspacePresetRequest>(
          DeleteWorkspacePresetRequest.$_createMessage);
  static DeleteWorkspacePresetRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expectedRevision => $_getI64(1);
  @$pb.TagNumber(2)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedRevision() => $_clearField(2);
}

class DeleteWorkspacePresetResponse extends $pb.GeneratedMessage {
  factory DeleteWorkspacePresetResponse({
    $core.bool? deleted,
  }) {
    final result = DeleteWorkspacePresetResponse._();
    if (deleted != null) result.deleted = deleted;
    return result;
  }

  DeleteWorkspacePresetResponse._();

  factory DeleteWorkspacePresetResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteWorkspacePresetResponse()..mergeFromBuffer(data, registry);
  factory DeleteWorkspacePresetResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteWorkspacePresetResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteWorkspacePresetResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteWorkspacePresetResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteWorkspacePresetResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteWorkspacePresetResponse copyWith(
          void Function(DeleteWorkspacePresetResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteWorkspacePresetResponse))
          as DeleteWorkspacePresetResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteWorkspacePresetResponse() / DeleteWorkspacePresetResponse.new instead')
  static DeleteWorkspacePresetResponse create() =>
      DeleteWorkspacePresetResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteWorkspacePresetResponse._();
  @$core.override
  DeleteWorkspacePresetResponse createEmptyInstance() =>
      DeleteWorkspacePresetResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteWorkspacePresetResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteWorkspacePresetResponse>(
          DeleteWorkspacePresetResponse.$_createMessage);
  static DeleteWorkspacePresetResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);
}

class AddWorkspaceToSessionRequest extends $pb.GeneratedMessage {
  factory AddWorkspaceToSessionRequest({
    $core.String? sessionId,
    $core.String? expectedProjectId,
    $core.String? workspaceId,
    $fixnum.Int64? expectedRevision,
  }) {
    final result = AddWorkspaceToSessionRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (expectedProjectId != null) result.expectedProjectId = expectedProjectId;
    if (workspaceId != null) result.workspaceId = workspaceId;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    return result;
  }

  AddWorkspaceToSessionRequest._();

  factory AddWorkspaceToSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddWorkspaceToSessionRequest()..mergeFromBuffer(data, registry);
  factory AddWorkspaceToSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddWorkspaceToSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddWorkspaceToSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AddWorkspaceToSessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'expectedProjectId')
    ..aOS(3, _omitFieldNames ? '' : 'workspaceId')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddWorkspaceToSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddWorkspaceToSessionRequest copyWith(
          void Function(AddWorkspaceToSessionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as AddWorkspaceToSessionRequest))
          as AddWorkspaceToSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AddWorkspaceToSessionRequest() / AddWorkspaceToSessionRequest.new instead')
  static AddWorkspaceToSessionRequest create() =>
      AddWorkspaceToSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      AddWorkspaceToSessionRequest._();
  @$core.override
  AddWorkspaceToSessionRequest createEmptyInstance() =>
      AddWorkspaceToSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static AddWorkspaceToSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddWorkspaceToSessionRequest>(
          AddWorkspaceToSessionRequest.$_createMessage);
  static AddWorkspaceToSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get expectedProjectId => $_getSZ(1);
  @$pb.TagNumber(2)
  set expectedProjectId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedProjectId() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedProjectId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workspaceId => $_getSZ(2);
  @$pb.TagNumber(3)
  set workspaceId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkspaceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkspaceId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get expectedRevision => $_getI64(3);
  @$pb.TagNumber(4)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExpectedRevision() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpectedRevision() => $_clearField(4);
}

class AddWorkspaceToSessionResponse extends $pb.GeneratedMessage {
  factory AddWorkspaceToSessionResponse({
    ProjectSummary? project,
    $core.Iterable<$core.String>? addedRepoIds,
    $core.Iterable<$core.String>? existingRepoIds,
  }) {
    final result = AddWorkspaceToSessionResponse._();
    if (project != null) result.project = project;
    if (addedRepoIds != null) result.addedRepoIds.addAll(addedRepoIds);
    if (existingRepoIds != null) result.existingRepoIds.addAll(existingRepoIds);
    return result;
  }

  AddWorkspaceToSessionResponse._();

  factory AddWorkspaceToSessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddWorkspaceToSessionResponse()..mergeFromBuffer(data, registry);
  factory AddWorkspaceToSessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddWorkspaceToSessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddWorkspaceToSessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AddWorkspaceToSessionResponse.$_createMessage)
    ..aOM<ProjectSummary>(1, _omitFieldNames ? '' : 'project',
        subBuilder: ProjectSummary.$_createMessage)
    ..pPS(2, _omitFieldNames ? '' : 'addedRepoIds')
    ..pPS(3, _omitFieldNames ? '' : 'existingRepoIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddWorkspaceToSessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddWorkspaceToSessionResponse copyWith(
          void Function(AddWorkspaceToSessionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as AddWorkspaceToSessionResponse))
          as AddWorkspaceToSessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AddWorkspaceToSessionResponse() / AddWorkspaceToSessionResponse.new instead')
  static AddWorkspaceToSessionResponse create() =>
      AddWorkspaceToSessionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      AddWorkspaceToSessionResponse._();
  @$core.override
  AddWorkspaceToSessionResponse createEmptyInstance() =>
      AddWorkspaceToSessionResponse._();
  @$core.pragma('dart2js:noInline')
  static AddWorkspaceToSessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddWorkspaceToSessionResponse>(
          AddWorkspaceToSessionResponse.$_createMessage);
  static AddWorkspaceToSessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectSummary get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(ProjectSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  ProjectSummary ensureProject() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get addedRepoIds => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get existingRepoIds => $_getList(2);
}

class RepoGitMeta extends $pb.GeneratedMessage {
  factory RepoGitMeta({
    $core.bool? isGitRepo,
    $core.String? hostKind,
    $core.String? remoteOwner,
    $core.String? remoteRepo,
    $core.String? remoteWebUrl,
    $core.String? currentBranch,
  }) {
    final result = RepoGitMeta._();
    if (isGitRepo != null) result.isGitRepo = isGitRepo;
    if (hostKind != null) result.hostKind = hostKind;
    if (remoteOwner != null) result.remoteOwner = remoteOwner;
    if (remoteRepo != null) result.remoteRepo = remoteRepo;
    if (remoteWebUrl != null) result.remoteWebUrl = remoteWebUrl;
    if (currentBranch != null) result.currentBranch = currentBranch;
    return result;
  }

  RepoGitMeta._();

  factory RepoGitMeta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoGitMeta()..mergeFromBuffer(data, registry);
  factory RepoGitMeta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoGitMeta()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RepoGitMeta',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RepoGitMeta.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isGitRepo')
    ..aOS(2, _omitFieldNames ? '' : 'hostKind')
    ..aOS(3, _omitFieldNames ? '' : 'remoteOwner')
    ..aOS(4, _omitFieldNames ? '' : 'remoteRepo')
    ..aOS(5, _omitFieldNames ? '' : 'remoteWebUrl')
    ..aOS(6, _omitFieldNames ? '' : 'currentBranch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoGitMeta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoGitMeta copyWith(void Function(RepoGitMeta) updates) =>
      super.copyWith((message) => updates(message as RepoGitMeta))
          as RepoGitMeta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RepoGitMeta() / RepoGitMeta.new instead')
  static RepoGitMeta create() => RepoGitMeta._();
  static $pb.GeneratedMessage $_createMessage() => RepoGitMeta._();
  @$core.override
  RepoGitMeta createEmptyInstance() => RepoGitMeta._();
  @$core.pragma('dart2js:noInline')
  static RepoGitMeta getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RepoGitMeta>(
          RepoGitMeta.$_createMessage);
  static RepoGitMeta? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isGitRepo => $_getBF(0);
  @$pb.TagNumber(1)
  set isGitRepo($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsGitRepo() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsGitRepo() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get hostKind => $_getSZ(1);
  @$pb.TagNumber(2)
  set hostKind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHostKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearHostKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get remoteOwner => $_getSZ(2);
  @$pb.TagNumber(3)
  set remoteOwner($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRemoteOwner() => $_has(2);
  @$pb.TagNumber(3)
  void clearRemoteOwner() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get remoteRepo => $_getSZ(3);
  @$pb.TagNumber(4)
  set remoteRepo($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRemoteRepo() => $_has(3);
  @$pb.TagNumber(4)
  void clearRemoteRepo() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get remoteWebUrl => $_getSZ(4);
  @$pb.TagNumber(5)
  set remoteWebUrl($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRemoteWebUrl() => $_has(4);
  @$pb.TagNumber(5)
  void clearRemoteWebUrl() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get currentBranch => $_getSZ(5);
  @$pb.TagNumber(6)
  set currentBranch($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCurrentBranch() => $_has(5);
  @$pb.TagNumber(6)
  void clearCurrentBranch() => $_clearField(6);
}

class RepoContextFile extends $pb.GeneratedMessage {
  factory RepoContextFile({
    $core.String? name,
    $core.String? path,
    $fixnum.Int64? sizeBytes,
  }) {
    final result = RepoContextFile._();
    if (name != null) result.name = name;
    if (path != null) result.path = path;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    return result;
  }

  RepoContextFile._();

  factory RepoContextFile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoContextFile()..mergeFromBuffer(data, registry);
  factory RepoContextFile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoContextFile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RepoContextFile',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RepoContextFile.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'path')
    ..aInt64(3, _omitFieldNames ? '' : 'sizeBytes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoContextFile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoContextFile copyWith(void Function(RepoContextFile) updates) =>
      super.copyWith((message) => updates(message as RepoContextFile))
          as RepoContextFile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RepoContextFile() / RepoContextFile.new instead')
  static RepoContextFile create() => RepoContextFile._();
  static $pb.GeneratedMessage $_createMessage() => RepoContextFile._();
  @$core.override
  RepoContextFile createEmptyInstance() => RepoContextFile._();
  @$core.pragma('dart2js:noInline')
  static RepoContextFile getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RepoContextFile>(
          RepoContextFile.$_createMessage);
  static RepoContextFile? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get path => $_getSZ(1);
  @$pb.TagNumber(2)
  set path($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPath() => $_has(1);
  @$pb.TagNumber(2)
  void clearPath() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get sizeBytes => $_getI64(2);
  @$pb.TagNumber(3)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSizeBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearSizeBytes() => $_clearField(3);
}

class RepoTagRef extends $pb.GeneratedMessage {
  factory RepoTagRef({
    $core.String? tagId,
    $core.String? name,
    $core.String? icon,
    $core.String? colorToken,
  }) {
    final result = RepoTagRef._();
    if (tagId != null) result.tagId = tagId;
    if (name != null) result.name = name;
    if (icon != null) result.icon = icon;
    if (colorToken != null) result.colorToken = colorToken;
    return result;
  }

  RepoTagRef._();

  factory RepoTagRef.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoTagRef()..mergeFromBuffer(data, registry);
  factory RepoTagRef.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RepoTagRef()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RepoTagRef',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RepoTagRef.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tagId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..aOS(4, _omitFieldNames ? '' : 'colorToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoTagRef clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RepoTagRef copyWith(void Function(RepoTagRef) updates) =>
      super.copyWith((message) => updates(message as RepoTagRef)) as RepoTagRef;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RepoTagRef() / RepoTagRef.new instead')
  static RepoTagRef create() => RepoTagRef._();
  static $pb.GeneratedMessage $_createMessage() => RepoTagRef._();
  @$core.override
  RepoTagRef createEmptyInstance() => RepoTagRef._();
  @$core.pragma('dart2js:noInline')
  static RepoTagRef getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RepoTagRef>(RepoTagRef.$_createMessage);
  static RepoTagRef? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tagId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tagId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTagId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTagId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get colorToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set colorToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasColorToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearColorToken() => $_clearField(4);
}

class RegisteredRepo extends $pb.GeneratedMessage {
  factory RegisteredRepo({
    $core.String? repoId,
    $core.String? displayName,
    $core.String? originRootPath,
    $core.String? description,
    $core.Iterable<$core.String>? tags,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    $fixnum.Int64? revision,
    RepoGitMeta? gitMeta,
    $core.String? iconDataUrl,
    $core.String? iconSource,
    $core.Iterable<RepoTagRef>? tagRefs,
  }) {
    final result = RegisteredRepo._();
    if (repoId != null) result.repoId = repoId;
    if (displayName != null) result.displayName = displayName;
    if (originRootPath != null) result.originRootPath = originRootPath;
    if (description != null) result.description = description;
    if (tags != null) result.tags.addAll(tags);
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (revision != null) result.revision = revision;
    if (gitMeta != null) result.gitMeta = gitMeta;
    if (iconDataUrl != null) result.iconDataUrl = iconDataUrl;
    if (iconSource != null) result.iconSource = iconSource;
    if (tagRefs != null) result.tagRefs.addAll(tagRefs);
    return result;
  }

  RegisteredRepo._();

  factory RegisteredRepo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisteredRepo()..mergeFromBuffer(data, registry);
  factory RegisteredRepo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisteredRepo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisteredRepo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RegisteredRepo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'originRootPath')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..pPS(5, _omitFieldNames ? '' : 'tags')
    ..aInt64(6, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(7, _omitFieldNames ? '' : 'updatedUnixMs')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RepoGitMeta>(9, _omitFieldNames ? '' : 'gitMeta',
        subBuilder: RepoGitMeta.$_createMessage)
    ..aOS(10, _omitFieldNames ? '' : 'iconDataUrl')
    ..aOS(11, _omitFieldNames ? '' : 'iconSource')
    ..pPM<RepoTagRef>(12, _omitFieldNames ? '' : 'tagRefs',
        subBuilder: RepoTagRef.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisteredRepo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisteredRepo copyWith(void Function(RegisteredRepo) updates) =>
      super.copyWith((message) => updates(message as RegisteredRepo))
          as RegisteredRepo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RegisteredRepo() / RegisteredRepo.new instead')
  static RegisteredRepo create() => RegisteredRepo._();
  static $pb.GeneratedMessage $_createMessage() => RegisteredRepo._();
  @$core.override
  RegisteredRepo createEmptyInstance() => RegisteredRepo._();
  @$core.pragma('dart2js:noInline')
  static RegisteredRepo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RegisteredRepo>(
          RegisteredRepo.$_createMessage);
  static RegisteredRepo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get originRootPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set originRootPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOriginRootPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearOriginRootPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get tags => $_getList(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get createdUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedUnixMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get updatedUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUpdatedUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdatedUnixMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get revision => $_getI64(7);
  @$pb.TagNumber(8)
  set revision($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRevision() => $_has(7);
  @$pb.TagNumber(8)
  void clearRevision() => $_clearField(8);

  @$pb.TagNumber(9)
  RepoGitMeta get gitMeta => $_getN(8);
  @$pb.TagNumber(9)
  set gitMeta(RepoGitMeta value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasGitMeta() => $_has(8);
  @$pb.TagNumber(9)
  void clearGitMeta() => $_clearField(9);
  @$pb.TagNumber(9)
  RepoGitMeta ensureGitMeta() => $_ensure(8);

  @$pb.TagNumber(10)
  $core.String get iconDataUrl => $_getSZ(9);
  @$pb.TagNumber(10)
  set iconDataUrl($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasIconDataUrl() => $_has(9);
  @$pb.TagNumber(10)
  void clearIconDataUrl() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get iconSource => $_getSZ(10);
  @$pb.TagNumber(11)
  set iconSource($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasIconSource() => $_has(10);
  @$pb.TagNumber(11)
  void clearIconSource() => $_clearField(11);

  @$pb.TagNumber(12)
  $pb.PbList<RepoTagRef> get tagRefs => $_getList(11);
}

class InspectRegisteredRepoRequest extends $pb.GeneratedMessage {
  factory InspectRegisteredRepoRequest({
    $core.String? repoId,
    $core.bool? refreshIcon,
  }) {
    final result = InspectRegisteredRepoRequest._();
    if (repoId != null) result.repoId = repoId;
    if (refreshIcon != null) result.refreshIcon = refreshIcon;
    return result;
  }

  InspectRegisteredRepoRequest._();

  factory InspectRegisteredRepoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectRegisteredRepoRequest()..mergeFromBuffer(data, registry);
  factory InspectRegisteredRepoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectRegisteredRepoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InspectRegisteredRepoRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InspectRegisteredRepoRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..aOB(2, _omitFieldNames ? '' : 'refreshIcon')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectRegisteredRepoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectRegisteredRepoRequest copyWith(
          void Function(InspectRegisteredRepoRequest) updates) =>
      super.copyWith(
              (message) => updates(message as InspectRegisteredRepoRequest))
          as InspectRegisteredRepoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InspectRegisteredRepoRequest() / InspectRegisteredRepoRequest.new instead')
  static InspectRegisteredRepoRequest create() =>
      InspectRegisteredRepoRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      InspectRegisteredRepoRequest._();
  @$core.override
  InspectRegisteredRepoRequest createEmptyInstance() =>
      InspectRegisteredRepoRequest._();
  @$core.pragma('dart2js:noInline')
  static InspectRegisteredRepoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InspectRegisteredRepoRequest>(
          InspectRegisteredRepoRequest.$_createMessage);
  static InspectRegisteredRepoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get refreshIcon => $_getBF(1);
  @$pb.TagNumber(2)
  set refreshIcon($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRefreshIcon() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefreshIcon() => $_clearField(2);
}

class InspectRegisteredRepoResponse extends $pb.GeneratedMessage {
  factory InspectRegisteredRepoResponse({
    RegisteredRepo? repo,
    $core.bool? pathExists,
    $core.Iterable<RepoContextFile>? ruleFiles,
    $core.Iterable<$core.String>? projectSkills,
  }) {
    final result = InspectRegisteredRepoResponse._();
    if (repo != null) result.repo = repo;
    if (pathExists != null) result.pathExists = pathExists;
    if (ruleFiles != null) result.ruleFiles.addAll(ruleFiles);
    if (projectSkills != null) result.projectSkills.addAll(projectSkills);
    return result;
  }

  InspectRegisteredRepoResponse._();

  factory InspectRegisteredRepoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectRegisteredRepoResponse()..mergeFromBuffer(data, registry);
  factory InspectRegisteredRepoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectRegisteredRepoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InspectRegisteredRepoResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InspectRegisteredRepoResponse.$_createMessage)
    ..aOM<RegisteredRepo>(1, _omitFieldNames ? '' : 'repo',
        subBuilder: RegisteredRepo.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'pathExists')
    ..pPM<RepoContextFile>(3, _omitFieldNames ? '' : 'ruleFiles',
        subBuilder: RepoContextFile.$_createMessage)
    ..pPS(4, _omitFieldNames ? '' : 'projectSkills')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectRegisteredRepoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectRegisteredRepoResponse copyWith(
          void Function(InspectRegisteredRepoResponse) updates) =>
      super.copyWith(
              (message) => updates(message as InspectRegisteredRepoResponse))
          as InspectRegisteredRepoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InspectRegisteredRepoResponse() / InspectRegisteredRepoResponse.new instead')
  static InspectRegisteredRepoResponse create() =>
      InspectRegisteredRepoResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      InspectRegisteredRepoResponse._();
  @$core.override
  InspectRegisteredRepoResponse createEmptyInstance() =>
      InspectRegisteredRepoResponse._();
  @$core.pragma('dart2js:noInline')
  static InspectRegisteredRepoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InspectRegisteredRepoResponse>(
          InspectRegisteredRepoResponse.$_createMessage);
  static InspectRegisteredRepoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  RegisteredRepo get repo => $_getN(0);
  @$pb.TagNumber(1)
  set repo(RegisteredRepo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRepo() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepo() => $_clearField(1);
  @$pb.TagNumber(1)
  RegisteredRepo ensureRepo() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get pathExists => $_getBF(1);
  @$pb.TagNumber(2)
  set pathExists($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPathExists() => $_has(1);
  @$pb.TagNumber(2)
  void clearPathExists() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<RepoContextFile> get ruleFiles => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get projectSkills => $_getList(3);
}

class ProjectMount extends $pb.GeneratedMessage {
  factory ProjectMount({
    $core.String? mountId,
    $core.String? repoId,
    $core.String? mountAlias,
    $core.String? originRootPath,
    $core.String? activeTargetPath,
    $core.String? activeWorktreeBranch,
    $core.String? status,
    $core.bool? isWorktree,
    $core.int? sortOrder,
  }) {
    final result = ProjectMount._();
    if (mountId != null) result.mountId = mountId;
    if (repoId != null) result.repoId = repoId;
    if (mountAlias != null) result.mountAlias = mountAlias;
    if (originRootPath != null) result.originRootPath = originRootPath;
    if (activeTargetPath != null) result.activeTargetPath = activeTargetPath;
    if (activeWorktreeBranch != null)
      result.activeWorktreeBranch = activeWorktreeBranch;
    if (status != null) result.status = status;
    if (isWorktree != null) result.isWorktree = isWorktree;
    if (sortOrder != null) result.sortOrder = sortOrder;
    return result;
  }

  ProjectMount._();

  factory ProjectMount.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectMount()..mergeFromBuffer(data, registry);
  factory ProjectMount.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectMount()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectMount',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ProjectMount.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'mountId')
    ..aOS(2, _omitFieldNames ? '' : 'repoId')
    ..aOS(3, _omitFieldNames ? '' : 'mountAlias')
    ..aOS(4, _omitFieldNames ? '' : 'originRootPath')
    ..aOS(5, _omitFieldNames ? '' : 'activeTargetPath')
    ..aOS(6, _omitFieldNames ? '' : 'activeWorktreeBranch')
    ..aOS(7, _omitFieldNames ? '' : 'status')
    ..aOB(8, _omitFieldNames ? '' : 'isWorktree')
    ..aI(9, _omitFieldNames ? '' : 'sortOrder')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectMount clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectMount copyWith(void Function(ProjectMount) updates) =>
      super.copyWith((message) => updates(message as ProjectMount))
          as ProjectMount;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProjectMount() / ProjectMount.new instead')
  static ProjectMount create() => ProjectMount._();
  static $pb.GeneratedMessage $_createMessage() => ProjectMount._();
  @$core.override
  ProjectMount createEmptyInstance() => ProjectMount._();
  @$core.pragma('dart2js:noInline')
  static ProjectMount getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProjectMount>(
          ProjectMount.$_createMessage);
  static ProjectMount? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mountId => $_getSZ(0);
  @$pb.TagNumber(1)
  set mountId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMountId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMountId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get repoId => $_getSZ(1);
  @$pb.TagNumber(2)
  set repoId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRepoId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRepoId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get mountAlias => $_getSZ(2);
  @$pb.TagNumber(3)
  set mountAlias($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMountAlias() => $_has(2);
  @$pb.TagNumber(3)
  void clearMountAlias() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get originRootPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set originRootPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOriginRootPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearOriginRootPath() => $_clearField(4);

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
  $core.String get status => $_getSZ(6);
  @$pb.TagNumber(7)
  set status($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isWorktree => $_getBF(7);
  @$pb.TagNumber(8)
  set isWorktree($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsWorktree() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsWorktree() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get sortOrder => $_getIZ(8);
  @$pb.TagNumber(9)
  set sortOrder($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSortOrder() => $_has(8);
  @$pb.TagNumber(9)
  void clearSortOrder() => $_clearField(9);
}

class ProjectSummary extends $pb.GeneratedMessage {
  factory ProjectSummary({
    $core.String? projectId,
    $core.String? projectHash,
    $core.String? displayName,
    $core.String? layoutMode,
    $core.String? projectionDir,
    $core.Iterable<ProjectMount>? mounts,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    $fixnum.Int64? archivedUnixMs,
  }) {
    final result = ProjectSummary._();
    if (projectId != null) result.projectId = projectId;
    if (projectHash != null) result.projectHash = projectHash;
    if (displayName != null) result.displayName = displayName;
    if (layoutMode != null) result.layoutMode = layoutMode;
    if (projectionDir != null) result.projectionDir = projectionDir;
    if (mounts != null) result.mounts.addAll(mounts);
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (archivedUnixMs != null) result.archivedUnixMs = archivedUnixMs;
    return result;
  }

  ProjectSummary._();

  factory ProjectSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectSummary()..mergeFromBuffer(data, registry);
  factory ProjectSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProjectSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ProjectSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'projectHash')
    ..aOS(3, _omitFieldNames ? '' : 'displayName')
    ..aOS(4, _omitFieldNames ? '' : 'layoutMode')
    ..aOS(5, _omitFieldNames ? '' : 'projectionDir')
    ..pPM<ProjectMount>(6, _omitFieldNames ? '' : 'mounts',
        subBuilder: ProjectMount.$_createMessage)
    ..aInt64(7, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(8, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aInt64(9, _omitFieldNames ? '' : 'archivedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectSummary copyWith(void Function(ProjectSummary) updates) =>
      super.copyWith((message) => updates(message as ProjectSummary))
          as ProjectSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProjectSummary() / ProjectSummary.new instead')
  static ProjectSummary create() => ProjectSummary._();
  static $pb.GeneratedMessage $_createMessage() => ProjectSummary._();
  @$core.override
  ProjectSummary createEmptyInstance() => ProjectSummary._();
  @$core.pragma('dart2js:noInline')
  static ProjectSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProjectSummary>(
          ProjectSummary.$_createMessage);
  static ProjectSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get projectHash => $_getSZ(1);
  @$pb.TagNumber(2)
  set projectHash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProjectHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearProjectHash() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get displayName => $_getSZ(2);
  @$pb.TagNumber(3)
  set displayName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDisplayName() => $_has(2);
  @$pb.TagNumber(3)
  void clearDisplayName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get layoutMode => $_getSZ(3);
  @$pb.TagNumber(4)
  set layoutMode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLayoutMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearLayoutMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get projectionDir => $_getSZ(4);
  @$pb.TagNumber(5)
  set projectionDir($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProjectionDir() => $_has(4);
  @$pb.TagNumber(5)
  void clearProjectionDir() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<ProjectMount> get mounts => $_getList(5);

  @$pb.TagNumber(7)
  $fixnum.Int64 get createdUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedUnixMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get updatedUnixMs => $_getI64(7);
  @$pb.TagNumber(8)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasUpdatedUnixMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearUpdatedUnixMs() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get archivedUnixMs => $_getI64(8);
  @$pb.TagNumber(9)
  set archivedUnixMs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasArchivedUnixMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearArchivedUnixMs() => $_clearField(9);
}

class RegisterRepoRequest extends $pb.GeneratedMessage {
  factory RegisterRepoRequest({
    $core.String? originRootPath,
    $core.String? displayName,
    $core.String? description,
    $core.Iterable<$core.String>? tags,
    $core.bool? generateDescription,
    $core.Iterable<$core.String>? tagIds,
  }) {
    final result = RegisterRepoRequest._();
    if (originRootPath != null) result.originRootPath = originRootPath;
    if (displayName != null) result.displayName = displayName;
    if (description != null) result.description = description;
    if (tags != null) result.tags.addAll(tags);
    if (generateDescription != null)
      result.generateDescription = generateDescription;
    if (tagIds != null) result.tagIds.addAll(tagIds);
    return result;
  }

  RegisterRepoRequest._();

  factory RegisterRepoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterRepoRequest()..mergeFromBuffer(data, registry);
  factory RegisterRepoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterRepoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterRepoRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RegisterRepoRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'originRootPath')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..pPS(4, _omitFieldNames ? '' : 'tags')
    ..aOB(5, _omitFieldNames ? '' : 'generateDescription')
    ..pPS(6, _omitFieldNames ? '' : 'tagIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterRepoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterRepoRequest copyWith(void Function(RegisterRepoRequest) updates) =>
      super.copyWith((message) => updates(message as RegisterRepoRequest))
          as RegisterRepoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use RegisterRepoRequest() / RegisterRepoRequest.new instead')
  static RegisterRepoRequest create() => RegisterRepoRequest._();
  static $pb.GeneratedMessage $_createMessage() => RegisterRepoRequest._();
  @$core.override
  RegisterRepoRequest createEmptyInstance() => RegisterRepoRequest._();
  @$core.pragma('dart2js:noInline')
  static RegisterRepoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegisterRepoRequest>(
          RegisterRepoRequest.$_createMessage);
  static RegisterRepoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get originRootPath => $_getSZ(0);
  @$pb.TagNumber(1)
  set originRootPath($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOriginRootPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearOriginRootPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get tags => $_getList(3);

  @$pb.TagNumber(5)
  $core.bool get generateDescription => $_getBF(4);
  @$pb.TagNumber(5)
  set generateDescription($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGenerateDescription() => $_has(4);
  @$pb.TagNumber(5)
  void clearGenerateDescription() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get tagIds => $_getList(5);
}

class RegisterRepoResponse extends $pb.GeneratedMessage {
  factory RegisterRepoResponse({
    RegisteredRepo? repo,
    $core.bool? descriptionPending,
  }) {
    final result = RegisterRepoResponse._();
    if (repo != null) result.repo = repo;
    if (descriptionPending != null)
      result.descriptionPending = descriptionPending;
    return result;
  }

  RegisterRepoResponse._();

  factory RegisterRepoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterRepoResponse()..mergeFromBuffer(data, registry);
  factory RegisterRepoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterRepoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterRepoResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RegisterRepoResponse.$_createMessage)
    ..aOM<RegisteredRepo>(1, _omitFieldNames ? '' : 'repo',
        subBuilder: RegisteredRepo.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'descriptionPending')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterRepoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterRepoResponse copyWith(void Function(RegisterRepoResponse) updates) =>
      super.copyWith((message) => updates(message as RegisterRepoResponse))
          as RegisterRepoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegisterRepoResponse() / RegisterRepoResponse.new instead')
  static RegisterRepoResponse create() => RegisterRepoResponse._();
  static $pb.GeneratedMessage $_createMessage() => RegisterRepoResponse._();
  @$core.override
  RegisterRepoResponse createEmptyInstance() => RegisterRepoResponse._();
  @$core.pragma('dart2js:noInline')
  static RegisterRepoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegisterRepoResponse>(
          RegisterRepoResponse.$_createMessage);
  static RegisterRepoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  RegisteredRepo get repo => $_getN(0);
  @$pb.TagNumber(1)
  set repo(RegisteredRepo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRepo() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepo() => $_clearField(1);
  @$pb.TagNumber(1)
  RegisteredRepo ensureRepo() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get descriptionPending => $_getBF(1);
  @$pb.TagNumber(2)
  set descriptionPending($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescriptionPending() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescriptionPending() => $_clearField(2);
}

class SuggestRepoNameRequest extends $pb.GeneratedMessage {
  factory SuggestRepoNameRequest({
    $core.String? repoId,
  }) {
    final result = SuggestRepoNameRequest._();
    if (repoId != null) result.repoId = repoId;
    return result;
  }

  SuggestRepoNameRequest._();

  factory SuggestRepoNameRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestRepoNameRequest()..mergeFromBuffer(data, registry);
  factory SuggestRepoNameRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestRepoNameRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestRepoNameRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestRepoNameRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestRepoNameRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestRepoNameRequest copyWith(
          void Function(SuggestRepoNameRequest) updates) =>
      super.copyWith((message) => updates(message as SuggestRepoNameRequest))
          as SuggestRepoNameRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestRepoNameRequest() / SuggestRepoNameRequest.new instead')
  static SuggestRepoNameRequest create() => SuggestRepoNameRequest._();
  static $pb.GeneratedMessage $_createMessage() => SuggestRepoNameRequest._();
  @$core.override
  SuggestRepoNameRequest createEmptyInstance() => SuggestRepoNameRequest._();
  @$core.pragma('dart2js:noInline')
  static SuggestRepoNameRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestRepoNameRequest>(
          SuggestRepoNameRequest.$_createMessage);
  static SuggestRepoNameRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);
}

class SuggestRepoNameResponse extends $pb.GeneratedMessage {
  factory SuggestRepoNameResponse({
    $core.String? suggestedName,
    $fixnum.Int64? revision,
  }) {
    final result = SuggestRepoNameResponse._();
    if (suggestedName != null) result.suggestedName = suggestedName;
    if (revision != null) result.revision = revision;
    return result;
  }

  SuggestRepoNameResponse._();

  factory SuggestRepoNameResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestRepoNameResponse()..mergeFromBuffer(data, registry);
  factory SuggestRepoNameResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestRepoNameResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestRepoNameResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestRepoNameResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'suggestedName')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestRepoNameResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestRepoNameResponse copyWith(
          void Function(SuggestRepoNameResponse) updates) =>
      super.copyWith((message) => updates(message as SuggestRepoNameResponse))
          as SuggestRepoNameResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestRepoNameResponse() / SuggestRepoNameResponse.new instead')
  static SuggestRepoNameResponse create() => SuggestRepoNameResponse._();
  static $pb.GeneratedMessage $_createMessage() => SuggestRepoNameResponse._();
  @$core.override
  SuggestRepoNameResponse createEmptyInstance() => SuggestRepoNameResponse._();
  @$core.pragma('dart2js:noInline')
  static SuggestRepoNameResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestRepoNameResponse>(
          SuggestRepoNameResponse.$_createMessage);
  static SuggestRepoNameResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get suggestedName => $_getSZ(0);
  @$pb.TagNumber(1)
  set suggestedName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSuggestedName() => $_has(0);
  @$pb.TagNumber(1)
  void clearSuggestedName() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);
}

class ApplyRepoNameRequest extends $pb.GeneratedMessage {
  factory ApplyRepoNameRequest({
    $core.String? repoId,
    $fixnum.Int64? expectedRevision,
    $core.String? displayName,
    $core.String? proposalId,
  }) {
    final result = ApplyRepoNameRequest._();
    if (repoId != null) result.repoId = repoId;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    if (displayName != null) result.displayName = displayName;
    if (proposalId != null) result.proposalId = proposalId;
    return result;
  }

  ApplyRepoNameRequest._();

  factory ApplyRepoNameRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApplyRepoNameRequest()..mergeFromBuffer(data, registry);
  factory ApplyRepoNameRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApplyRepoNameRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApplyRepoNameRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ApplyRepoNameRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'displayName')
    ..aOS(4, _omitFieldNames ? '' : 'proposalId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyRepoNameRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyRepoNameRequest copyWith(void Function(ApplyRepoNameRequest) updates) =>
      super.copyWith((message) => updates(message as ApplyRepoNameRequest))
          as ApplyRepoNameRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ApplyRepoNameRequest() / ApplyRepoNameRequest.new instead')
  static ApplyRepoNameRequest create() => ApplyRepoNameRequest._();
  static $pb.GeneratedMessage $_createMessage() => ApplyRepoNameRequest._();
  @$core.override
  ApplyRepoNameRequest createEmptyInstance() => ApplyRepoNameRequest._();
  @$core.pragma('dart2js:noInline')
  static ApplyRepoNameRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApplyRepoNameRequest>(
          ApplyRepoNameRequest.$_createMessage);
  static ApplyRepoNameRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expectedRevision => $_getI64(1);
  @$pb.TagNumber(2)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedRevision() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get displayName => $_getSZ(2);
  @$pb.TagNumber(3)
  set displayName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDisplayName() => $_has(2);
  @$pb.TagNumber(3)
  void clearDisplayName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get proposalId => $_getSZ(3);
  @$pb.TagNumber(4)
  set proposalId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProposalId() => $_has(3);
  @$pb.TagNumber(4)
  void clearProposalId() => $_clearField(4);
}

class ApplyRepoNameResponse extends $pb.GeneratedMessage {
  factory ApplyRepoNameResponse({
    RegisteredRepo? repo,
  }) {
    final result = ApplyRepoNameResponse._();
    if (repo != null) result.repo = repo;
    return result;
  }

  ApplyRepoNameResponse._();

  factory ApplyRepoNameResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApplyRepoNameResponse()..mergeFromBuffer(data, registry);
  factory ApplyRepoNameResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApplyRepoNameResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApplyRepoNameResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ApplyRepoNameResponse.$_createMessage)
    ..aOM<RegisteredRepo>(1, _omitFieldNames ? '' : 'repo',
        subBuilder: RegisteredRepo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyRepoNameResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyRepoNameResponse copyWith(
          void Function(ApplyRepoNameResponse) updates) =>
      super.copyWith((message) => updates(message as ApplyRepoNameResponse))
          as ApplyRepoNameResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ApplyRepoNameResponse() / ApplyRepoNameResponse.new instead')
  static ApplyRepoNameResponse create() => ApplyRepoNameResponse._();
  static $pb.GeneratedMessage $_createMessage() => ApplyRepoNameResponse._();
  @$core.override
  ApplyRepoNameResponse createEmptyInstance() => ApplyRepoNameResponse._();
  @$core.pragma('dart2js:noInline')
  static ApplyRepoNameResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApplyRepoNameResponse>(
          ApplyRepoNameResponse.$_createMessage);
  static ApplyRepoNameResponse? _defaultInstance;

  @$pb.TagNumber(1)
  RegisteredRepo get repo => $_getN(0);
  @$pb.TagNumber(1)
  set repo(RegisteredRepo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRepo() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepo() => $_clearField(1);
  @$pb.TagNumber(1)
  RegisteredRepo ensureRepo() => $_ensure(0);
}

class ListRegisteredReposRequest extends $pb.GeneratedMessage {
  factory ListRegisteredReposRequest({
    $core.String? query,
  }) {
    final result = ListRegisteredReposRequest._();
    if (query != null) result.query = query;
    return result;
  }

  ListRegisteredReposRequest._();

  factory ListRegisteredReposRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRegisteredReposRequest()..mergeFromBuffer(data, registry);
  factory ListRegisteredReposRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRegisteredReposRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListRegisteredReposRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListRegisteredReposRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRegisteredReposRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRegisteredReposRequest copyWith(
          void Function(ListRegisteredReposRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListRegisteredReposRequest))
          as ListRegisteredReposRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListRegisteredReposRequest() / ListRegisteredReposRequest.new instead')
  static ListRegisteredReposRequest create() => ListRegisteredReposRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListRegisteredReposRequest._();
  @$core.override
  ListRegisteredReposRequest createEmptyInstance() =>
      ListRegisteredReposRequest._();
  @$core.pragma('dart2js:noInline')
  static ListRegisteredReposRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListRegisteredReposRequest>(
          ListRegisteredReposRequest.$_createMessage);
  static ListRegisteredReposRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => $_clearField(1);
}

class ListRegisteredReposResponse extends $pb.GeneratedMessage {
  factory ListRegisteredReposResponse({
    $core.Iterable<RegisteredRepo>? repos,
  }) {
    final result = ListRegisteredReposResponse._();
    if (repos != null) result.repos.addAll(repos);
    return result;
  }

  ListRegisteredReposResponse._();

  factory ListRegisteredReposResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRegisteredReposResponse()..mergeFromBuffer(data, registry);
  factory ListRegisteredReposResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRegisteredReposResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListRegisteredReposResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListRegisteredReposResponse.$_createMessage)
    ..pPM<RegisteredRepo>(1, _omitFieldNames ? '' : 'repos',
        subBuilder: RegisteredRepo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRegisteredReposResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRegisteredReposResponse copyWith(
          void Function(ListRegisteredReposResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListRegisteredReposResponse))
          as ListRegisteredReposResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListRegisteredReposResponse() / ListRegisteredReposResponse.new instead')
  static ListRegisteredReposResponse create() =>
      ListRegisteredReposResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListRegisteredReposResponse._();
  @$core.override
  ListRegisteredReposResponse createEmptyInstance() =>
      ListRegisteredReposResponse._();
  @$core.pragma('dart2js:noInline')
  static ListRegisteredReposResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListRegisteredReposResponse>(
          ListRegisteredReposResponse.$_createMessage);
  static ListRegisteredReposResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<RegisteredRepo> get repos => $_getList(0);
}

class UpdateRegisteredRepoRequest extends $pb.GeneratedMessage {
  factory UpdateRegisteredRepoRequest({
    $core.String? repoId,
    $core.String? displayName,
    $core.String? originRootPath,
    $core.String? description,
    $core.Iterable<$core.String>? tags,
    $core.bool? updateTags,
    $fixnum.Int64? expectedRevision,
    $core.Iterable<$core.String>? tagIds,
    $core.bool? updateTagIds,
  }) {
    final result = UpdateRegisteredRepoRequest._();
    if (repoId != null) result.repoId = repoId;
    if (displayName != null) result.displayName = displayName;
    if (originRootPath != null) result.originRootPath = originRootPath;
    if (description != null) result.description = description;
    if (tags != null) result.tags.addAll(tags);
    if (updateTags != null) result.updateTags = updateTags;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    if (tagIds != null) result.tagIds.addAll(tagIds);
    if (updateTagIds != null) result.updateTagIds = updateTagIds;
    return result;
  }

  UpdateRegisteredRepoRequest._();

  factory UpdateRegisteredRepoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateRegisteredRepoRequest()..mergeFromBuffer(data, registry);
  factory UpdateRegisteredRepoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateRegisteredRepoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateRegisteredRepoRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateRegisteredRepoRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'originRootPath')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..pPS(5, _omitFieldNames ? '' : 'tags')
    ..aOB(6, _omitFieldNames ? '' : 'updateTags')
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPS(8, _omitFieldNames ? '' : 'tagIds')
    ..aOB(9, _omitFieldNames ? '' : 'updateTagIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateRegisteredRepoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateRegisteredRepoRequest copyWith(
          void Function(UpdateRegisteredRepoRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateRegisteredRepoRequest))
          as UpdateRegisteredRepoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateRegisteredRepoRequest() / UpdateRegisteredRepoRequest.new instead')
  static UpdateRegisteredRepoRequest create() =>
      UpdateRegisteredRepoRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateRegisteredRepoRequest._();
  @$core.override
  UpdateRegisteredRepoRequest createEmptyInstance() =>
      UpdateRegisteredRepoRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateRegisteredRepoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateRegisteredRepoRequest>(
          UpdateRegisteredRepoRequest.$_createMessage);
  static UpdateRegisteredRepoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get originRootPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set originRootPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOriginRootPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearOriginRootPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get tags => $_getList(4);

  @$pb.TagNumber(6)
  $core.bool get updateTags => $_getBF(5);
  @$pb.TagNumber(6)
  set updateTags($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUpdateTags() => $_has(5);
  @$pb.TagNumber(6)
  void clearUpdateTags() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get expectedRevision => $_getI64(6);
  @$pb.TagNumber(7)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExpectedRevision() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpectedRevision() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get tagIds => $_getList(7);

  @$pb.TagNumber(9)
  $core.bool get updateTagIds => $_getBF(8);
  @$pb.TagNumber(9)
  set updateTagIds($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasUpdateTagIds() => $_has(8);
  @$pb.TagNumber(9)
  void clearUpdateTagIds() => $_clearField(9);
}

class UpdateRegisteredRepoResponse extends $pb.GeneratedMessage {
  factory UpdateRegisteredRepoResponse({
    RegisteredRepo? repo,
  }) {
    final result = UpdateRegisteredRepoResponse._();
    if (repo != null) result.repo = repo;
    return result;
  }

  UpdateRegisteredRepoResponse._();

  factory UpdateRegisteredRepoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateRegisteredRepoResponse()..mergeFromBuffer(data, registry);
  factory UpdateRegisteredRepoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateRegisteredRepoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateRegisteredRepoResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateRegisteredRepoResponse.$_createMessage)
    ..aOM<RegisteredRepo>(1, _omitFieldNames ? '' : 'repo',
        subBuilder: RegisteredRepo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateRegisteredRepoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateRegisteredRepoResponse copyWith(
          void Function(UpdateRegisteredRepoResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateRegisteredRepoResponse))
          as UpdateRegisteredRepoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateRegisteredRepoResponse() / UpdateRegisteredRepoResponse.new instead')
  static UpdateRegisteredRepoResponse create() =>
      UpdateRegisteredRepoResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateRegisteredRepoResponse._();
  @$core.override
  UpdateRegisteredRepoResponse createEmptyInstance() =>
      UpdateRegisteredRepoResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateRegisteredRepoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateRegisteredRepoResponse>(
          UpdateRegisteredRepoResponse.$_createMessage);
  static UpdateRegisteredRepoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  RegisteredRepo get repo => $_getN(0);
  @$pb.TagNumber(1)
  set repo(RegisteredRepo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRepo() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepo() => $_clearField(1);
  @$pb.TagNumber(1)
  RegisteredRepo ensureRepo() => $_ensure(0);
}

class BatchUpdateRepoTagsRequest extends $pb.GeneratedMessage {
  factory BatchUpdateRepoTagsRequest({
    $core.Iterable<$core.String>? repoIds,
    $core.Iterable<$core.String>? addTagIds,
    $core.Iterable<$core.String>? removeTagIds,
  }) {
    final result = BatchUpdateRepoTagsRequest._();
    if (repoIds != null) result.repoIds.addAll(repoIds);
    if (addTagIds != null) result.addTagIds.addAll(addTagIds);
    if (removeTagIds != null) result.removeTagIds.addAll(removeTagIds);
    return result;
  }

  BatchUpdateRepoTagsRequest._();

  factory BatchUpdateRepoTagsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchUpdateRepoTagsRequest()..mergeFromBuffer(data, registry);
  factory BatchUpdateRepoTagsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchUpdateRepoTagsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchUpdateRepoTagsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BatchUpdateRepoTagsRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'repoIds')
    ..pPS(2, _omitFieldNames ? '' : 'addTagIds')
    ..pPS(3, _omitFieldNames ? '' : 'removeTagIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchUpdateRepoTagsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchUpdateRepoTagsRequest copyWith(
          void Function(BatchUpdateRepoTagsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as BatchUpdateRepoTagsRequest))
          as BatchUpdateRepoTagsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BatchUpdateRepoTagsRequest() / BatchUpdateRepoTagsRequest.new instead')
  static BatchUpdateRepoTagsRequest create() => BatchUpdateRepoTagsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      BatchUpdateRepoTagsRequest._();
  @$core.override
  BatchUpdateRepoTagsRequest createEmptyInstance() =>
      BatchUpdateRepoTagsRequest._();
  @$core.pragma('dart2js:noInline')
  static BatchUpdateRepoTagsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchUpdateRepoTagsRequest>(
          BatchUpdateRepoTagsRequest.$_createMessage);
  static BatchUpdateRepoTagsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get repoIds => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get addTagIds => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get removeTagIds => $_getList(2);
}

class BatchUpdateRepoTagsResponse extends $pb.GeneratedMessage {
  factory BatchUpdateRepoTagsResponse({
    $core.int? updatedCount,
    $core.int? skippedLimitCount,
  }) {
    final result = BatchUpdateRepoTagsResponse._();
    if (updatedCount != null) result.updatedCount = updatedCount;
    if (skippedLimitCount != null) result.skippedLimitCount = skippedLimitCount;
    return result;
  }

  BatchUpdateRepoTagsResponse._();

  factory BatchUpdateRepoTagsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchUpdateRepoTagsResponse()..mergeFromBuffer(data, registry);
  factory BatchUpdateRepoTagsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchUpdateRepoTagsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchUpdateRepoTagsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BatchUpdateRepoTagsResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'updatedCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'skippedLimitCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchUpdateRepoTagsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchUpdateRepoTagsResponse copyWith(
          void Function(BatchUpdateRepoTagsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as BatchUpdateRepoTagsResponse))
          as BatchUpdateRepoTagsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BatchUpdateRepoTagsResponse() / BatchUpdateRepoTagsResponse.new instead')
  static BatchUpdateRepoTagsResponse create() =>
      BatchUpdateRepoTagsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      BatchUpdateRepoTagsResponse._();
  @$core.override
  BatchUpdateRepoTagsResponse createEmptyInstance() =>
      BatchUpdateRepoTagsResponse._();
  @$core.pragma('dart2js:noInline')
  static BatchUpdateRepoTagsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchUpdateRepoTagsResponse>(
          BatchUpdateRepoTagsResponse.$_createMessage);
  static BatchUpdateRepoTagsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get updatedCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set updatedCount($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUpdatedCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearUpdatedCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get skippedLimitCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set skippedLimitCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSkippedLimitCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearSkippedLimitCount() => $_clearField(2);
}

class UnregisterRepoRequest extends $pb.GeneratedMessage {
  factory UnregisterRepoRequest({
    $core.String? repoId,
  }) {
    final result = UnregisterRepoRequest._();
    if (repoId != null) result.repoId = repoId;
    return result;
  }

  UnregisterRepoRequest._();

  factory UnregisterRepoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnregisterRepoRequest()..mergeFromBuffer(data, registry);
  factory UnregisterRepoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnregisterRepoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnregisterRepoRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UnregisterRepoRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnregisterRepoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnregisterRepoRequest copyWith(
          void Function(UnregisterRepoRequest) updates) =>
      super.copyWith((message) => updates(message as UnregisterRepoRequest))
          as UnregisterRepoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UnregisterRepoRequest() / UnregisterRepoRequest.new instead')
  static UnregisterRepoRequest create() => UnregisterRepoRequest._();
  static $pb.GeneratedMessage $_createMessage() => UnregisterRepoRequest._();
  @$core.override
  UnregisterRepoRequest createEmptyInstance() => UnregisterRepoRequest._();
  @$core.pragma('dart2js:noInline')
  static UnregisterRepoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnregisterRepoRequest>(
          UnregisterRepoRequest.$_createMessage);
  static UnregisterRepoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);
}

class UnregisterRepoResponse extends $pb.GeneratedMessage {
  factory UnregisterRepoResponse({
    $core.bool? removed,
  }) {
    final result = UnregisterRepoResponse._();
    if (removed != null) result.removed = removed;
    return result;
  }

  UnregisterRepoResponse._();

  factory UnregisterRepoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnregisterRepoResponse()..mergeFromBuffer(data, registry);
  factory UnregisterRepoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnregisterRepoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnregisterRepoResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UnregisterRepoResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'removed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnregisterRepoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnregisterRepoResponse copyWith(
          void Function(UnregisterRepoResponse) updates) =>
      super.copyWith((message) => updates(message as UnregisterRepoResponse))
          as UnregisterRepoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UnregisterRepoResponse() / UnregisterRepoResponse.new instead')
  static UnregisterRepoResponse create() => UnregisterRepoResponse._();
  static $pb.GeneratedMessage $_createMessage() => UnregisterRepoResponse._();
  @$core.override
  UnregisterRepoResponse createEmptyInstance() => UnregisterRepoResponse._();
  @$core.pragma('dart2js:noInline')
  static UnregisterRepoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnregisterRepoResponse>(
          UnregisterRepoResponse.$_createMessage);
  static UnregisterRepoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get removed => $_getBF(0);
  @$pb.TagNumber(1)
  set removed($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRemoved() => $_has(0);
  @$pb.TagNumber(1)
  void clearRemoved() => $_clearField(1);
}

class CreateProjectRequest extends $pb.GeneratedMessage {
  factory CreateProjectRequest({
    $core.String? displayName,
    $core.Iterable<$core.String>? initialRepoIds,
  }) {
    final result = CreateProjectRequest._();
    if (displayName != null) result.displayName = displayName;
    if (initialRepoIds != null) result.initialRepoIds.addAll(initialRepoIds);
    return result;
  }

  CreateProjectRequest._();

  factory CreateProjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateProjectRequest()..mergeFromBuffer(data, registry);
  factory CreateProjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateProjectRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateProjectRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateProjectRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'displayName')
    ..pPS(2, _omitFieldNames ? '' : 'initialRepoIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectRequest copyWith(void Function(CreateProjectRequest) updates) =>
      super.copyWith((message) => updates(message as CreateProjectRequest))
          as CreateProjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateProjectRequest() / CreateProjectRequest.new instead')
  static CreateProjectRequest create() => CreateProjectRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateProjectRequest._();
  @$core.override
  CreateProjectRequest createEmptyInstance() => CreateProjectRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateProjectRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateProjectRequest>(
          CreateProjectRequest.$_createMessage);
  static CreateProjectRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get displayName => $_getSZ(0);
  @$pb.TagNumber(1)
  set displayName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDisplayName() => $_has(0);
  @$pb.TagNumber(1)
  void clearDisplayName() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get initialRepoIds => $_getList(1);
}

class CreateProjectResponse extends $pb.GeneratedMessage {
  factory CreateProjectResponse({
    ProjectSummary? project,
  }) {
    final result = CreateProjectResponse._();
    if (project != null) result.project = project;
    return result;
  }

  CreateProjectResponse._();

  factory CreateProjectResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateProjectResponse()..mergeFromBuffer(data, registry);
  factory CreateProjectResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateProjectResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateProjectResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateProjectResponse.$_createMessage)
    ..aOM<ProjectSummary>(1, _omitFieldNames ? '' : 'project',
        subBuilder: ProjectSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectResponse copyWith(
          void Function(CreateProjectResponse) updates) =>
      super.copyWith((message) => updates(message as CreateProjectResponse))
          as CreateProjectResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateProjectResponse() / CreateProjectResponse.new instead')
  static CreateProjectResponse create() => CreateProjectResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateProjectResponse._();
  @$core.override
  CreateProjectResponse createEmptyInstance() => CreateProjectResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateProjectResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateProjectResponse>(
          CreateProjectResponse.$_createMessage);
  static CreateProjectResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectSummary get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(ProjectSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  ProjectSummary ensureProject() => $_ensure(0);
}

class ListProjectsRequest extends $pb.GeneratedMessage {
  factory ListProjectsRequest({
    $core.bool? includeArchived,
    $core.int? limit,
    $core.int? offset,
  }) {
    final result = ListProjectsRequest._();
    if (includeArchived != null) result.includeArchived = includeArchived;
    if (limit != null) result.limit = limit;
    if (offset != null) result.offset = offset;
    return result;
  }

  ListProjectsRequest._();

  factory ListProjectsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListProjectsRequest()..mergeFromBuffer(data, registry);
  factory ListProjectsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListProjectsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListProjectsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListProjectsRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'includeArchived')
    ..aI(2, _omitFieldNames ? '' : 'limit', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'offset', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProjectsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProjectsRequest copyWith(void Function(ListProjectsRequest) updates) =>
      super.copyWith((message) => updates(message as ListProjectsRequest))
          as ListProjectsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ListProjectsRequest() / ListProjectsRequest.new instead')
  static ListProjectsRequest create() => ListProjectsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListProjectsRequest._();
  @$core.override
  ListProjectsRequest createEmptyInstance() => ListProjectsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListProjectsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListProjectsRequest>(
          ListProjectsRequest.$_createMessage);
  static ListProjectsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeArchived => $_getBF(0);
  @$pb.TagNumber(1)
  set includeArchived($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeArchived() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeArchived() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get limit => $_getIZ(1);
  @$pb.TagNumber(2)
  set limit($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get offset => $_getIZ(2);
  @$pb.TagNumber(3)
  set offset($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOffset() => $_has(2);
  @$pb.TagNumber(3)
  void clearOffset() => $_clearField(3);
}

class ListProjectsResponse extends $pb.GeneratedMessage {
  factory ListProjectsResponse({
    $core.Iterable<ProjectSummary>? projects,
    $core.int? total,
  }) {
    final result = ListProjectsResponse._();
    if (projects != null) result.projects.addAll(projects);
    if (total != null) result.total = total;
    return result;
  }

  ListProjectsResponse._();

  factory ListProjectsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListProjectsResponse()..mergeFromBuffer(data, registry);
  factory ListProjectsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListProjectsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListProjectsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListProjectsResponse.$_createMessage)
    ..pPM<ProjectSummary>(1, _omitFieldNames ? '' : 'projects',
        subBuilder: ProjectSummary.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'total', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProjectsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProjectsResponse copyWith(void Function(ListProjectsResponse) updates) =>
      super.copyWith((message) => updates(message as ListProjectsResponse))
          as ListProjectsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListProjectsResponse() / ListProjectsResponse.new instead')
  static ListProjectsResponse create() => ListProjectsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListProjectsResponse._();
  @$core.override
  ListProjectsResponse createEmptyInstance() => ListProjectsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListProjectsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListProjectsResponse>(
          ListProjectsResponse.$_createMessage);
  static ListProjectsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ProjectSummary> get projects => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get total => $_getIZ(1);
  @$pb.TagNumber(2)
  set total($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotal() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotal() => $_clearField(2);
}

class GetProjectRequest extends $pb.GeneratedMessage {
  factory GetProjectRequest({
    $core.String? projectId,
  }) {
    final result = GetProjectRequest._();
    if (projectId != null) result.projectId = projectId;
    return result;
  }

  GetProjectRequest._();

  factory GetProjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetProjectRequest()..mergeFromBuffer(data, registry);
  factory GetProjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetProjectRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetProjectRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetProjectRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProjectRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProjectRequest copyWith(void Function(GetProjectRequest) updates) =>
      super.copyWith((message) => updates(message as GetProjectRequest))
          as GetProjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetProjectRequest() / GetProjectRequest.new instead')
  static GetProjectRequest create() => GetProjectRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetProjectRequest._();
  @$core.override
  GetProjectRequest createEmptyInstance() => GetProjectRequest._();
  @$core.pragma('dart2js:noInline')
  static GetProjectRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetProjectRequest>(
          GetProjectRequest.$_createMessage);
  static GetProjectRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);
}

class GetProjectResponse extends $pb.GeneratedMessage {
  factory GetProjectResponse({
    ProjectSummary? project,
  }) {
    final result = GetProjectResponse._();
    if (project != null) result.project = project;
    return result;
  }

  GetProjectResponse._();

  factory GetProjectResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetProjectResponse()..mergeFromBuffer(data, registry);
  factory GetProjectResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetProjectResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetProjectResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetProjectResponse.$_createMessage)
    ..aOM<ProjectSummary>(1, _omitFieldNames ? '' : 'project',
        subBuilder: ProjectSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProjectResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProjectResponse copyWith(void Function(GetProjectResponse) updates) =>
      super.copyWith((message) => updates(message as GetProjectResponse))
          as GetProjectResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetProjectResponse() / GetProjectResponse.new instead')
  static GetProjectResponse create() => GetProjectResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetProjectResponse._();
  @$core.override
  GetProjectResponse createEmptyInstance() => GetProjectResponse._();
  @$core.pragma('dart2js:noInline')
  static GetProjectResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetProjectResponse>(
          GetProjectResponse.$_createMessage);
  static GetProjectResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectSummary get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(ProjectSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  ProjectSummary ensureProject() => $_ensure(0);
}

class UnarchiveProjectRequest extends $pb.GeneratedMessage {
  factory UnarchiveProjectRequest({
    $core.String? projectId,
  }) {
    final result = UnarchiveProjectRequest._();
    if (projectId != null) result.projectId = projectId;
    return result;
  }

  UnarchiveProjectRequest._();

  factory UnarchiveProjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveProjectRequest()..mergeFromBuffer(data, registry);
  factory UnarchiveProjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveProjectRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnarchiveProjectRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UnarchiveProjectRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveProjectRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveProjectRequest copyWith(
          void Function(UnarchiveProjectRequest) updates) =>
      super.copyWith((message) => updates(message as UnarchiveProjectRequest))
          as UnarchiveProjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UnarchiveProjectRequest() / UnarchiveProjectRequest.new instead')
  static UnarchiveProjectRequest create() => UnarchiveProjectRequest._();
  static $pb.GeneratedMessage $_createMessage() => UnarchiveProjectRequest._();
  @$core.override
  UnarchiveProjectRequest createEmptyInstance() => UnarchiveProjectRequest._();
  @$core.pragma('dart2js:noInline')
  static UnarchiveProjectRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnarchiveProjectRequest>(
          UnarchiveProjectRequest.$_createMessage);
  static UnarchiveProjectRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);
}

class UnarchiveProjectResponse extends $pb.GeneratedMessage {
  factory UnarchiveProjectResponse({
    ProjectSummary? project,
  }) {
    final result = UnarchiveProjectResponse._();
    if (project != null) result.project = project;
    return result;
  }

  UnarchiveProjectResponse._();

  factory UnarchiveProjectResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveProjectResponse()..mergeFromBuffer(data, registry);
  factory UnarchiveProjectResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveProjectResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnarchiveProjectResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UnarchiveProjectResponse.$_createMessage)
    ..aOM<ProjectSummary>(1, _omitFieldNames ? '' : 'project',
        subBuilder: ProjectSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveProjectResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveProjectResponse copyWith(
          void Function(UnarchiveProjectResponse) updates) =>
      super.copyWith((message) => updates(message as UnarchiveProjectResponse))
          as UnarchiveProjectResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UnarchiveProjectResponse() / UnarchiveProjectResponse.new instead')
  static UnarchiveProjectResponse create() => UnarchiveProjectResponse._();
  static $pb.GeneratedMessage $_createMessage() => UnarchiveProjectResponse._();
  @$core.override
  UnarchiveProjectResponse createEmptyInstance() =>
      UnarchiveProjectResponse._();
  @$core.pragma('dart2js:noInline')
  static UnarchiveProjectResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnarchiveProjectResponse>(
          UnarchiveProjectResponse.$_createMessage);
  static UnarchiveProjectResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectSummary get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(ProjectSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  ProjectSummary ensureProject() => $_ensure(0);
}

class DeleteProjectRequest extends $pb.GeneratedMessage {
  factory DeleteProjectRequest({
    $core.String? projectId,
    $core.bool? archiveOnly,
  }) {
    final result = DeleteProjectRequest._();
    if (projectId != null) result.projectId = projectId;
    if (archiveOnly != null) result.archiveOnly = archiveOnly;
    return result;
  }

  DeleteProjectRequest._();

  factory DeleteProjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteProjectRequest()..mergeFromBuffer(data, registry);
  factory DeleteProjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteProjectRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteProjectRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteProjectRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOB(2, _omitFieldNames ? '' : 'archiveOnly')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectRequest copyWith(void Function(DeleteProjectRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteProjectRequest))
          as DeleteProjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteProjectRequest() / DeleteProjectRequest.new instead')
  static DeleteProjectRequest create() => DeleteProjectRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteProjectRequest._();
  @$core.override
  DeleteProjectRequest createEmptyInstance() => DeleteProjectRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteProjectRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteProjectRequest>(
          DeleteProjectRequest.$_createMessage);
  static DeleteProjectRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get archiveOnly => $_getBF(1);
  @$pb.TagNumber(2)
  set archiveOnly($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasArchiveOnly() => $_has(1);
  @$pb.TagNumber(2)
  void clearArchiveOnly() => $_clearField(2);
}

class DeleteProjectResponse extends $pb.GeneratedMessage {
  factory DeleteProjectResponse({
    $core.bool? deleted,
  }) {
    final result = DeleteProjectResponse._();
    if (deleted != null) result.deleted = deleted;
    return result;
  }

  DeleteProjectResponse._();

  factory DeleteProjectResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteProjectResponse()..mergeFromBuffer(data, registry);
  factory DeleteProjectResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteProjectResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteProjectResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteProjectResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectResponse copyWith(
          void Function(DeleteProjectResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteProjectResponse))
          as DeleteProjectResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteProjectResponse() / DeleteProjectResponse.new instead')
  static DeleteProjectResponse create() => DeleteProjectResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteProjectResponse._();
  @$core.override
  DeleteProjectResponse createEmptyInstance() => DeleteProjectResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteProjectResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteProjectResponse>(
          DeleteProjectResponse.$_createMessage);
  static DeleteProjectResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);
}

class AttachProjectMountRequest extends $pb.GeneratedMessage {
  factory AttachProjectMountRequest({
    $core.String? projectId,
    $core.String? repoId,
    $core.String? mountAlias,
    $core.String? worktreePath,
    $core.String? worktreeBranch,
  }) {
    final result = AttachProjectMountRequest._();
    if (projectId != null) result.projectId = projectId;
    if (repoId != null) result.repoId = repoId;
    if (mountAlias != null) result.mountAlias = mountAlias;
    if (worktreePath != null) result.worktreePath = worktreePath;
    if (worktreeBranch != null) result.worktreeBranch = worktreeBranch;
    return result;
  }

  AttachProjectMountRequest._();

  factory AttachProjectMountRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachProjectMountRequest()..mergeFromBuffer(data, registry);
  factory AttachProjectMountRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachProjectMountRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AttachProjectMountRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AttachProjectMountRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'repoId')
    ..aOS(3, _omitFieldNames ? '' : 'mountAlias')
    ..aOS(4, _omitFieldNames ? '' : 'worktreePath')
    ..aOS(5, _omitFieldNames ? '' : 'worktreeBranch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachProjectMountRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachProjectMountRequest copyWith(
          void Function(AttachProjectMountRequest) updates) =>
      super.copyWith((message) => updates(message as AttachProjectMountRequest))
          as AttachProjectMountRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AttachProjectMountRequest() / AttachProjectMountRequest.new instead')
  static AttachProjectMountRequest create() => AttachProjectMountRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      AttachProjectMountRequest._();
  @$core.override
  AttachProjectMountRequest createEmptyInstance() =>
      AttachProjectMountRequest._();
  @$core.pragma('dart2js:noInline')
  static AttachProjectMountRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AttachProjectMountRequest>(
          AttachProjectMountRequest.$_createMessage);
  static AttachProjectMountRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get repoId => $_getSZ(1);
  @$pb.TagNumber(2)
  set repoId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRepoId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRepoId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get mountAlias => $_getSZ(2);
  @$pb.TagNumber(3)
  set mountAlias($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMountAlias() => $_has(2);
  @$pb.TagNumber(3)
  void clearMountAlias() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get worktreePath => $_getSZ(3);
  @$pb.TagNumber(4)
  set worktreePath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWorktreePath() => $_has(3);
  @$pb.TagNumber(4)
  void clearWorktreePath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get worktreeBranch => $_getSZ(4);
  @$pb.TagNumber(5)
  set worktreeBranch($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWorktreeBranch() => $_has(4);
  @$pb.TagNumber(5)
  void clearWorktreeBranch() => $_clearField(5);
}

class AttachProjectMountResponse extends $pb.GeneratedMessage {
  factory AttachProjectMountResponse({
    ProjectSummary? project,
    ProjectMount? mount,
  }) {
    final result = AttachProjectMountResponse._();
    if (project != null) result.project = project;
    if (mount != null) result.mount = mount;
    return result;
  }

  AttachProjectMountResponse._();

  factory AttachProjectMountResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachProjectMountResponse()..mergeFromBuffer(data, registry);
  factory AttachProjectMountResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachProjectMountResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AttachProjectMountResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AttachProjectMountResponse.$_createMessage)
    ..aOM<ProjectSummary>(1, _omitFieldNames ? '' : 'project',
        subBuilder: ProjectSummary.$_createMessage)
    ..aOM<ProjectMount>(2, _omitFieldNames ? '' : 'mount',
        subBuilder: ProjectMount.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachProjectMountResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachProjectMountResponse copyWith(
          void Function(AttachProjectMountResponse) updates) =>
      super.copyWith(
              (message) => updates(message as AttachProjectMountResponse))
          as AttachProjectMountResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AttachProjectMountResponse() / AttachProjectMountResponse.new instead')
  static AttachProjectMountResponse create() => AttachProjectMountResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      AttachProjectMountResponse._();
  @$core.override
  AttachProjectMountResponse createEmptyInstance() =>
      AttachProjectMountResponse._();
  @$core.pragma('dart2js:noInline')
  static AttachProjectMountResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AttachProjectMountResponse>(
          AttachProjectMountResponse.$_createMessage);
  static AttachProjectMountResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectSummary get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(ProjectSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  ProjectSummary ensureProject() => $_ensure(0);

  @$pb.TagNumber(2)
  ProjectMount get mount => $_getN(1);
  @$pb.TagNumber(2)
  set mount(ProjectMount value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMount() => $_has(1);
  @$pb.TagNumber(2)
  void clearMount() => $_clearField(2);
  @$pb.TagNumber(2)
  ProjectMount ensureMount() => $_ensure(1);
}

class DetachProjectMountRequest extends $pb.GeneratedMessage {
  factory DetachProjectMountRequest({
    $core.String? projectId,
    $core.String? mountId,
    $core.bool? force,
  }) {
    final result = DetachProjectMountRequest._();
    if (projectId != null) result.projectId = projectId;
    if (mountId != null) result.mountId = mountId;
    if (force != null) result.force = force;
    return result;
  }

  DetachProjectMountRequest._();

  factory DetachProjectMountRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetachProjectMountRequest()..mergeFromBuffer(data, registry);
  factory DetachProjectMountRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetachProjectMountRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetachProjectMountRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DetachProjectMountRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'mountId')
    ..aOB(3, _omitFieldNames ? '' : 'force')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetachProjectMountRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetachProjectMountRequest copyWith(
          void Function(DetachProjectMountRequest) updates) =>
      super.copyWith((message) => updates(message as DetachProjectMountRequest))
          as DetachProjectMountRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DetachProjectMountRequest() / DetachProjectMountRequest.new instead')
  static DetachProjectMountRequest create() => DetachProjectMountRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DetachProjectMountRequest._();
  @$core.override
  DetachProjectMountRequest createEmptyInstance() =>
      DetachProjectMountRequest._();
  @$core.pragma('dart2js:noInline')
  static DetachProjectMountRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetachProjectMountRequest>(
          DetachProjectMountRequest.$_createMessage);
  static DetachProjectMountRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set mountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMountId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get force => $_getBF(2);
  @$pb.TagNumber(3)
  set force($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasForce() => $_has(2);
  @$pb.TagNumber(3)
  void clearForce() => $_clearField(3);
}

class DetachProjectMountResponse extends $pb.GeneratedMessage {
  factory DetachProjectMountResponse({
    ProjectSummary? project,
  }) {
    final result = DetachProjectMountResponse._();
    if (project != null) result.project = project;
    return result;
  }

  DetachProjectMountResponse._();

  factory DetachProjectMountResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetachProjectMountResponse()..mergeFromBuffer(data, registry);
  factory DetachProjectMountResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetachProjectMountResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetachProjectMountResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DetachProjectMountResponse.$_createMessage)
    ..aOM<ProjectSummary>(1, _omitFieldNames ? '' : 'project',
        subBuilder: ProjectSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetachProjectMountResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetachProjectMountResponse copyWith(
          void Function(DetachProjectMountResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DetachProjectMountResponse))
          as DetachProjectMountResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DetachProjectMountResponse() / DetachProjectMountResponse.new instead')
  static DetachProjectMountResponse create() => DetachProjectMountResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DetachProjectMountResponse._();
  @$core.override
  DetachProjectMountResponse createEmptyInstance() =>
      DetachProjectMountResponse._();
  @$core.pragma('dart2js:noInline')
  static DetachProjectMountResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetachProjectMountResponse>(
          DetachProjectMountResponse.$_createMessage);
  static DetachProjectMountResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectSummary get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(ProjectSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  ProjectSummary ensureProject() => $_ensure(0);
}

class SwitchMountWorktreeRequest extends $pb.GeneratedMessage {
  factory SwitchMountWorktreeRequest({
    $core.String? projectId,
    $core.String? mountId,
    $core.String? targetWorktreePath,
    $core.String? createBranch,
    $core.String? baseRef,
    $core.bool? resetToOrigin,
    $core.bool? force,
  }) {
    final result = SwitchMountWorktreeRequest._();
    if (projectId != null) result.projectId = projectId;
    if (mountId != null) result.mountId = mountId;
    if (targetWorktreePath != null)
      result.targetWorktreePath = targetWorktreePath;
    if (createBranch != null) result.createBranch = createBranch;
    if (baseRef != null) result.baseRef = baseRef;
    if (resetToOrigin != null) result.resetToOrigin = resetToOrigin;
    if (force != null) result.force = force;
    return result;
  }

  SwitchMountWorktreeRequest._();

  factory SwitchMountWorktreeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SwitchMountWorktreeRequest()..mergeFromBuffer(data, registry);
  factory SwitchMountWorktreeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SwitchMountWorktreeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SwitchMountWorktreeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SwitchMountWorktreeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'mountId')
    ..aOS(3, _omitFieldNames ? '' : 'targetWorktreePath')
    ..aOS(4, _omitFieldNames ? '' : 'createBranch')
    ..aOS(5, _omitFieldNames ? '' : 'baseRef')
    ..aOB(6, _omitFieldNames ? '' : 'resetToOrigin')
    ..aOB(7, _omitFieldNames ? '' : 'force')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SwitchMountWorktreeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SwitchMountWorktreeRequest copyWith(
          void Function(SwitchMountWorktreeRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SwitchMountWorktreeRequest))
          as SwitchMountWorktreeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SwitchMountWorktreeRequest() / SwitchMountWorktreeRequest.new instead')
  static SwitchMountWorktreeRequest create() => SwitchMountWorktreeRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SwitchMountWorktreeRequest._();
  @$core.override
  SwitchMountWorktreeRequest createEmptyInstance() =>
      SwitchMountWorktreeRequest._();
  @$core.pragma('dart2js:noInline')
  static SwitchMountWorktreeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SwitchMountWorktreeRequest>(
          SwitchMountWorktreeRequest.$_createMessage);
  static SwitchMountWorktreeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set mountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMountId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get targetWorktreePath => $_getSZ(2);
  @$pb.TagNumber(3)
  set targetWorktreePath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetWorktreePath() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetWorktreePath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get createBranch => $_getSZ(3);
  @$pb.TagNumber(4)
  set createBranch($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreateBranch() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreateBranch() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get baseRef => $_getSZ(4);
  @$pb.TagNumber(5)
  set baseRef($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBaseRef() => $_has(4);
  @$pb.TagNumber(5)
  void clearBaseRef() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get resetToOrigin => $_getBF(5);
  @$pb.TagNumber(6)
  set resetToOrigin($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasResetToOrigin() => $_has(5);
  @$pb.TagNumber(6)
  void clearResetToOrigin() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get force => $_getBF(6);
  @$pb.TagNumber(7)
  set force($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasForce() => $_has(6);
  @$pb.TagNumber(7)
  void clearForce() => $_clearField(7);
}

class SwitchMountWorktreeResponse extends $pb.GeneratedMessage {
  factory SwitchMountWorktreeResponse({
    ProjectSummary? project,
    ProjectMount? mount,
  }) {
    final result = SwitchMountWorktreeResponse._();
    if (project != null) result.project = project;
    if (mount != null) result.mount = mount;
    return result;
  }

  SwitchMountWorktreeResponse._();

  factory SwitchMountWorktreeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SwitchMountWorktreeResponse()..mergeFromBuffer(data, registry);
  factory SwitchMountWorktreeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SwitchMountWorktreeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SwitchMountWorktreeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SwitchMountWorktreeResponse.$_createMessage)
    ..aOM<ProjectSummary>(1, _omitFieldNames ? '' : 'project',
        subBuilder: ProjectSummary.$_createMessage)
    ..aOM<ProjectMount>(2, _omitFieldNames ? '' : 'mount',
        subBuilder: ProjectMount.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SwitchMountWorktreeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SwitchMountWorktreeResponse copyWith(
          void Function(SwitchMountWorktreeResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SwitchMountWorktreeResponse))
          as SwitchMountWorktreeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SwitchMountWorktreeResponse() / SwitchMountWorktreeResponse.new instead')
  static SwitchMountWorktreeResponse create() =>
      SwitchMountWorktreeResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SwitchMountWorktreeResponse._();
  @$core.override
  SwitchMountWorktreeResponse createEmptyInstance() =>
      SwitchMountWorktreeResponse._();
  @$core.pragma('dart2js:noInline')
  static SwitchMountWorktreeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SwitchMountWorktreeResponse>(
          SwitchMountWorktreeResponse.$_createMessage);
  static SwitchMountWorktreeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectSummary get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(ProjectSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  ProjectSummary ensureProject() => $_ensure(0);

  @$pb.TagNumber(2)
  ProjectMount get mount => $_getN(1);
  @$pb.TagNumber(2)
  set mount(ProjectMount value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMount() => $_has(1);
  @$pb.TagNumber(2)
  void clearMount() => $_clearField(2);
  @$pb.TagNumber(2)
  ProjectMount ensureMount() => $_ensure(1);
}

class TranslateProjectPathsRequest extends $pb.GeneratedMessage {
  factory TranslateProjectPathsRequest({
    $core.String? projectId,
    PathTranslateDirection? direction,
    $core.Iterable<$core.String>? paths,
    $fixnum.Int64? atUnixMs,
  }) {
    final result = TranslateProjectPathsRequest._();
    if (projectId != null) result.projectId = projectId;
    if (direction != null) result.direction = direction;
    if (paths != null) result.paths.addAll(paths);
    if (atUnixMs != null) result.atUnixMs = atUnixMs;
    return result;
  }

  TranslateProjectPathsRequest._();

  factory TranslateProjectPathsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TranslateProjectPathsRequest()..mergeFromBuffer(data, registry);
  factory TranslateProjectPathsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TranslateProjectPathsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TranslateProjectPathsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TranslateProjectPathsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aE<PathTranslateDirection>(2, _omitFieldNames ? '' : 'direction',
        enumValues: PathTranslateDirection.values)
    ..pPS(3, _omitFieldNames ? '' : 'paths')
    ..aInt64(4, _omitFieldNames ? '' : 'atUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TranslateProjectPathsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TranslateProjectPathsRequest copyWith(
          void Function(TranslateProjectPathsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as TranslateProjectPathsRequest))
          as TranslateProjectPathsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TranslateProjectPathsRequest() / TranslateProjectPathsRequest.new instead')
  static TranslateProjectPathsRequest create() =>
      TranslateProjectPathsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      TranslateProjectPathsRequest._();
  @$core.override
  TranslateProjectPathsRequest createEmptyInstance() =>
      TranslateProjectPathsRequest._();
  @$core.pragma('dart2js:noInline')
  static TranslateProjectPathsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TranslateProjectPathsRequest>(
          TranslateProjectPathsRequest.$_createMessage);
  static TranslateProjectPathsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  PathTranslateDirection get direction => $_getN(1);
  @$pb.TagNumber(2)
  set direction(PathTranslateDirection value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDirection() => $_has(1);
  @$pb.TagNumber(2)
  void clearDirection() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get paths => $_getList(2);

  @$pb.TagNumber(4)
  $fixnum.Int64 get atUnixMs => $_getI64(3);
  @$pb.TagNumber(4)
  set atUnixMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAtUnixMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearAtUnixMs() => $_clearField(4);
}

class TranslatedPathEntry extends $pb.GeneratedMessage {
  factory TranslatedPathEntry({
    $core.String? inputPath,
    $core.String? translatedPath,
    $core.String? mountId,
    $core.String? mountAlias,
    $core.bool? matched,
  }) {
    final result = TranslatedPathEntry._();
    if (inputPath != null) result.inputPath = inputPath;
    if (translatedPath != null) result.translatedPath = translatedPath;
    if (mountId != null) result.mountId = mountId;
    if (mountAlias != null) result.mountAlias = mountAlias;
    if (matched != null) result.matched = matched;
    return result;
  }

  TranslatedPathEntry._();

  factory TranslatedPathEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TranslatedPathEntry()..mergeFromBuffer(data, registry);
  factory TranslatedPathEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TranslatedPathEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TranslatedPathEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TranslatedPathEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'inputPath')
    ..aOS(2, _omitFieldNames ? '' : 'translatedPath')
    ..aOS(3, _omitFieldNames ? '' : 'mountId')
    ..aOS(4, _omitFieldNames ? '' : 'mountAlias')
    ..aOB(5, _omitFieldNames ? '' : 'matched')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TranslatedPathEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TranslatedPathEntry copyWith(void Function(TranslatedPathEntry) updates) =>
      super.copyWith((message) => updates(message as TranslatedPathEntry))
          as TranslatedPathEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use TranslatedPathEntry() / TranslatedPathEntry.new instead')
  static TranslatedPathEntry create() => TranslatedPathEntry._();
  static $pb.GeneratedMessage $_createMessage() => TranslatedPathEntry._();
  @$core.override
  TranslatedPathEntry createEmptyInstance() => TranslatedPathEntry._();
  @$core.pragma('dart2js:noInline')
  static TranslatedPathEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TranslatedPathEntry>(
          TranslatedPathEntry.$_createMessage);
  static TranslatedPathEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get inputPath => $_getSZ(0);
  @$pb.TagNumber(1)
  set inputPath($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInputPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearInputPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get translatedPath => $_getSZ(1);
  @$pb.TagNumber(2)
  set translatedPath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTranslatedPath() => $_has(1);
  @$pb.TagNumber(2)
  void clearTranslatedPath() => $_clearField(2);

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
  $core.bool get matched => $_getBF(4);
  @$pb.TagNumber(5)
  set matched($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMatched() => $_has(4);
  @$pb.TagNumber(5)
  void clearMatched() => $_clearField(5);
}

class TranslateProjectPathsResponse extends $pb.GeneratedMessage {
  factory TranslateProjectPathsResponse({
    $core.Iterable<TranslatedPathEntry>? entries,
  }) {
    final result = TranslateProjectPathsResponse._();
    if (entries != null) result.entries.addAll(entries);
    return result;
  }

  TranslateProjectPathsResponse._();

  factory TranslateProjectPathsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TranslateProjectPathsResponse()..mergeFromBuffer(data, registry);
  factory TranslateProjectPathsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TranslateProjectPathsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TranslateProjectPathsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TranslateProjectPathsResponse.$_createMessage)
    ..pPM<TranslatedPathEntry>(1, _omitFieldNames ? '' : 'entries',
        subBuilder: TranslatedPathEntry.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TranslateProjectPathsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TranslateProjectPathsResponse copyWith(
          void Function(TranslateProjectPathsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as TranslateProjectPathsResponse))
          as TranslateProjectPathsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TranslateProjectPathsResponse() / TranslateProjectPathsResponse.new instead')
  static TranslateProjectPathsResponse create() =>
      TranslateProjectPathsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      TranslateProjectPathsResponse._();
  @$core.override
  TranslateProjectPathsResponse createEmptyInstance() =>
      TranslateProjectPathsResponse._();
  @$core.pragma('dart2js:noInline')
  static TranslateProjectPathsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TranslateProjectPathsResponse>(
          TranslateProjectPathsResponse.$_createMessage);
  static TranslateProjectPathsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TranslatedPathEntry> get entries => $_getList(0);
}

class SuggestRepoDescriptionRequest extends $pb.GeneratedMessage {
  factory SuggestRepoDescriptionRequest({
    $core.String? repoId,
  }) {
    final result = SuggestRepoDescriptionRequest._();
    if (repoId != null) result.repoId = repoId;
    return result;
  }

  SuggestRepoDescriptionRequest._();

  factory SuggestRepoDescriptionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestRepoDescriptionRequest()..mergeFromBuffer(data, registry);
  factory SuggestRepoDescriptionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestRepoDescriptionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestRepoDescriptionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestRepoDescriptionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repoId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestRepoDescriptionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestRepoDescriptionRequest copyWith(
          void Function(SuggestRepoDescriptionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SuggestRepoDescriptionRequest))
          as SuggestRepoDescriptionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestRepoDescriptionRequest() / SuggestRepoDescriptionRequest.new instead')
  static SuggestRepoDescriptionRequest create() =>
      SuggestRepoDescriptionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SuggestRepoDescriptionRequest._();
  @$core.override
  SuggestRepoDescriptionRequest createEmptyInstance() =>
      SuggestRepoDescriptionRequest._();
  @$core.pragma('dart2js:noInline')
  static SuggestRepoDescriptionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestRepoDescriptionRequest>(
          SuggestRepoDescriptionRequest.$_createMessage);
  static SuggestRepoDescriptionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set repoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepoId() => $_clearField(1);
}

class SuggestRepoDescriptionResponse extends $pb.GeneratedMessage {
  factory SuggestRepoDescriptionResponse({
    $core.String? suggestedDescription,
    $fixnum.Int64? revision,
  }) {
    final result = SuggestRepoDescriptionResponse._();
    if (suggestedDescription != null)
      result.suggestedDescription = suggestedDescription;
    if (revision != null) result.revision = revision;
    return result;
  }

  SuggestRepoDescriptionResponse._();

  factory SuggestRepoDescriptionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestRepoDescriptionResponse()..mergeFromBuffer(data, registry);
  factory SuggestRepoDescriptionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestRepoDescriptionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestRepoDescriptionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestRepoDescriptionResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'suggestedDescription')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestRepoDescriptionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestRepoDescriptionResponse copyWith(
          void Function(SuggestRepoDescriptionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SuggestRepoDescriptionResponse))
          as SuggestRepoDescriptionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestRepoDescriptionResponse() / SuggestRepoDescriptionResponse.new instead')
  static SuggestRepoDescriptionResponse create() =>
      SuggestRepoDescriptionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SuggestRepoDescriptionResponse._();
  @$core.override
  SuggestRepoDescriptionResponse createEmptyInstance() =>
      SuggestRepoDescriptionResponse._();
  @$core.pragma('dart2js:noInline')
  static SuggestRepoDescriptionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestRepoDescriptionResponse>(
          SuggestRepoDescriptionResponse.$_createMessage);
  static SuggestRepoDescriptionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get suggestedDescription => $_getSZ(0);
  @$pb.TagNumber(1)
  set suggestedDescription($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSuggestedDescription() => $_has(0);
  @$pb.TagNumber(1)
  void clearSuggestedDescription() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
