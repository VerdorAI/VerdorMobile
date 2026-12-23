// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/artifact.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'artifact.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'artifact.pbenum.dart';

class ArtifactHoldState extends $pb.GeneratedMessage {
  factory ArtifactHoldState({
    $core.String? artifactId,
    $core.String? sessionId,
    $core.String? turnId,
    $core.Iterable<$core.String>? pieces,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = ArtifactHoldState._();
    if (artifactId != null) result.artifactId = artifactId;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (pieces != null) result.pieces.addAll(pieces);
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  ArtifactHoldState._();

  factory ArtifactHoldState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactHoldState()..mergeFromBuffer(data, registry);
  factory ArtifactHoldState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactHoldState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactHoldState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactHoldState.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'turnId')
    ..pPS(4, _omitFieldNames ? '' : 'pieces')
    ..aInt64(5, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactHoldState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactHoldState copyWith(void Function(ArtifactHoldState) updates) =>
      super.copyWith((message) => updates(message as ArtifactHoldState))
          as ArtifactHoldState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArtifactHoldState() / ArtifactHoldState.new instead')
  static ArtifactHoldState create() => ArtifactHoldState._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactHoldState._();
  @$core.override
  ArtifactHoldState createEmptyInstance() => ArtifactHoldState._();
  @$core.pragma('dart2js:noInline')
  static ArtifactHoldState getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArtifactHoldState>(
          ArtifactHoldState.$_createMessage);
  static ArtifactHoldState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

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
  $pb.PbList<$core.String> get pieces => $_getList(3);

  @$pb.TagNumber(5)
  $fixnum.Int64 get updatedUnixMs => $_getI64(4);
  @$pb.TagNumber(5)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUpdatedUnixMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpdatedUnixMs() => $_clearField(5);
}

class ArtifactSummary extends $pb.GeneratedMessage {
  factory ArtifactSummary({
    $core.String? artifactId,
    $core.String? daemonId,
    $core.String? projectId,
    $core.String? creatorSessionId,
    $core.String? latestSessionId,
    $core.String? title,
    $core.String? typeName,
    $core.String? providerPluginId,
    $fixnum.Int64? headVersion,
    $fixnum.Int64? seenVersion,
    $core.String? linkedMountId,
    $core.String? linkedRelativePath,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    $fixnum.Int64? deletedUnixMs,
    $core.int? openCommentCount,
    $core.int? unsentCommentCount,
    ArtifactHoldState? activeHold,
  }) {
    final result = ArtifactSummary._();
    if (artifactId != null) result.artifactId = artifactId;
    if (daemonId != null) result.daemonId = daemonId;
    if (projectId != null) result.projectId = projectId;
    if (creatorSessionId != null) result.creatorSessionId = creatorSessionId;
    if (latestSessionId != null) result.latestSessionId = latestSessionId;
    if (title != null) result.title = title;
    if (typeName != null) result.typeName = typeName;
    if (providerPluginId != null) result.providerPluginId = providerPluginId;
    if (headVersion != null) result.headVersion = headVersion;
    if (seenVersion != null) result.seenVersion = seenVersion;
    if (linkedMountId != null) result.linkedMountId = linkedMountId;
    if (linkedRelativePath != null)
      result.linkedRelativePath = linkedRelativePath;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (deletedUnixMs != null) result.deletedUnixMs = deletedUnixMs;
    if (openCommentCount != null) result.openCommentCount = openCommentCount;
    if (unsentCommentCount != null)
      result.unsentCommentCount = unsentCommentCount;
    if (activeHold != null) result.activeHold = activeHold;
    return result;
  }

  ArtifactSummary._();

  factory ArtifactSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactSummary()..mergeFromBuffer(data, registry);
  factory ArtifactSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..aOS(2, _omitFieldNames ? '' : 'daemonId')
    ..aOS(3, _omitFieldNames ? '' : 'projectId')
    ..aOS(4, _omitFieldNames ? '' : 'creatorSessionId')
    ..aOS(5, _omitFieldNames ? '' : 'latestSessionId')
    ..aOS(6, _omitFieldNames ? '' : 'title')
    ..aOS(7, _omitFieldNames ? '' : 'typeName')
    ..aOS(8, _omitFieldNames ? '' : 'providerPluginId')
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'headVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        10, _omitFieldNames ? '' : 'seenVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(11, _omitFieldNames ? '' : 'linkedMountId')
    ..aOS(12, _omitFieldNames ? '' : 'linkedRelativePath')
    ..aInt64(13, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(14, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aInt64(15, _omitFieldNames ? '' : 'deletedUnixMs')
    ..aI(16, _omitFieldNames ? '' : 'openCommentCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(17, _omitFieldNames ? '' : 'unsentCommentCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOM<ArtifactHoldState>(18, _omitFieldNames ? '' : 'activeHold',
        subBuilder: ArtifactHoldState.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactSummary copyWith(void Function(ArtifactSummary) updates) =>
      super.copyWith((message) => updates(message as ArtifactSummary))
          as ArtifactSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArtifactSummary() / ArtifactSummary.new instead')
  static ArtifactSummary create() => ArtifactSummary._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactSummary._();
  @$core.override
  ArtifactSummary createEmptyInstance() => ArtifactSummary._();
  @$core.pragma('dart2js:noInline')
  static ArtifactSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArtifactSummary>(
          ArtifactSummary.$_createMessage);
  static ArtifactSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get daemonId => $_getSZ(1);
  @$pb.TagNumber(2)
  set daemonId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDaemonId() => $_has(1);
  @$pb.TagNumber(2)
  void clearDaemonId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get projectId => $_getSZ(2);
  @$pb.TagNumber(3)
  set projectId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProjectId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProjectId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get creatorSessionId => $_getSZ(3);
  @$pb.TagNumber(4)
  set creatorSessionId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatorSessionId() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatorSessionId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get latestSessionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set latestSessionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLatestSessionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearLatestSessionId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get title => $_getSZ(5);
  @$pb.TagNumber(6)
  set title($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTitle() => $_has(5);
  @$pb.TagNumber(6)
  void clearTitle() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get typeName => $_getSZ(6);
  @$pb.TagNumber(7)
  set typeName($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTypeName() => $_has(6);
  @$pb.TagNumber(7)
  void clearTypeName() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get providerPluginId => $_getSZ(7);
  @$pb.TagNumber(8)
  set providerPluginId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasProviderPluginId() => $_has(7);
  @$pb.TagNumber(8)
  void clearProviderPluginId() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get headVersion => $_getI64(8);
  @$pb.TagNumber(9)
  set headVersion($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasHeadVersion() => $_has(8);
  @$pb.TagNumber(9)
  void clearHeadVersion() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get seenVersion => $_getI64(9);
  @$pb.TagNumber(10)
  set seenVersion($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSeenVersion() => $_has(9);
  @$pb.TagNumber(10)
  void clearSeenVersion() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get linkedMountId => $_getSZ(10);
  @$pb.TagNumber(11)
  set linkedMountId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasLinkedMountId() => $_has(10);
  @$pb.TagNumber(11)
  void clearLinkedMountId() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get linkedRelativePath => $_getSZ(11);
  @$pb.TagNumber(12)
  set linkedRelativePath($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasLinkedRelativePath() => $_has(11);
  @$pb.TagNumber(12)
  void clearLinkedRelativePath() => $_clearField(12);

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

  @$pb.TagNumber(15)
  $fixnum.Int64 get deletedUnixMs => $_getI64(14);
  @$pb.TagNumber(15)
  set deletedUnixMs($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(15)
  $core.bool hasDeletedUnixMs() => $_has(14);
  @$pb.TagNumber(15)
  void clearDeletedUnixMs() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get openCommentCount => $_getIZ(15);
  @$pb.TagNumber(16)
  set openCommentCount($core.int value) => $_setUnsignedInt32(15, value);
  @$pb.TagNumber(16)
  $core.bool hasOpenCommentCount() => $_has(15);
  @$pb.TagNumber(16)
  void clearOpenCommentCount() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.int get unsentCommentCount => $_getIZ(16);
  @$pb.TagNumber(17)
  set unsentCommentCount($core.int value) => $_setUnsignedInt32(16, value);
  @$pb.TagNumber(17)
  $core.bool hasUnsentCommentCount() => $_has(16);
  @$pb.TagNumber(17)
  void clearUnsentCommentCount() => $_clearField(17);

  @$pb.TagNumber(18)
  ArtifactHoldState get activeHold => $_getN(17);
  @$pb.TagNumber(18)
  set activeHold(ArtifactHoldState value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasActiveHold() => $_has(17);
  @$pb.TagNumber(18)
  void clearActiveHold() => $_clearField(18);
  @$pb.TagNumber(18)
  ArtifactHoldState ensureActiveHold() => $_ensure(17);
}

class ArtifactVersionSummary extends $pb.GeneratedMessage {
  factory ArtifactVersionSummary({
    $core.String? artifactId,
    $fixnum.Int64? version,
    $core.String? typeName,
    $core.int? formatVersion,
    $core.String? authorSessionId,
    $core.String? note,
    $core.int? fileCount,
    $fixnum.Int64? totalBytes,
    $fixnum.Int64? createdUnixMs,
  }) {
    final result = ArtifactVersionSummary._();
    if (artifactId != null) result.artifactId = artifactId;
    if (version != null) result.version = version;
    if (typeName != null) result.typeName = typeName;
    if (formatVersion != null) result.formatVersion = formatVersion;
    if (authorSessionId != null) result.authorSessionId = authorSessionId;
    if (note != null) result.note = note;
    if (fileCount != null) result.fileCount = fileCount;
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    return result;
  }

  ArtifactVersionSummary._();

  factory ArtifactVersionSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactVersionSummary()..mergeFromBuffer(data, registry);
  factory ArtifactVersionSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactVersionSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactVersionSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactVersionSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'typeName')
    ..aI(4, _omitFieldNames ? '' : 'formatVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'authorSessionId')
    ..aOS(6, _omitFieldNames ? '' : 'note')
    ..aI(7, _omitFieldNames ? '' : 'fileCount', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(9, _omitFieldNames ? '' : 'createdUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactVersionSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactVersionSummary copyWith(
          void Function(ArtifactVersionSummary) updates) =>
      super.copyWith((message) => updates(message as ArtifactVersionSummary))
          as ArtifactVersionSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArtifactVersionSummary() / ArtifactVersionSummary.new instead')
  static ArtifactVersionSummary create() => ArtifactVersionSummary._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactVersionSummary._();
  @$core.override
  ArtifactVersionSummary createEmptyInstance() => ArtifactVersionSummary._();
  @$core.pragma('dart2js:noInline')
  static ArtifactVersionSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtifactVersionSummary>(
          ArtifactVersionSummary.$_createMessage);
  static ArtifactVersionSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get version => $_getI64(1);
  @$pb.TagNumber(2)
  set version($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get typeName => $_getSZ(2);
  @$pb.TagNumber(3)
  set typeName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTypeName() => $_has(2);
  @$pb.TagNumber(3)
  void clearTypeName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get formatVersion => $_getIZ(3);
  @$pb.TagNumber(4)
  set formatVersion($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFormatVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearFormatVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get authorSessionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set authorSessionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAuthorSessionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearAuthorSessionId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get note => $_getSZ(5);
  @$pb.TagNumber(6)
  set note($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasNote() => $_has(5);
  @$pb.TagNumber(6)
  void clearNote() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get fileCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set fileCount($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFileCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearFileCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get totalBytes => $_getI64(7);
  @$pb.TagNumber(8)
  set totalBytes($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTotalBytes() => $_has(7);
  @$pb.TagNumber(8)
  void clearTotalBytes() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get createdUnixMs => $_getI64(8);
  @$pb.TagNumber(9)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedUnixMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreatedUnixMs() => $_clearField(9);
}

class ArtifactVersionFile extends $pb.GeneratedMessage {
  factory ArtifactVersionFile({
    $core.String? path,
    $core.String? blobSha256,
    $fixnum.Int64? sizeBytes,
    $core.String? mimeType,
  }) {
    final result = ArtifactVersionFile._();
    if (path != null) result.path = path;
    if (blobSha256 != null) result.blobSha256 = blobSha256;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    if (mimeType != null) result.mimeType = mimeType;
    return result;
  }

  ArtifactVersionFile._();

  factory ArtifactVersionFile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactVersionFile()..mergeFromBuffer(data, registry);
  factory ArtifactVersionFile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactVersionFile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactVersionFile',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactVersionFile.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'blobSha256')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'sizeBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'mimeType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactVersionFile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactVersionFile copyWith(void Function(ArtifactVersionFile) updates) =>
      super.copyWith((message) => updates(message as ArtifactVersionFile))
          as ArtifactVersionFile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ArtifactVersionFile() / ArtifactVersionFile.new instead')
  static ArtifactVersionFile create() => ArtifactVersionFile._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactVersionFile._();
  @$core.override
  ArtifactVersionFile createEmptyInstance() => ArtifactVersionFile._();
  @$core.pragma('dart2js:noInline')
  static ArtifactVersionFile getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtifactVersionFile>(
          ArtifactVersionFile.$_createMessage);
  static ArtifactVersionFile? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get blobSha256 => $_getSZ(1);
  @$pb.TagNumber(2)
  set blobSha256($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBlobSha256() => $_has(1);
  @$pb.TagNumber(2)
  void clearBlobSha256() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get sizeBytes => $_getI64(2);
  @$pb.TagNumber(3)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSizeBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearSizeBytes() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get mimeType => $_getSZ(3);
  @$pb.TagNumber(4)
  set mimeType($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMimeType() => $_has(3);
  @$pb.TagNumber(4)
  void clearMimeType() => $_clearField(4);
}

class ArtifactFileInput extends $pb.GeneratedMessage {
  factory ArtifactFileInput({
    $core.String? path,
    $core.List<$core.int>? inlineContent,
    $core.String? blobSha256,
    $core.String? sourceMountId,
    $core.String? sourceRelativePath,
    $core.String? mimeType,
  }) {
    final result = ArtifactFileInput._();
    if (path != null) result.path = path;
    if (inlineContent != null) result.inlineContent = inlineContent;
    if (blobSha256 != null) result.blobSha256 = blobSha256;
    if (sourceMountId != null) result.sourceMountId = sourceMountId;
    if (sourceRelativePath != null)
      result.sourceRelativePath = sourceRelativePath;
    if (mimeType != null) result.mimeType = mimeType;
    return result;
  }

  ArtifactFileInput._();

  factory ArtifactFileInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactFileInput()..mergeFromBuffer(data, registry);
  factory ArtifactFileInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactFileInput()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactFileInput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactFileInput.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'inlineContent', $pb.PbFieldType.OY)
    ..aOS(3, _omitFieldNames ? '' : 'blobSha256')
    ..aOS(4, _omitFieldNames ? '' : 'sourceMountId')
    ..aOS(5, _omitFieldNames ? '' : 'sourceRelativePath')
    ..aOS(6, _omitFieldNames ? '' : 'mimeType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactFileInput clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactFileInput copyWith(void Function(ArtifactFileInput) updates) =>
      super.copyWith((message) => updates(message as ArtifactFileInput))
          as ArtifactFileInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArtifactFileInput() / ArtifactFileInput.new instead')
  static ArtifactFileInput create() => ArtifactFileInput._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactFileInput._();
  @$core.override
  ArtifactFileInput createEmptyInstance() => ArtifactFileInput._();
  @$core.pragma('dart2js:noInline')
  static ArtifactFileInput getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArtifactFileInput>(
          ArtifactFileInput.$_createMessage);
  static ArtifactFileInput? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  /// Exactly one of inline_content, blob_sha256, or workspace source_path is set.
  @$pb.TagNumber(2)
  $core.List<$core.int> get inlineContent => $_getN(1);
  @$pb.TagNumber(2)
  set inlineContent($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasInlineContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearInlineContent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get blobSha256 => $_getSZ(2);
  @$pb.TagNumber(3)
  set blobSha256($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBlobSha256() => $_has(2);
  @$pb.TagNumber(3)
  void clearBlobSha256() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sourceMountId => $_getSZ(3);
  @$pb.TagNumber(4)
  set sourceMountId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSourceMountId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSourceMountId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get sourceRelativePath => $_getSZ(4);
  @$pb.TagNumber(5)
  set sourceRelativePath($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSourceRelativePath() => $_has(4);
  @$pb.TagNumber(5)
  void clearSourceRelativePath() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get mimeType => $_getSZ(5);
  @$pb.TagNumber(6)
  set mimeType($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMimeType() => $_has(5);
  @$pb.TagNumber(6)
  void clearMimeType() => $_clearField(6);
}

class ArtifactTextEdit extends $pb.GeneratedMessage {
  factory ArtifactTextEdit({
    $core.String? path,
    $core.String? oldText,
    $core.String? newText,
    $core.bool? replaceAll,
  }) {
    final result = ArtifactTextEdit._();
    if (path != null) result.path = path;
    if (oldText != null) result.oldText = oldText;
    if (newText != null) result.newText = newText;
    if (replaceAll != null) result.replaceAll = replaceAll;
    return result;
  }

  ArtifactTextEdit._();

  factory ArtifactTextEdit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactTextEdit()..mergeFromBuffer(data, registry);
  factory ArtifactTextEdit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactTextEdit()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactTextEdit',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactTextEdit.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'oldText')
    ..aOS(3, _omitFieldNames ? '' : 'newText')
    ..aOB(4, _omitFieldNames ? '' : 'replaceAll')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactTextEdit clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactTextEdit copyWith(void Function(ArtifactTextEdit) updates) =>
      super.copyWith((message) => updates(message as ArtifactTextEdit))
          as ArtifactTextEdit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArtifactTextEdit() / ArtifactTextEdit.new instead')
  static ArtifactTextEdit create() => ArtifactTextEdit._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactTextEdit._();
  @$core.override
  ArtifactTextEdit createEmptyInstance() => ArtifactTextEdit._();
  @$core.pragma('dart2js:noInline')
  static ArtifactTextEdit getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArtifactTextEdit>(
          ArtifactTextEdit.$_createMessage);
  static ArtifactTextEdit? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get oldText => $_getSZ(1);
  @$pb.TagNumber(2)
  set oldText($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOldText() => $_has(1);
  @$pb.TagNumber(2)
  void clearOldText() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get newText => $_getSZ(2);
  @$pb.TagNumber(3)
  set newText($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNewText() => $_has(2);
  @$pb.TagNumber(3)
  void clearNewText() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get replaceAll => $_getBF(3);
  @$pb.TagNumber(4)
  set replaceAll($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReplaceAll() => $_has(3);
  @$pb.TagNumber(4)
  void clearReplaceAll() => $_clearField(4);
}

class ArtifactDiffEntry extends $pb.GeneratedMessage {
  factory ArtifactDiffEntry({
    $core.String? path,
    ArtifactDiffChangeKind? changeKind,
    $core.String? sectionLabel,
    $core.int? blockIndex,
    $core.String? beforeExcerpt,
    $core.String? afterExcerpt,
    $core.String? fromSha256,
    $core.String? toSha256,
    $fixnum.Int64? fromBytes,
    $fixnum.Int64? toBytes,
  }) {
    final result = ArtifactDiffEntry._();
    if (path != null) result.path = path;
    if (changeKind != null) result.changeKind = changeKind;
    if (sectionLabel != null) result.sectionLabel = sectionLabel;
    if (blockIndex != null) result.blockIndex = blockIndex;
    if (beforeExcerpt != null) result.beforeExcerpt = beforeExcerpt;
    if (afterExcerpt != null) result.afterExcerpt = afterExcerpt;
    if (fromSha256 != null) result.fromSha256 = fromSha256;
    if (toSha256 != null) result.toSha256 = toSha256;
    if (fromBytes != null) result.fromBytes = fromBytes;
    if (toBytes != null) result.toBytes = toBytes;
    return result;
  }

  ArtifactDiffEntry._();

  factory ArtifactDiffEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactDiffEntry()..mergeFromBuffer(data, registry);
  factory ArtifactDiffEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactDiffEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactDiffEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactDiffEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aE<ArtifactDiffChangeKind>(2, _omitFieldNames ? '' : 'changeKind',
        enumValues: ArtifactDiffChangeKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'sectionLabel')
    ..aI(4, _omitFieldNames ? '' : 'blockIndex', fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'beforeExcerpt')
    ..aOS(6, _omitFieldNames ? '' : 'afterExcerpt')
    ..aOS(7, _omitFieldNames ? '' : 'fromSha256')
    ..aOS(8, _omitFieldNames ? '' : 'toSha256')
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'fromBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        10, _omitFieldNames ? '' : 'toBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactDiffEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactDiffEntry copyWith(void Function(ArtifactDiffEntry) updates) =>
      super.copyWith((message) => updates(message as ArtifactDiffEntry))
          as ArtifactDiffEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArtifactDiffEntry() / ArtifactDiffEntry.new instead')
  static ArtifactDiffEntry create() => ArtifactDiffEntry._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactDiffEntry._();
  @$core.override
  ArtifactDiffEntry createEmptyInstance() => ArtifactDiffEntry._();
  @$core.pragma('dart2js:noInline')
  static ArtifactDiffEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArtifactDiffEntry>(
          ArtifactDiffEntry.$_createMessage);
  static ArtifactDiffEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  ArtifactDiffChangeKind get changeKind => $_getN(1);
  @$pb.TagNumber(2)
  set changeKind(ArtifactDiffChangeKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasChangeKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearChangeKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sectionLabel => $_getSZ(2);
  @$pb.TagNumber(3)
  set sectionLabel($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSectionLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearSectionLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get blockIndex => $_getIZ(3);
  @$pb.TagNumber(4)
  set blockIndex($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBlockIndex() => $_has(3);
  @$pb.TagNumber(4)
  void clearBlockIndex() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get beforeExcerpt => $_getSZ(4);
  @$pb.TagNumber(5)
  set beforeExcerpt($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBeforeExcerpt() => $_has(4);
  @$pb.TagNumber(5)
  void clearBeforeExcerpt() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get afterExcerpt => $_getSZ(5);
  @$pb.TagNumber(6)
  set afterExcerpt($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAfterExcerpt() => $_has(5);
  @$pb.TagNumber(6)
  void clearAfterExcerpt() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get fromSha256 => $_getSZ(6);
  @$pb.TagNumber(7)
  set fromSha256($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFromSha256() => $_has(6);
  @$pb.TagNumber(7)
  void clearFromSha256() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get toSha256 => $_getSZ(7);
  @$pb.TagNumber(8)
  set toSha256($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasToSha256() => $_has(7);
  @$pb.TagNumber(8)
  void clearToSha256() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get fromBytes => $_getI64(8);
  @$pb.TagNumber(9)
  set fromBytes($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasFromBytes() => $_has(8);
  @$pb.TagNumber(9)
  void clearFromBytes() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get toBytes => $_getI64(9);
  @$pb.TagNumber(10)
  set toBytes($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasToBytes() => $_has(9);
  @$pb.TagNumber(10)
  void clearToBytes() => $_clearField(10);
}

class ListArtifactsRequest extends $pb.GeneratedMessage {
  factory ListArtifactsRequest({
    $core.String? projectId,
    $core.String? sessionId,
    $core.String? typeName,
    $core.bool? includeDeleted,
    $core.bool? onlyDeleted,
    $core.String? query,
    $core.int? pageSize,
    $core.String? cursor,
  }) {
    final result = ListArtifactsRequest._();
    if (projectId != null) result.projectId = projectId;
    if (sessionId != null) result.sessionId = sessionId;
    if (typeName != null) result.typeName = typeName;
    if (includeDeleted != null) result.includeDeleted = includeDeleted;
    if (onlyDeleted != null) result.onlyDeleted = onlyDeleted;
    if (query != null) result.query = query;
    if (pageSize != null) result.pageSize = pageSize;
    if (cursor != null) result.cursor = cursor;
    return result;
  }

  ListArtifactsRequest._();

  factory ListArtifactsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactsRequest()..mergeFromBuffer(data, registry);
  factory ListArtifactsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListArtifactsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListArtifactsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'typeName')
    ..aOB(4, _omitFieldNames ? '' : 'includeDeleted')
    ..aOB(5, _omitFieldNames ? '' : 'onlyDeleted')
    ..aOS(6, _omitFieldNames ? '' : 'query')
    ..aI(7, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..aOS(8, _omitFieldNames ? '' : 'cursor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactsRequest copyWith(void Function(ListArtifactsRequest) updates) =>
      super.copyWith((message) => updates(message as ListArtifactsRequest))
          as ListArtifactsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListArtifactsRequest() / ListArtifactsRequest.new instead')
  static ListArtifactsRequest create() => ListArtifactsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListArtifactsRequest._();
  @$core.override
  ListArtifactsRequest createEmptyInstance() => ListArtifactsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListArtifactsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListArtifactsRequest>(
          ListArtifactsRequest.$_createMessage);
  static ListArtifactsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get typeName => $_getSZ(2);
  @$pb.TagNumber(3)
  set typeName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTypeName() => $_has(2);
  @$pb.TagNumber(3)
  void clearTypeName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get includeDeleted => $_getBF(3);
  @$pb.TagNumber(4)
  set includeDeleted($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIncludeDeleted() => $_has(3);
  @$pb.TagNumber(4)
  void clearIncludeDeleted() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get onlyDeleted => $_getBF(4);
  @$pb.TagNumber(5)
  set onlyDeleted($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOnlyDeleted() => $_has(4);
  @$pb.TagNumber(5)
  void clearOnlyDeleted() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get query => $_getSZ(5);
  @$pb.TagNumber(6)
  set query($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQuery() => $_has(5);
  @$pb.TagNumber(6)
  void clearQuery() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get pageSize => $_getIZ(6);
  @$pb.TagNumber(7)
  set pageSize($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPageSize() => $_has(6);
  @$pb.TagNumber(7)
  void clearPageSize() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get cursor => $_getSZ(7);
  @$pb.TagNumber(8)
  set cursor($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCursor() => $_has(7);
  @$pb.TagNumber(8)
  void clearCursor() => $_clearField(8);
}

class ListArtifactsResponse extends $pb.GeneratedMessage {
  factory ListArtifactsResponse({
    $core.Iterable<ArtifactSummary>? artifacts,
    $core.String? nextCursor,
  }) {
    final result = ListArtifactsResponse._();
    if (artifacts != null) result.artifacts.addAll(artifacts);
    if (nextCursor != null) result.nextCursor = nextCursor;
    return result;
  }

  ListArtifactsResponse._();

  factory ListArtifactsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactsResponse()..mergeFromBuffer(data, registry);
  factory ListArtifactsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListArtifactsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListArtifactsResponse.$_createMessage)
    ..pPM<ArtifactSummary>(1, _omitFieldNames ? '' : 'artifacts',
        subBuilder: ArtifactSummary.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextCursor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactsResponse copyWith(
          void Function(ListArtifactsResponse) updates) =>
      super.copyWith((message) => updates(message as ListArtifactsResponse))
          as ListArtifactsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListArtifactsResponse() / ListArtifactsResponse.new instead')
  static ListArtifactsResponse create() => ListArtifactsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListArtifactsResponse._();
  @$core.override
  ListArtifactsResponse createEmptyInstance() => ListArtifactsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListArtifactsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListArtifactsResponse>(
          ListArtifactsResponse.$_createMessage);
  static ListArtifactsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ArtifactSummary> get artifacts => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextCursor => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextCursor($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextCursor() => $_clearField(2);
}

class GetArtifactRequest extends $pb.GeneratedMessage {
  factory GetArtifactRequest({
    $core.String? artifactId,
    $core.bool? includeDeleted,
  }) {
    final result = GetArtifactRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    if (includeDeleted != null) result.includeDeleted = includeDeleted;
    return result;
  }

  GetArtifactRequest._();

  factory GetArtifactRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactRequest()..mergeFromBuffer(data, registry);
  factory GetArtifactRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetArtifactRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetArtifactRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..aOB(2, _omitFieldNames ? '' : 'includeDeleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactRequest copyWith(void Function(GetArtifactRequest) updates) =>
      super.copyWith((message) => updates(message as GetArtifactRequest))
          as GetArtifactRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetArtifactRequest() / GetArtifactRequest.new instead')
  static GetArtifactRequest create() => GetArtifactRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetArtifactRequest._();
  @$core.override
  GetArtifactRequest createEmptyInstance() => GetArtifactRequest._();
  @$core.pragma('dart2js:noInline')
  static GetArtifactRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetArtifactRequest>(
          GetArtifactRequest.$_createMessage);
  static GetArtifactRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeDeleted => $_getBF(1);
  @$pb.TagNumber(2)
  set includeDeleted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeDeleted() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeDeleted() => $_clearField(2);
}

class GetArtifactResponse extends $pb.GeneratedMessage {
  factory GetArtifactResponse({
    ArtifactSummary? artifact,
    ArtifactVersionSummary? headVersionMeta,
    $core.Iterable<ArtifactVersionFile>? headFiles,
  }) {
    final result = GetArtifactResponse._();
    if (artifact != null) result.artifact = artifact;
    if (headVersionMeta != null) result.headVersionMeta = headVersionMeta;
    if (headFiles != null) result.headFiles.addAll(headFiles);
    return result;
  }

  GetArtifactResponse._();

  factory GetArtifactResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactResponse()..mergeFromBuffer(data, registry);
  factory GetArtifactResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetArtifactResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetArtifactResponse.$_createMessage)
    ..aOM<ArtifactSummary>(1, _omitFieldNames ? '' : 'artifact',
        subBuilder: ArtifactSummary.$_createMessage)
    ..aOM<ArtifactVersionSummary>(2, _omitFieldNames ? '' : 'headVersionMeta',
        subBuilder: ArtifactVersionSummary.$_createMessage)
    ..pPM<ArtifactVersionFile>(3, _omitFieldNames ? '' : 'headFiles',
        subBuilder: ArtifactVersionFile.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactResponse copyWith(void Function(GetArtifactResponse) updates) =>
      super.copyWith((message) => updates(message as GetArtifactResponse))
          as GetArtifactResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetArtifactResponse() / GetArtifactResponse.new instead')
  static GetArtifactResponse create() => GetArtifactResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetArtifactResponse._();
  @$core.override
  GetArtifactResponse createEmptyInstance() => GetArtifactResponse._();
  @$core.pragma('dart2js:noInline')
  static GetArtifactResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetArtifactResponse>(
          GetArtifactResponse.$_createMessage);
  static GetArtifactResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactSummary get artifact => $_getN(0);
  @$pb.TagNumber(1)
  set artifact(ArtifactSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifact() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifact() => $_clearField(1);
  @$pb.TagNumber(1)
  ArtifactSummary ensureArtifact() => $_ensure(0);

  @$pb.TagNumber(2)
  ArtifactVersionSummary get headVersionMeta => $_getN(1);
  @$pb.TagNumber(2)
  set headVersionMeta(ArtifactVersionSummary value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHeadVersionMeta() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeadVersionMeta() => $_clearField(2);
  @$pb.TagNumber(2)
  ArtifactVersionSummary ensureHeadVersionMeta() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<ArtifactVersionFile> get headFiles => $_getList(2);
}

class ListArtifactVersionsRequest extends $pb.GeneratedMessage {
  factory ListArtifactVersionsRequest({
    $core.String? artifactId,
    $core.int? pageSize,
    $core.String? cursor,
  }) {
    final result = ListArtifactVersionsRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    if (pageSize != null) result.pageSize = pageSize;
    if (cursor != null) result.cursor = cursor;
    return result;
  }

  ListArtifactVersionsRequest._();

  factory ListArtifactVersionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactVersionsRequest()..mergeFromBuffer(data, registry);
  factory ListArtifactVersionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactVersionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListArtifactVersionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListArtifactVersionsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..aI(2, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'cursor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactVersionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactVersionsRequest copyWith(
          void Function(ListArtifactVersionsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListArtifactVersionsRequest))
          as ListArtifactVersionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListArtifactVersionsRequest() / ListArtifactVersionsRequest.new instead')
  static ListArtifactVersionsRequest create() =>
      ListArtifactVersionsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListArtifactVersionsRequest._();
  @$core.override
  ListArtifactVersionsRequest createEmptyInstance() =>
      ListArtifactVersionsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListArtifactVersionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListArtifactVersionsRequest>(
          ListArtifactVersionsRequest.$_createMessage);
  static ListArtifactVersionsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cursor => $_getSZ(2);
  @$pb.TagNumber(3)
  set cursor($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCursor() => $_has(2);
  @$pb.TagNumber(3)
  void clearCursor() => $_clearField(3);
}

class ListArtifactVersionsResponse extends $pb.GeneratedMessage {
  factory ListArtifactVersionsResponse({
    $core.Iterable<ArtifactVersionSummary>? versions,
    $core.String? nextCursor,
  }) {
    final result = ListArtifactVersionsResponse._();
    if (versions != null) result.versions.addAll(versions);
    if (nextCursor != null) result.nextCursor = nextCursor;
    return result;
  }

  ListArtifactVersionsResponse._();

  factory ListArtifactVersionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactVersionsResponse()..mergeFromBuffer(data, registry);
  factory ListArtifactVersionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactVersionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListArtifactVersionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListArtifactVersionsResponse.$_createMessage)
    ..pPM<ArtifactVersionSummary>(1, _omitFieldNames ? '' : 'versions',
        subBuilder: ArtifactVersionSummary.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextCursor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactVersionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactVersionsResponse copyWith(
          void Function(ListArtifactVersionsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListArtifactVersionsResponse))
          as ListArtifactVersionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListArtifactVersionsResponse() / ListArtifactVersionsResponse.new instead')
  static ListArtifactVersionsResponse create() =>
      ListArtifactVersionsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListArtifactVersionsResponse._();
  @$core.override
  ListArtifactVersionsResponse createEmptyInstance() =>
      ListArtifactVersionsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListArtifactVersionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListArtifactVersionsResponse>(
          ListArtifactVersionsResponse.$_createMessage);
  static ListArtifactVersionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ArtifactVersionSummary> get versions => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextCursor => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextCursor($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextCursor() => $_clearField(2);
}

class GetArtifactVersionRequest extends $pb.GeneratedMessage {
  factory GetArtifactVersionRequest({
    $core.String? artifactId,
    $fixnum.Int64? version,
  }) {
    final result = GetArtifactVersionRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    if (version != null) result.version = version;
    return result;
  }

  GetArtifactVersionRequest._();

  factory GetArtifactVersionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactVersionRequest()..mergeFromBuffer(data, registry);
  factory GetArtifactVersionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactVersionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetArtifactVersionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetArtifactVersionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactVersionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactVersionRequest copyWith(
          void Function(GetArtifactVersionRequest) updates) =>
      super.copyWith((message) => updates(message as GetArtifactVersionRequest))
          as GetArtifactVersionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetArtifactVersionRequest() / GetArtifactVersionRequest.new instead')
  static GetArtifactVersionRequest create() => GetArtifactVersionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetArtifactVersionRequest._();
  @$core.override
  GetArtifactVersionRequest createEmptyInstance() =>
      GetArtifactVersionRequest._();
  @$core.pragma('dart2js:noInline')
  static GetArtifactVersionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetArtifactVersionRequest>(
          GetArtifactVersionRequest.$_createMessage);
  static GetArtifactVersionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get version => $_getI64(1);
  @$pb.TagNumber(2)
  set version($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);
}

class GetArtifactVersionResponse extends $pb.GeneratedMessage {
  factory GetArtifactVersionResponse({
    ArtifactVersionSummary? versionMeta,
    $core.Iterable<ArtifactVersionFile>? files,
  }) {
    final result = GetArtifactVersionResponse._();
    if (versionMeta != null) result.versionMeta = versionMeta;
    if (files != null) result.files.addAll(files);
    return result;
  }

  GetArtifactVersionResponse._();

  factory GetArtifactVersionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactVersionResponse()..mergeFromBuffer(data, registry);
  factory GetArtifactVersionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactVersionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetArtifactVersionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetArtifactVersionResponse.$_createMessage)
    ..aOM<ArtifactVersionSummary>(1, _omitFieldNames ? '' : 'versionMeta',
        subBuilder: ArtifactVersionSummary.$_createMessage)
    ..pPM<ArtifactVersionFile>(2, _omitFieldNames ? '' : 'files',
        subBuilder: ArtifactVersionFile.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactVersionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactVersionResponse copyWith(
          void Function(GetArtifactVersionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetArtifactVersionResponse))
          as GetArtifactVersionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetArtifactVersionResponse() / GetArtifactVersionResponse.new instead')
  static GetArtifactVersionResponse create() => GetArtifactVersionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetArtifactVersionResponse._();
  @$core.override
  GetArtifactVersionResponse createEmptyInstance() =>
      GetArtifactVersionResponse._();
  @$core.pragma('dart2js:noInline')
  static GetArtifactVersionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetArtifactVersionResponse>(
          GetArtifactVersionResponse.$_createMessage);
  static GetArtifactVersionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactVersionSummary get versionMeta => $_getN(0);
  @$pb.TagNumber(1)
  set versionMeta(ArtifactVersionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasVersionMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersionMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ArtifactVersionSummary ensureVersionMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<ArtifactVersionFile> get files => $_getList(1);
}

class GetArtifactDiffRequest extends $pb.GeneratedMessage {
  factory GetArtifactDiffRequest({
    $core.String? artifactId,
    $fixnum.Int64? fromVersion,
    $fixnum.Int64? toVersion,
  }) {
    final result = GetArtifactDiffRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    if (fromVersion != null) result.fromVersion = fromVersion;
    if (toVersion != null) result.toVersion = toVersion;
    return result;
  }

  GetArtifactDiffRequest._();

  factory GetArtifactDiffRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactDiffRequest()..mergeFromBuffer(data, registry);
  factory GetArtifactDiffRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactDiffRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetArtifactDiffRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetArtifactDiffRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'fromVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'toVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactDiffRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactDiffRequest copyWith(
          void Function(GetArtifactDiffRequest) updates) =>
      super.copyWith((message) => updates(message as GetArtifactDiffRequest))
          as GetArtifactDiffRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetArtifactDiffRequest() / GetArtifactDiffRequest.new instead')
  static GetArtifactDiffRequest create() => GetArtifactDiffRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetArtifactDiffRequest._();
  @$core.override
  GetArtifactDiffRequest createEmptyInstance() => GetArtifactDiffRequest._();
  @$core.pragma('dart2js:noInline')
  static GetArtifactDiffRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetArtifactDiffRequest>(
          GetArtifactDiffRequest.$_createMessage);
  static GetArtifactDiffRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get fromVersion => $_getI64(1);
  @$pb.TagNumber(2)
  set fromVersion($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFromVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get toVersion => $_getI64(2);
  @$pb.TagNumber(3)
  set toVersion($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearToVersion() => $_clearField(3);
}

class GetArtifactDiffResponse extends $pb.GeneratedMessage {
  factory GetArtifactDiffResponse({
    $core.String? artifactId,
    $fixnum.Int64? fromVersion,
    $fixnum.Int64? toVersion,
    $core.Iterable<ArtifactDiffEntry>? entries,
    $core.Iterable<$core.String>? changedPaths,
  }) {
    final result = GetArtifactDiffResponse._();
    if (artifactId != null) result.artifactId = artifactId;
    if (fromVersion != null) result.fromVersion = fromVersion;
    if (toVersion != null) result.toVersion = toVersion;
    if (entries != null) result.entries.addAll(entries);
    if (changedPaths != null) result.changedPaths.addAll(changedPaths);
    return result;
  }

  GetArtifactDiffResponse._();

  factory GetArtifactDiffResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactDiffResponse()..mergeFromBuffer(data, registry);
  factory GetArtifactDiffResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactDiffResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetArtifactDiffResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetArtifactDiffResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'fromVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'toVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPM<ArtifactDiffEntry>(4, _omitFieldNames ? '' : 'entries',
        subBuilder: ArtifactDiffEntry.$_createMessage)
    ..pPS(5, _omitFieldNames ? '' : 'changedPaths')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactDiffResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactDiffResponse copyWith(
          void Function(GetArtifactDiffResponse) updates) =>
      super.copyWith((message) => updates(message as GetArtifactDiffResponse))
          as GetArtifactDiffResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetArtifactDiffResponse() / GetArtifactDiffResponse.new instead')
  static GetArtifactDiffResponse create() => GetArtifactDiffResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetArtifactDiffResponse._();
  @$core.override
  GetArtifactDiffResponse createEmptyInstance() => GetArtifactDiffResponse._();
  @$core.pragma('dart2js:noInline')
  static GetArtifactDiffResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetArtifactDiffResponse>(
          GetArtifactDiffResponse.$_createMessage);
  static GetArtifactDiffResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get fromVersion => $_getI64(1);
  @$pb.TagNumber(2)
  set fromVersion($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFromVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get toVersion => $_getI64(2);
  @$pb.TagNumber(3)
  set toVersion($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearToVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<ArtifactDiffEntry> get entries => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get changedPaths => $_getList(4);
}

class UploadArtifactBlobChunkRequest extends $pb.GeneratedMessage {
  factory UploadArtifactBlobChunkRequest({
    $core.String? uploadId,
    $fixnum.Int64? offset,
    $core.List<$core.int>? chunk,
    $fixnum.Int64? totalBytes,
    $core.String? expectedSha256,
    $core.bool? isFinal,
  }) {
    final result = UploadArtifactBlobChunkRequest._();
    if (uploadId != null) result.uploadId = uploadId;
    if (offset != null) result.offset = offset;
    if (chunk != null) result.chunk = chunk;
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (expectedSha256 != null) result.expectedSha256 = expectedSha256;
    if (isFinal != null) result.isFinal = isFinal;
    return result;
  }

  UploadArtifactBlobChunkRequest._();

  factory UploadArtifactBlobChunkRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UploadArtifactBlobChunkRequest()..mergeFromBuffer(data, registry);
  factory UploadArtifactBlobChunkRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UploadArtifactBlobChunkRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UploadArtifactBlobChunkRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UploadArtifactBlobChunkRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uploadId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'offset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'chunk', $pb.PbFieldType.OY)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(5, _omitFieldNames ? '' : 'expectedSha256')
    ..aOB(6, _omitFieldNames ? '' : 'isFinal')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadArtifactBlobChunkRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadArtifactBlobChunkRequest copyWith(
          void Function(UploadArtifactBlobChunkRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UploadArtifactBlobChunkRequest))
          as UploadArtifactBlobChunkRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UploadArtifactBlobChunkRequest() / UploadArtifactBlobChunkRequest.new instead')
  static UploadArtifactBlobChunkRequest create() =>
      UploadArtifactBlobChunkRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UploadArtifactBlobChunkRequest._();
  @$core.override
  UploadArtifactBlobChunkRequest createEmptyInstance() =>
      UploadArtifactBlobChunkRequest._();
  @$core.pragma('dart2js:noInline')
  static UploadArtifactBlobChunkRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UploadArtifactBlobChunkRequest>(
          UploadArtifactBlobChunkRequest.$_createMessage);
  static UploadArtifactBlobChunkRequest? _defaultInstance;

  /// Empty on the first chunk to allocate a new upload session; required on subsequent chunks.
  @$pb.TagNumber(1)
  $core.String get uploadId => $_getSZ(0);
  @$pb.TagNumber(1)
  set uploadId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUploadId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUploadId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get offset => $_getI64(1);
  @$pb.TagNumber(2)
  set offset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get chunk => $_getN(2);
  @$pb.TagNumber(3)
  set chunk($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChunk() => $_has(2);
  @$pb.TagNumber(3)
  void clearChunk() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get totalBytes => $_getI64(3);
  @$pb.TagNumber(4)
  set totalBytes($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTotalBytes() => $_has(3);
  @$pb.TagNumber(4)
  void clearTotalBytes() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get expectedSha256 => $_getSZ(4);
  @$pb.TagNumber(5)
  set expectedSha256($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasExpectedSha256() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpectedSha256() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isFinal => $_getBF(5);
  @$pb.TagNumber(6)
  set isFinal($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsFinal() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsFinal() => $_clearField(6);
}

class UploadArtifactBlobChunkResponse extends $pb.GeneratedMessage {
  factory UploadArtifactBlobChunkResponse({
    $core.String? uploadId,
    $fixnum.Int64? receivedBytes,
    $core.bool? finalized,
    $core.String? blobSha256,
    $fixnum.Int64? sizeBytes,
  }) {
    final result = UploadArtifactBlobChunkResponse._();
    if (uploadId != null) result.uploadId = uploadId;
    if (receivedBytes != null) result.receivedBytes = receivedBytes;
    if (finalized != null) result.finalized = finalized;
    if (blobSha256 != null) result.blobSha256 = blobSha256;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    return result;
  }

  UploadArtifactBlobChunkResponse._();

  factory UploadArtifactBlobChunkResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UploadArtifactBlobChunkResponse()..mergeFromBuffer(data, registry);
  factory UploadArtifactBlobChunkResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UploadArtifactBlobChunkResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UploadArtifactBlobChunkResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UploadArtifactBlobChunkResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uploadId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'receivedBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'finalized')
    ..aOS(4, _omitFieldNames ? '' : 'blobSha256')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'sizeBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadArtifactBlobChunkResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadArtifactBlobChunkResponse copyWith(
          void Function(UploadArtifactBlobChunkResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UploadArtifactBlobChunkResponse))
          as UploadArtifactBlobChunkResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UploadArtifactBlobChunkResponse() / UploadArtifactBlobChunkResponse.new instead')
  static UploadArtifactBlobChunkResponse create() =>
      UploadArtifactBlobChunkResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UploadArtifactBlobChunkResponse._();
  @$core.override
  UploadArtifactBlobChunkResponse createEmptyInstance() =>
      UploadArtifactBlobChunkResponse._();
  @$core.pragma('dart2js:noInline')
  static UploadArtifactBlobChunkResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UploadArtifactBlobChunkResponse>(
          UploadArtifactBlobChunkResponse.$_createMessage);
  static UploadArtifactBlobChunkResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get uploadId => $_getSZ(0);
  @$pb.TagNumber(1)
  set uploadId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUploadId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUploadId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get receivedBytes => $_getI64(1);
  @$pb.TagNumber(2)
  set receivedBytes($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReceivedBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearReceivedBytes() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get finalized => $_getBF(2);
  @$pb.TagNumber(3)
  set finalized($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFinalized() => $_has(2);
  @$pb.TagNumber(3)
  void clearFinalized() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get blobSha256 => $_getSZ(3);
  @$pb.TagNumber(4)
  set blobSha256($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBlobSha256() => $_has(3);
  @$pb.TagNumber(4)
  void clearBlobSha256() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get sizeBytes => $_getI64(4);
  @$pb.TagNumber(5)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSizeBytes() => $_has(4);
  @$pb.TagNumber(5)
  void clearSizeBytes() => $_clearField(5);
}

class AbortArtifactBlobUploadRequest extends $pb.GeneratedMessage {
  factory AbortArtifactBlobUploadRequest({
    $core.String? uploadId,
  }) {
    final result = AbortArtifactBlobUploadRequest._();
    if (uploadId != null) result.uploadId = uploadId;
    return result;
  }

  AbortArtifactBlobUploadRequest._();

  factory AbortArtifactBlobUploadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AbortArtifactBlobUploadRequest()..mergeFromBuffer(data, registry);
  factory AbortArtifactBlobUploadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AbortArtifactBlobUploadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AbortArtifactBlobUploadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AbortArtifactBlobUploadRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uploadId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AbortArtifactBlobUploadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AbortArtifactBlobUploadRequest copyWith(
          void Function(AbortArtifactBlobUploadRequest) updates) =>
      super.copyWith(
              (message) => updates(message as AbortArtifactBlobUploadRequest))
          as AbortArtifactBlobUploadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AbortArtifactBlobUploadRequest() / AbortArtifactBlobUploadRequest.new instead')
  static AbortArtifactBlobUploadRequest create() =>
      AbortArtifactBlobUploadRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      AbortArtifactBlobUploadRequest._();
  @$core.override
  AbortArtifactBlobUploadRequest createEmptyInstance() =>
      AbortArtifactBlobUploadRequest._();
  @$core.pragma('dart2js:noInline')
  static AbortArtifactBlobUploadRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AbortArtifactBlobUploadRequest>(
          AbortArtifactBlobUploadRequest.$_createMessage);
  static AbortArtifactBlobUploadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get uploadId => $_getSZ(0);
  @$pb.TagNumber(1)
  set uploadId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUploadId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUploadId() => $_clearField(1);
}

class AbortArtifactBlobUploadResponse extends $pb.GeneratedMessage {
  factory AbortArtifactBlobUploadResponse({
    $core.bool? aborted,
  }) {
    final result = AbortArtifactBlobUploadResponse._();
    if (aborted != null) result.aborted = aborted;
    return result;
  }

  AbortArtifactBlobUploadResponse._();

  factory AbortArtifactBlobUploadResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AbortArtifactBlobUploadResponse()..mergeFromBuffer(data, registry);
  factory AbortArtifactBlobUploadResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AbortArtifactBlobUploadResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AbortArtifactBlobUploadResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AbortArtifactBlobUploadResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'aborted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AbortArtifactBlobUploadResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AbortArtifactBlobUploadResponse copyWith(
          void Function(AbortArtifactBlobUploadResponse) updates) =>
      super.copyWith(
              (message) => updates(message as AbortArtifactBlobUploadResponse))
          as AbortArtifactBlobUploadResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AbortArtifactBlobUploadResponse() / AbortArtifactBlobUploadResponse.new instead')
  static AbortArtifactBlobUploadResponse create() =>
      AbortArtifactBlobUploadResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      AbortArtifactBlobUploadResponse._();
  @$core.override
  AbortArtifactBlobUploadResponse createEmptyInstance() =>
      AbortArtifactBlobUploadResponse._();
  @$core.pragma('dart2js:noInline')
  static AbortArtifactBlobUploadResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AbortArtifactBlobUploadResponse>(
          AbortArtifactBlobUploadResponse.$_createMessage);
  static AbortArtifactBlobUploadResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get aborted => $_getBF(0);
  @$pb.TagNumber(1)
  set aborted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAborted() => $_has(0);
  @$pb.TagNumber(1)
  void clearAborted() => $_clearField(1);
}

class PullArtifactBlobRequest extends $pb.GeneratedMessage {
  factory PullArtifactBlobRequest({
    $core.String? blobSha256,
    $fixnum.Int64? offset,
    $core.int? chunkBytes,
  }) {
    final result = PullArtifactBlobRequest._();
    if (blobSha256 != null) result.blobSha256 = blobSha256;
    if (offset != null) result.offset = offset;
    if (chunkBytes != null) result.chunkBytes = chunkBytes;
    return result;
  }

  PullArtifactBlobRequest._();

  factory PullArtifactBlobRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PullArtifactBlobRequest()..mergeFromBuffer(data, registry);
  factory PullArtifactBlobRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PullArtifactBlobRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PullArtifactBlobRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PullArtifactBlobRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'blobSha256')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'offset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(3, _omitFieldNames ? '' : 'chunkBytes', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PullArtifactBlobRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PullArtifactBlobRequest copyWith(
          void Function(PullArtifactBlobRequest) updates) =>
      super.copyWith((message) => updates(message as PullArtifactBlobRequest))
          as PullArtifactBlobRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PullArtifactBlobRequest() / PullArtifactBlobRequest.new instead')
  static PullArtifactBlobRequest create() => PullArtifactBlobRequest._();
  static $pb.GeneratedMessage $_createMessage() => PullArtifactBlobRequest._();
  @$core.override
  PullArtifactBlobRequest createEmptyInstance() => PullArtifactBlobRequest._();
  @$core.pragma('dart2js:noInline')
  static PullArtifactBlobRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PullArtifactBlobRequest>(
          PullArtifactBlobRequest.$_createMessage);
  static PullArtifactBlobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get blobSha256 => $_getSZ(0);
  @$pb.TagNumber(1)
  set blobSha256($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBlobSha256() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlobSha256() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get offset => $_getI64(1);
  @$pb.TagNumber(2)
  set offset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get chunkBytes => $_getIZ(2);
  @$pb.TagNumber(3)
  set chunkBytes($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChunkBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearChunkBytes() => $_clearField(3);
}

class PullArtifactBlobResponse extends $pb.GeneratedMessage {
  factory PullArtifactBlobResponse({
    $core.String? blobSha256,
    $fixnum.Int64? offset,
    $fixnum.Int64? totalBytes,
    $core.List<$core.int>? chunk,
    $core.bool? eof,
  }) {
    final result = PullArtifactBlobResponse._();
    if (blobSha256 != null) result.blobSha256 = blobSha256;
    if (offset != null) result.offset = offset;
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (chunk != null) result.chunk = chunk;
    if (eof != null) result.eof = eof;
    return result;
  }

  PullArtifactBlobResponse._();

  factory PullArtifactBlobResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PullArtifactBlobResponse()..mergeFromBuffer(data, registry);
  factory PullArtifactBlobResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PullArtifactBlobResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PullArtifactBlobResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PullArtifactBlobResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'blobSha256')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'offset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'chunk', $pb.PbFieldType.OY)
    ..aOB(5, _omitFieldNames ? '' : 'eof')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PullArtifactBlobResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PullArtifactBlobResponse copyWith(
          void Function(PullArtifactBlobResponse) updates) =>
      super.copyWith((message) => updates(message as PullArtifactBlobResponse))
          as PullArtifactBlobResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PullArtifactBlobResponse() / PullArtifactBlobResponse.new instead')
  static PullArtifactBlobResponse create() => PullArtifactBlobResponse._();
  static $pb.GeneratedMessage $_createMessage() => PullArtifactBlobResponse._();
  @$core.override
  PullArtifactBlobResponse createEmptyInstance() =>
      PullArtifactBlobResponse._();
  @$core.pragma('dart2js:noInline')
  static PullArtifactBlobResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PullArtifactBlobResponse>(
          PullArtifactBlobResponse.$_createMessage);
  static PullArtifactBlobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get blobSha256 => $_getSZ(0);
  @$pb.TagNumber(1)
  set blobSha256($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBlobSha256() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlobSha256() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get offset => $_getI64(1);
  @$pb.TagNumber(2)
  set offset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get totalBytes => $_getI64(2);
  @$pb.TagNumber(3)
  set totalBytes($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalBytes() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get chunk => $_getN(3);
  @$pb.TagNumber(4)
  set chunk($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasChunk() => $_has(3);
  @$pb.TagNumber(4)
  void clearChunk() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get eof => $_getBF(4);
  @$pb.TagNumber(5)
  set eof($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEof() => $_has(4);
  @$pb.TagNumber(5)
  void clearEof() => $_clearField(5);
}

class CreateArtifactRequest extends $pb.GeneratedMessage {
  factory CreateArtifactRequest({
    $core.String? projectId,
    $core.String? sessionId,
    $core.String? title,
    $core.String? typeName,
    $core.String? note,
    $core.Iterable<ArtifactFileInput>? files,
    $core.String? linkedMountId,
    $core.String? linkedRelativePath,
  }) {
    final result = CreateArtifactRequest._();
    if (projectId != null) result.projectId = projectId;
    if (sessionId != null) result.sessionId = sessionId;
    if (title != null) result.title = title;
    if (typeName != null) result.typeName = typeName;
    if (note != null) result.note = note;
    if (files != null) result.files.addAll(files);
    if (linkedMountId != null) result.linkedMountId = linkedMountId;
    if (linkedRelativePath != null)
      result.linkedRelativePath = linkedRelativePath;
    return result;
  }

  CreateArtifactRequest._();

  factory CreateArtifactRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateArtifactRequest()..mergeFromBuffer(data, registry);
  factory CreateArtifactRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateArtifactRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateArtifactRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateArtifactRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'typeName')
    ..aOS(5, _omitFieldNames ? '' : 'note')
    ..pPM<ArtifactFileInput>(6, _omitFieldNames ? '' : 'files',
        subBuilder: ArtifactFileInput.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'linkedMountId')
    ..aOS(8, _omitFieldNames ? '' : 'linkedRelativePath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateArtifactRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateArtifactRequest copyWith(
          void Function(CreateArtifactRequest) updates) =>
      super.copyWith((message) => updates(message as CreateArtifactRequest))
          as CreateArtifactRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateArtifactRequest() / CreateArtifactRequest.new instead')
  static CreateArtifactRequest create() => CreateArtifactRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateArtifactRequest._();
  @$core.override
  CreateArtifactRequest createEmptyInstance() => CreateArtifactRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateArtifactRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateArtifactRequest>(
          CreateArtifactRequest.$_createMessage);
  static CreateArtifactRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get typeName => $_getSZ(3);
  @$pb.TagNumber(4)
  set typeName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTypeName() => $_has(3);
  @$pb.TagNumber(4)
  void clearTypeName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get note => $_getSZ(4);
  @$pb.TagNumber(5)
  set note($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNote() => $_has(4);
  @$pb.TagNumber(5)
  void clearNote() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<ArtifactFileInput> get files => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get linkedMountId => $_getSZ(6);
  @$pb.TagNumber(7)
  set linkedMountId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLinkedMountId() => $_has(6);
  @$pb.TagNumber(7)
  void clearLinkedMountId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get linkedRelativePath => $_getSZ(7);
  @$pb.TagNumber(8)
  set linkedRelativePath($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLinkedRelativePath() => $_has(7);
  @$pb.TagNumber(8)
  void clearLinkedRelativePath() => $_clearField(8);
}

class CreateArtifactResponse extends $pb.GeneratedMessage {
  factory CreateArtifactResponse({
    ArtifactSummary? artifact,
    ArtifactVersionSummary? versionMeta,
    $core.Iterable<ArtifactVersionFile>? files,
  }) {
    final result = CreateArtifactResponse._();
    if (artifact != null) result.artifact = artifact;
    if (versionMeta != null) result.versionMeta = versionMeta;
    if (files != null) result.files.addAll(files);
    return result;
  }

  CreateArtifactResponse._();

  factory CreateArtifactResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateArtifactResponse()..mergeFromBuffer(data, registry);
  factory CreateArtifactResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateArtifactResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateArtifactResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateArtifactResponse.$_createMessage)
    ..aOM<ArtifactSummary>(1, _omitFieldNames ? '' : 'artifact',
        subBuilder: ArtifactSummary.$_createMessage)
    ..aOM<ArtifactVersionSummary>(2, _omitFieldNames ? '' : 'versionMeta',
        subBuilder: ArtifactVersionSummary.$_createMessage)
    ..pPM<ArtifactVersionFile>(3, _omitFieldNames ? '' : 'files',
        subBuilder: ArtifactVersionFile.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateArtifactResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateArtifactResponse copyWith(
          void Function(CreateArtifactResponse) updates) =>
      super.copyWith((message) => updates(message as CreateArtifactResponse))
          as CreateArtifactResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateArtifactResponse() / CreateArtifactResponse.new instead')
  static CreateArtifactResponse create() => CreateArtifactResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateArtifactResponse._();
  @$core.override
  CreateArtifactResponse createEmptyInstance() => CreateArtifactResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateArtifactResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateArtifactResponse>(
          CreateArtifactResponse.$_createMessage);
  static CreateArtifactResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactSummary get artifact => $_getN(0);
  @$pb.TagNumber(1)
  set artifact(ArtifactSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifact() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifact() => $_clearField(1);
  @$pb.TagNumber(1)
  ArtifactSummary ensureArtifact() => $_ensure(0);

  @$pb.TagNumber(2)
  ArtifactVersionSummary get versionMeta => $_getN(1);
  @$pb.TagNumber(2)
  set versionMeta(ArtifactVersionSummary value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasVersionMeta() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersionMeta() => $_clearField(2);
  @$pb.TagNumber(2)
  ArtifactVersionSummary ensureVersionMeta() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<ArtifactVersionFile> get files => $_getList(2);
}

class UpdateArtifactRequest extends $pb.GeneratedMessage {
  factory UpdateArtifactRequest({
    $core.String? artifactId,
    $fixnum.Int64? baseVersion,
    $core.String? sessionId,
    $core.String? title,
    $core.String? note,
    $core.bool? replaceAllFiles,
    $core.Iterable<ArtifactFileInput>? files,
    $core.Iterable<ArtifactTextEdit>? edits,
    $core.Iterable<$core.String>? deletePaths,
    $core.String? linkedExpectedSha256,
  }) {
    final result = UpdateArtifactRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    if (baseVersion != null) result.baseVersion = baseVersion;
    if (sessionId != null) result.sessionId = sessionId;
    if (title != null) result.title = title;
    if (note != null) result.note = note;
    if (replaceAllFiles != null) result.replaceAllFiles = replaceAllFiles;
    if (files != null) result.files.addAll(files);
    if (edits != null) result.edits.addAll(edits);
    if (deletePaths != null) result.deletePaths.addAll(deletePaths);
    if (linkedExpectedSha256 != null)
      result.linkedExpectedSha256 = linkedExpectedSha256;
    return result;
  }

  UpdateArtifactRequest._();

  factory UpdateArtifactRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateArtifactRequest()..mergeFromBuffer(data, registry);
  factory UpdateArtifactRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateArtifactRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateArtifactRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateArtifactRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'baseVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'note')
    ..aOB(6, _omitFieldNames ? '' : 'replaceAllFiles')
    ..pPM<ArtifactFileInput>(7, _omitFieldNames ? '' : 'files',
        subBuilder: ArtifactFileInput.$_createMessage)
    ..pPM<ArtifactTextEdit>(8, _omitFieldNames ? '' : 'edits',
        subBuilder: ArtifactTextEdit.$_createMessage)
    ..pPS(9, _omitFieldNames ? '' : 'deletePaths')
    ..aOS(10, _omitFieldNames ? '' : 'linkedExpectedSha256')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateArtifactRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateArtifactRequest copyWith(
          void Function(UpdateArtifactRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateArtifactRequest))
          as UpdateArtifactRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateArtifactRequest() / UpdateArtifactRequest.new instead')
  static UpdateArtifactRequest create() => UpdateArtifactRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateArtifactRequest._();
  @$core.override
  UpdateArtifactRequest createEmptyInstance() => UpdateArtifactRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateArtifactRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateArtifactRequest>(
          UpdateArtifactRequest.$_createMessage);
  static UpdateArtifactRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get baseVersion => $_getI64(1);
  @$pb.TagNumber(2)
  set baseVersion($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBaseVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearBaseVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get note => $_getSZ(4);
  @$pb.TagNumber(5)
  set note($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNote() => $_has(4);
  @$pb.TagNumber(5)
  void clearNote() => $_clearField(5);

  /// When replace_all_files is true, files represent the full new version snapshot;
  /// otherwise files/edits/delete_paths patch the base_version snapshot.
  @$pb.TagNumber(6)
  $core.bool get replaceAllFiles => $_getBF(5);
  @$pb.TagNumber(6)
  set replaceAllFiles($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReplaceAllFiles() => $_has(5);
  @$pb.TagNumber(6)
  void clearReplaceAllFiles() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<ArtifactFileInput> get files => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<ArtifactTextEdit> get edits => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<$core.String> get deletePaths => $_getList(8);

  @$pb.TagNumber(10)
  $core.String get linkedExpectedSha256 => $_getSZ(9);
  @$pb.TagNumber(10)
  set linkedExpectedSha256($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasLinkedExpectedSha256() => $_has(9);
  @$pb.TagNumber(10)
  void clearLinkedExpectedSha256() => $_clearField(10);
}

class UpdateArtifactResponse extends $pb.GeneratedMessage {
  factory UpdateArtifactResponse({
    ArtifactSummary? artifact,
    ArtifactVersionSummary? versionMeta,
    $core.Iterable<ArtifactVersionFile>? files,
    $core.bool? conflict,
    $fixnum.Int64? latestVersion,
    $core.Iterable<$core.String>? changedPaths,
  }) {
    final result = UpdateArtifactResponse._();
    if (artifact != null) result.artifact = artifact;
    if (versionMeta != null) result.versionMeta = versionMeta;
    if (files != null) result.files.addAll(files);
    if (conflict != null) result.conflict = conflict;
    if (latestVersion != null) result.latestVersion = latestVersion;
    if (changedPaths != null) result.changedPaths.addAll(changedPaths);
    return result;
  }

  UpdateArtifactResponse._();

  factory UpdateArtifactResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateArtifactResponse()..mergeFromBuffer(data, registry);
  factory UpdateArtifactResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateArtifactResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateArtifactResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateArtifactResponse.$_createMessage)
    ..aOM<ArtifactSummary>(1, _omitFieldNames ? '' : 'artifact',
        subBuilder: ArtifactSummary.$_createMessage)
    ..aOM<ArtifactVersionSummary>(2, _omitFieldNames ? '' : 'versionMeta',
        subBuilder: ArtifactVersionSummary.$_createMessage)
    ..pPM<ArtifactVersionFile>(3, _omitFieldNames ? '' : 'files',
        subBuilder: ArtifactVersionFile.$_createMessage)
    ..aOB(4, _omitFieldNames ? '' : 'conflict')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'latestVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPS(6, _omitFieldNames ? '' : 'changedPaths')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateArtifactResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateArtifactResponse copyWith(
          void Function(UpdateArtifactResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateArtifactResponse))
          as UpdateArtifactResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateArtifactResponse() / UpdateArtifactResponse.new instead')
  static UpdateArtifactResponse create() => UpdateArtifactResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateArtifactResponse._();
  @$core.override
  UpdateArtifactResponse createEmptyInstance() => UpdateArtifactResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateArtifactResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateArtifactResponse>(
          UpdateArtifactResponse.$_createMessage);
  static UpdateArtifactResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactSummary get artifact => $_getN(0);
  @$pb.TagNumber(1)
  set artifact(ArtifactSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifact() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifact() => $_clearField(1);
  @$pb.TagNumber(1)
  ArtifactSummary ensureArtifact() => $_ensure(0);

  @$pb.TagNumber(2)
  ArtifactVersionSummary get versionMeta => $_getN(1);
  @$pb.TagNumber(2)
  set versionMeta(ArtifactVersionSummary value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasVersionMeta() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersionMeta() => $_clearField(2);
  @$pb.TagNumber(2)
  ArtifactVersionSummary ensureVersionMeta() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<ArtifactVersionFile> get files => $_getList(2);

  @$pb.TagNumber(4)
  $core.bool get conflict => $_getBF(3);
  @$pb.TagNumber(4)
  set conflict($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasConflict() => $_has(3);
  @$pb.TagNumber(4)
  void clearConflict() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get latestVersion => $_getI64(4);
  @$pb.TagNumber(5)
  set latestVersion($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLatestVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearLatestVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get changedPaths => $_getList(5);
}

class RestoreArtifactVersionRequest extends $pb.GeneratedMessage {
  factory RestoreArtifactVersionRequest({
    $core.String? artifactId,
    $fixnum.Int64? targetVersion,
    $fixnum.Int64? baseVersion,
    $core.String? sessionId,
    $core.String? note,
  }) {
    final result = RestoreArtifactVersionRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    if (targetVersion != null) result.targetVersion = targetVersion;
    if (baseVersion != null) result.baseVersion = baseVersion;
    if (sessionId != null) result.sessionId = sessionId;
    if (note != null) result.note = note;
    return result;
  }

  RestoreArtifactVersionRequest._();

  factory RestoreArtifactVersionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreArtifactVersionRequest()..mergeFromBuffer(data, registry);
  factory RestoreArtifactVersionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreArtifactVersionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RestoreArtifactVersionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RestoreArtifactVersionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'targetVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'baseVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'sessionId')
    ..aOS(5, _omitFieldNames ? '' : 'note')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreArtifactVersionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreArtifactVersionRequest copyWith(
          void Function(RestoreArtifactVersionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RestoreArtifactVersionRequest))
          as RestoreArtifactVersionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RestoreArtifactVersionRequest() / RestoreArtifactVersionRequest.new instead')
  static RestoreArtifactVersionRequest create() =>
      RestoreArtifactVersionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RestoreArtifactVersionRequest._();
  @$core.override
  RestoreArtifactVersionRequest createEmptyInstance() =>
      RestoreArtifactVersionRequest._();
  @$core.pragma('dart2js:noInline')
  static RestoreArtifactVersionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RestoreArtifactVersionRequest>(
          RestoreArtifactVersionRequest.$_createMessage);
  static RestoreArtifactVersionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get targetVersion => $_getI64(1);
  @$pb.TagNumber(2)
  set targetVersion($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get baseVersion => $_getI64(2);
  @$pb.TagNumber(3)
  set baseVersion($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBaseVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearBaseVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sessionId => $_getSZ(3);
  @$pb.TagNumber(4)
  set sessionId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSessionId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSessionId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get note => $_getSZ(4);
  @$pb.TagNumber(5)
  set note($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNote() => $_has(4);
  @$pb.TagNumber(5)
  void clearNote() => $_clearField(5);
}

class RestoreArtifactVersionResponse extends $pb.GeneratedMessage {
  factory RestoreArtifactVersionResponse({
    ArtifactSummary? artifact,
    ArtifactVersionSummary? versionMeta,
    $core.Iterable<ArtifactVersionFile>? files,
  }) {
    final result = RestoreArtifactVersionResponse._();
    if (artifact != null) result.artifact = artifact;
    if (versionMeta != null) result.versionMeta = versionMeta;
    if (files != null) result.files.addAll(files);
    return result;
  }

  RestoreArtifactVersionResponse._();

  factory RestoreArtifactVersionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreArtifactVersionResponse()..mergeFromBuffer(data, registry);
  factory RestoreArtifactVersionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreArtifactVersionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RestoreArtifactVersionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RestoreArtifactVersionResponse.$_createMessage)
    ..aOM<ArtifactSummary>(1, _omitFieldNames ? '' : 'artifact',
        subBuilder: ArtifactSummary.$_createMessage)
    ..aOM<ArtifactVersionSummary>(2, _omitFieldNames ? '' : 'versionMeta',
        subBuilder: ArtifactVersionSummary.$_createMessage)
    ..pPM<ArtifactVersionFile>(3, _omitFieldNames ? '' : 'files',
        subBuilder: ArtifactVersionFile.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreArtifactVersionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreArtifactVersionResponse copyWith(
          void Function(RestoreArtifactVersionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RestoreArtifactVersionResponse))
          as RestoreArtifactVersionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RestoreArtifactVersionResponse() / RestoreArtifactVersionResponse.new instead')
  static RestoreArtifactVersionResponse create() =>
      RestoreArtifactVersionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RestoreArtifactVersionResponse._();
  @$core.override
  RestoreArtifactVersionResponse createEmptyInstance() =>
      RestoreArtifactVersionResponse._();
  @$core.pragma('dart2js:noInline')
  static RestoreArtifactVersionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RestoreArtifactVersionResponse>(
          RestoreArtifactVersionResponse.$_createMessage);
  static RestoreArtifactVersionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactSummary get artifact => $_getN(0);
  @$pb.TagNumber(1)
  set artifact(ArtifactSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifact() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifact() => $_clearField(1);
  @$pb.TagNumber(1)
  ArtifactSummary ensureArtifact() => $_ensure(0);

  @$pb.TagNumber(2)
  ArtifactVersionSummary get versionMeta => $_getN(1);
  @$pb.TagNumber(2)
  set versionMeta(ArtifactVersionSummary value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasVersionMeta() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersionMeta() => $_clearField(2);
  @$pb.TagNumber(2)
  ArtifactVersionSummary ensureVersionMeta() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<ArtifactVersionFile> get files => $_getList(2);
}

class RenameArtifactRequest extends $pb.GeneratedMessage {
  factory RenameArtifactRequest({
    $core.String? artifactId,
    $core.String? title,
  }) {
    final result = RenameArtifactRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    if (title != null) result.title = title;
    return result;
  }

  RenameArtifactRequest._();

  factory RenameArtifactRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RenameArtifactRequest()..mergeFromBuffer(data, registry);
  factory RenameArtifactRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RenameArtifactRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RenameArtifactRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RenameArtifactRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RenameArtifactRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RenameArtifactRequest copyWith(
          void Function(RenameArtifactRequest) updates) =>
      super.copyWith((message) => updates(message as RenameArtifactRequest))
          as RenameArtifactRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RenameArtifactRequest() / RenameArtifactRequest.new instead')
  static RenameArtifactRequest create() => RenameArtifactRequest._();
  static $pb.GeneratedMessage $_createMessage() => RenameArtifactRequest._();
  @$core.override
  RenameArtifactRequest createEmptyInstance() => RenameArtifactRequest._();
  @$core.pragma('dart2js:noInline')
  static RenameArtifactRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RenameArtifactRequest>(
          RenameArtifactRequest.$_createMessage);
  static RenameArtifactRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);
}

class RenameArtifactResponse extends $pb.GeneratedMessage {
  factory RenameArtifactResponse({
    ArtifactSummary? artifact,
  }) {
    final result = RenameArtifactResponse._();
    if (artifact != null) result.artifact = artifact;
    return result;
  }

  RenameArtifactResponse._();

  factory RenameArtifactResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RenameArtifactResponse()..mergeFromBuffer(data, registry);
  factory RenameArtifactResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RenameArtifactResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RenameArtifactResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RenameArtifactResponse.$_createMessage)
    ..aOM<ArtifactSummary>(1, _omitFieldNames ? '' : 'artifact',
        subBuilder: ArtifactSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RenameArtifactResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RenameArtifactResponse copyWith(
          void Function(RenameArtifactResponse) updates) =>
      super.copyWith((message) => updates(message as RenameArtifactResponse))
          as RenameArtifactResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RenameArtifactResponse() / RenameArtifactResponse.new instead')
  static RenameArtifactResponse create() => RenameArtifactResponse._();
  static $pb.GeneratedMessage $_createMessage() => RenameArtifactResponse._();
  @$core.override
  RenameArtifactResponse createEmptyInstance() => RenameArtifactResponse._();
  @$core.pragma('dart2js:noInline')
  static RenameArtifactResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RenameArtifactResponse>(
          RenameArtifactResponse.$_createMessage);
  static RenameArtifactResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactSummary get artifact => $_getN(0);
  @$pb.TagNumber(1)
  set artifact(ArtifactSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifact() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifact() => $_clearField(1);
  @$pb.TagNumber(1)
  ArtifactSummary ensureArtifact() => $_ensure(0);
}

class DeleteArtifactRequest extends $pb.GeneratedMessage {
  factory DeleteArtifactRequest({
    $core.String? artifactId,
  }) {
    final result = DeleteArtifactRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    return result;
  }

  DeleteArtifactRequest._();

  factory DeleteArtifactRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteArtifactRequest()..mergeFromBuffer(data, registry);
  factory DeleteArtifactRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteArtifactRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteArtifactRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteArtifactRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteArtifactRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteArtifactRequest copyWith(
          void Function(DeleteArtifactRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteArtifactRequest))
          as DeleteArtifactRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteArtifactRequest() / DeleteArtifactRequest.new instead')
  static DeleteArtifactRequest create() => DeleteArtifactRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteArtifactRequest._();
  @$core.override
  DeleteArtifactRequest createEmptyInstance() => DeleteArtifactRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteArtifactRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteArtifactRequest>(
          DeleteArtifactRequest.$_createMessage);
  static DeleteArtifactRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);
}

class DeleteArtifactResponse extends $pb.GeneratedMessage {
  factory DeleteArtifactResponse({
    ArtifactSummary? artifact,
  }) {
    final result = DeleteArtifactResponse._();
    if (artifact != null) result.artifact = artifact;
    return result;
  }

  DeleteArtifactResponse._();

  factory DeleteArtifactResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteArtifactResponse()..mergeFromBuffer(data, registry);
  factory DeleteArtifactResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteArtifactResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteArtifactResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteArtifactResponse.$_createMessage)
    ..aOM<ArtifactSummary>(1, _omitFieldNames ? '' : 'artifact',
        subBuilder: ArtifactSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteArtifactResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteArtifactResponse copyWith(
          void Function(DeleteArtifactResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteArtifactResponse))
          as DeleteArtifactResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteArtifactResponse() / DeleteArtifactResponse.new instead')
  static DeleteArtifactResponse create() => DeleteArtifactResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteArtifactResponse._();
  @$core.override
  DeleteArtifactResponse createEmptyInstance() => DeleteArtifactResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteArtifactResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteArtifactResponse>(
          DeleteArtifactResponse.$_createMessage);
  static DeleteArtifactResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactSummary get artifact => $_getN(0);
  @$pb.TagNumber(1)
  set artifact(ArtifactSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifact() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifact() => $_clearField(1);
  @$pb.TagNumber(1)
  ArtifactSummary ensureArtifact() => $_ensure(0);
}

class RestoreDeletedArtifactRequest extends $pb.GeneratedMessage {
  factory RestoreDeletedArtifactRequest({
    $core.String? artifactId,
  }) {
    final result = RestoreDeletedArtifactRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    return result;
  }

  RestoreDeletedArtifactRequest._();

  factory RestoreDeletedArtifactRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreDeletedArtifactRequest()..mergeFromBuffer(data, registry);
  factory RestoreDeletedArtifactRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreDeletedArtifactRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RestoreDeletedArtifactRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RestoreDeletedArtifactRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreDeletedArtifactRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreDeletedArtifactRequest copyWith(
          void Function(RestoreDeletedArtifactRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RestoreDeletedArtifactRequest))
          as RestoreDeletedArtifactRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RestoreDeletedArtifactRequest() / RestoreDeletedArtifactRequest.new instead')
  static RestoreDeletedArtifactRequest create() =>
      RestoreDeletedArtifactRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RestoreDeletedArtifactRequest._();
  @$core.override
  RestoreDeletedArtifactRequest createEmptyInstance() =>
      RestoreDeletedArtifactRequest._();
  @$core.pragma('dart2js:noInline')
  static RestoreDeletedArtifactRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RestoreDeletedArtifactRequest>(
          RestoreDeletedArtifactRequest.$_createMessage);
  static RestoreDeletedArtifactRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);
}

class RestoreDeletedArtifactResponse extends $pb.GeneratedMessage {
  factory RestoreDeletedArtifactResponse({
    ArtifactSummary? artifact,
  }) {
    final result = RestoreDeletedArtifactResponse._();
    if (artifact != null) result.artifact = artifact;
    return result;
  }

  RestoreDeletedArtifactResponse._();

  factory RestoreDeletedArtifactResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreDeletedArtifactResponse()..mergeFromBuffer(data, registry);
  factory RestoreDeletedArtifactResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreDeletedArtifactResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RestoreDeletedArtifactResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RestoreDeletedArtifactResponse.$_createMessage)
    ..aOM<ArtifactSummary>(1, _omitFieldNames ? '' : 'artifact',
        subBuilder: ArtifactSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreDeletedArtifactResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreDeletedArtifactResponse copyWith(
          void Function(RestoreDeletedArtifactResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RestoreDeletedArtifactResponse))
          as RestoreDeletedArtifactResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RestoreDeletedArtifactResponse() / RestoreDeletedArtifactResponse.new instead')
  static RestoreDeletedArtifactResponse create() =>
      RestoreDeletedArtifactResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RestoreDeletedArtifactResponse._();
  @$core.override
  RestoreDeletedArtifactResponse createEmptyInstance() =>
      RestoreDeletedArtifactResponse._();
  @$core.pragma('dart2js:noInline')
  static RestoreDeletedArtifactResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RestoreDeletedArtifactResponse>(
          RestoreDeletedArtifactResponse.$_createMessage);
  static RestoreDeletedArtifactResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactSummary get artifact => $_getN(0);
  @$pb.TagNumber(1)
  set artifact(ArtifactSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifact() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifact() => $_clearField(1);
  @$pb.TagNumber(1)
  ArtifactSummary ensureArtifact() => $_ensure(0);
}

class EraseArtifactRequest extends $pb.GeneratedMessage {
  factory EraseArtifactRequest({
    $core.String? artifactId,
  }) {
    final result = EraseArtifactRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    return result;
  }

  EraseArtifactRequest._();

  factory EraseArtifactRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EraseArtifactRequest()..mergeFromBuffer(data, registry);
  factory EraseArtifactRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EraseArtifactRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EraseArtifactRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: EraseArtifactRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EraseArtifactRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EraseArtifactRequest copyWith(void Function(EraseArtifactRequest) updates) =>
      super.copyWith((message) => updates(message as EraseArtifactRequest))
          as EraseArtifactRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EraseArtifactRequest() / EraseArtifactRequest.new instead')
  static EraseArtifactRequest create() => EraseArtifactRequest._();
  static $pb.GeneratedMessage $_createMessage() => EraseArtifactRequest._();
  @$core.override
  EraseArtifactRequest createEmptyInstance() => EraseArtifactRequest._();
  @$core.pragma('dart2js:noInline')
  static EraseArtifactRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EraseArtifactRequest>(
          EraseArtifactRequest.$_createMessage);
  static EraseArtifactRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);
}

class EraseArtifactResponse extends $pb.GeneratedMessage {
  factory EraseArtifactResponse({
    $core.bool? erased,
    $fixnum.Int64? purgedBlobs,
  }) {
    final result = EraseArtifactResponse._();
    if (erased != null) result.erased = erased;
    if (purgedBlobs != null) result.purgedBlobs = purgedBlobs;
    return result;
  }

  EraseArtifactResponse._();

  factory EraseArtifactResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EraseArtifactResponse()..mergeFromBuffer(data, registry);
  factory EraseArtifactResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EraseArtifactResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EraseArtifactResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: EraseArtifactResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'erased')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'purgedBlobs', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EraseArtifactResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EraseArtifactResponse copyWith(
          void Function(EraseArtifactResponse) updates) =>
      super.copyWith((message) => updates(message as EraseArtifactResponse))
          as EraseArtifactResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EraseArtifactResponse() / EraseArtifactResponse.new instead')
  static EraseArtifactResponse create() => EraseArtifactResponse._();
  static $pb.GeneratedMessage $_createMessage() => EraseArtifactResponse._();
  @$core.override
  EraseArtifactResponse createEmptyInstance() => EraseArtifactResponse._();
  @$core.pragma('dart2js:noInline')
  static EraseArtifactResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EraseArtifactResponse>(
          EraseArtifactResponse.$_createMessage);
  static EraseArtifactResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get erased => $_getBF(0);
  @$pb.TagNumber(1)
  set erased($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasErased() => $_has(0);
  @$pb.TagNumber(1)
  void clearErased() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get purgedBlobs => $_getI64(1);
  @$pb.TagNumber(2)
  set purgedBlobs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPurgedBlobs() => $_has(1);
  @$pb.TagNumber(2)
  void clearPurgedBlobs() => $_clearField(2);
}

class PurgeExpiredArtifactsRequest extends $pb.GeneratedMessage {
  factory PurgeExpiredArtifactsRequest({
    $fixnum.Int64? retentionMs,
  }) {
    final result = PurgeExpiredArtifactsRequest._();
    if (retentionMs != null) result.retentionMs = retentionMs;
    return result;
  }

  PurgeExpiredArtifactsRequest._();

  factory PurgeExpiredArtifactsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PurgeExpiredArtifactsRequest()..mergeFromBuffer(data, registry);
  factory PurgeExpiredArtifactsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PurgeExpiredArtifactsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PurgeExpiredArtifactsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PurgeExpiredArtifactsRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'retentionMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurgeExpiredArtifactsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurgeExpiredArtifactsRequest copyWith(
          void Function(PurgeExpiredArtifactsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as PurgeExpiredArtifactsRequest))
          as PurgeExpiredArtifactsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PurgeExpiredArtifactsRequest() / PurgeExpiredArtifactsRequest.new instead')
  static PurgeExpiredArtifactsRequest create() =>
      PurgeExpiredArtifactsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      PurgeExpiredArtifactsRequest._();
  @$core.override
  PurgeExpiredArtifactsRequest createEmptyInstance() =>
      PurgeExpiredArtifactsRequest._();
  @$core.pragma('dart2js:noInline')
  static PurgeExpiredArtifactsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PurgeExpiredArtifactsRequest>(
          PurgeExpiredArtifactsRequest.$_createMessage);
  static PurgeExpiredArtifactsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get retentionMs => $_getI64(0);
  @$pb.TagNumber(1)
  set retentionMs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRetentionMs() => $_has(0);
  @$pb.TagNumber(1)
  void clearRetentionMs() => $_clearField(1);
}

class PurgeExpiredArtifactsResponse extends $pb.GeneratedMessage {
  factory PurgeExpiredArtifactsResponse({
    $fixnum.Int64? purgedArtifacts,
    $fixnum.Int64? purgedBlobs,
    $fixnum.Int64? reclaimedBytes,
  }) {
    final result = PurgeExpiredArtifactsResponse._();
    if (purgedArtifacts != null) result.purgedArtifacts = purgedArtifacts;
    if (purgedBlobs != null) result.purgedBlobs = purgedBlobs;
    if (reclaimedBytes != null) result.reclaimedBytes = reclaimedBytes;
    return result;
  }

  PurgeExpiredArtifactsResponse._();

  factory PurgeExpiredArtifactsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PurgeExpiredArtifactsResponse()..mergeFromBuffer(data, registry);
  factory PurgeExpiredArtifactsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PurgeExpiredArtifactsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PurgeExpiredArtifactsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PurgeExpiredArtifactsResponse.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'purgedArtifacts', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'purgedBlobs', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'reclaimedBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurgeExpiredArtifactsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurgeExpiredArtifactsResponse copyWith(
          void Function(PurgeExpiredArtifactsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as PurgeExpiredArtifactsResponse))
          as PurgeExpiredArtifactsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PurgeExpiredArtifactsResponse() / PurgeExpiredArtifactsResponse.new instead')
  static PurgeExpiredArtifactsResponse create() =>
      PurgeExpiredArtifactsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      PurgeExpiredArtifactsResponse._();
  @$core.override
  PurgeExpiredArtifactsResponse createEmptyInstance() =>
      PurgeExpiredArtifactsResponse._();
  @$core.pragma('dart2js:noInline')
  static PurgeExpiredArtifactsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PurgeExpiredArtifactsResponse>(
          PurgeExpiredArtifactsResponse.$_createMessage);
  static PurgeExpiredArtifactsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get purgedArtifacts => $_getI64(0);
  @$pb.TagNumber(1)
  set purgedArtifacts($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPurgedArtifacts() => $_has(0);
  @$pb.TagNumber(1)
  void clearPurgedArtifacts() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get purgedBlobs => $_getI64(1);
  @$pb.TagNumber(2)
  set purgedBlobs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPurgedBlobs() => $_has(1);
  @$pb.TagNumber(2)
  void clearPurgedBlobs() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get reclaimedBytes => $_getI64(2);
  @$pb.TagNumber(3)
  set reclaimedBytes($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReclaimedBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearReclaimedBytes() => $_clearField(3);
}

class MarkArtifactSeenRequest extends $pb.GeneratedMessage {
  factory MarkArtifactSeenRequest({
    $core.String? artifactId,
    $fixnum.Int64? version,
  }) {
    final result = MarkArtifactSeenRequest._();
    if (artifactId != null) result.artifactId = artifactId;
    if (version != null) result.version = version;
    return result;
  }

  MarkArtifactSeenRequest._();

  factory MarkArtifactSeenRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkArtifactSeenRequest()..mergeFromBuffer(data, registry);
  factory MarkArtifactSeenRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkArtifactSeenRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarkArtifactSeenRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarkArtifactSeenRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkArtifactSeenRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkArtifactSeenRequest copyWith(
          void Function(MarkArtifactSeenRequest) updates) =>
      super.copyWith((message) => updates(message as MarkArtifactSeenRequest))
          as MarkArtifactSeenRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarkArtifactSeenRequest() / MarkArtifactSeenRequest.new instead')
  static MarkArtifactSeenRequest create() => MarkArtifactSeenRequest._();
  static $pb.GeneratedMessage $_createMessage() => MarkArtifactSeenRequest._();
  @$core.override
  MarkArtifactSeenRequest createEmptyInstance() => MarkArtifactSeenRequest._();
  @$core.pragma('dart2js:noInline')
  static MarkArtifactSeenRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkArtifactSeenRequest>(
          MarkArtifactSeenRequest.$_createMessage);
  static MarkArtifactSeenRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get version => $_getI64(1);
  @$pb.TagNumber(2)
  set version($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);
}

class MarkArtifactSeenResponse extends $pb.GeneratedMessage {
  factory MarkArtifactSeenResponse({
    $core.String? artifactId,
    $fixnum.Int64? seenVersion,
  }) {
    final result = MarkArtifactSeenResponse._();
    if (artifactId != null) result.artifactId = artifactId;
    if (seenVersion != null) result.seenVersion = seenVersion;
    return result;
  }

  MarkArtifactSeenResponse._();

  factory MarkArtifactSeenResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkArtifactSeenResponse()..mergeFromBuffer(data, registry);
  factory MarkArtifactSeenResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkArtifactSeenResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarkArtifactSeenResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarkArtifactSeenResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'seenVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkArtifactSeenResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkArtifactSeenResponse copyWith(
          void Function(MarkArtifactSeenResponse) updates) =>
      super.copyWith((message) => updates(message as MarkArtifactSeenResponse))
          as MarkArtifactSeenResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarkArtifactSeenResponse() / MarkArtifactSeenResponse.new instead')
  static MarkArtifactSeenResponse create() => MarkArtifactSeenResponse._();
  static $pb.GeneratedMessage $_createMessage() => MarkArtifactSeenResponse._();
  @$core.override
  MarkArtifactSeenResponse createEmptyInstance() =>
      MarkArtifactSeenResponse._();
  @$core.pragma('dart2js:noInline')
  static MarkArtifactSeenResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkArtifactSeenResponse>(
          MarkArtifactSeenResponse.$_createMessage);
  static MarkArtifactSeenResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seenVersion => $_getI64(1);
  @$pb.TagNumber(2)
  set seenVersion($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeenVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeenVersion() => $_clearField(2);
}

class WatchArtifactEventsRequest extends $pb.GeneratedMessage {
  factory WatchArtifactEventsRequest({
    $core.String? projectId,
    $core.String? sessionId,
    $core.String? artifactId,
  }) {
    final result = WatchArtifactEventsRequest._();
    if (projectId != null) result.projectId = projectId;
    if (sessionId != null) result.sessionId = sessionId;
    if (artifactId != null) result.artifactId = artifactId;
    return result;
  }

  WatchArtifactEventsRequest._();

  factory WatchArtifactEventsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchArtifactEventsRequest()..mergeFromBuffer(data, registry);
  factory WatchArtifactEventsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchArtifactEventsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchArtifactEventsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WatchArtifactEventsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'artifactId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchArtifactEventsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchArtifactEventsRequest copyWith(
          void Function(WatchArtifactEventsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as WatchArtifactEventsRequest))
          as WatchArtifactEventsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WatchArtifactEventsRequest() / WatchArtifactEventsRequest.new instead')
  static WatchArtifactEventsRequest create() => WatchArtifactEventsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      WatchArtifactEventsRequest._();
  @$core.override
  WatchArtifactEventsRequest createEmptyInstance() =>
      WatchArtifactEventsRequest._();
  @$core.pragma('dart2js:noInline')
  static WatchArtifactEventsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchArtifactEventsRequest>(
          WatchArtifactEventsRequest.$_createMessage);
  static WatchArtifactEventsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get artifactId => $_getSZ(2);
  @$pb.TagNumber(3)
  set artifactId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasArtifactId() => $_has(2);
  @$pb.TagNumber(3)
  void clearArtifactId() => $_clearField(3);
}

class ArtifactWritingEvent extends $pb.GeneratedMessage {
  factory ArtifactWritingEvent({
    $core.String? artifactId,
    $core.String? sessionId,
    $core.String? turnId,
    $core.String? callId,
    $core.String? place,
    $core.String? path,
    $core.bool? live,
    $fixnum.Int64? timestampUnixMs,
  }) {
    final result = ArtifactWritingEvent._();
    if (artifactId != null) result.artifactId = artifactId;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (callId != null) result.callId = callId;
    if (place != null) result.place = place;
    if (path != null) result.path = path;
    if (live != null) result.live = live;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    return result;
  }

  ArtifactWritingEvent._();

  factory ArtifactWritingEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactWritingEvent()..mergeFromBuffer(data, registry);
  factory ArtifactWritingEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactWritingEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactWritingEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactWritingEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'turnId')
    ..aOS(4, _omitFieldNames ? '' : 'callId')
    ..aOS(5, _omitFieldNames ? '' : 'place')
    ..aOS(6, _omitFieldNames ? '' : 'path')
    ..aOB(7, _omitFieldNames ? '' : 'live')
    ..aInt64(8, _omitFieldNames ? '' : 'timestampUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactWritingEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactWritingEvent copyWith(void Function(ArtifactWritingEvent) updates) =>
      super.copyWith((message) => updates(message as ArtifactWritingEvent))
          as ArtifactWritingEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArtifactWritingEvent() / ArtifactWritingEvent.new instead')
  static ArtifactWritingEvent create() => ArtifactWritingEvent._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactWritingEvent._();
  @$core.override
  ArtifactWritingEvent createEmptyInstance() => ArtifactWritingEvent._();
  @$core.pragma('dart2js:noInline')
  static ArtifactWritingEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtifactWritingEvent>(
          ArtifactWritingEvent.$_createMessage);
  static ArtifactWritingEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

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
  $core.String get callId => $_getSZ(3);
  @$pb.TagNumber(4)
  set callId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCallId() => $_has(3);
  @$pb.TagNumber(4)
  void clearCallId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get place => $_getSZ(4);
  @$pb.TagNumber(5)
  set place($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPlace() => $_has(4);
  @$pb.TagNumber(5)
  void clearPlace() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get path => $_getSZ(5);
  @$pb.TagNumber(6)
  set path($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPath() => $_has(5);
  @$pb.TagNumber(6)
  void clearPath() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get live => $_getBF(6);
  @$pb.TagNumber(7)
  set live($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLive() => $_has(6);
  @$pb.TagNumber(7)
  void clearLive() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get timestampUnixMs => $_getI64(7);
  @$pb.TagNumber(8)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTimestampUnixMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearTimestampUnixMs() => $_clearField(8);
}

class ArtifactVersionChangedEvent extends $pb.GeneratedMessage {
  factory ArtifactVersionChangedEvent({
    ArtifactSummary? artifact,
    $core.String? action,
  }) {
    final result = ArtifactVersionChangedEvent._();
    if (artifact != null) result.artifact = artifact;
    if (action != null) result.action = action;
    return result;
  }

  ArtifactVersionChangedEvent._();

  factory ArtifactVersionChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactVersionChangedEvent()..mergeFromBuffer(data, registry);
  factory ArtifactVersionChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactVersionChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactVersionChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactVersionChangedEvent.$_createMessage)
    ..aOM<ArtifactSummary>(1, _omitFieldNames ? '' : 'artifact',
        subBuilder: ArtifactSummary.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'action')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactVersionChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactVersionChangedEvent copyWith(
          void Function(ArtifactVersionChangedEvent) updates) =>
      super.copyWith(
              (message) => updates(message as ArtifactVersionChangedEvent))
          as ArtifactVersionChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArtifactVersionChangedEvent() / ArtifactVersionChangedEvent.new instead')
  static ArtifactVersionChangedEvent create() =>
      ArtifactVersionChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      ArtifactVersionChangedEvent._();
  @$core.override
  ArtifactVersionChangedEvent createEmptyInstance() =>
      ArtifactVersionChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static ArtifactVersionChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtifactVersionChangedEvent>(
          ArtifactVersionChangedEvent.$_createMessage);
  static ArtifactVersionChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactSummary get artifact => $_getN(0);
  @$pb.TagNumber(1)
  set artifact(ArtifactSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifact() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifact() => $_clearField(1);
  @$pb.TagNumber(1)
  ArtifactSummary ensureArtifact() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get action => $_getSZ(1);
  @$pb.TagNumber(2)
  set action($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);
}

class ArtifactHoldChangedEvent extends $pb.GeneratedMessage {
  factory ArtifactHoldChangedEvent({
    $core.String? artifactId,
    $core.bool? held,
    ArtifactHoldState? hold,
  }) {
    final result = ArtifactHoldChangedEvent._();
    if (artifactId != null) result.artifactId = artifactId;
    if (held != null) result.held = held;
    if (hold != null) result.hold = hold;
    return result;
  }

  ArtifactHoldChangedEvent._();

  factory ArtifactHoldChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactHoldChangedEvent()..mergeFromBuffer(data, registry);
  factory ArtifactHoldChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactHoldChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactHoldChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactHoldChangedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..aOB(2, _omitFieldNames ? '' : 'held')
    ..aOM<ArtifactHoldState>(3, _omitFieldNames ? '' : 'hold',
        subBuilder: ArtifactHoldState.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactHoldChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactHoldChangedEvent copyWith(
          void Function(ArtifactHoldChangedEvent) updates) =>
      super.copyWith((message) => updates(message as ArtifactHoldChangedEvent))
          as ArtifactHoldChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArtifactHoldChangedEvent() / ArtifactHoldChangedEvent.new instead')
  static ArtifactHoldChangedEvent create() => ArtifactHoldChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactHoldChangedEvent._();
  @$core.override
  ArtifactHoldChangedEvent createEmptyInstance() =>
      ArtifactHoldChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static ArtifactHoldChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtifactHoldChangedEvent>(
          ArtifactHoldChangedEvent.$_createMessage);
  static ArtifactHoldChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get held => $_getBF(1);
  @$pb.TagNumber(2)
  set held($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHeld() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeld() => $_clearField(2);

  @$pb.TagNumber(3)
  ArtifactHoldState get hold => $_getN(2);
  @$pb.TagNumber(3)
  set hold(ArtifactHoldState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasHold() => $_has(2);
  @$pb.TagNumber(3)
  void clearHold() => $_clearField(3);
  @$pb.TagNumber(3)
  ArtifactHoldState ensureHold() => $_ensure(2);
}

class CommentThreadChangedEvent extends $pb.GeneratedMessage {
  factory CommentThreadChangedEvent({
    CommentTargetKind? targetKind,
    $core.String? targetId,
    $core.String? action,
    CommentThread? thread,
    $core.String? deletedThreadId,
  }) {
    final result = CommentThreadChangedEvent._();
    if (targetKind != null) result.targetKind = targetKind;
    if (targetId != null) result.targetId = targetId;
    if (action != null) result.action = action;
    if (thread != null) result.thread = thread;
    if (deletedThreadId != null) result.deletedThreadId = deletedThreadId;
    return result;
  }

  CommentThreadChangedEvent._();

  factory CommentThreadChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentThreadChangedEvent()..mergeFromBuffer(data, registry);
  factory CommentThreadChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentThreadChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentThreadChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CommentThreadChangedEvent.$_createMessage)
    ..aE<CommentTargetKind>(1, _omitFieldNames ? '' : 'targetKind',
        enumValues: CommentTargetKind.values)
    ..aOS(2, _omitFieldNames ? '' : 'targetId')
    ..aOS(3, _omitFieldNames ? '' : 'action')
    ..aOM<CommentThread>(4, _omitFieldNames ? '' : 'thread',
        subBuilder: CommentThread.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'deletedThreadId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentThreadChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentThreadChangedEvent copyWith(
          void Function(CommentThreadChangedEvent) updates) =>
      super.copyWith((message) => updates(message as CommentThreadChangedEvent))
          as CommentThreadChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CommentThreadChangedEvent() / CommentThreadChangedEvent.new instead')
  static CommentThreadChangedEvent create() => CommentThreadChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      CommentThreadChangedEvent._();
  @$core.override
  CommentThreadChangedEvent createEmptyInstance() =>
      CommentThreadChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static CommentThreadChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommentThreadChangedEvent>(
          CommentThreadChangedEvent.$_createMessage);
  static CommentThreadChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  CommentTargetKind get targetKind => $_getN(0);
  @$pb.TagNumber(1)
  set targetKind(CommentTargetKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTargetKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearTargetKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get action => $_getSZ(2);
  @$pb.TagNumber(3)
  set action($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAction() => $_has(2);
  @$pb.TagNumber(3)
  void clearAction() => $_clearField(3);

  @$pb.TagNumber(4)
  CommentThread get thread => $_getN(3);
  @$pb.TagNumber(4)
  set thread(CommentThread value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasThread() => $_has(3);
  @$pb.TagNumber(4)
  void clearThread() => $_clearField(4);
  @$pb.TagNumber(4)
  CommentThread ensureThread() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get deletedThreadId => $_getSZ(4);
  @$pb.TagNumber(5)
  set deletedThreadId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDeletedThreadId() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeletedThreadId() => $_clearField(5);
}

enum WatchArtifactEventsResponse_Event {
  versionChanged,
  writing,
  holdChanged,
  commentChanged,
  notSet
}

class WatchArtifactEventsResponse extends $pb.GeneratedMessage {
  factory WatchArtifactEventsResponse({
    $fixnum.Int64? eventSeq,
    $fixnum.Int64? timestampUnixMs,
    ArtifactVersionChangedEvent? versionChanged,
    ArtifactWritingEvent? writing,
    ArtifactHoldChangedEvent? holdChanged,
    CommentThreadChangedEvent? commentChanged,
  }) {
    final result = WatchArtifactEventsResponse._();
    if (eventSeq != null) result.eventSeq = eventSeq;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    if (versionChanged != null) result.versionChanged = versionChanged;
    if (writing != null) result.writing = writing;
    if (holdChanged != null) result.holdChanged = holdChanged;
    if (commentChanged != null) result.commentChanged = commentChanged;
    return result;
  }

  WatchArtifactEventsResponse._();

  factory WatchArtifactEventsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchArtifactEventsResponse()..mergeFromBuffer(data, registry);
  factory WatchArtifactEventsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchArtifactEventsResponse()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, WatchArtifactEventsResponse_Event>
      _WatchArtifactEventsResponse_EventByTag = {
    10: WatchArtifactEventsResponse_Event.versionChanged,
    11: WatchArtifactEventsResponse_Event.writing,
    12: WatchArtifactEventsResponse_Event.holdChanged,
    13: WatchArtifactEventsResponse_Event.commentChanged,
    0: WatchArtifactEventsResponse_Event.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchArtifactEventsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WatchArtifactEventsResponse.$_createMessage)
    ..oo(0, [10, 11, 12, 13])
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'eventSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(2, _omitFieldNames ? '' : 'timestampUnixMs')
    ..aOM<ArtifactVersionChangedEvent>(
        10, _omitFieldNames ? '' : 'versionChanged',
        subBuilder: ArtifactVersionChangedEvent.$_createMessage)
    ..aOM<ArtifactWritingEvent>(11, _omitFieldNames ? '' : 'writing',
        subBuilder: ArtifactWritingEvent.$_createMessage)
    ..aOM<ArtifactHoldChangedEvent>(12, _omitFieldNames ? '' : 'holdChanged',
        subBuilder: ArtifactHoldChangedEvent.$_createMessage)
    ..aOM<CommentThreadChangedEvent>(
        13, _omitFieldNames ? '' : 'commentChanged',
        subBuilder: CommentThreadChangedEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchArtifactEventsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchArtifactEventsResponse copyWith(
          void Function(WatchArtifactEventsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as WatchArtifactEventsResponse))
          as WatchArtifactEventsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WatchArtifactEventsResponse() / WatchArtifactEventsResponse.new instead')
  static WatchArtifactEventsResponse create() =>
      WatchArtifactEventsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      WatchArtifactEventsResponse._();
  @$core.override
  WatchArtifactEventsResponse createEmptyInstance() =>
      WatchArtifactEventsResponse._();
  @$core.pragma('dart2js:noInline')
  static WatchArtifactEventsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchArtifactEventsResponse>(
          WatchArtifactEventsResponse.$_createMessage);
  static WatchArtifactEventsResponse? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  WatchArtifactEventsResponse_Event whichEvent() =>
      _WatchArtifactEventsResponse_EventByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  void clearEvent() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $fixnum.Int64 get eventSeq => $_getI64(0);
  @$pb.TagNumber(1)
  set eventSeq($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEventSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get timestampUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimestampUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimestampUnixMs() => $_clearField(2);

  @$pb.TagNumber(10)
  ArtifactVersionChangedEvent get versionChanged => $_getN(2);
  @$pb.TagNumber(10)
  set versionChanged(ArtifactVersionChangedEvent value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasVersionChanged() => $_has(2);
  @$pb.TagNumber(10)
  void clearVersionChanged() => $_clearField(10);
  @$pb.TagNumber(10)
  ArtifactVersionChangedEvent ensureVersionChanged() => $_ensure(2);

  @$pb.TagNumber(11)
  ArtifactWritingEvent get writing => $_getN(3);
  @$pb.TagNumber(11)
  set writing(ArtifactWritingEvent value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasWriting() => $_has(3);
  @$pb.TagNumber(11)
  void clearWriting() => $_clearField(11);
  @$pb.TagNumber(11)
  ArtifactWritingEvent ensureWriting() => $_ensure(3);

  @$pb.TagNumber(12)
  ArtifactHoldChangedEvent get holdChanged => $_getN(4);
  @$pb.TagNumber(12)
  set holdChanged(ArtifactHoldChangedEvent value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasHoldChanged() => $_has(4);
  @$pb.TagNumber(12)
  void clearHoldChanged() => $_clearField(12);
  @$pb.TagNumber(12)
  ArtifactHoldChangedEvent ensureHoldChanged() => $_ensure(4);

  @$pb.TagNumber(13)
  CommentThreadChangedEvent get commentChanged => $_getN(5);
  @$pb.TagNumber(13)
  set commentChanged(CommentThreadChangedEvent value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasCommentChanged() => $_has(5);
  @$pb.TagNumber(13)
  void clearCommentChanged() => $_clearField(13);
  @$pb.TagNumber(13)
  CommentThreadChangedEvent ensureCommentChanged() => $_ensure(5);
}

class CommentAnchor extends $pb.GeneratedMessage {
  factory CommentAnchor({
    $core.String? artifactId,
    $fixnum.Int64? version,
    $core.String? path,
    $core.int? blockIndex,
    $core.String? blockTextHash,
    $core.String? quoteText,
    $core.int? offset,
    $core.String? elementTag,
    $core.bool? missing,
    $core.String? mountId,
    $core.String? relativePath,
    $core.String? contentSha256,
    $core.String? anchorKind,
    $core.int? startLine,
    $core.int? endLine,
    $core.int? startBlock,
    $core.int? endBlock,
  }) {
    final result = CommentAnchor._();
    if (artifactId != null) result.artifactId = artifactId;
    if (version != null) result.version = version;
    if (path != null) result.path = path;
    if (blockIndex != null) result.blockIndex = blockIndex;
    if (blockTextHash != null) result.blockTextHash = blockTextHash;
    if (quoteText != null) result.quoteText = quoteText;
    if (offset != null) result.offset = offset;
    if (elementTag != null) result.elementTag = elementTag;
    if (missing != null) result.missing = missing;
    if (mountId != null) result.mountId = mountId;
    if (relativePath != null) result.relativePath = relativePath;
    if (contentSha256 != null) result.contentSha256 = contentSha256;
    if (anchorKind != null) result.anchorKind = anchorKind;
    if (startLine != null) result.startLine = startLine;
    if (endLine != null) result.endLine = endLine;
    if (startBlock != null) result.startBlock = startBlock;
    if (endBlock != null) result.endBlock = endBlock;
    return result;
  }

  CommentAnchor._();

  factory CommentAnchor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentAnchor()..mergeFromBuffer(data, registry);
  factory CommentAnchor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentAnchor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentAnchor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CommentAnchor.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'artifactId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'path')
    ..aI(4, _omitFieldNames ? '' : 'blockIndex', fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'blockTextHash')
    ..aOS(6, _omitFieldNames ? '' : 'quoteText')
    ..aI(7, _omitFieldNames ? '' : 'offset', fieldType: $pb.PbFieldType.OU3)
    ..aOS(8, _omitFieldNames ? '' : 'elementTag')
    ..aOB(9, _omitFieldNames ? '' : 'missing')
    ..aOS(10, _omitFieldNames ? '' : 'mountId')
    ..aOS(11, _omitFieldNames ? '' : 'relativePath')
    ..aOS(12, _omitFieldNames ? '' : 'contentSha256')
    ..aOS(13, _omitFieldNames ? '' : 'anchorKind')
    ..aI(14, _omitFieldNames ? '' : 'startLine', fieldType: $pb.PbFieldType.OU3)
    ..aI(15, _omitFieldNames ? '' : 'endLine', fieldType: $pb.PbFieldType.OU3)
    ..aI(16, _omitFieldNames ? '' : 'startBlock',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(17, _omitFieldNames ? '' : 'endBlock', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentAnchor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentAnchor copyWith(void Function(CommentAnchor) updates) =>
      super.copyWith((message) => updates(message as CommentAnchor))
          as CommentAnchor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CommentAnchor() / CommentAnchor.new instead')
  static CommentAnchor create() => CommentAnchor._();
  static $pb.GeneratedMessage $_createMessage() => CommentAnchor._();
  @$core.override
  CommentAnchor createEmptyInstance() => CommentAnchor._();
  @$core.pragma('dart2js:noInline')
  static CommentAnchor getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CommentAnchor>(
          CommentAnchor.$_createMessage);
  static CommentAnchor? _defaultInstance;

  /// Artifact anchor fields.
  @$pb.TagNumber(1)
  $core.String get artifactId => $_getSZ(0);
  @$pb.TagNumber(1)
  set artifactId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArtifactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArtifactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get version => $_getI64(1);
  @$pb.TagNumber(2)
  set version($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get path => $_getSZ(2);
  @$pb.TagNumber(3)
  set path($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get blockIndex => $_getIZ(3);
  @$pb.TagNumber(4)
  set blockIndex($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBlockIndex() => $_has(3);
  @$pb.TagNumber(4)
  void clearBlockIndex() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get blockTextHash => $_getSZ(4);
  @$pb.TagNumber(5)
  set blockTextHash($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBlockTextHash() => $_has(4);
  @$pb.TagNumber(5)
  void clearBlockTextHash() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get quoteText => $_getSZ(5);
  @$pb.TagNumber(6)
  set quoteText($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQuoteText() => $_has(5);
  @$pb.TagNumber(6)
  void clearQuoteText() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get offset => $_getIZ(6);
  @$pb.TagNumber(7)
  set offset($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOffset() => $_has(6);
  @$pb.TagNumber(7)
  void clearOffset() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get elementTag => $_getSZ(7);
  @$pb.TagNumber(8)
  set elementTag($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasElementTag() => $_has(7);
  @$pb.TagNumber(8)
  void clearElementTag() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get missing => $_getBF(8);
  @$pb.TagNumber(9)
  set missing($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMissing() => $_has(8);
  @$pb.TagNumber(9)
  void clearMissing() => $_clearField(9);

  /// Workspace file anchor fields.
  @$pb.TagNumber(10)
  $core.String get mountId => $_getSZ(9);
  @$pb.TagNumber(10)
  set mountId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasMountId() => $_has(9);
  @$pb.TagNumber(10)
  void clearMountId() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get relativePath => $_getSZ(10);
  @$pb.TagNumber(11)
  set relativePath($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasRelativePath() => $_has(10);
  @$pb.TagNumber(11)
  void clearRelativePath() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get contentSha256 => $_getSZ(11);
  @$pb.TagNumber(12)
  set contentSha256($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasContentSha256() => $_has(11);
  @$pb.TagNumber(12)
  void clearContentSha256() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get anchorKind => $_getSZ(12);
  @$pb.TagNumber(13)
  set anchorKind($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasAnchorKind() => $_has(12);
  @$pb.TagNumber(13)
  void clearAnchorKind() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get startLine => $_getIZ(13);
  @$pb.TagNumber(14)
  set startLine($core.int value) => $_setUnsignedInt32(13, value);
  @$pb.TagNumber(14)
  $core.bool hasStartLine() => $_has(13);
  @$pb.TagNumber(14)
  void clearStartLine() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get endLine => $_getIZ(14);
  @$pb.TagNumber(15)
  set endLine($core.int value) => $_setUnsignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasEndLine() => $_has(14);
  @$pb.TagNumber(15)
  void clearEndLine() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get startBlock => $_getIZ(15);
  @$pb.TagNumber(16)
  set startBlock($core.int value) => $_setUnsignedInt32(15, value);
  @$pb.TagNumber(16)
  $core.bool hasStartBlock() => $_has(15);
  @$pb.TagNumber(16)
  void clearStartBlock() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.int get endBlock => $_getIZ(16);
  @$pb.TagNumber(17)
  set endBlock($core.int value) => $_setUnsignedInt32(16, value);
  @$pb.TagNumber(17)
  $core.bool hasEndBlock() => $_has(16);
  @$pb.TagNumber(17)
  void clearEndBlock() => $_clearField(17);
}

class CommentEntry extends $pb.GeneratedMessage {
  factory CommentEntry({
    $core.String? commentId,
    $core.String? threadId,
    $core.int? seq,
    CommentAuthorKind? authorKind,
    $core.String? authorSessionId,
    $core.String? body,
    $fixnum.Int64? sentUnixMs,
    $fixnum.Int64? createdUnixMs,
  }) {
    final result = CommentEntry._();
    if (commentId != null) result.commentId = commentId;
    if (threadId != null) result.threadId = threadId;
    if (seq != null) result.seq = seq;
    if (authorKind != null) result.authorKind = authorKind;
    if (authorSessionId != null) result.authorSessionId = authorSessionId;
    if (body != null) result.body = body;
    if (sentUnixMs != null) result.sentUnixMs = sentUnixMs;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    return result;
  }

  CommentEntry._();

  factory CommentEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentEntry()..mergeFromBuffer(data, registry);
  factory CommentEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CommentEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'commentId')
    ..aOS(2, _omitFieldNames ? '' : 'threadId')
    ..aI(3, _omitFieldNames ? '' : 'seq', fieldType: $pb.PbFieldType.OU3)
    ..aE<CommentAuthorKind>(4, _omitFieldNames ? '' : 'authorKind',
        enumValues: CommentAuthorKind.values)
    ..aOS(5, _omitFieldNames ? '' : 'authorSessionId')
    ..aOS(6, _omitFieldNames ? '' : 'body')
    ..aInt64(7, _omitFieldNames ? '' : 'sentUnixMs')
    ..aInt64(8, _omitFieldNames ? '' : 'createdUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentEntry copyWith(void Function(CommentEntry) updates) =>
      super.copyWith((message) => updates(message as CommentEntry))
          as CommentEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CommentEntry() / CommentEntry.new instead')
  static CommentEntry create() => CommentEntry._();
  static $pb.GeneratedMessage $_createMessage() => CommentEntry._();
  @$core.override
  CommentEntry createEmptyInstance() => CommentEntry._();
  @$core.pragma('dart2js:noInline')
  static CommentEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CommentEntry>(
          CommentEntry.$_createMessage);
  static CommentEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get commentId => $_getSZ(0);
  @$pb.TagNumber(1)
  set commentId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get threadId => $_getSZ(1);
  @$pb.TagNumber(2)
  set threadId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasThreadId() => $_has(1);
  @$pb.TagNumber(2)
  void clearThreadId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get seq => $_getIZ(2);
  @$pb.TagNumber(3)
  set seq($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearSeq() => $_clearField(3);

  @$pb.TagNumber(4)
  CommentAuthorKind get authorKind => $_getN(3);
  @$pb.TagNumber(4)
  set authorKind(CommentAuthorKind value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthorKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthorKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get authorSessionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set authorSessionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAuthorSessionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearAuthorSessionId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get body => $_getSZ(5);
  @$pb.TagNumber(6)
  set body($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBody() => $_has(5);
  @$pb.TagNumber(6)
  void clearBody() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get sentUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set sentUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSentUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearSentUnixMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get createdUnixMs => $_getI64(7);
  @$pb.TagNumber(8)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCreatedUnixMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreatedUnixMs() => $_clearField(8);
}

class CommentThread extends $pb.GeneratedMessage {
  factory CommentThread({
    $core.String? threadId,
    CommentTargetKind? targetKind,
    $core.String? targetId,
    $core.String? creatorSessionId,
    CommentAnchor? anchor,
    CommentThreadStatus? status,
    $core.String? sentSessionId,
    $fixnum.Int64? sentUnixMs,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    $fixnum.Int64? resolvedUnixMs,
    $core.Iterable<CommentEntry>? entries,
  }) {
    final result = CommentThread._();
    if (threadId != null) result.threadId = threadId;
    if (targetKind != null) result.targetKind = targetKind;
    if (targetId != null) result.targetId = targetId;
    if (creatorSessionId != null) result.creatorSessionId = creatorSessionId;
    if (anchor != null) result.anchor = anchor;
    if (status != null) result.status = status;
    if (sentSessionId != null) result.sentSessionId = sentSessionId;
    if (sentUnixMs != null) result.sentUnixMs = sentUnixMs;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (resolvedUnixMs != null) result.resolvedUnixMs = resolvedUnixMs;
    if (entries != null) result.entries.addAll(entries);
    return result;
  }

  CommentThread._();

  factory CommentThread.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentThread()..mergeFromBuffer(data, registry);
  factory CommentThread.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentThread()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentThread',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CommentThread.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'threadId')
    ..aE<CommentTargetKind>(2, _omitFieldNames ? '' : 'targetKind',
        enumValues: CommentTargetKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'targetId')
    ..aOS(4, _omitFieldNames ? '' : 'creatorSessionId')
    ..aOM<CommentAnchor>(5, _omitFieldNames ? '' : 'anchor',
        subBuilder: CommentAnchor.$_createMessage)
    ..aE<CommentThreadStatus>(6, _omitFieldNames ? '' : 'status',
        enumValues: CommentThreadStatus.values)
    ..aOS(7, _omitFieldNames ? '' : 'sentSessionId')
    ..aInt64(8, _omitFieldNames ? '' : 'sentUnixMs')
    ..aInt64(9, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(10, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aInt64(11, _omitFieldNames ? '' : 'resolvedUnixMs')
    ..pPM<CommentEntry>(12, _omitFieldNames ? '' : 'entries',
        subBuilder: CommentEntry.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentThread clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentThread copyWith(void Function(CommentThread) updates) =>
      super.copyWith((message) => updates(message as CommentThread))
          as CommentThread;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CommentThread() / CommentThread.new instead')
  static CommentThread create() => CommentThread._();
  static $pb.GeneratedMessage $_createMessage() => CommentThread._();
  @$core.override
  CommentThread createEmptyInstance() => CommentThread._();
  @$core.pragma('dart2js:noInline')
  static CommentThread getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CommentThread>(
          CommentThread.$_createMessage);
  static CommentThread? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get threadId => $_getSZ(0);
  @$pb.TagNumber(1)
  set threadId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasThreadId() => $_has(0);
  @$pb.TagNumber(1)
  void clearThreadId() => $_clearField(1);

  @$pb.TagNumber(2)
  CommentTargetKind get targetKind => $_getN(1);
  @$pb.TagNumber(2)
  set targetKind(CommentTargetKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get targetId => $_getSZ(2);
  @$pb.TagNumber(3)
  set targetId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get creatorSessionId => $_getSZ(3);
  @$pb.TagNumber(4)
  set creatorSessionId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatorSessionId() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatorSessionId() => $_clearField(4);

  @$pb.TagNumber(5)
  CommentAnchor get anchor => $_getN(4);
  @$pb.TagNumber(5)
  set anchor(CommentAnchor value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAnchor() => $_has(4);
  @$pb.TagNumber(5)
  void clearAnchor() => $_clearField(5);
  @$pb.TagNumber(5)
  CommentAnchor ensureAnchor() => $_ensure(4);

  @$pb.TagNumber(6)
  CommentThreadStatus get status => $_getN(5);
  @$pb.TagNumber(6)
  set status(CommentThreadStatus value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasStatus() => $_has(5);
  @$pb.TagNumber(6)
  void clearStatus() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sentSessionId => $_getSZ(6);
  @$pb.TagNumber(7)
  set sentSessionId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSentSessionId() => $_has(6);
  @$pb.TagNumber(7)
  void clearSentSessionId() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get sentUnixMs => $_getI64(7);
  @$pb.TagNumber(8)
  set sentUnixMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSentUnixMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearSentUnixMs() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get createdUnixMs => $_getI64(8);
  @$pb.TagNumber(9)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedUnixMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreatedUnixMs() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get updatedUnixMs => $_getI64(9);
  @$pb.TagNumber(10)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdatedUnixMs() => $_has(9);
  @$pb.TagNumber(10)
  void clearUpdatedUnixMs() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get resolvedUnixMs => $_getI64(10);
  @$pb.TagNumber(11)
  set resolvedUnixMs($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasResolvedUnixMs() => $_has(10);
  @$pb.TagNumber(11)
  void clearResolvedUnixMs() => $_clearField(11);

  @$pb.TagNumber(12)
  $pb.PbList<CommentEntry> get entries => $_getList(11);
}

class ListCommentThreadsRequest extends $pb.GeneratedMessage {
  factory ListCommentThreadsRequest({
    CommentTargetKind? targetKind,
    $core.String? targetId,
    $core.String? creatorSessionId,
    $core.bool? includeResolved,
    $core.bool? onlyUnsent,
  }) {
    final result = ListCommentThreadsRequest._();
    if (targetKind != null) result.targetKind = targetKind;
    if (targetId != null) result.targetId = targetId;
    if (creatorSessionId != null) result.creatorSessionId = creatorSessionId;
    if (includeResolved != null) result.includeResolved = includeResolved;
    if (onlyUnsent != null) result.onlyUnsent = onlyUnsent;
    return result;
  }

  ListCommentThreadsRequest._();

  factory ListCommentThreadsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommentThreadsRequest()..mergeFromBuffer(data, registry);
  factory ListCommentThreadsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommentThreadsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCommentThreadsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListCommentThreadsRequest.$_createMessage)
    ..aE<CommentTargetKind>(1, _omitFieldNames ? '' : 'targetKind',
        enumValues: CommentTargetKind.values)
    ..aOS(2, _omitFieldNames ? '' : 'targetId')
    ..aOS(3, _omitFieldNames ? '' : 'creatorSessionId')
    ..aOB(4, _omitFieldNames ? '' : 'includeResolved')
    ..aOB(5, _omitFieldNames ? '' : 'onlyUnsent')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentThreadsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentThreadsRequest copyWith(
          void Function(ListCommentThreadsRequest) updates) =>
      super.copyWith((message) => updates(message as ListCommentThreadsRequest))
          as ListCommentThreadsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListCommentThreadsRequest() / ListCommentThreadsRequest.new instead')
  static ListCommentThreadsRequest create() => ListCommentThreadsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListCommentThreadsRequest._();
  @$core.override
  ListCommentThreadsRequest createEmptyInstance() =>
      ListCommentThreadsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListCommentThreadsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommentThreadsRequest>(
          ListCommentThreadsRequest.$_createMessage);
  static ListCommentThreadsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  CommentTargetKind get targetKind => $_getN(0);
  @$pb.TagNumber(1)
  set targetKind(CommentTargetKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTargetKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearTargetKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get creatorSessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set creatorSessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreatorSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreatorSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get includeResolved => $_getBF(3);
  @$pb.TagNumber(4)
  set includeResolved($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIncludeResolved() => $_has(3);
  @$pb.TagNumber(4)
  void clearIncludeResolved() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get onlyUnsent => $_getBF(4);
  @$pb.TagNumber(5)
  set onlyUnsent($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOnlyUnsent() => $_has(4);
  @$pb.TagNumber(5)
  void clearOnlyUnsent() => $_clearField(5);
}

class ListCommentThreadsResponse extends $pb.GeneratedMessage {
  factory ListCommentThreadsResponse({
    $core.Iterable<CommentThread>? threads,
  }) {
    final result = ListCommentThreadsResponse._();
    if (threads != null) result.threads.addAll(threads);
    return result;
  }

  ListCommentThreadsResponse._();

  factory ListCommentThreadsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommentThreadsResponse()..mergeFromBuffer(data, registry);
  factory ListCommentThreadsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommentThreadsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCommentThreadsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListCommentThreadsResponse.$_createMessage)
    ..pPM<CommentThread>(1, _omitFieldNames ? '' : 'threads',
        subBuilder: CommentThread.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentThreadsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentThreadsResponse copyWith(
          void Function(ListCommentThreadsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListCommentThreadsResponse))
          as ListCommentThreadsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListCommentThreadsResponse() / ListCommentThreadsResponse.new instead')
  static ListCommentThreadsResponse create() => ListCommentThreadsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListCommentThreadsResponse._();
  @$core.override
  ListCommentThreadsResponse createEmptyInstance() =>
      ListCommentThreadsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListCommentThreadsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommentThreadsResponse>(
          ListCommentThreadsResponse.$_createMessage);
  static ListCommentThreadsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<CommentThread> get threads => $_getList(0);
}

class CreateCommentThreadRequest extends $pb.GeneratedMessage {
  factory CreateCommentThreadRequest({
    CommentTargetKind? targetKind,
    $core.String? targetId,
    $core.String? creatorSessionId,
    CommentAnchor? anchor,
    $core.String? body,
  }) {
    final result = CreateCommentThreadRequest._();
    if (targetKind != null) result.targetKind = targetKind;
    if (targetId != null) result.targetId = targetId;
    if (creatorSessionId != null) result.creatorSessionId = creatorSessionId;
    if (anchor != null) result.anchor = anchor;
    if (body != null) result.body = body;
    return result;
  }

  CreateCommentThreadRequest._();

  factory CreateCommentThreadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCommentThreadRequest()..mergeFromBuffer(data, registry);
  factory CreateCommentThreadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCommentThreadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateCommentThreadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateCommentThreadRequest.$_createMessage)
    ..aE<CommentTargetKind>(1, _omitFieldNames ? '' : 'targetKind',
        enumValues: CommentTargetKind.values)
    ..aOS(2, _omitFieldNames ? '' : 'targetId')
    ..aOS(3, _omitFieldNames ? '' : 'creatorSessionId')
    ..aOM<CommentAnchor>(4, _omitFieldNames ? '' : 'anchor',
        subBuilder: CommentAnchor.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'body')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCommentThreadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCommentThreadRequest copyWith(
          void Function(CreateCommentThreadRequest) updates) =>
      super.copyWith(
              (message) => updates(message as CreateCommentThreadRequest))
          as CreateCommentThreadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateCommentThreadRequest() / CreateCommentThreadRequest.new instead')
  static CreateCommentThreadRequest create() => CreateCommentThreadRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateCommentThreadRequest._();
  @$core.override
  CreateCommentThreadRequest createEmptyInstance() =>
      CreateCommentThreadRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateCommentThreadRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateCommentThreadRequest>(
          CreateCommentThreadRequest.$_createMessage);
  static CreateCommentThreadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  CommentTargetKind get targetKind => $_getN(0);
  @$pb.TagNumber(1)
  set targetKind(CommentTargetKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTargetKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearTargetKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get creatorSessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set creatorSessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreatorSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreatorSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  CommentAnchor get anchor => $_getN(3);
  @$pb.TagNumber(4)
  set anchor(CommentAnchor value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAnchor() => $_has(3);
  @$pb.TagNumber(4)
  void clearAnchor() => $_clearField(4);
  @$pb.TagNumber(4)
  CommentAnchor ensureAnchor() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get body => $_getSZ(4);
  @$pb.TagNumber(5)
  set body($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBody() => $_has(4);
  @$pb.TagNumber(5)
  void clearBody() => $_clearField(5);
}

class CreateCommentThreadResponse extends $pb.GeneratedMessage {
  factory CreateCommentThreadResponse({
    CommentThread? thread,
  }) {
    final result = CreateCommentThreadResponse._();
    if (thread != null) result.thread = thread;
    return result;
  }

  CreateCommentThreadResponse._();

  factory CreateCommentThreadResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCommentThreadResponse()..mergeFromBuffer(data, registry);
  factory CreateCommentThreadResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCommentThreadResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateCommentThreadResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateCommentThreadResponse.$_createMessage)
    ..aOM<CommentThread>(1, _omitFieldNames ? '' : 'thread',
        subBuilder: CommentThread.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCommentThreadResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCommentThreadResponse copyWith(
          void Function(CreateCommentThreadResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CreateCommentThreadResponse))
          as CreateCommentThreadResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateCommentThreadResponse() / CreateCommentThreadResponse.new instead')
  static CreateCommentThreadResponse create() =>
      CreateCommentThreadResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateCommentThreadResponse._();
  @$core.override
  CreateCommentThreadResponse createEmptyInstance() =>
      CreateCommentThreadResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateCommentThreadResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateCommentThreadResponse>(
          CreateCommentThreadResponse.$_createMessage);
  static CreateCommentThreadResponse? _defaultInstance;

  @$pb.TagNumber(1)
  CommentThread get thread => $_getN(0);
  @$pb.TagNumber(1)
  set thread(CommentThread value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasThread() => $_has(0);
  @$pb.TagNumber(1)
  void clearThread() => $_clearField(1);
  @$pb.TagNumber(1)
  CommentThread ensureThread() => $_ensure(0);
}

class ReplyCommentThreadRequest extends $pb.GeneratedMessage {
  factory ReplyCommentThreadRequest({
    $core.String? threadId,
    CommentAuthorKind? authorKind,
    $core.String? authorSessionId,
    $core.String? body,
  }) {
    final result = ReplyCommentThreadRequest._();
    if (threadId != null) result.threadId = threadId;
    if (authorKind != null) result.authorKind = authorKind;
    if (authorSessionId != null) result.authorSessionId = authorSessionId;
    if (body != null) result.body = body;
    return result;
  }

  ReplyCommentThreadRequest._();

  factory ReplyCommentThreadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplyCommentThreadRequest()..mergeFromBuffer(data, registry);
  factory ReplyCommentThreadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplyCommentThreadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReplyCommentThreadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReplyCommentThreadRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'threadId')
    ..aE<CommentAuthorKind>(2, _omitFieldNames ? '' : 'authorKind',
        enumValues: CommentAuthorKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'authorSessionId')
    ..aOS(4, _omitFieldNames ? '' : 'body')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplyCommentThreadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplyCommentThreadRequest copyWith(
          void Function(ReplyCommentThreadRequest) updates) =>
      super.copyWith((message) => updates(message as ReplyCommentThreadRequest))
          as ReplyCommentThreadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReplyCommentThreadRequest() / ReplyCommentThreadRequest.new instead')
  static ReplyCommentThreadRequest create() => ReplyCommentThreadRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReplyCommentThreadRequest._();
  @$core.override
  ReplyCommentThreadRequest createEmptyInstance() =>
      ReplyCommentThreadRequest._();
  @$core.pragma('dart2js:noInline')
  static ReplyCommentThreadRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReplyCommentThreadRequest>(
          ReplyCommentThreadRequest.$_createMessage);
  static ReplyCommentThreadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get threadId => $_getSZ(0);
  @$pb.TagNumber(1)
  set threadId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasThreadId() => $_has(0);
  @$pb.TagNumber(1)
  void clearThreadId() => $_clearField(1);

  @$pb.TagNumber(2)
  CommentAuthorKind get authorKind => $_getN(1);
  @$pb.TagNumber(2)
  set authorKind(CommentAuthorKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAuthorKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearAuthorKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get authorSessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set authorSessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAuthorSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAuthorSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get body => $_getSZ(3);
  @$pb.TagNumber(4)
  set body($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBody() => $_has(3);
  @$pb.TagNumber(4)
  void clearBody() => $_clearField(4);
}

class ReplyCommentThreadResponse extends $pb.GeneratedMessage {
  factory ReplyCommentThreadResponse({
    CommentThread? thread,
    CommentEntry? entry,
  }) {
    final result = ReplyCommentThreadResponse._();
    if (thread != null) result.thread = thread;
    if (entry != null) result.entry = entry;
    return result;
  }

  ReplyCommentThreadResponse._();

  factory ReplyCommentThreadResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplyCommentThreadResponse()..mergeFromBuffer(data, registry);
  factory ReplyCommentThreadResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplyCommentThreadResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReplyCommentThreadResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReplyCommentThreadResponse.$_createMessage)
    ..aOM<CommentThread>(1, _omitFieldNames ? '' : 'thread',
        subBuilder: CommentThread.$_createMessage)
    ..aOM<CommentEntry>(2, _omitFieldNames ? '' : 'entry',
        subBuilder: CommentEntry.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplyCommentThreadResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplyCommentThreadResponse copyWith(
          void Function(ReplyCommentThreadResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ReplyCommentThreadResponse))
          as ReplyCommentThreadResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReplyCommentThreadResponse() / ReplyCommentThreadResponse.new instead')
  static ReplyCommentThreadResponse create() => ReplyCommentThreadResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReplyCommentThreadResponse._();
  @$core.override
  ReplyCommentThreadResponse createEmptyInstance() =>
      ReplyCommentThreadResponse._();
  @$core.pragma('dart2js:noInline')
  static ReplyCommentThreadResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReplyCommentThreadResponse>(
          ReplyCommentThreadResponse.$_createMessage);
  static ReplyCommentThreadResponse? _defaultInstance;

  @$pb.TagNumber(1)
  CommentThread get thread => $_getN(0);
  @$pb.TagNumber(1)
  set thread(CommentThread value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasThread() => $_has(0);
  @$pb.TagNumber(1)
  void clearThread() => $_clearField(1);
  @$pb.TagNumber(1)
  CommentThread ensureThread() => $_ensure(0);

  @$pb.TagNumber(2)
  CommentEntry get entry => $_getN(1);
  @$pb.TagNumber(2)
  set entry(CommentEntry value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEntry() => $_has(1);
  @$pb.TagNumber(2)
  void clearEntry() => $_clearField(2);
  @$pb.TagNumber(2)
  CommentEntry ensureEntry() => $_ensure(1);
}

class SetCommentThreadResolvedRequest extends $pb.GeneratedMessage {
  factory SetCommentThreadResolvedRequest({
    $core.String? threadId,
    $core.bool? resolved,
  }) {
    final result = SetCommentThreadResolvedRequest._();
    if (threadId != null) result.threadId = threadId;
    if (resolved != null) result.resolved = resolved;
    return result;
  }

  SetCommentThreadResolvedRequest._();

  factory SetCommentThreadResolvedRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetCommentThreadResolvedRequest()..mergeFromBuffer(data, registry);
  factory SetCommentThreadResolvedRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetCommentThreadResolvedRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetCommentThreadResolvedRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetCommentThreadResolvedRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'threadId')
    ..aOB(2, _omitFieldNames ? '' : 'resolved')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetCommentThreadResolvedRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetCommentThreadResolvedRequest copyWith(
          void Function(SetCommentThreadResolvedRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SetCommentThreadResolvedRequest))
          as SetCommentThreadResolvedRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetCommentThreadResolvedRequest() / SetCommentThreadResolvedRequest.new instead')
  static SetCommentThreadResolvedRequest create() =>
      SetCommentThreadResolvedRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetCommentThreadResolvedRequest._();
  @$core.override
  SetCommentThreadResolvedRequest createEmptyInstance() =>
      SetCommentThreadResolvedRequest._();
  @$core.pragma('dart2js:noInline')
  static SetCommentThreadResolvedRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetCommentThreadResolvedRequest>(
          SetCommentThreadResolvedRequest.$_createMessage);
  static SetCommentThreadResolvedRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get threadId => $_getSZ(0);
  @$pb.TagNumber(1)
  set threadId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasThreadId() => $_has(0);
  @$pb.TagNumber(1)
  void clearThreadId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get resolved => $_getBF(1);
  @$pb.TagNumber(2)
  set resolved($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasResolved() => $_has(1);
  @$pb.TagNumber(2)
  void clearResolved() => $_clearField(2);
}

class SetCommentThreadResolvedResponse extends $pb.GeneratedMessage {
  factory SetCommentThreadResolvedResponse({
    CommentThread? thread,
  }) {
    final result = SetCommentThreadResolvedResponse._();
    if (thread != null) result.thread = thread;
    return result;
  }

  SetCommentThreadResolvedResponse._();

  factory SetCommentThreadResolvedResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetCommentThreadResolvedResponse()..mergeFromBuffer(data, registry);
  factory SetCommentThreadResolvedResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetCommentThreadResolvedResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetCommentThreadResolvedResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetCommentThreadResolvedResponse.$_createMessage)
    ..aOM<CommentThread>(1, _omitFieldNames ? '' : 'thread',
        subBuilder: CommentThread.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetCommentThreadResolvedResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetCommentThreadResolvedResponse copyWith(
          void Function(SetCommentThreadResolvedResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SetCommentThreadResolvedResponse))
          as SetCommentThreadResolvedResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetCommentThreadResolvedResponse() / SetCommentThreadResolvedResponse.new instead')
  static SetCommentThreadResolvedResponse create() =>
      SetCommentThreadResolvedResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetCommentThreadResolvedResponse._();
  @$core.override
  SetCommentThreadResolvedResponse createEmptyInstance() =>
      SetCommentThreadResolvedResponse._();
  @$core.pragma('dart2js:noInline')
  static SetCommentThreadResolvedResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetCommentThreadResolvedResponse>(
          SetCommentThreadResolvedResponse.$_createMessage);
  static SetCommentThreadResolvedResponse? _defaultInstance;

  @$pb.TagNumber(1)
  CommentThread get thread => $_getN(0);
  @$pb.TagNumber(1)
  set thread(CommentThread value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasThread() => $_has(0);
  @$pb.TagNumber(1)
  void clearThread() => $_clearField(1);
  @$pb.TagNumber(1)
  CommentThread ensureThread() => $_ensure(0);
}

class DeleteCommentThreadRequest extends $pb.GeneratedMessage {
  factory DeleteCommentThreadRequest({
    $core.String? threadId,
  }) {
    final result = DeleteCommentThreadRequest._();
    if (threadId != null) result.threadId = threadId;
    return result;
  }

  DeleteCommentThreadRequest._();

  factory DeleteCommentThreadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCommentThreadRequest()..mergeFromBuffer(data, registry);
  factory DeleteCommentThreadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCommentThreadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteCommentThreadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteCommentThreadRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'threadId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentThreadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentThreadRequest copyWith(
          void Function(DeleteCommentThreadRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteCommentThreadRequest))
          as DeleteCommentThreadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteCommentThreadRequest() / DeleteCommentThreadRequest.new instead')
  static DeleteCommentThreadRequest create() => DeleteCommentThreadRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteCommentThreadRequest._();
  @$core.override
  DeleteCommentThreadRequest createEmptyInstance() =>
      DeleteCommentThreadRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteCommentThreadRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteCommentThreadRequest>(
          DeleteCommentThreadRequest.$_createMessage);
  static DeleteCommentThreadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get threadId => $_getSZ(0);
  @$pb.TagNumber(1)
  set threadId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasThreadId() => $_has(0);
  @$pb.TagNumber(1)
  void clearThreadId() => $_clearField(1);
}

class DeleteCommentThreadResponse extends $pb.GeneratedMessage {
  factory DeleteCommentThreadResponse({
    $core.bool? deleted,
  }) {
    final result = DeleteCommentThreadResponse._();
    if (deleted != null) result.deleted = deleted;
    return result;
  }

  DeleteCommentThreadResponse._();

  factory DeleteCommentThreadResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCommentThreadResponse()..mergeFromBuffer(data, registry);
  factory DeleteCommentThreadResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCommentThreadResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteCommentThreadResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteCommentThreadResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentThreadResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentThreadResponse copyWith(
          void Function(DeleteCommentThreadResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteCommentThreadResponse))
          as DeleteCommentThreadResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteCommentThreadResponse() / DeleteCommentThreadResponse.new instead')
  static DeleteCommentThreadResponse create() =>
      DeleteCommentThreadResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteCommentThreadResponse._();
  @$core.override
  DeleteCommentThreadResponse createEmptyInstance() =>
      DeleteCommentThreadResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteCommentThreadResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteCommentThreadResponse>(
          DeleteCommentThreadResponse.$_createMessage);
  static DeleteCommentThreadResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);
}

class DeleteUnsentCommentRequest extends $pb.GeneratedMessage {
  factory DeleteUnsentCommentRequest({
    $core.String? commentId,
  }) {
    final result = DeleteUnsentCommentRequest._();
    if (commentId != null) result.commentId = commentId;
    return result;
  }

  DeleteUnsentCommentRequest._();

  factory DeleteUnsentCommentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteUnsentCommentRequest()..mergeFromBuffer(data, registry);
  factory DeleteUnsentCommentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteUnsentCommentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteUnsentCommentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteUnsentCommentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'commentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteUnsentCommentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteUnsentCommentRequest copyWith(
          void Function(DeleteUnsentCommentRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteUnsentCommentRequest))
          as DeleteUnsentCommentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteUnsentCommentRequest() / DeleteUnsentCommentRequest.new instead')
  static DeleteUnsentCommentRequest create() => DeleteUnsentCommentRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteUnsentCommentRequest._();
  @$core.override
  DeleteUnsentCommentRequest createEmptyInstance() =>
      DeleteUnsentCommentRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteUnsentCommentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteUnsentCommentRequest>(
          DeleteUnsentCommentRequest.$_createMessage);
  static DeleteUnsentCommentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get commentId => $_getSZ(0);
  @$pb.TagNumber(1)
  set commentId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);
}

class DeleteUnsentCommentResponse extends $pb.GeneratedMessage {
  factory DeleteUnsentCommentResponse({
    $core.bool? deleted,
    $core.bool? threadDeleted,
  }) {
    final result = DeleteUnsentCommentResponse._();
    if (deleted != null) result.deleted = deleted;
    if (threadDeleted != null) result.threadDeleted = threadDeleted;
    return result;
  }

  DeleteUnsentCommentResponse._();

  factory DeleteUnsentCommentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteUnsentCommentResponse()..mergeFromBuffer(data, registry);
  factory DeleteUnsentCommentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteUnsentCommentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteUnsentCommentResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteUnsentCommentResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..aOB(2, _omitFieldNames ? '' : 'threadDeleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteUnsentCommentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteUnsentCommentResponse copyWith(
          void Function(DeleteUnsentCommentResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteUnsentCommentResponse))
          as DeleteUnsentCommentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteUnsentCommentResponse() / DeleteUnsentCommentResponse.new instead')
  static DeleteUnsentCommentResponse create() =>
      DeleteUnsentCommentResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteUnsentCommentResponse._();
  @$core.override
  DeleteUnsentCommentResponse createEmptyInstance() =>
      DeleteUnsentCommentResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteUnsentCommentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteUnsentCommentResponse>(
          DeleteUnsentCommentResponse.$_createMessage);
  static DeleteUnsentCommentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get threadDeleted => $_getBF(1);
  @$pb.TagNumber(2)
  set threadDeleted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasThreadDeleted() => $_has(1);
  @$pb.TagNumber(2)
  void clearThreadDeleted() => $_clearField(2);
}

class MarkCommentsSentRequest extends $pb.GeneratedMessage {
  factory MarkCommentsSentRequest({
    $core.Iterable<$core.String>? threadIds,
    $core.String? sessionId,
  }) {
    final result = MarkCommentsSentRequest._();
    if (threadIds != null) result.threadIds.addAll(threadIds);
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  MarkCommentsSentRequest._();

  factory MarkCommentsSentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkCommentsSentRequest()..mergeFromBuffer(data, registry);
  factory MarkCommentsSentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkCommentsSentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarkCommentsSentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarkCommentsSentRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'threadIds')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkCommentsSentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkCommentsSentRequest copyWith(
          void Function(MarkCommentsSentRequest) updates) =>
      super.copyWith((message) => updates(message as MarkCommentsSentRequest))
          as MarkCommentsSentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarkCommentsSentRequest() / MarkCommentsSentRequest.new instead')
  static MarkCommentsSentRequest create() => MarkCommentsSentRequest._();
  static $pb.GeneratedMessage $_createMessage() => MarkCommentsSentRequest._();
  @$core.override
  MarkCommentsSentRequest createEmptyInstance() => MarkCommentsSentRequest._();
  @$core.pragma('dart2js:noInline')
  static MarkCommentsSentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkCommentsSentRequest>(
          MarkCommentsSentRequest.$_createMessage);
  static MarkCommentsSentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get threadIds => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);
}

class MarkCommentsSentResponse extends $pb.GeneratedMessage {
  factory MarkCommentsSentResponse({
    $core.int? markedThreads,
    $fixnum.Int64? sentUnixMs,
  }) {
    final result = MarkCommentsSentResponse._();
    if (markedThreads != null) result.markedThreads = markedThreads;
    if (sentUnixMs != null) result.sentUnixMs = sentUnixMs;
    return result;
  }

  MarkCommentsSentResponse._();

  factory MarkCommentsSentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkCommentsSentResponse()..mergeFromBuffer(data, registry);
  factory MarkCommentsSentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkCommentsSentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarkCommentsSentResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarkCommentsSentResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'markedThreads',
        fieldType: $pb.PbFieldType.OU3)
    ..aInt64(2, _omitFieldNames ? '' : 'sentUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkCommentsSentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkCommentsSentResponse copyWith(
          void Function(MarkCommentsSentResponse) updates) =>
      super.copyWith((message) => updates(message as MarkCommentsSentResponse))
          as MarkCommentsSentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarkCommentsSentResponse() / MarkCommentsSentResponse.new instead')
  static MarkCommentsSentResponse create() => MarkCommentsSentResponse._();
  static $pb.GeneratedMessage $_createMessage() => MarkCommentsSentResponse._();
  @$core.override
  MarkCommentsSentResponse createEmptyInstance() =>
      MarkCommentsSentResponse._();
  @$core.pragma('dart2js:noInline')
  static MarkCommentsSentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkCommentsSentResponse>(
          MarkCommentsSentResponse.$_createMessage);
  static MarkCommentsSentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get markedThreads => $_getIZ(0);
  @$pb.TagNumber(1)
  set markedThreads($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMarkedThreads() => $_has(0);
  @$pb.TagNumber(1)
  void clearMarkedThreads() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get sentUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set sentUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSentUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearSentUnixMs() => $_clearField(2);
}

class ArtifactTypeReferenceSummary extends $pb.GeneratedMessage {
  factory ArtifactTypeReferenceSummary({
    $core.String? name,
    $core.String? title,
  }) {
    final result = ArtifactTypeReferenceSummary._();
    if (name != null) result.name = name;
    if (title != null) result.title = title;
    return result;
  }

  ArtifactTypeReferenceSummary._();

  factory ArtifactTypeReferenceSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactTypeReferenceSummary()..mergeFromBuffer(data, registry);
  factory ArtifactTypeReferenceSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactTypeReferenceSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactTypeReferenceSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactTypeReferenceSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactTypeReferenceSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactTypeReferenceSummary copyWith(
          void Function(ArtifactTypeReferenceSummary) updates) =>
      super.copyWith(
              (message) => updates(message as ArtifactTypeReferenceSummary))
          as ArtifactTypeReferenceSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArtifactTypeReferenceSummary() / ArtifactTypeReferenceSummary.new instead')
  static ArtifactTypeReferenceSummary create() =>
      ArtifactTypeReferenceSummary._();
  static $pb.GeneratedMessage $_createMessage() =>
      ArtifactTypeReferenceSummary._();
  @$core.override
  ArtifactTypeReferenceSummary createEmptyInstance() =>
      ArtifactTypeReferenceSummary._();
  @$core.pragma('dart2js:noInline')
  static ArtifactTypeReferenceSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtifactTypeReferenceSummary>(
          ArtifactTypeReferenceSummary.$_createMessage);
  static ArtifactTypeReferenceSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);
}

class ArtifactTypeDescriptor extends $pb.GeneratedMessage {
  factory ArtifactTypeDescriptor({
    $core.String? typeName,
    $core.String? displayName,
    $core.int? formatVersion,
    $core.String? entryFile,
    $core.bool? builtin,
    $core.String? providerPluginId,
    $core.String? viewerKind,
    $core.bool? available,
    $core.String? description,
    $core.Iterable<ArtifactTypeReferenceSummary>? references,
  }) {
    final result = ArtifactTypeDescriptor._();
    if (typeName != null) result.typeName = typeName;
    if (displayName != null) result.displayName = displayName;
    if (formatVersion != null) result.formatVersion = formatVersion;
    if (entryFile != null) result.entryFile = entryFile;
    if (builtin != null) result.builtin = builtin;
    if (providerPluginId != null) result.providerPluginId = providerPluginId;
    if (viewerKind != null) result.viewerKind = viewerKind;
    if (available != null) result.available = available;
    if (description != null) result.description = description;
    if (references != null) result.references.addAll(references);
    return result;
  }

  ArtifactTypeDescriptor._();

  factory ArtifactTypeDescriptor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactTypeDescriptor()..mergeFromBuffer(data, registry);
  factory ArtifactTypeDescriptor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactTypeDescriptor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactTypeDescriptor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactTypeDescriptor.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'typeName')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aI(3, _omitFieldNames ? '' : 'formatVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'entryFile')
    ..aOB(5, _omitFieldNames ? '' : 'builtin')
    ..aOS(6, _omitFieldNames ? '' : 'providerPluginId')
    ..aOS(7, _omitFieldNames ? '' : 'viewerKind')
    ..aOB(8, _omitFieldNames ? '' : 'available')
    ..aOS(9, _omitFieldNames ? '' : 'description')
    ..pPM<ArtifactTypeReferenceSummary>(10, _omitFieldNames ? '' : 'references',
        subBuilder: ArtifactTypeReferenceSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactTypeDescriptor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactTypeDescriptor copyWith(
          void Function(ArtifactTypeDescriptor) updates) =>
      super.copyWith((message) => updates(message as ArtifactTypeDescriptor))
          as ArtifactTypeDescriptor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArtifactTypeDescriptor() / ArtifactTypeDescriptor.new instead')
  static ArtifactTypeDescriptor create() => ArtifactTypeDescriptor._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactTypeDescriptor._();
  @$core.override
  ArtifactTypeDescriptor createEmptyInstance() => ArtifactTypeDescriptor._();
  @$core.pragma('dart2js:noInline')
  static ArtifactTypeDescriptor getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtifactTypeDescriptor>(
          ArtifactTypeDescriptor.$_createMessage);
  static ArtifactTypeDescriptor? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get typeName => $_getSZ(0);
  @$pb.TagNumber(1)
  set typeName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTypeName() => $_has(0);
  @$pb.TagNumber(1)
  void clearTypeName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get formatVersion => $_getIZ(2);
  @$pb.TagNumber(3)
  set formatVersion($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFormatVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearFormatVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get entryFile => $_getSZ(3);
  @$pb.TagNumber(4)
  set entryFile($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEntryFile() => $_has(3);
  @$pb.TagNumber(4)
  void clearEntryFile() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get builtin => $_getBF(4);
  @$pb.TagNumber(5)
  set builtin($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBuiltin() => $_has(4);
  @$pb.TagNumber(5)
  void clearBuiltin() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get providerPluginId => $_getSZ(5);
  @$pb.TagNumber(6)
  set providerPluginId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProviderPluginId() => $_has(5);
  @$pb.TagNumber(6)
  void clearProviderPluginId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get viewerKind => $_getSZ(6);
  @$pb.TagNumber(7)
  set viewerKind($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasViewerKind() => $_has(6);
  @$pb.TagNumber(7)
  void clearViewerKind() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get available => $_getBF(7);
  @$pb.TagNumber(8)
  set available($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAvailable() => $_has(7);
  @$pb.TagNumber(8)
  void clearAvailable() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get description => $_getSZ(8);
  @$pb.TagNumber(9)
  set description($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDescription() => $_has(8);
  @$pb.TagNumber(9)
  void clearDescription() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<ArtifactTypeReferenceSummary> get references => $_getList(9);
}

class ListArtifactTypesRequest extends $pb.GeneratedMessage {
  factory ListArtifactTypesRequest({
    $core.String? workspaceRoot,
  }) {
    final result = ListArtifactTypesRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  ListArtifactTypesRequest._();

  factory ListArtifactTypesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactTypesRequest()..mergeFromBuffer(data, registry);
  factory ListArtifactTypesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactTypesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListArtifactTypesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListArtifactTypesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactTypesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactTypesRequest copyWith(
          void Function(ListArtifactTypesRequest) updates) =>
      super.copyWith((message) => updates(message as ListArtifactTypesRequest))
          as ListArtifactTypesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListArtifactTypesRequest() / ListArtifactTypesRequest.new instead')
  static ListArtifactTypesRequest create() => ListArtifactTypesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListArtifactTypesRequest._();
  @$core.override
  ListArtifactTypesRequest createEmptyInstance() =>
      ListArtifactTypesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListArtifactTypesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListArtifactTypesRequest>(
          ListArtifactTypesRequest.$_createMessage);
  static ListArtifactTypesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);
}

class ListArtifactTypesResponse extends $pb.GeneratedMessage {
  factory ListArtifactTypesResponse({
    $core.Iterable<ArtifactTypeDescriptor>? types,
  }) {
    final result = ListArtifactTypesResponse._();
    if (types != null) result.types.addAll(types);
    return result;
  }

  ListArtifactTypesResponse._();

  factory ListArtifactTypesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactTypesResponse()..mergeFromBuffer(data, registry);
  factory ListArtifactTypesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListArtifactTypesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListArtifactTypesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListArtifactTypesResponse.$_createMessage)
    ..pPM<ArtifactTypeDescriptor>(1, _omitFieldNames ? '' : 'types',
        subBuilder: ArtifactTypeDescriptor.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactTypesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListArtifactTypesResponse copyWith(
          void Function(ListArtifactTypesResponse) updates) =>
      super.copyWith((message) => updates(message as ListArtifactTypesResponse))
          as ListArtifactTypesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListArtifactTypesResponse() / ListArtifactTypesResponse.new instead')
  static ListArtifactTypesResponse create() => ListArtifactTypesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListArtifactTypesResponse._();
  @$core.override
  ListArtifactTypesResponse createEmptyInstance() =>
      ListArtifactTypesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListArtifactTypesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListArtifactTypesResponse>(
          ListArtifactTypesResponse.$_createMessage);
  static ListArtifactTypesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ArtifactTypeDescriptor> get types => $_getList(0);
}

class GetArtifactTypeGuidanceRequest extends $pb.GeneratedMessage {
  factory GetArtifactTypeGuidanceRequest({
    $core.String? typeName,
    $core.String? referenceName,
    $core.String? workspaceRoot,
  }) {
    final result = GetArtifactTypeGuidanceRequest._();
    if (typeName != null) result.typeName = typeName;
    if (referenceName != null) result.referenceName = referenceName;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  GetArtifactTypeGuidanceRequest._();

  factory GetArtifactTypeGuidanceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactTypeGuidanceRequest()..mergeFromBuffer(data, registry);
  factory GetArtifactTypeGuidanceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactTypeGuidanceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetArtifactTypeGuidanceRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetArtifactTypeGuidanceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'typeName')
    ..aOS(2, _omitFieldNames ? '' : 'referenceName')
    ..aOS(3, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactTypeGuidanceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactTypeGuidanceRequest copyWith(
          void Function(GetArtifactTypeGuidanceRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetArtifactTypeGuidanceRequest))
          as GetArtifactTypeGuidanceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetArtifactTypeGuidanceRequest() / GetArtifactTypeGuidanceRequest.new instead')
  static GetArtifactTypeGuidanceRequest create() =>
      GetArtifactTypeGuidanceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetArtifactTypeGuidanceRequest._();
  @$core.override
  GetArtifactTypeGuidanceRequest createEmptyInstance() =>
      GetArtifactTypeGuidanceRequest._();
  @$core.pragma('dart2js:noInline')
  static GetArtifactTypeGuidanceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetArtifactTypeGuidanceRequest>(
          GetArtifactTypeGuidanceRequest.$_createMessage);
  static GetArtifactTypeGuidanceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get typeName => $_getSZ(0);
  @$pb.TagNumber(1)
  set typeName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTypeName() => $_has(0);
  @$pb.TagNumber(1)
  void clearTypeName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get referenceName => $_getSZ(1);
  @$pb.TagNumber(2)
  set referenceName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReferenceName() => $_has(1);
  @$pb.TagNumber(2)
  void clearReferenceName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workspaceRoot => $_getSZ(2);
  @$pb.TagNumber(3)
  set workspaceRoot($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkspaceRoot() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkspaceRoot() => $_clearField(3);
}

class GetArtifactTypeGuidanceResponse extends $pb.GeneratedMessage {
  factory GetArtifactTypeGuidanceResponse({
    $core.String? typeName,
    $core.int? formatVersion,
    $core.String? guidanceMarkdown,
    $core.String? referenceName,
    $core.String? referenceMarkdown,
    $core.Iterable<ArtifactTypeReferenceSummary>? references,
  }) {
    final result = GetArtifactTypeGuidanceResponse._();
    if (typeName != null) result.typeName = typeName;
    if (formatVersion != null) result.formatVersion = formatVersion;
    if (guidanceMarkdown != null) result.guidanceMarkdown = guidanceMarkdown;
    if (referenceName != null) result.referenceName = referenceName;
    if (referenceMarkdown != null) result.referenceMarkdown = referenceMarkdown;
    if (references != null) result.references.addAll(references);
    return result;
  }

  GetArtifactTypeGuidanceResponse._();

  factory GetArtifactTypeGuidanceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactTypeGuidanceResponse()..mergeFromBuffer(data, registry);
  factory GetArtifactTypeGuidanceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetArtifactTypeGuidanceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetArtifactTypeGuidanceResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetArtifactTypeGuidanceResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'typeName')
    ..aI(2, _omitFieldNames ? '' : 'formatVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'guidanceMarkdown')
    ..aOS(4, _omitFieldNames ? '' : 'referenceName')
    ..aOS(5, _omitFieldNames ? '' : 'referenceMarkdown')
    ..pPM<ArtifactTypeReferenceSummary>(6, _omitFieldNames ? '' : 'references',
        subBuilder: ArtifactTypeReferenceSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactTypeGuidanceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetArtifactTypeGuidanceResponse copyWith(
          void Function(GetArtifactTypeGuidanceResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetArtifactTypeGuidanceResponse))
          as GetArtifactTypeGuidanceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetArtifactTypeGuidanceResponse() / GetArtifactTypeGuidanceResponse.new instead')
  static GetArtifactTypeGuidanceResponse create() =>
      GetArtifactTypeGuidanceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetArtifactTypeGuidanceResponse._();
  @$core.override
  GetArtifactTypeGuidanceResponse createEmptyInstance() =>
      GetArtifactTypeGuidanceResponse._();
  @$core.pragma('dart2js:noInline')
  static GetArtifactTypeGuidanceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetArtifactTypeGuidanceResponse>(
          GetArtifactTypeGuidanceResponse.$_createMessage);
  static GetArtifactTypeGuidanceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get typeName => $_getSZ(0);
  @$pb.TagNumber(1)
  set typeName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTypeName() => $_has(0);
  @$pb.TagNumber(1)
  void clearTypeName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get formatVersion => $_getIZ(1);
  @$pb.TagNumber(2)
  set formatVersion($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFormatVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearFormatVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get guidanceMarkdown => $_getSZ(2);
  @$pb.TagNumber(3)
  set guidanceMarkdown($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGuidanceMarkdown() => $_has(2);
  @$pb.TagNumber(3)
  void clearGuidanceMarkdown() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get referenceName => $_getSZ(3);
  @$pb.TagNumber(4)
  set referenceName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReferenceName() => $_has(3);
  @$pb.TagNumber(4)
  void clearReferenceName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get referenceMarkdown => $_getSZ(4);
  @$pb.TagNumber(5)
  set referenceMarkdown($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReferenceMarkdown() => $_has(4);
  @$pb.TagNumber(5)
  void clearReferenceMarkdown() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<ArtifactTypeReferenceSummary> get references => $_getList(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
