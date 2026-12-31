// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/native_tool.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'browser.pbenum.dart' as $0;
import 'native_tool.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'native_tool.pbenum.dart';

class BrowserToolDetail extends $pb.GeneratedMessage {
  factory BrowserToolDetail({
    BrowserToolAction? action,
    $core.String? tabId,
    $core.String? displayHost,
    $core.String? pageTitle,
    $core.String? urlSummary,
    $core.String? targetLabel,
    $0.BrowserControlState? controlState,
    $core.String? releaseReason,
    $core.String? errorCode,
    $core.bool? hasScreenshot,
    $core.int? tabCount,
    $fixnum.Int64? controlEpoch,
    $core.String? subAction,
    $core.bool? previewOnly,
  }) {
    final result = BrowserToolDetail._();
    if (action != null) result.action = action;
    if (tabId != null) result.tabId = tabId;
    if (displayHost != null) result.displayHost = displayHost;
    if (pageTitle != null) result.pageTitle = pageTitle;
    if (urlSummary != null) result.urlSummary = urlSummary;
    if (targetLabel != null) result.targetLabel = targetLabel;
    if (controlState != null) result.controlState = controlState;
    if (releaseReason != null) result.releaseReason = releaseReason;
    if (errorCode != null) result.errorCode = errorCode;
    if (hasScreenshot != null) result.hasScreenshot = hasScreenshot;
    if (tabCount != null) result.tabCount = tabCount;
    if (controlEpoch != null) result.controlEpoch = controlEpoch;
    if (subAction != null) result.subAction = subAction;
    if (previewOnly != null) result.previewOnly = previewOnly;
    return result;
  }

  BrowserToolDetail._();

  factory BrowserToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserToolDetail()..mergeFromBuffer(data, registry);
  factory BrowserToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserToolDetail.$_createMessage)
    ..aE<BrowserToolAction>(1, _omitFieldNames ? '' : 'action',
        enumValues: BrowserToolAction.values)
    ..aOS(2, _omitFieldNames ? '' : 'tabId')
    ..aOS(3, _omitFieldNames ? '' : 'displayHost')
    ..aOS(4, _omitFieldNames ? '' : 'pageTitle')
    ..aOS(5, _omitFieldNames ? '' : 'urlSummary')
    ..aOS(6, _omitFieldNames ? '' : 'targetLabel')
    ..aE<$0.BrowserControlState>(7, _omitFieldNames ? '' : 'controlState',
        enumValues: $0.BrowserControlState.values)
    ..aOS(8, _omitFieldNames ? '' : 'releaseReason')
    ..aOS(9, _omitFieldNames ? '' : 'errorCode')
    ..aOB(10, _omitFieldNames ? '' : 'hasScreenshot')
    ..aI(11, _omitFieldNames ? '' : 'tabCount', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        12, _omitFieldNames ? '' : 'controlEpoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(13, _omitFieldNames ? '' : 'subAction')
    ..aOB(14, _omitFieldNames ? '' : 'previewOnly')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserToolDetail copyWith(void Function(BrowserToolDetail) updates) =>
      super.copyWith((message) => updates(message as BrowserToolDetail))
          as BrowserToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BrowserToolDetail() / BrowserToolDetail.new instead')
  static BrowserToolDetail create() => BrowserToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => BrowserToolDetail._();
  @$core.override
  BrowserToolDetail createEmptyInstance() => BrowserToolDetail._();
  @$core.pragma('dart2js:noInline')
  static BrowserToolDetail getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BrowserToolDetail>(
          BrowserToolDetail.$_createMessage);
  static BrowserToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  BrowserToolAction get action => $_getN(0);
  @$pb.TagNumber(1)
  set action(BrowserToolAction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get tabId => $_getSZ(1);
  @$pb.TagNumber(2)
  set tabId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTabId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTabId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get displayHost => $_getSZ(2);
  @$pb.TagNumber(3)
  set displayHost($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDisplayHost() => $_has(2);
  @$pb.TagNumber(3)
  void clearDisplayHost() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pageTitle => $_getSZ(3);
  @$pb.TagNumber(4)
  set pageTitle($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get urlSummary => $_getSZ(4);
  @$pb.TagNumber(5)
  set urlSummary($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUrlSummary() => $_has(4);
  @$pb.TagNumber(5)
  void clearUrlSummary() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get targetLabel => $_getSZ(5);
  @$pb.TagNumber(6)
  set targetLabel($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTargetLabel() => $_has(5);
  @$pb.TagNumber(6)
  void clearTargetLabel() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.BrowserControlState get controlState => $_getN(6);
  @$pb.TagNumber(7)
  set controlState($0.BrowserControlState value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasControlState() => $_has(6);
  @$pb.TagNumber(7)
  void clearControlState() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get releaseReason => $_getSZ(7);
  @$pb.TagNumber(8)
  set releaseReason($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasReleaseReason() => $_has(7);
  @$pb.TagNumber(8)
  void clearReleaseReason() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get errorCode => $_getSZ(8);
  @$pb.TagNumber(9)
  set errorCode($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasErrorCode() => $_has(8);
  @$pb.TagNumber(9)
  void clearErrorCode() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get hasScreenshot => $_getBF(9);
  @$pb.TagNumber(10)
  set hasScreenshot($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasHasScreenshot() => $_has(9);
  @$pb.TagNumber(10)
  void clearHasScreenshot() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get tabCount => $_getIZ(10);
  @$pb.TagNumber(11)
  set tabCount($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasTabCount() => $_has(10);
  @$pb.TagNumber(11)
  void clearTabCount() => $_clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get controlEpoch => $_getI64(11);
  @$pb.TagNumber(12)
  set controlEpoch($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasControlEpoch() => $_has(11);
  @$pb.TagNumber(12)
  void clearControlEpoch() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get subAction => $_getSZ(12);
  @$pb.TagNumber(13)
  set subAction($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSubAction() => $_has(12);
  @$pb.TagNumber(13)
  void clearSubAction() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get previewOnly => $_getBF(13);
  @$pb.TagNumber(14)
  set previewOnly($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasPreviewOnly() => $_has(13);
  @$pb.TagNumber(14)
  void clearPreviewOnly() => $_clearField(14);
}

class ArtifactToolDetail extends $pb.GeneratedMessage {
  factory ArtifactToolDetail({
    ArtifactToolAction? action,
    $core.String? artifactId,
    $core.String? title,
    $core.String? typeName,
    $fixnum.Int64? version,
    $fixnum.Int64? baseVersion,
    $core.int? fileCount,
    $core.int? changedPathsCount,
    $core.bool? conflict,
    $fixnum.Int64? latestVersion,
    $core.String? note,
    $core.String? linkedMountId,
    $core.String? linkedRelativePath,
    $fixnum.Int64? restoredFromVersion,
    $core.bool? deleted,
    $core.bool? isNewArtifact,
  }) {
    final result = ArtifactToolDetail._();
    if (action != null) result.action = action;
    if (artifactId != null) result.artifactId = artifactId;
    if (title != null) result.title = title;
    if (typeName != null) result.typeName = typeName;
    if (version != null) result.version = version;
    if (baseVersion != null) result.baseVersion = baseVersion;
    if (fileCount != null) result.fileCount = fileCount;
    if (changedPathsCount != null) result.changedPathsCount = changedPathsCount;
    if (conflict != null) result.conflict = conflict;
    if (latestVersion != null) result.latestVersion = latestVersion;
    if (note != null) result.note = note;
    if (linkedMountId != null) result.linkedMountId = linkedMountId;
    if (linkedRelativePath != null)
      result.linkedRelativePath = linkedRelativePath;
    if (restoredFromVersion != null)
      result.restoredFromVersion = restoredFromVersion;
    if (deleted != null) result.deleted = deleted;
    if (isNewArtifact != null) result.isNewArtifact = isNewArtifact;
    return result;
  }

  ArtifactToolDetail._();

  factory ArtifactToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactToolDetail()..mergeFromBuffer(data, registry);
  factory ArtifactToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArtifactToolDetail.$_createMessage)
    ..aE<ArtifactToolAction>(1, _omitFieldNames ? '' : 'action',
        enumValues: ArtifactToolAction.values)
    ..aOS(2, _omitFieldNames ? '' : 'artifactId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'typeName')
    ..a<$fixnum.Int64>(5, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'baseVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(7, _omitFieldNames ? '' : 'fileCount', fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'changedPathsCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(9, _omitFieldNames ? '' : 'conflict')
    ..a<$fixnum.Int64>(
        10, _omitFieldNames ? '' : 'latestVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(11, _omitFieldNames ? '' : 'note')
    ..aOS(12, _omitFieldNames ? '' : 'linkedMountId')
    ..aOS(13, _omitFieldNames ? '' : 'linkedRelativePath')
    ..a<$fixnum.Int64>(
        14, _omitFieldNames ? '' : 'restoredFromVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(15, _omitFieldNames ? '' : 'deleted')
    ..aOB(16, _omitFieldNames ? '' : 'isNewArtifact')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactToolDetail copyWith(void Function(ArtifactToolDetail) updates) =>
      super.copyWith((message) => updates(message as ArtifactToolDetail))
          as ArtifactToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArtifactToolDetail() / ArtifactToolDetail.new instead')
  static ArtifactToolDetail create() => ArtifactToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactToolDetail._();
  @$core.override
  ArtifactToolDetail createEmptyInstance() => ArtifactToolDetail._();
  @$core.pragma('dart2js:noInline')
  static ArtifactToolDetail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtifactToolDetail>(
          ArtifactToolDetail.$_createMessage);
  static ArtifactToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  ArtifactToolAction get action => $_getN(0);
  @$pb.TagNumber(1)
  set action(ArtifactToolAction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get artifactId => $_getSZ(1);
  @$pb.TagNumber(2)
  set artifactId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasArtifactId() => $_has(1);
  @$pb.TagNumber(2)
  void clearArtifactId() => $_clearField(2);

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
  $fixnum.Int64 get version => $_getI64(4);
  @$pb.TagNumber(5)
  set version($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get baseVersion => $_getI64(5);
  @$pb.TagNumber(6)
  set baseVersion($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBaseVersion() => $_has(5);
  @$pb.TagNumber(6)
  void clearBaseVersion() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get fileCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set fileCount($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFileCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearFileCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get changedPathsCount => $_getIZ(7);
  @$pb.TagNumber(8)
  set changedPathsCount($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasChangedPathsCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearChangedPathsCount() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get conflict => $_getBF(8);
  @$pb.TagNumber(9)
  set conflict($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasConflict() => $_has(8);
  @$pb.TagNumber(9)
  void clearConflict() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get latestVersion => $_getI64(9);
  @$pb.TagNumber(10)
  set latestVersion($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasLatestVersion() => $_has(9);
  @$pb.TagNumber(10)
  void clearLatestVersion() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get note => $_getSZ(10);
  @$pb.TagNumber(11)
  set note($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasNote() => $_has(10);
  @$pb.TagNumber(11)
  void clearNote() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get linkedMountId => $_getSZ(11);
  @$pb.TagNumber(12)
  set linkedMountId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasLinkedMountId() => $_has(11);
  @$pb.TagNumber(12)
  void clearLinkedMountId() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get linkedRelativePath => $_getSZ(12);
  @$pb.TagNumber(13)
  set linkedRelativePath($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasLinkedRelativePath() => $_has(12);
  @$pb.TagNumber(13)
  void clearLinkedRelativePath() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get restoredFromVersion => $_getI64(13);
  @$pb.TagNumber(14)
  set restoredFromVersion($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRestoredFromVersion() => $_has(13);
  @$pb.TagNumber(14)
  void clearRestoredFromVersion() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get deleted => $_getBF(14);
  @$pb.TagNumber(15)
  set deleted($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasDeleted() => $_has(14);
  @$pb.TagNumber(15)
  void clearDeleted() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get isNewArtifact => $_getBF(15);
  @$pb.TagNumber(16)
  set isNewArtifact($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasIsNewArtifact() => $_has(15);
  @$pb.TagNumber(16)
  void clearIsNewArtifact() => $_clearField(16);
}

class CommentToolDetail extends $pb.GeneratedMessage {
  factory CommentToolDetail({
    CommentToolAction? action,
    $core.String? artifactId,
    $core.String? filePath,
    $core.String? threadId,
    $core.bool? resolved,
    $core.int? commentCount,
    $core.String? targetKind,
    $core.String? targetId,
    $core.int? lineNumber,
  }) {
    final result = CommentToolDetail._();
    if (action != null) result.action = action;
    if (artifactId != null) result.artifactId = artifactId;
    if (filePath != null) result.filePath = filePath;
    if (threadId != null) result.threadId = threadId;
    if (resolved != null) result.resolved = resolved;
    if (commentCount != null) result.commentCount = commentCount;
    if (targetKind != null) result.targetKind = targetKind;
    if (targetId != null) result.targetId = targetId;
    if (lineNumber != null) result.lineNumber = lineNumber;
    return result;
  }

  CommentToolDetail._();

  factory CommentToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentToolDetail()..mergeFromBuffer(data, registry);
  factory CommentToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommentToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CommentToolDetail.$_createMessage)
    ..aE<CommentToolAction>(1, _omitFieldNames ? '' : 'action',
        enumValues: CommentToolAction.values)
    ..aOS(2, _omitFieldNames ? '' : 'artifactId')
    ..aOS(3, _omitFieldNames ? '' : 'filePath')
    ..aOS(4, _omitFieldNames ? '' : 'threadId')
    ..aOB(5, _omitFieldNames ? '' : 'resolved')
    ..aI(6, _omitFieldNames ? '' : 'commentCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(7, _omitFieldNames ? '' : 'targetKind')
    ..aOS(8, _omitFieldNames ? '' : 'targetId')
    ..aI(9, _omitFieldNames ? '' : 'lineNumber', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentToolDetail copyWith(void Function(CommentToolDetail) updates) =>
      super.copyWith((message) => updates(message as CommentToolDetail))
          as CommentToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CommentToolDetail() / CommentToolDetail.new instead')
  static CommentToolDetail create() => CommentToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => CommentToolDetail._();
  @$core.override
  CommentToolDetail createEmptyInstance() => CommentToolDetail._();
  @$core.pragma('dart2js:noInline')
  static CommentToolDetail getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CommentToolDetail>(
          CommentToolDetail.$_createMessage);
  static CommentToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  CommentToolAction get action => $_getN(0);
  @$pb.TagNumber(1)
  set action(CommentToolAction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get artifactId => $_getSZ(1);
  @$pb.TagNumber(2)
  set artifactId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasArtifactId() => $_has(1);
  @$pb.TagNumber(2)
  void clearArtifactId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get filePath => $_getSZ(2);
  @$pb.TagNumber(3)
  set filePath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFilePath() => $_has(2);
  @$pb.TagNumber(3)
  void clearFilePath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get threadId => $_getSZ(3);
  @$pb.TagNumber(4)
  set threadId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasThreadId() => $_has(3);
  @$pb.TagNumber(4)
  void clearThreadId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get resolved => $_getBF(4);
  @$pb.TagNumber(5)
  set resolved($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasResolved() => $_has(4);
  @$pb.TagNumber(5)
  void clearResolved() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get commentCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set commentCount($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCommentCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearCommentCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get targetKind => $_getSZ(6);
  @$pb.TagNumber(7)
  set targetKind($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTargetKind() => $_has(6);
  @$pb.TagNumber(7)
  void clearTargetKind() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get targetId => $_getSZ(7);
  @$pb.TagNumber(8)
  set targetId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTargetId() => $_has(7);
  @$pb.TagNumber(8)
  void clearTargetId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get lineNumber => $_getIZ(8);
  @$pb.TagNumber(9)
  set lineNumber($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasLineNumber() => $_has(8);
  @$pb.TagNumber(9)
  void clearLineNumber() => $_clearField(9);
}

/// ComputerToolDetail strictly enforces design/0062 C5 redaction:
/// zero screen text, zero keystrokes/input values, zero coordinates, zero images,
/// and app_display_name MUST come strictly from OS/Desktop confirmed app_name (never raw window_title).
class ComputerToolDetail extends $pb.GeneratedMessage {
  factory ComputerToolDetail({
    ComputerToolAction? action,
    $core.String? actCategory,
    $core.String? appDisplayName,
    $core.String? delivery,
    $core.bool? redacted,
  }) {
    final result = ComputerToolDetail._();
    if (action != null) result.action = action;
    if (actCategory != null) result.actCategory = actCategory;
    if (appDisplayName != null) result.appDisplayName = appDisplayName;
    if (delivery != null) result.delivery = delivery;
    if (redacted != null) result.redacted = redacted;
    return result;
  }

  ComputerToolDetail._();

  factory ComputerToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerToolDetail()..mergeFromBuffer(data, registry);
  factory ComputerToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerToolDetail.$_createMessage)
    ..aE<ComputerToolAction>(1, _omitFieldNames ? '' : 'action',
        enumValues: ComputerToolAction.values)
    ..aOS(2, _omitFieldNames ? '' : 'actCategory')
    ..aOS(3, _omitFieldNames ? '' : 'appDisplayName')
    ..aOS(4, _omitFieldNames ? '' : 'delivery')
    ..aOB(5, _omitFieldNames ? '' : 'redacted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerToolDetail copyWith(void Function(ComputerToolDetail) updates) =>
      super.copyWith((message) => updates(message as ComputerToolDetail))
          as ComputerToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ComputerToolDetail() / ComputerToolDetail.new instead')
  static ComputerToolDetail create() => ComputerToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => ComputerToolDetail._();
  @$core.override
  ComputerToolDetail createEmptyInstance() => ComputerToolDetail._();
  @$core.pragma('dart2js:noInline')
  static ComputerToolDetail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerToolDetail>(
          ComputerToolDetail.$_createMessage);
  static ComputerToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  ComputerToolAction get action => $_getN(0);
  @$pb.TagNumber(1)
  set action(ComputerToolAction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get actCategory => $_getSZ(1);
  @$pb.TagNumber(2)
  set actCategory($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActCategory() => $_has(1);
  @$pb.TagNumber(2)
  void clearActCategory() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get appDisplayName => $_getSZ(2);
  @$pb.TagNumber(3)
  set appDisplayName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAppDisplayName() => $_has(2);
  @$pb.TagNumber(3)
  void clearAppDisplayName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get delivery => $_getSZ(3);
  @$pb.TagNumber(4)
  set delivery($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDelivery() => $_has(3);
  @$pb.TagNumber(4)
  void clearDelivery() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get redacted => $_getBF(4);
  @$pb.TagNumber(5)
  set redacted($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRedacted() => $_has(4);
  @$pb.TagNumber(5)
  void clearRedacted() => $_clearField(5);
}

class SubsessionToolDetail extends $pb.GeneratedMessage {
  factory SubsessionToolDetail({
    $core.String? action,
    $core.String? targetSessionId,
    $core.String? title,
    $core.String? providerId,
    $core.String? modelId,
    $core.bool? isolatedWorktree,
    $core.String? subsessionState,
    $core.bool? handoverToUser,
    $core.int? itemCount,
  }) {
    final result = SubsessionToolDetail._();
    if (action != null) result.action = action;
    if (targetSessionId != null) result.targetSessionId = targetSessionId;
    if (title != null) result.title = title;
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    if (isolatedWorktree != null) result.isolatedWorktree = isolatedWorktree;
    if (subsessionState != null) result.subsessionState = subsessionState;
    if (handoverToUser != null) result.handoverToUser = handoverToUser;
    if (itemCount != null) result.itemCount = itemCount;
    return result;
  }

  SubsessionToolDetail._();

  factory SubsessionToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubsessionToolDetail()..mergeFromBuffer(data, registry);
  factory SubsessionToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubsessionToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubsessionToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SubsessionToolDetail.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'action')
    ..aOS(2, _omitFieldNames ? '' : 'targetSessionId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'providerId')
    ..aOS(5, _omitFieldNames ? '' : 'modelId')
    ..aOB(6, _omitFieldNames ? '' : 'isolatedWorktree')
    ..aOS(7, _omitFieldNames ? '' : 'subsessionState')
    ..aOB(8, _omitFieldNames ? '' : 'handoverToUser')
    ..aI(9, _omitFieldNames ? '' : 'itemCount', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubsessionToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubsessionToolDetail copyWith(void Function(SubsessionToolDetail) updates) =>
      super.copyWith((message) => updates(message as SubsessionToolDetail))
          as SubsessionToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubsessionToolDetail() / SubsessionToolDetail.new instead')
  static SubsessionToolDetail create() => SubsessionToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => SubsessionToolDetail._();
  @$core.override
  SubsessionToolDetail createEmptyInstance() => SubsessionToolDetail._();
  @$core.pragma('dart2js:noInline')
  static SubsessionToolDetail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubsessionToolDetail>(
          SubsessionToolDetail.$_createMessage);
  static SubsessionToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get action => $_getSZ(0);
  @$pb.TagNumber(1)
  set action($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetSessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetSessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get providerId => $_getSZ(3);
  @$pb.TagNumber(4)
  set providerId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProviderId() => $_has(3);
  @$pb.TagNumber(4)
  void clearProviderId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get modelId => $_getSZ(4);
  @$pb.TagNumber(5)
  set modelId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasModelId() => $_has(4);
  @$pb.TagNumber(5)
  void clearModelId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isolatedWorktree => $_getBF(5);
  @$pb.TagNumber(6)
  set isolatedWorktree($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsolatedWorktree() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsolatedWorktree() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get subsessionState => $_getSZ(6);
  @$pb.TagNumber(7)
  set subsessionState($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSubsessionState() => $_has(6);
  @$pb.TagNumber(7)
  void clearSubsessionState() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get handoverToUser => $_getBF(7);
  @$pb.TagNumber(8)
  set handoverToUser($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHandoverToUser() => $_has(7);
  @$pb.TagNumber(8)
  void clearHandoverToUser() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get itemCount => $_getIZ(8);
  @$pb.TagNumber(9)
  set itemCount($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasItemCount() => $_has(8);
  @$pb.TagNumber(9)
  void clearItemCount() => $_clearField(9);
}

class WorkspaceMountToolDetail extends $pb.GeneratedMessage {
  factory WorkspaceMountToolDetail({
    $core.String? action,
    $core.String? workspaceName,
    $core.Iterable<$core.String>? repoDisplayNames,
    $core.int? totalItemCount,
    $core.String? branchSummary,
  }) {
    final result = WorkspaceMountToolDetail._();
    if (action != null) result.action = action;
    if (workspaceName != null) result.workspaceName = workspaceName;
    if (repoDisplayNames != null)
      result.repoDisplayNames.addAll(repoDisplayNames);
    if (totalItemCount != null) result.totalItemCount = totalItemCount;
    if (branchSummary != null) result.branchSummary = branchSummary;
    return result;
  }

  WorkspaceMountToolDetail._();

  factory WorkspaceMountToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceMountToolDetail()..mergeFromBuffer(data, registry);
  factory WorkspaceMountToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceMountToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WorkspaceMountToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WorkspaceMountToolDetail.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'action')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceName')
    ..pPS(3, _omitFieldNames ? '' : 'repoDisplayNames')
    ..aI(4, _omitFieldNames ? '' : 'totalItemCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'branchSummary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceMountToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceMountToolDetail copyWith(
          void Function(WorkspaceMountToolDetail) updates) =>
      super.copyWith((message) => updates(message as WorkspaceMountToolDetail))
          as WorkspaceMountToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WorkspaceMountToolDetail() / WorkspaceMountToolDetail.new instead')
  static WorkspaceMountToolDetail create() => WorkspaceMountToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => WorkspaceMountToolDetail._();
  @$core.override
  WorkspaceMountToolDetail createEmptyInstance() =>
      WorkspaceMountToolDetail._();
  @$core.pragma('dart2js:noInline')
  static WorkspaceMountToolDetail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WorkspaceMountToolDetail>(
          WorkspaceMountToolDetail.$_createMessage);
  static WorkspaceMountToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get action => $_getSZ(0);
  @$pb.TagNumber(1)
  set action($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceName => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceName() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceName() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get repoDisplayNames => $_getList(2);

  @$pb.TagNumber(4)
  $core.int get totalItemCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set totalItemCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTotalItemCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearTotalItemCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get branchSummary => $_getSZ(4);
  @$pb.TagNumber(5)
  set branchSummary($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBranchSummary() => $_has(4);
  @$pb.TagNumber(5)
  void clearBranchSummary() => $_clearField(5);
}

class AutomationToolDetail extends $pb.GeneratedMessage {
  factory AutomationToolDetail({
    $core.String? action,
    $core.String? scheduleId,
    $core.String? title,
    $core.String? runId,
    $core.String? status,
    $core.String? triggerKind,
  }) {
    final result = AutomationToolDetail._();
    if (action != null) result.action = action;
    if (scheduleId != null) result.scheduleId = scheduleId;
    if (title != null) result.title = title;
    if (runId != null) result.runId = runId;
    if (status != null) result.status = status;
    if (triggerKind != null) result.triggerKind = triggerKind;
    return result;
  }

  AutomationToolDetail._();

  factory AutomationToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationToolDetail()..mergeFromBuffer(data, registry);
  factory AutomationToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AutomationToolDetail.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'action')
    ..aOS(2, _omitFieldNames ? '' : 'scheduleId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'runId')
    ..aOS(5, _omitFieldNames ? '' : 'status')
    ..aOS(6, _omitFieldNames ? '' : 'triggerKind')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationToolDetail copyWith(void Function(AutomationToolDetail) updates) =>
      super.copyWith((message) => updates(message as AutomationToolDetail))
          as AutomationToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutomationToolDetail() / AutomationToolDetail.new instead')
  static AutomationToolDetail create() => AutomationToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => AutomationToolDetail._();
  @$core.override
  AutomationToolDetail createEmptyInstance() => AutomationToolDetail._();
  @$core.pragma('dart2js:noInline')
  static AutomationToolDetail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutomationToolDetail>(
          AutomationToolDetail.$_createMessage);
  static AutomationToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get action => $_getSZ(0);
  @$pb.TagNumber(1)
  set action($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get scheduleId => $_getSZ(1);
  @$pb.TagNumber(2)
  set scheduleId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScheduleId() => $_has(1);
  @$pb.TagNumber(2)
  void clearScheduleId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get runId => $_getSZ(3);
  @$pb.TagNumber(4)
  set runId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRunId() => $_has(3);
  @$pb.TagNumber(4)
  void clearRunId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get status => $_getSZ(4);
  @$pb.TagNumber(5)
  set status($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStatus() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatus() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get triggerKind => $_getSZ(5);
  @$pb.TagNumber(6)
  set triggerKind($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTriggerKind() => $_has(5);
  @$pb.TagNumber(6)
  void clearTriggerKind() => $_clearField(6);
}

class SkillToolDetail extends $pb.GeneratedMessage {
  factory SkillToolDetail({
    $core.String? action,
    $core.String? skillName,
    $core.int? skillCount,
    $fixnum.Int64? contentBytes,
  }) {
    final result = SkillToolDetail._();
    if (action != null) result.action = action;
    if (skillName != null) result.skillName = skillName;
    if (skillCount != null) result.skillCount = skillCount;
    if (contentBytes != null) result.contentBytes = contentBytes;
    return result;
  }

  SkillToolDetail._();

  factory SkillToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SkillToolDetail()..mergeFromBuffer(data, registry);
  factory SkillToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SkillToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SkillToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SkillToolDetail.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'action')
    ..aOS(2, _omitFieldNames ? '' : 'skillName')
    ..aI(3, _omitFieldNames ? '' : 'skillCount', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'contentBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SkillToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SkillToolDetail copyWith(void Function(SkillToolDetail) updates) =>
      super.copyWith((message) => updates(message as SkillToolDetail))
          as SkillToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SkillToolDetail() / SkillToolDetail.new instead')
  static SkillToolDetail create() => SkillToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => SkillToolDetail._();
  @$core.override
  SkillToolDetail createEmptyInstance() => SkillToolDetail._();
  @$core.pragma('dart2js:noInline')
  static SkillToolDetail getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SkillToolDetail>(
          SkillToolDetail.$_createMessage);
  static SkillToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get action => $_getSZ(0);
  @$pb.TagNumber(1)
  set action($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get skillName => $_getSZ(1);
  @$pb.TagNumber(2)
  set skillName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSkillName() => $_has(1);
  @$pb.TagNumber(2)
  void clearSkillName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get skillCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set skillCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSkillCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearSkillCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get contentBytes => $_getI64(3);
  @$pb.TagNumber(4)
  set contentBytes($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContentBytes() => $_has(3);
  @$pb.TagNumber(4)
  void clearContentBytes() => $_clearField(4);
}

class SessionMetaToolDetail extends $pb.GeneratedMessage {
  factory SessionMetaToolDetail({
    $core.String? action,
    $core.Iterable<$core.String>? tagNames,
    $core.String? proposedName,
    $core.String? worktreeAction,
    $core.String? subAction,
  }) {
    final result = SessionMetaToolDetail._();
    if (action != null) result.action = action;
    if (tagNames != null) result.tagNames.addAll(tagNames);
    if (proposedName != null) result.proposedName = proposedName;
    if (worktreeAction != null) result.worktreeAction = worktreeAction;
    if (subAction != null) result.subAction = subAction;
    return result;
  }

  SessionMetaToolDetail._();

  factory SessionMetaToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionMetaToolDetail()..mergeFromBuffer(data, registry);
  factory SessionMetaToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionMetaToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionMetaToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionMetaToolDetail.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'action')
    ..pPS(2, _omitFieldNames ? '' : 'tagNames')
    ..aOS(3, _omitFieldNames ? '' : 'proposedName')
    ..aOS(4, _omitFieldNames ? '' : 'worktreeAction')
    ..aOS(5, _omitFieldNames ? '' : 'subAction')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionMetaToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionMetaToolDetail copyWith(
          void Function(SessionMetaToolDetail) updates) =>
      super.copyWith((message) => updates(message as SessionMetaToolDetail))
          as SessionMetaToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionMetaToolDetail() / SessionMetaToolDetail.new instead')
  static SessionMetaToolDetail create() => SessionMetaToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => SessionMetaToolDetail._();
  @$core.override
  SessionMetaToolDetail createEmptyInstance() => SessionMetaToolDetail._();
  @$core.pragma('dart2js:noInline')
  static SessionMetaToolDetail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionMetaToolDetail>(
          SessionMetaToolDetail.$_createMessage);
  static SessionMetaToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get action => $_getSZ(0);
  @$pb.TagNumber(1)
  set action($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get tagNames => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get proposedName => $_getSZ(2);
  @$pb.TagNumber(3)
  set proposedName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProposedName() => $_has(2);
  @$pb.TagNumber(3)
  void clearProposedName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get worktreeAction => $_getSZ(3);
  @$pb.TagNumber(4)
  set worktreeAction($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWorktreeAction() => $_has(3);
  @$pb.TagNumber(4)
  void clearWorktreeAction() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get subAction => $_getSZ(4);
  @$pb.TagNumber(5)
  set subAction($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubAction() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubAction() => $_clearField(5);
}

/// PluginToolBadge represents one compact semantic status badge on a plugin timeline card or progress frame.
class PluginToolBadge extends $pb.GeneratedMessage {
  factory PluginToolBadge({
    $core.String? label,
    $core.String? tone,
  }) {
    final result = PluginToolBadge._();
    if (label != null) result.label = label;
    if (tone != null) result.tone = tone;
    return result;
  }

  PluginToolBadge._();

  factory PluginToolBadge.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolBadge()..mergeFromBuffer(data, registry);
  factory PluginToolBadge.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolBadge()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginToolBadge',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginToolBadge.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'label')
    ..aOS(2, _omitFieldNames ? '' : 'tone')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolBadge clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolBadge copyWith(void Function(PluginToolBadge) updates) =>
      super.copyWith((message) => updates(message as PluginToolBadge))
          as PluginToolBadge;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginToolBadge() / PluginToolBadge.new instead')
  static PluginToolBadge create() => PluginToolBadge._();
  static $pb.GeneratedMessage $_createMessage() => PluginToolBadge._();
  @$core.override
  PluginToolBadge createEmptyInstance() => PluginToolBadge._();
  @$core.pragma('dart2js:noInline')
  static PluginToolBadge getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PluginToolBadge>(
          PluginToolBadge.$_createMessage);
  static PluginToolBadge? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get label => $_getSZ(0);
  @$pb.TagNumber(1)
  set label($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get tone => $_getSZ(1);
  @$pb.TagNumber(2)
  set tone($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTone() => $_has(1);
  @$pb.TagNumber(2)
  void clearTone() => $_clearField(2);
}

/// PluginToolField represents one compact key-value summary item rendered inside a plugin timeline card.
class PluginToolField extends $pb.GeneratedMessage {
  factory PluginToolField({
    $core.String? label,
    $core.String? value,
    $core.String? tone,
    $core.bool? monospace,
  }) {
    final result = PluginToolField._();
    if (label != null) result.label = label;
    if (value != null) result.value = value;
    if (tone != null) result.tone = tone;
    if (monospace != null) result.monospace = monospace;
    return result;
  }

  PluginToolField._();

  factory PluginToolField.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolField()..mergeFromBuffer(data, registry);
  factory PluginToolField.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolField()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginToolField',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginToolField.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'label')
    ..aOS(2, _omitFieldNames ? '' : 'value')
    ..aOS(3, _omitFieldNames ? '' : 'tone')
    ..aOB(4, _omitFieldNames ? '' : 'monospace')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolField clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolField copyWith(void Function(PluginToolField) updates) =>
      super.copyWith((message) => updates(message as PluginToolField))
          as PluginToolField;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginToolField() / PluginToolField.new instead')
  static PluginToolField create() => PluginToolField._();
  static $pb.GeneratedMessage $_createMessage() => PluginToolField._();
  @$core.override
  PluginToolField createEmptyInstance() => PluginToolField._();
  @$core.pragma('dart2js:noInline')
  static PluginToolField getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PluginToolField>(
          PluginToolField.$_createMessage);
  static PluginToolField? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get label => $_getSZ(0);
  @$pb.TagNumber(1)
  set label($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get value => $_getSZ(1);
  @$pb.TagNumber(2)
  set value($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get tone => $_getSZ(2);
  @$pb.TagNumber(3)
  set tone($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTone() => $_has(2);
  @$pb.TagNumber(3)
  void clearTone() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get monospace => $_getBF(3);
  @$pb.TagNumber(4)
  set monospace($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMonospace() => $_has(3);
  @$pb.TagNumber(4)
  void clearMonospace() => $_clearField(4);
}

/// PluginToolAction defines one governed interactive button on a plugin timeline card.
class PluginToolAction extends $pb.GeneratedMessage {
  factory PluginToolAction({
    $core.String? id,
    $core.String? label,
    $core.String? icon,
    $core.String? tone,
    PluginToolActionKind? kind,
    $core.String? targetId,
    $core.String? payloadJson,
    $core.bool? requiresConfirmation,
  }) {
    final result = PluginToolAction._();
    if (id != null) result.id = id;
    if (label != null) result.label = label;
    if (icon != null) result.icon = icon;
    if (tone != null) result.tone = tone;
    if (kind != null) result.kind = kind;
    if (targetId != null) result.targetId = targetId;
    if (payloadJson != null) result.payloadJson = payloadJson;
    if (requiresConfirmation != null)
      result.requiresConfirmation = requiresConfirmation;
    return result;
  }

  PluginToolAction._();

  factory PluginToolAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolAction()..mergeFromBuffer(data, registry);
  factory PluginToolAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginToolAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginToolAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..aOS(4, _omitFieldNames ? '' : 'tone')
    ..aE<PluginToolActionKind>(5, _omitFieldNames ? '' : 'kind',
        enumValues: PluginToolActionKind.values)
    ..aOS(6, _omitFieldNames ? '' : 'targetId')
    ..aOS(7, _omitFieldNames ? '' : 'payloadJson')
    ..aOB(8, _omitFieldNames ? '' : 'requiresConfirmation')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolAction copyWith(void Function(PluginToolAction) updates) =>
      super.copyWith((message) => updates(message as PluginToolAction))
          as PluginToolAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginToolAction() / PluginToolAction.new instead')
  static PluginToolAction create() => PluginToolAction._();
  static $pb.GeneratedMessage $_createMessage() => PluginToolAction._();
  @$core.override
  PluginToolAction createEmptyInstance() => PluginToolAction._();
  @$core.pragma('dart2js:noInline')
  static PluginToolAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PluginToolAction>(
          PluginToolAction.$_createMessage);
  static PluginToolAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get tone => $_getSZ(3);
  @$pb.TagNumber(4)
  set tone($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTone() => $_has(3);
  @$pb.TagNumber(4)
  void clearTone() => $_clearField(4);

  @$pb.TagNumber(5)
  PluginToolActionKind get kind => $_getN(4);
  @$pb.TagNumber(5)
  set kind(PluginToolActionKind value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasKind() => $_has(4);
  @$pb.TagNumber(5)
  void clearKind() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get targetId => $_getSZ(5);
  @$pb.TagNumber(6)
  set targetId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTargetId() => $_has(5);
  @$pb.TagNumber(6)
  void clearTargetId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get payloadJson => $_getSZ(6);
  @$pb.TagNumber(7)
  set payloadJson($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPayloadJson() => $_has(6);
  @$pb.TagNumber(7)
  void clearPayloadJson() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get requiresConfirmation => $_getBF(7);
  @$pb.TagNumber(8)
  set requiresConfirmation($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRequiresConfirmation() => $_has(7);
  @$pb.TagNumber(8)
  void clearRequiresConfirmation() => $_clearField(8);
}

class PluginToolDetail extends $pb.GeneratedMessage {
  factory PluginToolDetail({
    $core.String? pluginId,
    $core.String? pluginDisplayName,
    $core.String? toolName,
    $core.bool? requiresApproval,
    $core.String? title,
    $core.String? subtitle,
    $core.String? icon,
    $core.String? tone,
    $core.Iterable<PluginToolBadge>? badges,
    $core.Iterable<PluginToolField>? fields,
    $core.Iterable<PluginToolAction>? actions,
    $core.String? compactSduiTitle,
    $core.String? compactSduiJson,
    $core.bool? hasLiveProgress,
    $core.int? cardSchemaVersion,
  }) {
    final result = PluginToolDetail._();
    if (pluginId != null) result.pluginId = pluginId;
    if (pluginDisplayName != null) result.pluginDisplayName = pluginDisplayName;
    if (toolName != null) result.toolName = toolName;
    if (requiresApproval != null) result.requiresApproval = requiresApproval;
    if (title != null) result.title = title;
    if (subtitle != null) result.subtitle = subtitle;
    if (icon != null) result.icon = icon;
    if (tone != null) result.tone = tone;
    if (badges != null) result.badges.addAll(badges);
    if (fields != null) result.fields.addAll(fields);
    if (actions != null) result.actions.addAll(actions);
    if (compactSduiTitle != null) result.compactSduiTitle = compactSduiTitle;
    if (compactSduiJson != null) result.compactSduiJson = compactSduiJson;
    if (hasLiveProgress != null) result.hasLiveProgress = hasLiveProgress;
    if (cardSchemaVersion != null) result.cardSchemaVersion = cardSchemaVersion;
    return result;
  }

  PluginToolDetail._();

  factory PluginToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolDetail()..mergeFromBuffer(data, registry);
  factory PluginToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginToolDetail.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'pluginDisplayName')
    ..aOS(3, _omitFieldNames ? '' : 'toolName')
    ..aOB(4, _omitFieldNames ? '' : 'requiresApproval')
    ..aOS(5, _omitFieldNames ? '' : 'title')
    ..aOS(6, _omitFieldNames ? '' : 'subtitle')
    ..aOS(7, _omitFieldNames ? '' : 'icon')
    ..aOS(8, _omitFieldNames ? '' : 'tone')
    ..pPM<PluginToolBadge>(9, _omitFieldNames ? '' : 'badges',
        subBuilder: PluginToolBadge.$_createMessage)
    ..pPM<PluginToolField>(10, _omitFieldNames ? '' : 'fields',
        subBuilder: PluginToolField.$_createMessage)
    ..pPM<PluginToolAction>(11, _omitFieldNames ? '' : 'actions',
        subBuilder: PluginToolAction.$_createMessage)
    ..aOS(12, _omitFieldNames ? '' : 'compactSduiTitle')
    ..aOS(13, _omitFieldNames ? '' : 'compactSduiJson')
    ..aOB(14, _omitFieldNames ? '' : 'hasLiveProgress')
    ..aI(15, _omitFieldNames ? '' : 'cardSchemaVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolDetail copyWith(void Function(PluginToolDetail) updates) =>
      super.copyWith((message) => updates(message as PluginToolDetail))
          as PluginToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginToolDetail() / PluginToolDetail.new instead')
  static PluginToolDetail create() => PluginToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => PluginToolDetail._();
  @$core.override
  PluginToolDetail createEmptyInstance() => PluginToolDetail._();
  @$core.pragma('dart2js:noInline')
  static PluginToolDetail getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PluginToolDetail>(
          PluginToolDetail.$_createMessage);
  static PluginToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pluginDisplayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set pluginDisplayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get toolName => $_getSZ(2);
  @$pb.TagNumber(3)
  set toolName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToolName() => $_has(2);
  @$pb.TagNumber(3)
  void clearToolName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get requiresApproval => $_getBF(3);
  @$pb.TagNumber(4)
  set requiresApproval($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRequiresApproval() => $_has(3);
  @$pb.TagNumber(4)
  void clearRequiresApproval() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get title => $_getSZ(4);
  @$pb.TagNumber(5)
  set title($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearTitle() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get subtitle => $_getSZ(5);
  @$pb.TagNumber(6)
  set subtitle($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSubtitle() => $_has(5);
  @$pb.TagNumber(6)
  void clearSubtitle() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get icon => $_getSZ(6);
  @$pb.TagNumber(7)
  set icon($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIcon() => $_has(6);
  @$pb.TagNumber(7)
  void clearIcon() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get tone => $_getSZ(7);
  @$pb.TagNumber(8)
  set tone($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTone() => $_has(7);
  @$pb.TagNumber(8)
  void clearTone() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<PluginToolBadge> get badges => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<PluginToolField> get fields => $_getList(9);

  @$pb.TagNumber(11)
  $pb.PbList<PluginToolAction> get actions => $_getList(10);

  @$pb.TagNumber(12)
  $core.String get compactSduiTitle => $_getSZ(11);
  @$pb.TagNumber(12)
  set compactSduiTitle($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCompactSduiTitle() => $_has(11);
  @$pb.TagNumber(12)
  void clearCompactSduiTitle() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get compactSduiJson => $_getSZ(12);
  @$pb.TagNumber(13)
  set compactSduiJson($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCompactSduiJson() => $_has(12);
  @$pb.TagNumber(13)
  void clearCompactSduiJson() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get hasLiveProgress => $_getBF(13);
  @$pb.TagNumber(14)
  set hasLiveProgress($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasHasLiveProgress() => $_has(13);
  @$pb.TagNumber(14)
  void clearHasLiveProgress() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get cardSchemaVersion => $_getIZ(14);
  @$pb.TagNumber(15)
  set cardSchemaVersion($core.int value) => $_setUnsignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasCardSchemaVersion() => $_has(14);
  @$pb.TagNumber(15)
  void clearCardSchemaVersion() => $_clearField(15);
}

class QuickShellReadToolDetail extends $pb.GeneratedMessage {
  factory QuickShellReadToolDetail({
    $core.String? taskId,
    $core.String? commandSummary,
    $core.int? startLine,
    $core.int? endLine,
    $core.int? totalLines,
    $core.String? grepQuery,
    $core.int? returnedBytes,
    $core.bool? truncated,
  }) {
    final result = QuickShellReadToolDetail._();
    if (taskId != null) result.taskId = taskId;
    if (commandSummary != null) result.commandSummary = commandSummary;
    if (startLine != null) result.startLine = startLine;
    if (endLine != null) result.endLine = endLine;
    if (totalLines != null) result.totalLines = totalLines;
    if (grepQuery != null) result.grepQuery = grepQuery;
    if (returnedBytes != null) result.returnedBytes = returnedBytes;
    if (truncated != null) result.truncated = truncated;
    return result;
  }

  QuickShellReadToolDetail._();

  factory QuickShellReadToolDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuickShellReadToolDetail()..mergeFromBuffer(data, registry);
  factory QuickShellReadToolDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuickShellReadToolDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QuickShellReadToolDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: QuickShellReadToolDetail.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aOS(2, _omitFieldNames ? '' : 'commandSummary')
    ..aI(3, _omitFieldNames ? '' : 'startLine', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'endLine', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'totalLines', fieldType: $pb.PbFieldType.OU3)
    ..aOS(6, _omitFieldNames ? '' : 'grepQuery')
    ..aI(7, _omitFieldNames ? '' : 'returnedBytes',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(8, _omitFieldNames ? '' : 'truncated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuickShellReadToolDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuickShellReadToolDetail copyWith(
          void Function(QuickShellReadToolDetail) updates) =>
      super.copyWith((message) => updates(message as QuickShellReadToolDetail))
          as QuickShellReadToolDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QuickShellReadToolDetail() / QuickShellReadToolDetail.new instead')
  static QuickShellReadToolDetail create() => QuickShellReadToolDetail._();
  static $pb.GeneratedMessage $_createMessage() => QuickShellReadToolDetail._();
  @$core.override
  QuickShellReadToolDetail createEmptyInstance() =>
      QuickShellReadToolDetail._();
  @$core.pragma('dart2js:noInline')
  static QuickShellReadToolDetail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QuickShellReadToolDetail>(
          QuickShellReadToolDetail.$_createMessage);
  static QuickShellReadToolDetail? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get commandSummary => $_getSZ(1);
  @$pb.TagNumber(2)
  set commandSummary($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCommandSummary() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommandSummary() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get startLine => $_getIZ(2);
  @$pb.TagNumber(3)
  set startLine($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStartLine() => $_has(2);
  @$pb.TagNumber(3)
  void clearStartLine() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get endLine => $_getIZ(3);
  @$pb.TagNumber(4)
  set endLine($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEndLine() => $_has(3);
  @$pb.TagNumber(4)
  void clearEndLine() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get totalLines => $_getIZ(4);
  @$pb.TagNumber(5)
  set totalLines($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTotalLines() => $_has(4);
  @$pb.TagNumber(5)
  void clearTotalLines() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get grepQuery => $_getSZ(5);
  @$pb.TagNumber(6)
  set grepQuery($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGrepQuery() => $_has(5);
  @$pb.TagNumber(6)
  void clearGrepQuery() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get returnedBytes => $_getIZ(6);
  @$pb.TagNumber(7)
  set returnedBytes($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReturnedBytes() => $_has(6);
  @$pb.TagNumber(7)
  void clearReturnedBytes() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get truncated => $_getBF(7);
  @$pb.TagNumber(8)
  set truncated($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTruncated() => $_has(7);
  @$pb.TagNumber(8)
  void clearTruncated() => $_clearField(8);
}

enum ToolInvocationMeta_Detail {
  browser,
  artifact,
  comment,
  computer,
  subsession,
  workspaceMount,
  automation,
  skill,
  sessionMeta,
  plugin,
  quickShellRead,
  notSet
}

/// ToolInvocationMeta is the single authoritative typed projection attached to tool events,
/// persisted content blocks, and pending approvals. Max serialized size <= 16 KiB.
class ToolInvocationMeta extends $pb.GeneratedMessage {
  factory ToolInvocationMeta({
    ToolOrigin? origin,
    $core.String? canonicalName,
    $core.String? serverId,
    NativeToolDomain? nativeDomain,
    $core.String? nativeAction,
    $core.String? nativeExecutionId,
    NativeToolPhase? phase,
    $core.bool? synthetic,
    BrowserToolDetail? browser,
    ArtifactToolDetail? artifact,
    CommentToolDetail? comment,
    ComputerToolDetail? computer,
    SubsessionToolDetail? subsession,
    WorkspaceMountToolDetail? workspaceMount,
    AutomationToolDetail? automation,
    SkillToolDetail? skill,
    SessionMetaToolDetail? sessionMeta,
    PluginToolDetail? plugin,
    QuickShellReadToolDetail? quickShellRead,
  }) {
    final result = ToolInvocationMeta._();
    if (origin != null) result.origin = origin;
    if (canonicalName != null) result.canonicalName = canonicalName;
    if (serverId != null) result.serverId = serverId;
    if (nativeDomain != null) result.nativeDomain = nativeDomain;
    if (nativeAction != null) result.nativeAction = nativeAction;
    if (nativeExecutionId != null) result.nativeExecutionId = nativeExecutionId;
    if (phase != null) result.phase = phase;
    if (synthetic != null) result.synthetic = synthetic;
    if (browser != null) result.browser = browser;
    if (artifact != null) result.artifact = artifact;
    if (comment != null) result.comment = comment;
    if (computer != null) result.computer = computer;
    if (subsession != null) result.subsession = subsession;
    if (workspaceMount != null) result.workspaceMount = workspaceMount;
    if (automation != null) result.automation = automation;
    if (skill != null) result.skill = skill;
    if (sessionMeta != null) result.sessionMeta = sessionMeta;
    if (plugin != null) result.plugin = plugin;
    if (quickShellRead != null) result.quickShellRead = quickShellRead;
    return result;
  }

  ToolInvocationMeta._();

  factory ToolInvocationMeta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolInvocationMeta()..mergeFromBuffer(data, registry);
  factory ToolInvocationMeta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolInvocationMeta()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ToolInvocationMeta_Detail>
      _ToolInvocationMeta_DetailByTag = {
    20: ToolInvocationMeta_Detail.browser,
    21: ToolInvocationMeta_Detail.artifact,
    22: ToolInvocationMeta_Detail.comment,
    23: ToolInvocationMeta_Detail.computer,
    24: ToolInvocationMeta_Detail.subsession,
    25: ToolInvocationMeta_Detail.workspaceMount,
    26: ToolInvocationMeta_Detail.automation,
    27: ToolInvocationMeta_Detail.skill,
    28: ToolInvocationMeta_Detail.sessionMeta,
    29: ToolInvocationMeta_Detail.plugin,
    30: ToolInvocationMeta_Detail.quickShellRead,
    0: ToolInvocationMeta_Detail.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ToolInvocationMeta',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ToolInvocationMeta.$_createMessage)
    ..oo(0, [20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30])
    ..aE<ToolOrigin>(1, _omitFieldNames ? '' : 'origin',
        enumValues: ToolOrigin.values)
    ..aOS(2, _omitFieldNames ? '' : 'canonicalName')
    ..aOS(3, _omitFieldNames ? '' : 'serverId')
    ..aE<NativeToolDomain>(4, _omitFieldNames ? '' : 'nativeDomain',
        enumValues: NativeToolDomain.values)
    ..aOS(5, _omitFieldNames ? '' : 'nativeAction')
    ..aOS(6, _omitFieldNames ? '' : 'nativeExecutionId')
    ..aE<NativeToolPhase>(7, _omitFieldNames ? '' : 'phase',
        enumValues: NativeToolPhase.values)
    ..aOB(8, _omitFieldNames ? '' : 'synthetic')
    ..aOM<BrowserToolDetail>(20, _omitFieldNames ? '' : 'browser',
        subBuilder: BrowserToolDetail.$_createMessage)
    ..aOM<ArtifactToolDetail>(21, _omitFieldNames ? '' : 'artifact',
        subBuilder: ArtifactToolDetail.$_createMessage)
    ..aOM<CommentToolDetail>(22, _omitFieldNames ? '' : 'comment',
        subBuilder: CommentToolDetail.$_createMessage)
    ..aOM<ComputerToolDetail>(23, _omitFieldNames ? '' : 'computer',
        subBuilder: ComputerToolDetail.$_createMessage)
    ..aOM<SubsessionToolDetail>(24, _omitFieldNames ? '' : 'subsession',
        subBuilder: SubsessionToolDetail.$_createMessage)
    ..aOM<WorkspaceMountToolDetail>(25, _omitFieldNames ? '' : 'workspaceMount',
        subBuilder: WorkspaceMountToolDetail.$_createMessage)
    ..aOM<AutomationToolDetail>(26, _omitFieldNames ? '' : 'automation',
        subBuilder: AutomationToolDetail.$_createMessage)
    ..aOM<SkillToolDetail>(27, _omitFieldNames ? '' : 'skill',
        subBuilder: SkillToolDetail.$_createMessage)
    ..aOM<SessionMetaToolDetail>(28, _omitFieldNames ? '' : 'sessionMeta',
        subBuilder: SessionMetaToolDetail.$_createMessage)
    ..aOM<PluginToolDetail>(29, _omitFieldNames ? '' : 'plugin',
        subBuilder: PluginToolDetail.$_createMessage)
    ..aOM<QuickShellReadToolDetail>(30, _omitFieldNames ? '' : 'quickShellRead',
        subBuilder: QuickShellReadToolDetail.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolInvocationMeta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolInvocationMeta copyWith(void Function(ToolInvocationMeta) updates) =>
      super.copyWith((message) => updates(message as ToolInvocationMeta))
          as ToolInvocationMeta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ToolInvocationMeta() / ToolInvocationMeta.new instead')
  static ToolInvocationMeta create() => ToolInvocationMeta._();
  static $pb.GeneratedMessage $_createMessage() => ToolInvocationMeta._();
  @$core.override
  ToolInvocationMeta createEmptyInstance() => ToolInvocationMeta._();
  @$core.pragma('dart2js:noInline')
  static ToolInvocationMeta getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ToolInvocationMeta>(
          ToolInvocationMeta.$_createMessage);
  static ToolInvocationMeta? _defaultInstance;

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
  ToolInvocationMeta_Detail whichDetail() =>
      _ToolInvocationMeta_DetailByTag[$_whichOneof(0)]!;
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
  void clearDetail() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  ToolOrigin get origin => $_getN(0);
  @$pb.TagNumber(1)
  set origin(ToolOrigin value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOrigin() => $_has(0);
  @$pb.TagNumber(1)
  void clearOrigin() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get canonicalName => $_getSZ(1);
  @$pb.TagNumber(2)
  set canonicalName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCanonicalName() => $_has(1);
  @$pb.TagNumber(2)
  void clearCanonicalName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get serverId => $_getSZ(2);
  @$pb.TagNumber(3)
  set serverId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasServerId() => $_has(2);
  @$pb.TagNumber(3)
  void clearServerId() => $_clearField(3);

  @$pb.TagNumber(4)
  NativeToolDomain get nativeDomain => $_getN(3);
  @$pb.TagNumber(4)
  set nativeDomain(NativeToolDomain value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasNativeDomain() => $_has(3);
  @$pb.TagNumber(4)
  void clearNativeDomain() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get nativeAction => $_getSZ(4);
  @$pb.TagNumber(5)
  set nativeAction($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNativeAction() => $_has(4);
  @$pb.TagNumber(5)
  void clearNativeAction() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get nativeExecutionId => $_getSZ(5);
  @$pb.TagNumber(6)
  set nativeExecutionId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasNativeExecutionId() => $_has(5);
  @$pb.TagNumber(6)
  void clearNativeExecutionId() => $_clearField(6);

  @$pb.TagNumber(7)
  NativeToolPhase get phase => $_getN(6);
  @$pb.TagNumber(7)
  set phase(NativeToolPhase value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasPhase() => $_has(6);
  @$pb.TagNumber(7)
  void clearPhase() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get synthetic => $_getBF(7);
  @$pb.TagNumber(8)
  set synthetic($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSynthetic() => $_has(7);
  @$pb.TagNumber(8)
  void clearSynthetic() => $_clearField(8);

  @$pb.TagNumber(20)
  BrowserToolDetail get browser => $_getN(8);
  @$pb.TagNumber(20)
  set browser(BrowserToolDetail value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasBrowser() => $_has(8);
  @$pb.TagNumber(20)
  void clearBrowser() => $_clearField(20);
  @$pb.TagNumber(20)
  BrowserToolDetail ensureBrowser() => $_ensure(8);

  @$pb.TagNumber(21)
  ArtifactToolDetail get artifact => $_getN(9);
  @$pb.TagNumber(21)
  set artifact(ArtifactToolDetail value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasArtifact() => $_has(9);
  @$pb.TagNumber(21)
  void clearArtifact() => $_clearField(21);
  @$pb.TagNumber(21)
  ArtifactToolDetail ensureArtifact() => $_ensure(9);

  @$pb.TagNumber(22)
  CommentToolDetail get comment => $_getN(10);
  @$pb.TagNumber(22)
  set comment(CommentToolDetail value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasComment() => $_has(10);
  @$pb.TagNumber(22)
  void clearComment() => $_clearField(22);
  @$pb.TagNumber(22)
  CommentToolDetail ensureComment() => $_ensure(10);

  @$pb.TagNumber(23)
  ComputerToolDetail get computer => $_getN(11);
  @$pb.TagNumber(23)
  set computer(ComputerToolDetail value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasComputer() => $_has(11);
  @$pb.TagNumber(23)
  void clearComputer() => $_clearField(23);
  @$pb.TagNumber(23)
  ComputerToolDetail ensureComputer() => $_ensure(11);

  @$pb.TagNumber(24)
  SubsessionToolDetail get subsession => $_getN(12);
  @$pb.TagNumber(24)
  set subsession(SubsessionToolDetail value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasSubsession() => $_has(12);
  @$pb.TagNumber(24)
  void clearSubsession() => $_clearField(24);
  @$pb.TagNumber(24)
  SubsessionToolDetail ensureSubsession() => $_ensure(12);

  @$pb.TagNumber(25)
  WorkspaceMountToolDetail get workspaceMount => $_getN(13);
  @$pb.TagNumber(25)
  set workspaceMount(WorkspaceMountToolDetail value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasWorkspaceMount() => $_has(13);
  @$pb.TagNumber(25)
  void clearWorkspaceMount() => $_clearField(25);
  @$pb.TagNumber(25)
  WorkspaceMountToolDetail ensureWorkspaceMount() => $_ensure(13);

  @$pb.TagNumber(26)
  AutomationToolDetail get automation => $_getN(14);
  @$pb.TagNumber(26)
  set automation(AutomationToolDetail value) => $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasAutomation() => $_has(14);
  @$pb.TagNumber(26)
  void clearAutomation() => $_clearField(26);
  @$pb.TagNumber(26)
  AutomationToolDetail ensureAutomation() => $_ensure(14);

  @$pb.TagNumber(27)
  SkillToolDetail get skill => $_getN(15);
  @$pb.TagNumber(27)
  set skill(SkillToolDetail value) => $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasSkill() => $_has(15);
  @$pb.TagNumber(27)
  void clearSkill() => $_clearField(27);
  @$pb.TagNumber(27)
  SkillToolDetail ensureSkill() => $_ensure(15);

  @$pb.TagNumber(28)
  SessionMetaToolDetail get sessionMeta => $_getN(16);
  @$pb.TagNumber(28)
  set sessionMeta(SessionMetaToolDetail value) => $_setField(28, value);
  @$pb.TagNumber(28)
  $core.bool hasSessionMeta() => $_has(16);
  @$pb.TagNumber(28)
  void clearSessionMeta() => $_clearField(28);
  @$pb.TagNumber(28)
  SessionMetaToolDetail ensureSessionMeta() => $_ensure(16);

  @$pb.TagNumber(29)
  PluginToolDetail get plugin => $_getN(17);
  @$pb.TagNumber(29)
  set plugin(PluginToolDetail value) => $_setField(29, value);
  @$pb.TagNumber(29)
  $core.bool hasPlugin() => $_has(17);
  @$pb.TagNumber(29)
  void clearPlugin() => $_clearField(29);
  @$pb.TagNumber(29)
  PluginToolDetail ensurePlugin() => $_ensure(17);

  @$pb.TagNumber(30)
  QuickShellReadToolDetail get quickShellRead => $_getN(18);
  @$pb.TagNumber(30)
  set quickShellRead(QuickShellReadToolDetail value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasQuickShellRead() => $_has(18);
  @$pb.TagNumber(30)
  void clearQuickShellRead() => $_clearField(30);
  @$pb.TagNumber(30)
  QuickShellReadToolDetail ensureQuickShellRead() => $_ensure(18);
}

/// NativeToolUpdatedEvent streams discrete mid-execution phase transitions and authoritative
/// typed projections before the external harness emits ToolCallCompleted.
class NativeToolUpdatedEvent extends $pb.GeneratedMessage {
  factory NativeToolUpdatedEvent({
    $core.String? toolCallId,
    $core.String? nativeExecutionId,
    $core.String? subagentId,
    ToolInvocationMeta? toolMeta,
  }) {
    final result = NativeToolUpdatedEvent._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (nativeExecutionId != null) result.nativeExecutionId = nativeExecutionId;
    if (subagentId != null) result.subagentId = subagentId;
    if (toolMeta != null) result.toolMeta = toolMeta;
    return result;
  }

  NativeToolUpdatedEvent._();

  factory NativeToolUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NativeToolUpdatedEvent()..mergeFromBuffer(data, registry);
  factory NativeToolUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NativeToolUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NativeToolUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: NativeToolUpdatedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(2, _omitFieldNames ? '' : 'nativeExecutionId')
    ..aOS(3, _omitFieldNames ? '' : 'subagentId')
    ..aOM<ToolInvocationMeta>(4, _omitFieldNames ? '' : 'toolMeta',
        subBuilder: ToolInvocationMeta.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NativeToolUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NativeToolUpdatedEvent copyWith(
          void Function(NativeToolUpdatedEvent) updates) =>
      super.copyWith((message) => updates(message as NativeToolUpdatedEvent))
          as NativeToolUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NativeToolUpdatedEvent() / NativeToolUpdatedEvent.new instead')
  static NativeToolUpdatedEvent create() => NativeToolUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() => NativeToolUpdatedEvent._();
  @$core.override
  NativeToolUpdatedEvent createEmptyInstance() => NativeToolUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static NativeToolUpdatedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NativeToolUpdatedEvent>(
          NativeToolUpdatedEvent.$_createMessage);
  static NativeToolUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get toolCallId => $_getSZ(0);
  @$pb.TagNumber(1)
  set toolCallId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToolCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearToolCallId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get nativeExecutionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set nativeExecutionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNativeExecutionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearNativeExecutionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get subagentId => $_getSZ(2);
  @$pb.TagNumber(3)
  set subagentId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubagentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubagentId() => $_clearField(3);

  @$pb.TagNumber(4)
  ToolInvocationMeta get toolMeta => $_getN(3);
  @$pb.TagNumber(4)
  set toolMeta(ToolInvocationMeta value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasToolMeta() => $_has(3);
  @$pb.TagNumber(4)
  void clearToolMeta() => $_clearField(4);
  @$pb.TagNumber(4)
  ToolInvocationMeta ensureToolMeta() => $_ensure(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
