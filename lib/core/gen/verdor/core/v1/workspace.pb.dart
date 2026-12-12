// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/workspace.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'common.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class MentionCandidate extends $pb.GeneratedMessage {
  factory MentionCandidate({
    $core.String? path,
    $core.String? kind,
    $core.String? label,
    $core.double? score,
  }) {
    final result = MentionCandidate._();
    if (path != null) result.path = path;
    if (kind != null) result.kind = kind;
    if (label != null) result.label = label;
    if (score != null) result.score = score;
    return result;
  }

  MentionCandidate._();

  factory MentionCandidate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MentionCandidate()..mergeFromBuffer(data, registry);
  factory MentionCandidate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MentionCandidate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MentionCandidate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MentionCandidate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aOS(3, _omitFieldNames ? '' : 'label')
    ..aD(4, _omitFieldNames ? '' : 'score')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MentionCandidate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MentionCandidate copyWith(void Function(MentionCandidate) updates) =>
      super.copyWith((message) => updates(message as MentionCandidate))
          as MentionCandidate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MentionCandidate() / MentionCandidate.new instead')
  static MentionCandidate create() => MentionCandidate._();
  static $pb.GeneratedMessage $_createMessage() => MentionCandidate._();
  @$core.override
  MentionCandidate createEmptyInstance() => MentionCandidate._();
  @$core.pragma('dart2js:noInline')
  static MentionCandidate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MentionCandidate>(
          MentionCandidate.$_createMessage);
  static MentionCandidate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get label => $_getSZ(2);
  @$pb.TagNumber(3)
  set label($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get score => $_getN(3);
  @$pb.TagNumber(4)
  set score($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasScore() => $_has(3);
  @$pb.TagNumber(4)
  void clearScore() => $_clearField(4);
}

class CompleteMentionRequest extends $pb.GeneratedMessage {
  factory CompleteMentionRequest({
    $core.String? workspaceRoot,
    $core.String? query,
    $core.int? limit,
  }) {
    final result = CompleteMentionRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (query != null) result.query = query;
    if (limit != null) result.limit = limit;
    return result;
  }

  CompleteMentionRequest._();

  factory CompleteMentionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompleteMentionRequest()..mergeFromBuffer(data, registry);
  factory CompleteMentionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompleteMentionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CompleteMentionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CompleteMentionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'query')
    ..aI(3, _omitFieldNames ? '' : 'limit', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompleteMentionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompleteMentionRequest copyWith(
          void Function(CompleteMentionRequest) updates) =>
      super.copyWith((message) => updates(message as CompleteMentionRequest))
          as CompleteMentionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CompleteMentionRequest() / CompleteMentionRequest.new instead')
  static CompleteMentionRequest create() => CompleteMentionRequest._();
  static $pb.GeneratedMessage $_createMessage() => CompleteMentionRequest._();
  @$core.override
  CompleteMentionRequest createEmptyInstance() => CompleteMentionRequest._();
  @$core.pragma('dart2js:noInline')
  static CompleteMentionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CompleteMentionRequest>(
          CompleteMentionRequest.$_createMessage);
  static CompleteMentionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get query => $_getSZ(1);
  @$pb.TagNumber(2)
  set query($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasQuery() => $_has(1);
  @$pb.TagNumber(2)
  void clearQuery() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get limit => $_getIZ(2);
  @$pb.TagNumber(3)
  set limit($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimit() => $_clearField(3);
}

class CompleteMentionResponse extends $pb.GeneratedMessage {
  factory CompleteMentionResponse({
    $core.Iterable<MentionCandidate>? candidates,
  }) {
    final result = CompleteMentionResponse._();
    if (candidates != null) result.candidates.addAll(candidates);
    return result;
  }

  CompleteMentionResponse._();

  factory CompleteMentionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompleteMentionResponse()..mergeFromBuffer(data, registry);
  factory CompleteMentionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompleteMentionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CompleteMentionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CompleteMentionResponse.$_createMessage)
    ..pPM<MentionCandidate>(1, _omitFieldNames ? '' : 'candidates',
        subBuilder: MentionCandidate.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompleteMentionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompleteMentionResponse copyWith(
          void Function(CompleteMentionResponse) updates) =>
      super.copyWith((message) => updates(message as CompleteMentionResponse))
          as CompleteMentionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CompleteMentionResponse() / CompleteMentionResponse.new instead')
  static CompleteMentionResponse create() => CompleteMentionResponse._();
  static $pb.GeneratedMessage $_createMessage() => CompleteMentionResponse._();
  @$core.override
  CompleteMentionResponse createEmptyInstance() => CompleteMentionResponse._();
  @$core.pragma('dart2js:noInline')
  static CompleteMentionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CompleteMentionResponse>(
          CompleteMentionResponse.$_createMessage);
  static CompleteMentionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<MentionCandidate> get candidates => $_getList(0);
}

class GitFileChange extends $pb.GeneratedMessage {
  factory GitFileChange({
    $core.String? path,
    $core.String? status,
    $core.bool? staged,
    $core.String? oldPath,
    $core.int? additions,
    $core.int? deletions,
    $core.bool? hasStats,
    $core.bool? isBinary,
    $core.int? stagedAdditions,
    $core.int? stagedDeletions,
    $core.bool? hasStagedStats,
    $core.bool? stagedIsBinary,
  }) {
    final result = GitFileChange._();
    if (path != null) result.path = path;
    if (status != null) result.status = status;
    if (staged != null) result.staged = staged;
    if (oldPath != null) result.oldPath = oldPath;
    if (additions != null) result.additions = additions;
    if (deletions != null) result.deletions = deletions;
    if (hasStats != null) result.hasStats = hasStats;
    if (isBinary != null) result.isBinary = isBinary;
    if (stagedAdditions != null) result.stagedAdditions = stagedAdditions;
    if (stagedDeletions != null) result.stagedDeletions = stagedDeletions;
    if (hasStagedStats != null) result.hasStagedStats = hasStagedStats;
    if (stagedIsBinary != null) result.stagedIsBinary = stagedIsBinary;
    return result;
  }

  GitFileChange._();

  factory GitFileChange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitFileChange()..mergeFromBuffer(data, registry);
  factory GitFileChange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitFileChange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GitFileChange',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GitFileChange.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'status')
    ..aOB(3, _omitFieldNames ? '' : 'staged')
    ..aOS(4, _omitFieldNames ? '' : 'oldPath')
    ..aI(5, _omitFieldNames ? '' : 'additions', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'deletions', fieldType: $pb.PbFieldType.OU3)
    ..aOB(7, _omitFieldNames ? '' : 'hasStats')
    ..aOB(8, _omitFieldNames ? '' : 'isBinary')
    ..aI(9, _omitFieldNames ? '' : 'stagedAdditions',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(10, _omitFieldNames ? '' : 'stagedDeletions',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(11, _omitFieldNames ? '' : 'hasStagedStats')
    ..aOB(12, _omitFieldNames ? '' : 'stagedIsBinary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitFileChange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitFileChange copyWith(void Function(GitFileChange) updates) =>
      super.copyWith((message) => updates(message as GitFileChange))
          as GitFileChange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GitFileChange() / GitFileChange.new instead')
  static GitFileChange create() => GitFileChange._();
  static $pb.GeneratedMessage $_createMessage() => GitFileChange._();
  @$core.override
  GitFileChange createEmptyInstance() => GitFileChange._();
  @$core.pragma('dart2js:noInline')
  static GitFileChange getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GitFileChange>(
          GitFileChange.$_createMessage);
  static GitFileChange? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get status => $_getSZ(1);
  @$pb.TagNumber(2)
  set status($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get staged => $_getBF(2);
  @$pb.TagNumber(3)
  set staged($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStaged() => $_has(2);
  @$pb.TagNumber(3)
  void clearStaged() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get oldPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set oldPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOldPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearOldPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get additions => $_getIZ(4);
  @$pb.TagNumber(5)
  set additions($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAdditions() => $_has(4);
  @$pb.TagNumber(5)
  void clearAdditions() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get deletions => $_getIZ(5);
  @$pb.TagNumber(6)
  set deletions($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDeletions() => $_has(5);
  @$pb.TagNumber(6)
  void clearDeletions() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get hasStats => $_getBF(6);
  @$pb.TagNumber(7)
  set hasStats($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHasStats() => $_has(6);
  @$pb.TagNumber(7)
  void clearHasStats() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isBinary => $_getBF(7);
  @$pb.TagNumber(8)
  set isBinary($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsBinary() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsBinary() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get stagedAdditions => $_getIZ(8);
  @$pb.TagNumber(9)
  set stagedAdditions($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStagedAdditions() => $_has(8);
  @$pb.TagNumber(9)
  void clearStagedAdditions() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get stagedDeletions => $_getIZ(9);
  @$pb.TagNumber(10)
  set stagedDeletions($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasStagedDeletions() => $_has(9);
  @$pb.TagNumber(10)
  void clearStagedDeletions() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get hasStagedStats => $_getBF(10);
  @$pb.TagNumber(11)
  set hasStagedStats($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasHasStagedStats() => $_has(10);
  @$pb.TagNumber(11)
  void clearHasStagedStats() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get stagedIsBinary => $_getBF(11);
  @$pb.TagNumber(12)
  set stagedIsBinary($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasStagedIsBinary() => $_has(11);
  @$pb.TagNumber(12)
  void clearStagedIsBinary() => $_clearField(12);
}

class GetGitStatusRequest extends $pb.GeneratedMessage {
  factory GetGitStatusRequest({
    $core.String? workspaceRoot,
  }) {
    final result = GetGitStatusRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  GetGitStatusRequest._();

  factory GetGitStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitStatusRequest()..mergeFromBuffer(data, registry);
  factory GetGitStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetGitStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetGitStatusRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitStatusRequest copyWith(void Function(GetGitStatusRequest) updates) =>
      super.copyWith((message) => updates(message as GetGitStatusRequest))
          as GetGitStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetGitStatusRequest() / GetGitStatusRequest.new instead')
  static GetGitStatusRequest create() => GetGitStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetGitStatusRequest._();
  @$core.override
  GetGitStatusRequest createEmptyInstance() => GetGitStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static GetGitStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetGitStatusRequest>(
          GetGitStatusRequest.$_createMessage);
  static GetGitStatusRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);
}

class GetGitStatusResponse extends $pb.GeneratedMessage {
  factory GetGitStatusResponse({
    $core.bool? isGitRepo,
    $core.String? branch,
    $core.String? headCommit,
    $core.bool? dirty,
    $core.int? ahead,
    $core.int? behind,
    $core.Iterable<GitFileChange>? changes,
  }) {
    final result = GetGitStatusResponse._();
    if (isGitRepo != null) result.isGitRepo = isGitRepo;
    if (branch != null) result.branch = branch;
    if (headCommit != null) result.headCommit = headCommit;
    if (dirty != null) result.dirty = dirty;
    if (ahead != null) result.ahead = ahead;
    if (behind != null) result.behind = behind;
    if (changes != null) result.changes.addAll(changes);
    return result;
  }

  GetGitStatusResponse._();

  factory GetGitStatusResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitStatusResponse()..mergeFromBuffer(data, registry);
  factory GetGitStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetGitStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetGitStatusResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isGitRepo')
    ..aOS(2, _omitFieldNames ? '' : 'branch')
    ..aOS(3, _omitFieldNames ? '' : 'headCommit')
    ..aOB(4, _omitFieldNames ? '' : 'dirty')
    ..aI(5, _omitFieldNames ? '' : 'ahead')
    ..aI(6, _omitFieldNames ? '' : 'behind')
    ..pPM<GitFileChange>(7, _omitFieldNames ? '' : 'changes',
        subBuilder: GitFileChange.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitStatusResponse copyWith(void Function(GetGitStatusResponse) updates) =>
      super.copyWith((message) => updates(message as GetGitStatusResponse))
          as GetGitStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetGitStatusResponse() / GetGitStatusResponse.new instead')
  static GetGitStatusResponse create() => GetGitStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetGitStatusResponse._();
  @$core.override
  GetGitStatusResponse createEmptyInstance() => GetGitStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static GetGitStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetGitStatusResponse>(
          GetGitStatusResponse.$_createMessage);
  static GetGitStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isGitRepo => $_getBF(0);
  @$pb.TagNumber(1)
  set isGitRepo($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsGitRepo() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsGitRepo() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get branch => $_getSZ(1);
  @$pb.TagNumber(2)
  set branch($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBranch() => $_has(1);
  @$pb.TagNumber(2)
  void clearBranch() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get headCommit => $_getSZ(2);
  @$pb.TagNumber(3)
  set headCommit($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHeadCommit() => $_has(2);
  @$pb.TagNumber(3)
  void clearHeadCommit() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get dirty => $_getBF(3);
  @$pb.TagNumber(4)
  set dirty($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDirty() => $_has(3);
  @$pb.TagNumber(4)
  void clearDirty() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get ahead => $_getIZ(4);
  @$pb.TagNumber(5)
  set ahead($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAhead() => $_has(4);
  @$pb.TagNumber(5)
  void clearAhead() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get behind => $_getIZ(5);
  @$pb.TagNumber(6)
  set behind($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBehind() => $_has(5);
  @$pb.TagNumber(6)
  void clearBehind() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<GitFileChange> get changes => $_getList(6);
}

class WorktreeInfo extends $pb.GeneratedMessage {
  factory WorktreeInfo({
    $core.String? path,
    $core.String? branch,
    $core.String? headCommit,
    $core.bool? isMain,
    $core.bool? isDetached,
    $core.bool? dirty,
  }) {
    final result = WorktreeInfo._();
    if (path != null) result.path = path;
    if (branch != null) result.branch = branch;
    if (headCommit != null) result.headCommit = headCommit;
    if (isMain != null) result.isMain = isMain;
    if (isDetached != null) result.isDetached = isDetached;
    if (dirty != null) result.dirty = dirty;
    return result;
  }

  WorktreeInfo._();

  factory WorktreeInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorktreeInfo()..mergeFromBuffer(data, registry);
  factory WorktreeInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorktreeInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WorktreeInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WorktreeInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'branch')
    ..aOS(3, _omitFieldNames ? '' : 'headCommit')
    ..aOB(4, _omitFieldNames ? '' : 'isMain')
    ..aOB(5, _omitFieldNames ? '' : 'isDetached')
    ..aOB(6, _omitFieldNames ? '' : 'dirty')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorktreeInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorktreeInfo copyWith(void Function(WorktreeInfo) updates) =>
      super.copyWith((message) => updates(message as WorktreeInfo))
          as WorktreeInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorktreeInfo() / WorktreeInfo.new instead')
  static WorktreeInfo create() => WorktreeInfo._();
  static $pb.GeneratedMessage $_createMessage() => WorktreeInfo._();
  @$core.override
  WorktreeInfo createEmptyInstance() => WorktreeInfo._();
  @$core.pragma('dart2js:noInline')
  static WorktreeInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorktreeInfo>(
          WorktreeInfo.$_createMessage);
  static WorktreeInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get branch => $_getSZ(1);
  @$pb.TagNumber(2)
  set branch($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBranch() => $_has(1);
  @$pb.TagNumber(2)
  void clearBranch() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get headCommit => $_getSZ(2);
  @$pb.TagNumber(3)
  set headCommit($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHeadCommit() => $_has(2);
  @$pb.TagNumber(3)
  void clearHeadCommit() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isMain => $_getBF(3);
  @$pb.TagNumber(4)
  set isMain($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsMain() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsMain() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isDetached => $_getBF(4);
  @$pb.TagNumber(5)
  set isDetached($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsDetached() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsDetached() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get dirty => $_getBF(5);
  @$pb.TagNumber(6)
  set dirty($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDirty() => $_has(5);
  @$pb.TagNumber(6)
  void clearDirty() => $_clearField(6);
}

class ListWorktreesRequest extends $pb.GeneratedMessage {
  factory ListWorktreesRequest({
    $core.String? workspaceRoot,
  }) {
    final result = ListWorktreesRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  ListWorktreesRequest._();

  factory ListWorktreesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListWorktreesRequest()..mergeFromBuffer(data, registry);
  factory ListWorktreesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListWorktreesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListWorktreesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListWorktreesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorktreesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorktreesRequest copyWith(void Function(ListWorktreesRequest) updates) =>
      super.copyWith((message) => updates(message as ListWorktreesRequest))
          as ListWorktreesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListWorktreesRequest() / ListWorktreesRequest.new instead')
  static ListWorktreesRequest create() => ListWorktreesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListWorktreesRequest._();
  @$core.override
  ListWorktreesRequest createEmptyInstance() => ListWorktreesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListWorktreesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListWorktreesRequest>(
          ListWorktreesRequest.$_createMessage);
  static ListWorktreesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);
}

class ListWorktreesResponse extends $pb.GeneratedMessage {
  factory ListWorktreesResponse({
    $core.Iterable<WorktreeInfo>? worktrees,
  }) {
    final result = ListWorktreesResponse._();
    if (worktrees != null) result.worktrees.addAll(worktrees);
    return result;
  }

  ListWorktreesResponse._();

  factory ListWorktreesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListWorktreesResponse()..mergeFromBuffer(data, registry);
  factory ListWorktreesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListWorktreesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListWorktreesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListWorktreesResponse.$_createMessage)
    ..pPM<WorktreeInfo>(1, _omitFieldNames ? '' : 'worktrees',
        subBuilder: WorktreeInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorktreesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorktreesResponse copyWith(
          void Function(ListWorktreesResponse) updates) =>
      super.copyWith((message) => updates(message as ListWorktreesResponse))
          as ListWorktreesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListWorktreesResponse() / ListWorktreesResponse.new instead')
  static ListWorktreesResponse create() => ListWorktreesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListWorktreesResponse._();
  @$core.override
  ListWorktreesResponse createEmptyInstance() => ListWorktreesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListWorktreesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListWorktreesResponse>(
          ListWorktreesResponse.$_createMessage);
  static ListWorktreesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WorktreeInfo> get worktrees => $_getList(0);
}

class CreateWorktreeRequest extends $pb.GeneratedMessage {
  factory CreateWorktreeRequest({
    $core.String? workspaceRoot,
    $core.String? branch,
    $core.String? baseRef,
    $core.String? path,
  }) {
    final result = CreateWorktreeRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (branch != null) result.branch = branch;
    if (baseRef != null) result.baseRef = baseRef;
    if (path != null) result.path = path;
    return result;
  }

  CreateWorktreeRequest._();

  factory CreateWorktreeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateWorktreeRequest()..mergeFromBuffer(data, registry);
  factory CreateWorktreeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateWorktreeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateWorktreeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateWorktreeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'branch')
    ..aOS(3, _omitFieldNames ? '' : 'baseRef')
    ..aOS(4, _omitFieldNames ? '' : 'path')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateWorktreeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateWorktreeRequest copyWith(
          void Function(CreateWorktreeRequest) updates) =>
      super.copyWith((message) => updates(message as CreateWorktreeRequest))
          as CreateWorktreeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateWorktreeRequest() / CreateWorktreeRequest.new instead')
  static CreateWorktreeRequest create() => CreateWorktreeRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateWorktreeRequest._();
  @$core.override
  CreateWorktreeRequest createEmptyInstance() => CreateWorktreeRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateWorktreeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateWorktreeRequest>(
          CreateWorktreeRequest.$_createMessage);
  static CreateWorktreeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get branch => $_getSZ(1);
  @$pb.TagNumber(2)
  set branch($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBranch() => $_has(1);
  @$pb.TagNumber(2)
  void clearBranch() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get baseRef => $_getSZ(2);
  @$pb.TagNumber(3)
  set baseRef($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBaseRef() => $_has(2);
  @$pb.TagNumber(3)
  void clearBaseRef() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get path => $_getSZ(3);
  @$pb.TagNumber(4)
  set path($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearPath() => $_clearField(4);
}

class CreateWorktreeResponse extends $pb.GeneratedMessage {
  factory CreateWorktreeResponse({
    WorktreeInfo? worktree,
  }) {
    final result = CreateWorktreeResponse._();
    if (worktree != null) result.worktree = worktree;
    return result;
  }

  CreateWorktreeResponse._();

  factory CreateWorktreeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateWorktreeResponse()..mergeFromBuffer(data, registry);
  factory CreateWorktreeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateWorktreeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateWorktreeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateWorktreeResponse.$_createMessage)
    ..aOM<WorktreeInfo>(1, _omitFieldNames ? '' : 'worktree',
        subBuilder: WorktreeInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateWorktreeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateWorktreeResponse copyWith(
          void Function(CreateWorktreeResponse) updates) =>
      super.copyWith((message) => updates(message as CreateWorktreeResponse))
          as CreateWorktreeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateWorktreeResponse() / CreateWorktreeResponse.new instead')
  static CreateWorktreeResponse create() => CreateWorktreeResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateWorktreeResponse._();
  @$core.override
  CreateWorktreeResponse createEmptyInstance() => CreateWorktreeResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateWorktreeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateWorktreeResponse>(
          CreateWorktreeResponse.$_createMessage);
  static CreateWorktreeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  WorktreeInfo get worktree => $_getN(0);
  @$pb.TagNumber(1)
  set worktree(WorktreeInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasWorktree() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorktree() => $_clearField(1);
  @$pb.TagNumber(1)
  WorktreeInfo ensureWorktree() => $_ensure(0);
}

class RemoveWorktreeRequest extends $pb.GeneratedMessage {
  factory RemoveWorktreeRequest({
    $core.String? workspaceRoot,
    $core.String? worktreePath,
    $core.bool? force,
  }) {
    final result = RemoveWorktreeRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (worktreePath != null) result.worktreePath = worktreePath;
    if (force != null) result.force = force;
    return result;
  }

  RemoveWorktreeRequest._();

  factory RemoveWorktreeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveWorktreeRequest()..mergeFromBuffer(data, registry);
  factory RemoveWorktreeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveWorktreeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveWorktreeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RemoveWorktreeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'worktreePath')
    ..aOB(3, _omitFieldNames ? '' : 'force')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveWorktreeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveWorktreeRequest copyWith(
          void Function(RemoveWorktreeRequest) updates) =>
      super.copyWith((message) => updates(message as RemoveWorktreeRequest))
          as RemoveWorktreeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveWorktreeRequest() / RemoveWorktreeRequest.new instead')
  static RemoveWorktreeRequest create() => RemoveWorktreeRequest._();
  static $pb.GeneratedMessage $_createMessage() => RemoveWorktreeRequest._();
  @$core.override
  RemoveWorktreeRequest createEmptyInstance() => RemoveWorktreeRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveWorktreeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveWorktreeRequest>(
          RemoveWorktreeRequest.$_createMessage);
  static RemoveWorktreeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get worktreePath => $_getSZ(1);
  @$pb.TagNumber(2)
  set worktreePath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorktreePath() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorktreePath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get force => $_getBF(2);
  @$pb.TagNumber(3)
  set force($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasForce() => $_has(2);
  @$pb.TagNumber(3)
  void clearForce() => $_clearField(3);
}

class RemoveWorktreeResponse extends $pb.GeneratedMessage {
  factory RemoveWorktreeResponse({
    $core.bool? removed,
  }) {
    final result = RemoveWorktreeResponse._();
    if (removed != null) result.removed = removed;
    return result;
  }

  RemoveWorktreeResponse._();

  factory RemoveWorktreeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveWorktreeResponse()..mergeFromBuffer(data, registry);
  factory RemoveWorktreeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveWorktreeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveWorktreeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RemoveWorktreeResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'removed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveWorktreeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveWorktreeResponse copyWith(
          void Function(RemoveWorktreeResponse) updates) =>
      super.copyWith((message) => updates(message as RemoveWorktreeResponse))
          as RemoveWorktreeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveWorktreeResponse() / RemoveWorktreeResponse.new instead')
  static RemoveWorktreeResponse create() => RemoveWorktreeResponse._();
  static $pb.GeneratedMessage $_createMessage() => RemoveWorktreeResponse._();
  @$core.override
  RemoveWorktreeResponse createEmptyInstance() => RemoveWorktreeResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveWorktreeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveWorktreeResponse>(
          RemoveWorktreeResponse.$_createMessage);
  static RemoveWorktreeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get removed => $_getBF(0);
  @$pb.TagNumber(1)
  set removed($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRemoved() => $_has(0);
  @$pb.TagNumber(1)
  void clearRemoved() => $_clearField(1);
}

class SkillInfo extends $pb.GeneratedMessage {
  factory SkillInfo({
    $core.String? name,
    $core.String? description,
    $core.String? scope,
    $core.String? path,
    $core.bool? enabled,
    $core.bool? hasReferences,
    $core.String? sourcePluginId,
    $core.String? sourceMarketId,
  }) {
    final result = SkillInfo._();
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (scope != null) result.scope = scope;
    if (path != null) result.path = path;
    if (enabled != null) result.enabled = enabled;
    if (hasReferences != null) result.hasReferences = hasReferences;
    if (sourcePluginId != null) result.sourcePluginId = sourcePluginId;
    if (sourceMarketId != null) result.sourceMarketId = sourceMarketId;
    return result;
  }

  SkillInfo._();

  factory SkillInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SkillInfo()..mergeFromBuffer(data, registry);
  factory SkillInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SkillInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SkillInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SkillInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOS(3, _omitFieldNames ? '' : 'scope')
    ..aOS(4, _omitFieldNames ? '' : 'path')
    ..aOB(5, _omitFieldNames ? '' : 'enabled')
    ..aOB(6, _omitFieldNames ? '' : 'hasReferences')
    ..aOS(7, _omitFieldNames ? '' : 'sourcePluginId')
    ..aOS(8, _omitFieldNames ? '' : 'sourceMarketId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SkillInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SkillInfo copyWith(void Function(SkillInfo) updates) =>
      super.copyWith((message) => updates(message as SkillInfo)) as SkillInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SkillInfo() / SkillInfo.new instead')
  static SkillInfo create() => SkillInfo._();
  static $pb.GeneratedMessage $_createMessage() => SkillInfo._();
  @$core.override
  SkillInfo createEmptyInstance() => SkillInfo._();
  @$core.pragma('dart2js:noInline')
  static SkillInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SkillInfo>(SkillInfo.$_createMessage);
  static SkillInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get scope => $_getSZ(2);
  @$pb.TagNumber(3)
  set scope($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasScope() => $_has(2);
  @$pb.TagNumber(3)
  void clearScope() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get path => $_getSZ(3);
  @$pb.TagNumber(4)
  set path($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get enabled => $_getBF(4);
  @$pb.TagNumber(5)
  set enabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get hasReferences => $_getBF(5);
  @$pb.TagNumber(6)
  set hasReferences($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHasReferences() => $_has(5);
  @$pb.TagNumber(6)
  void clearHasReferences() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sourcePluginId => $_getSZ(6);
  @$pb.TagNumber(7)
  set sourcePluginId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSourcePluginId() => $_has(6);
  @$pb.TagNumber(7)
  void clearSourcePluginId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get sourceMarketId => $_getSZ(7);
  @$pb.TagNumber(8)
  set sourceMarketId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSourceMarketId() => $_has(7);
  @$pb.TagNumber(8)
  void clearSourceMarketId() => $_clearField(8);
}

class ListSkillsRequest extends $pb.GeneratedMessage {
  factory ListSkillsRequest({
    $core.String? workspaceRoot,
    $core.String? sessionId,
    $core.String? projectId,
  }) {
    final result = ListSkillsRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (sessionId != null) result.sessionId = sessionId;
    if (projectId != null) result.projectId = projectId;
    return result;
  }

  ListSkillsRequest._();

  factory ListSkillsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSkillsRequest()..mergeFromBuffer(data, registry);
  factory ListSkillsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSkillsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSkillsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListSkillsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'projectId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSkillsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSkillsRequest copyWith(void Function(ListSkillsRequest) updates) =>
      super.copyWith((message) => updates(message as ListSkillsRequest))
          as ListSkillsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListSkillsRequest() / ListSkillsRequest.new instead')
  static ListSkillsRequest create() => ListSkillsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListSkillsRequest._();
  @$core.override
  ListSkillsRequest createEmptyInstance() => ListSkillsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListSkillsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListSkillsRequest>(
          ListSkillsRequest.$_createMessage);
  static ListSkillsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get projectId => $_getSZ(2);
  @$pb.TagNumber(3)
  set projectId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProjectId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProjectId() => $_clearField(3);
}

class ListSkillsResponse extends $pb.GeneratedMessage {
  factory ListSkillsResponse({
    $core.Iterable<SkillInfo>? skills,
  }) {
    final result = ListSkillsResponse._();
    if (skills != null) result.skills.addAll(skills);
    return result;
  }

  ListSkillsResponse._();

  factory ListSkillsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSkillsResponse()..mergeFromBuffer(data, registry);
  factory ListSkillsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSkillsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSkillsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListSkillsResponse.$_createMessage)
    ..pPM<SkillInfo>(1, _omitFieldNames ? '' : 'skills',
        subBuilder: SkillInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSkillsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSkillsResponse copyWith(void Function(ListSkillsResponse) updates) =>
      super.copyWith((message) => updates(message as ListSkillsResponse))
          as ListSkillsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListSkillsResponse() / ListSkillsResponse.new instead')
  static ListSkillsResponse create() => ListSkillsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListSkillsResponse._();
  @$core.override
  ListSkillsResponse createEmptyInstance() => ListSkillsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListSkillsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSkillsResponse>(
          ListSkillsResponse.$_createMessage);
  static ListSkillsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SkillInfo> get skills => $_getList(0);
}

class UpdateSessionSkillsRequest extends $pb.GeneratedMessage {
  factory UpdateSessionSkillsRequest({
    $core.String? sessionId,
    $core.Iterable<$core.String>? enabledSkillNames,
    $core.Iterable<$core.String>? disabledSkillNames,
  }) {
    final result = UpdateSessionSkillsRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (enabledSkillNames != null)
      result.enabledSkillNames.addAll(enabledSkillNames);
    if (disabledSkillNames != null)
      result.disabledSkillNames.addAll(disabledSkillNames);
    return result;
  }

  UpdateSessionSkillsRequest._();

  factory UpdateSessionSkillsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSessionSkillsRequest()..mergeFromBuffer(data, registry);
  factory UpdateSessionSkillsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSessionSkillsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateSessionSkillsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateSessionSkillsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..pPS(2, _omitFieldNames ? '' : 'enabledSkillNames')
    ..pPS(3, _omitFieldNames ? '' : 'disabledSkillNames')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSessionSkillsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSessionSkillsRequest copyWith(
          void Function(UpdateSessionSkillsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateSessionSkillsRequest))
          as UpdateSessionSkillsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateSessionSkillsRequest() / UpdateSessionSkillsRequest.new instead')
  static UpdateSessionSkillsRequest create() => UpdateSessionSkillsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateSessionSkillsRequest._();
  @$core.override
  UpdateSessionSkillsRequest createEmptyInstance() =>
      UpdateSessionSkillsRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateSessionSkillsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateSessionSkillsRequest>(
          UpdateSessionSkillsRequest.$_createMessage);
  static UpdateSessionSkillsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get enabledSkillNames => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get disabledSkillNames => $_getList(2);
}

class UpdateSessionSkillsResponse extends $pb.GeneratedMessage {
  factory UpdateSessionSkillsResponse({
    $core.Iterable<SkillInfo>? activeSkills,
  }) {
    final result = UpdateSessionSkillsResponse._();
    if (activeSkills != null) result.activeSkills.addAll(activeSkills);
    return result;
  }

  UpdateSessionSkillsResponse._();

  factory UpdateSessionSkillsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSessionSkillsResponse()..mergeFromBuffer(data, registry);
  factory UpdateSessionSkillsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSessionSkillsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateSessionSkillsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateSessionSkillsResponse.$_createMessage)
    ..pPM<SkillInfo>(1, _omitFieldNames ? '' : 'activeSkills',
        subBuilder: SkillInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSessionSkillsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSessionSkillsResponse copyWith(
          void Function(UpdateSessionSkillsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateSessionSkillsResponse))
          as UpdateSessionSkillsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateSessionSkillsResponse() / UpdateSessionSkillsResponse.new instead')
  static UpdateSessionSkillsResponse create() =>
      UpdateSessionSkillsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateSessionSkillsResponse._();
  @$core.override
  UpdateSessionSkillsResponse createEmptyInstance() =>
      UpdateSessionSkillsResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateSessionSkillsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateSessionSkillsResponse>(
          UpdateSessionSkillsResponse.$_createMessage);
  static UpdateSessionSkillsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SkillInfo> get activeSkills => $_getList(0);
}

class ReadSkillContentRequest extends $pb.GeneratedMessage {
  factory ReadSkillContentRequest({
    $core.String? name,
    $core.String? scope,
    $core.String? workspaceRoot,
    $core.String? sessionId,
    $core.String? projectId,
    $core.String? resourcePath,
  }) {
    final result = ReadSkillContentRequest._();
    if (name != null) result.name = name;
    if (scope != null) result.scope = scope;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (sessionId != null) result.sessionId = sessionId;
    if (projectId != null) result.projectId = projectId;
    if (resourcePath != null) result.resourcePath = resourcePath;
    return result;
  }

  ReadSkillContentRequest._();

  factory ReadSkillContentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadSkillContentRequest()..mergeFromBuffer(data, registry);
  factory ReadSkillContentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadSkillContentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadSkillContentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadSkillContentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'scope')
    ..aOS(3, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(4, _omitFieldNames ? '' : 'sessionId')
    ..aOS(5, _omitFieldNames ? '' : 'projectId')
    ..aOS(6, _omitFieldNames ? '' : 'resourcePath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadSkillContentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadSkillContentRequest copyWith(
          void Function(ReadSkillContentRequest) updates) =>
      super.copyWith((message) => updates(message as ReadSkillContentRequest))
          as ReadSkillContentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadSkillContentRequest() / ReadSkillContentRequest.new instead')
  static ReadSkillContentRequest create() => ReadSkillContentRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReadSkillContentRequest._();
  @$core.override
  ReadSkillContentRequest createEmptyInstance() => ReadSkillContentRequest._();
  @$core.pragma('dart2js:noInline')
  static ReadSkillContentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadSkillContentRequest>(
          ReadSkillContentRequest.$_createMessage);
  static ReadSkillContentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get scope => $_getSZ(1);
  @$pb.TagNumber(2)
  set scope($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workspaceRoot => $_getSZ(2);
  @$pb.TagNumber(3)
  set workspaceRoot($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkspaceRoot() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkspaceRoot() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sessionId => $_getSZ(3);
  @$pb.TagNumber(4)
  set sessionId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSessionId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSessionId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get projectId => $_getSZ(4);
  @$pb.TagNumber(5)
  set projectId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProjectId() => $_has(4);
  @$pb.TagNumber(5)
  void clearProjectId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get resourcePath => $_getSZ(5);
  @$pb.TagNumber(6)
  set resourcePath($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasResourcePath() => $_has(5);
  @$pb.TagNumber(6)
  void clearResourcePath() => $_clearField(6);
}

class ReadSkillContentResponse extends $pb.GeneratedMessage {
  factory ReadSkillContentResponse({
    $core.String? name,
    $core.String? resourcePath,
    $core.String? content,
    $core.bool? truncated,
    $core.Iterable<$core.String>? references,
    $core.String? sourcePluginId,
    $core.String? sourceMarketId,
    $core.String? path,
  }) {
    final result = ReadSkillContentResponse._();
    if (name != null) result.name = name;
    if (resourcePath != null) result.resourcePath = resourcePath;
    if (content != null) result.content = content;
    if (truncated != null) result.truncated = truncated;
    if (references != null) result.references.addAll(references);
    if (sourcePluginId != null) result.sourcePluginId = sourcePluginId;
    if (sourceMarketId != null) result.sourceMarketId = sourceMarketId;
    if (path != null) result.path = path;
    return result;
  }

  ReadSkillContentResponse._();

  factory ReadSkillContentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadSkillContentResponse()..mergeFromBuffer(data, registry);
  factory ReadSkillContentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadSkillContentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadSkillContentResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadSkillContentResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'resourcePath')
    ..aOS(3, _omitFieldNames ? '' : 'content')
    ..aOB(4, _omitFieldNames ? '' : 'truncated')
    ..pPS(5, _omitFieldNames ? '' : 'references')
    ..aOS(6, _omitFieldNames ? '' : 'sourcePluginId')
    ..aOS(7, _omitFieldNames ? '' : 'sourceMarketId')
    ..aOS(8, _omitFieldNames ? '' : 'path')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadSkillContentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadSkillContentResponse copyWith(
          void Function(ReadSkillContentResponse) updates) =>
      super.copyWith((message) => updates(message as ReadSkillContentResponse))
          as ReadSkillContentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadSkillContentResponse() / ReadSkillContentResponse.new instead')
  static ReadSkillContentResponse create() => ReadSkillContentResponse._();
  static $pb.GeneratedMessage $_createMessage() => ReadSkillContentResponse._();
  @$core.override
  ReadSkillContentResponse createEmptyInstance() =>
      ReadSkillContentResponse._();
  @$core.pragma('dart2js:noInline')
  static ReadSkillContentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadSkillContentResponse>(
          ReadSkillContentResponse.$_createMessage);
  static ReadSkillContentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get resourcePath => $_getSZ(1);
  @$pb.TagNumber(2)
  set resourcePath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasResourcePath() => $_has(1);
  @$pb.TagNumber(2)
  void clearResourcePath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get content => $_getSZ(2);
  @$pb.TagNumber(3)
  set content($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearContent() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get truncated => $_getBF(3);
  @$pb.TagNumber(4)
  set truncated($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTruncated() => $_has(3);
  @$pb.TagNumber(4)
  void clearTruncated() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get references => $_getList(4);

  @$pb.TagNumber(6)
  $core.String get sourcePluginId => $_getSZ(5);
  @$pb.TagNumber(6)
  set sourcePluginId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSourcePluginId() => $_has(5);
  @$pb.TagNumber(6)
  void clearSourcePluginId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sourceMarketId => $_getSZ(6);
  @$pb.TagNumber(7)
  set sourceMarketId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSourceMarketId() => $_has(6);
  @$pb.TagNumber(7)
  void clearSourceMarketId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get path => $_getSZ(7);
  @$pb.TagNumber(8)
  set path($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPath() => $_has(7);
  @$pb.TagNumber(8)
  void clearPath() => $_clearField(8);
}

class ListCommandsRequest extends $pb.GeneratedMessage {
  factory ListCommandsRequest({
    $core.String? sessionId,
  }) {
    final result = ListCommandsRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  ListCommandsRequest._();

  factory ListCommandsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommandsRequest()..mergeFromBuffer(data, registry);
  factory ListCommandsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommandsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCommandsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListCommandsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommandsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommandsRequest copyWith(void Function(ListCommandsRequest) updates) =>
      super.copyWith((message) => updates(message as ListCommandsRequest))
          as ListCommandsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ListCommandsRequest() / ListCommandsRequest.new instead')
  static ListCommandsRequest create() => ListCommandsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListCommandsRequest._();
  @$core.override
  ListCommandsRequest createEmptyInstance() => ListCommandsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListCommandsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommandsRequest>(
          ListCommandsRequest.$_createMessage);
  static ListCommandsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class ListCommandsResponse extends $pb.GeneratedMessage {
  factory ListCommandsResponse({
    $core.Iterable<$1.SlashCommandInfo>? commands,
  }) {
    final result = ListCommandsResponse._();
    if (commands != null) result.commands.addAll(commands);
    return result;
  }

  ListCommandsResponse._();

  factory ListCommandsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommandsResponse()..mergeFromBuffer(data, registry);
  factory ListCommandsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommandsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCommandsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListCommandsResponse.$_createMessage)
    ..pPM<$1.SlashCommandInfo>(1, _omitFieldNames ? '' : 'commands',
        subBuilder: $1.SlashCommandInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommandsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommandsResponse copyWith(void Function(ListCommandsResponse) updates) =>
      super.copyWith((message) => updates(message as ListCommandsResponse))
          as ListCommandsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListCommandsResponse() / ListCommandsResponse.new instead')
  static ListCommandsResponse create() => ListCommandsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListCommandsResponse._();
  @$core.override
  ListCommandsResponse createEmptyInstance() => ListCommandsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListCommandsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommandsResponse>(
          ListCommandsResponse.$_createMessage);
  static ListCommandsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.SlashCommandInfo> get commands => $_getList(0);
}

class GetFileDiffRequest extends $pb.GeneratedMessage {
  factory GetFileDiffRequest({
    $core.String? workspaceRoot,
    $core.String? relativePath,
    $core.bool? staged,
    $core.int? contextLines,
    $core.int? maxBytes,
  }) {
    final result = GetFileDiffRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (relativePath != null) result.relativePath = relativePath;
    if (staged != null) result.staged = staged;
    if (contextLines != null) result.contextLines = contextLines;
    if (maxBytes != null) result.maxBytes = maxBytes;
    return result;
  }

  GetFileDiffRequest._();

  factory GetFileDiffRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileDiffRequest()..mergeFromBuffer(data, registry);
  factory GetFileDiffRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileDiffRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetFileDiffRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetFileDiffRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'relativePath')
    ..aOB(3, _omitFieldNames ? '' : 'staged')
    ..aI(4, _omitFieldNames ? '' : 'contextLines',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'maxBytes', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileDiffRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileDiffRequest copyWith(void Function(GetFileDiffRequest) updates) =>
      super.copyWith((message) => updates(message as GetFileDiffRequest))
          as GetFileDiffRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetFileDiffRequest() / GetFileDiffRequest.new instead')
  static GetFileDiffRequest create() => GetFileDiffRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetFileDiffRequest._();
  @$core.override
  GetFileDiffRequest createEmptyInstance() => GetFileDiffRequest._();
  @$core.pragma('dart2js:noInline')
  static GetFileDiffRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFileDiffRequest>(
          GetFileDiffRequest.$_createMessage);
  static GetFileDiffRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get relativePath => $_getSZ(1);
  @$pb.TagNumber(2)
  set relativePath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRelativePath() => $_has(1);
  @$pb.TagNumber(2)
  void clearRelativePath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get staged => $_getBF(2);
  @$pb.TagNumber(3)
  set staged($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStaged() => $_has(2);
  @$pb.TagNumber(3)
  void clearStaged() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get contextLines => $_getIZ(3);
  @$pb.TagNumber(4)
  set contextLines($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContextLines() => $_has(3);
  @$pb.TagNumber(4)
  void clearContextLines() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get maxBytes => $_getIZ(4);
  @$pb.TagNumber(5)
  set maxBytes($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaxBytes() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaxBytes() => $_clearField(5);
}

class GetFileDiffResponse extends $pb.GeneratedMessage {
  factory GetFileDiffResponse({
    $core.String? unifiedDiff,
    $core.int? additions,
    $core.int? deletions,
    $core.int? hunkCount,
    $core.bool? isBinary,
    $core.bool? truncated,
  }) {
    final result = GetFileDiffResponse._();
    if (unifiedDiff != null) result.unifiedDiff = unifiedDiff;
    if (additions != null) result.additions = additions;
    if (deletions != null) result.deletions = deletions;
    if (hunkCount != null) result.hunkCount = hunkCount;
    if (isBinary != null) result.isBinary = isBinary;
    if (truncated != null) result.truncated = truncated;
    return result;
  }

  GetFileDiffResponse._();

  factory GetFileDiffResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileDiffResponse()..mergeFromBuffer(data, registry);
  factory GetFileDiffResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileDiffResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetFileDiffResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetFileDiffResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'unifiedDiff')
    ..aI(2, _omitFieldNames ? '' : 'additions', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'deletions', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'hunkCount', fieldType: $pb.PbFieldType.OU3)
    ..aOB(5, _omitFieldNames ? '' : 'isBinary')
    ..aOB(6, _omitFieldNames ? '' : 'truncated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileDiffResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileDiffResponse copyWith(void Function(GetFileDiffResponse) updates) =>
      super.copyWith((message) => updates(message as GetFileDiffResponse))
          as GetFileDiffResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetFileDiffResponse() / GetFileDiffResponse.new instead')
  static GetFileDiffResponse create() => GetFileDiffResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetFileDiffResponse._();
  @$core.override
  GetFileDiffResponse createEmptyInstance() => GetFileDiffResponse._();
  @$core.pragma('dart2js:noInline')
  static GetFileDiffResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFileDiffResponse>(
          GetFileDiffResponse.$_createMessage);
  static GetFileDiffResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unifiedDiff => $_getSZ(0);
  @$pb.TagNumber(1)
  set unifiedDiff($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnifiedDiff() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnifiedDiff() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get additions => $_getIZ(1);
  @$pb.TagNumber(2)
  set additions($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAdditions() => $_has(1);
  @$pb.TagNumber(2)
  void clearAdditions() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get deletions => $_getIZ(2);
  @$pb.TagNumber(3)
  set deletions($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDeletions() => $_has(2);
  @$pb.TagNumber(3)
  void clearDeletions() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get hunkCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set hunkCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHunkCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearHunkCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isBinary => $_getBF(4);
  @$pb.TagNumber(5)
  set isBinary($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsBinary() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsBinary() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get truncated => $_getBF(5);
  @$pb.TagNumber(6)
  set truncated($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTruncated() => $_has(5);
  @$pb.TagNumber(6)
  void clearTruncated() => $_clearField(6);
}

class StageWorkspaceFilesRequest extends $pb.GeneratedMessage {
  factory StageWorkspaceFilesRequest({
    $core.String? workspaceRoot,
    $core.Iterable<$core.String>? paths,
    $core.bool? unstage,
  }) {
    final result = StageWorkspaceFilesRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (paths != null) result.paths.addAll(paths);
    if (unstage != null) result.unstage = unstage;
    return result;
  }

  StageWorkspaceFilesRequest._();

  factory StageWorkspaceFilesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StageWorkspaceFilesRequest()..mergeFromBuffer(data, registry);
  factory StageWorkspaceFilesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StageWorkspaceFilesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StageWorkspaceFilesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: StageWorkspaceFilesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..pPS(2, _omitFieldNames ? '' : 'paths')
    ..aOB(3, _omitFieldNames ? '' : 'unstage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StageWorkspaceFilesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StageWorkspaceFilesRequest copyWith(
          void Function(StageWorkspaceFilesRequest) updates) =>
      super.copyWith(
              (message) => updates(message as StageWorkspaceFilesRequest))
          as StageWorkspaceFilesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StageWorkspaceFilesRequest() / StageWorkspaceFilesRequest.new instead')
  static StageWorkspaceFilesRequest create() => StageWorkspaceFilesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      StageWorkspaceFilesRequest._();
  @$core.override
  StageWorkspaceFilesRequest createEmptyInstance() =>
      StageWorkspaceFilesRequest._();
  @$core.pragma('dart2js:noInline')
  static StageWorkspaceFilesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StageWorkspaceFilesRequest>(
          StageWorkspaceFilesRequest.$_createMessage);
  static StageWorkspaceFilesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get paths => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get unstage => $_getBF(2);
  @$pb.TagNumber(3)
  set unstage($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnstage() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnstage() => $_clearField(3);
}

class StageWorkspaceFilesResponse extends $pb.GeneratedMessage {
  factory StageWorkspaceFilesResponse({
    GetGitStatusResponse? status,
  }) {
    final result = StageWorkspaceFilesResponse._();
    if (status != null) result.status = status;
    return result;
  }

  StageWorkspaceFilesResponse._();

  factory StageWorkspaceFilesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StageWorkspaceFilesResponse()..mergeFromBuffer(data, registry);
  factory StageWorkspaceFilesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StageWorkspaceFilesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StageWorkspaceFilesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: StageWorkspaceFilesResponse.$_createMessage)
    ..aOM<GetGitStatusResponse>(1, _omitFieldNames ? '' : 'status',
        subBuilder: GetGitStatusResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StageWorkspaceFilesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StageWorkspaceFilesResponse copyWith(
          void Function(StageWorkspaceFilesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as StageWorkspaceFilesResponse))
          as StageWorkspaceFilesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StageWorkspaceFilesResponse() / StageWorkspaceFilesResponse.new instead')
  static StageWorkspaceFilesResponse create() =>
      StageWorkspaceFilesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      StageWorkspaceFilesResponse._();
  @$core.override
  StageWorkspaceFilesResponse createEmptyInstance() =>
      StageWorkspaceFilesResponse._();
  @$core.pragma('dart2js:noInline')
  static StageWorkspaceFilesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StageWorkspaceFilesResponse>(
          StageWorkspaceFilesResponse.$_createMessage);
  static StageWorkspaceFilesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GetGitStatusResponse get status => $_getN(0);
  @$pb.TagNumber(1)
  set status(GetGitStatusResponse value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);
  @$pb.TagNumber(1)
  GetGitStatusResponse ensureStatus() => $_ensure(0);
}

class DiscardWorkspaceFilesRequest extends $pb.GeneratedMessage {
  factory DiscardWorkspaceFilesRequest({
    $core.String? workspaceRoot,
    $core.Iterable<$core.String>? paths,
  }) {
    final result = DiscardWorkspaceFilesRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (paths != null) result.paths.addAll(paths);
    return result;
  }

  DiscardWorkspaceFilesRequest._();

  factory DiscardWorkspaceFilesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiscardWorkspaceFilesRequest()..mergeFromBuffer(data, registry);
  factory DiscardWorkspaceFilesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiscardWorkspaceFilesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DiscardWorkspaceFilesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DiscardWorkspaceFilesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..pPS(2, _omitFieldNames ? '' : 'paths')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiscardWorkspaceFilesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiscardWorkspaceFilesRequest copyWith(
          void Function(DiscardWorkspaceFilesRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DiscardWorkspaceFilesRequest))
          as DiscardWorkspaceFilesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DiscardWorkspaceFilesRequest() / DiscardWorkspaceFilesRequest.new instead')
  static DiscardWorkspaceFilesRequest create() =>
      DiscardWorkspaceFilesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DiscardWorkspaceFilesRequest._();
  @$core.override
  DiscardWorkspaceFilesRequest createEmptyInstance() =>
      DiscardWorkspaceFilesRequest._();
  @$core.pragma('dart2js:noInline')
  static DiscardWorkspaceFilesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DiscardWorkspaceFilesRequest>(
          DiscardWorkspaceFilesRequest.$_createMessage);
  static DiscardWorkspaceFilesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get paths => $_getList(1);
}

class DiscardWorkspaceFilesResponse extends $pb.GeneratedMessage {
  factory DiscardWorkspaceFilesResponse({
    GetGitStatusResponse? status,
  }) {
    final result = DiscardWorkspaceFilesResponse._();
    if (status != null) result.status = status;
    return result;
  }

  DiscardWorkspaceFilesResponse._();

  factory DiscardWorkspaceFilesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiscardWorkspaceFilesResponse()..mergeFromBuffer(data, registry);
  factory DiscardWorkspaceFilesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiscardWorkspaceFilesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DiscardWorkspaceFilesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DiscardWorkspaceFilesResponse.$_createMessage)
    ..aOM<GetGitStatusResponse>(1, _omitFieldNames ? '' : 'status',
        subBuilder: GetGitStatusResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiscardWorkspaceFilesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiscardWorkspaceFilesResponse copyWith(
          void Function(DiscardWorkspaceFilesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DiscardWorkspaceFilesResponse))
          as DiscardWorkspaceFilesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DiscardWorkspaceFilesResponse() / DiscardWorkspaceFilesResponse.new instead')
  static DiscardWorkspaceFilesResponse create() =>
      DiscardWorkspaceFilesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DiscardWorkspaceFilesResponse._();
  @$core.override
  DiscardWorkspaceFilesResponse createEmptyInstance() =>
      DiscardWorkspaceFilesResponse._();
  @$core.pragma('dart2js:noInline')
  static DiscardWorkspaceFilesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DiscardWorkspaceFilesResponse>(
          DiscardWorkspaceFilesResponse.$_createMessage);
  static DiscardWorkspaceFilesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GetGitStatusResponse get status => $_getN(0);
  @$pb.TagNumber(1)
  set status(GetGitStatusResponse value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);
  @$pb.TagNumber(1)
  GetGitStatusResponse ensureStatus() => $_ensure(0);
}

class CommitWorkspaceChangesRequest extends $pb.GeneratedMessage {
  factory CommitWorkspaceChangesRequest({
    $core.String? workspaceRoot,
    $core.String? message,
    $core.bool? amend,
  }) {
    final result = CommitWorkspaceChangesRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (message != null) result.message = message;
    if (amend != null) result.amend = amend;
    return result;
  }

  CommitWorkspaceChangesRequest._();

  factory CommitWorkspaceChangesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommitWorkspaceChangesRequest()..mergeFromBuffer(data, registry);
  factory CommitWorkspaceChangesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommitWorkspaceChangesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommitWorkspaceChangesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CommitWorkspaceChangesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..aOB(3, _omitFieldNames ? '' : 'amend')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommitWorkspaceChangesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommitWorkspaceChangesRequest copyWith(
          void Function(CommitWorkspaceChangesRequest) updates) =>
      super.copyWith(
              (message) => updates(message as CommitWorkspaceChangesRequest))
          as CommitWorkspaceChangesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CommitWorkspaceChangesRequest() / CommitWorkspaceChangesRequest.new instead')
  static CommitWorkspaceChangesRequest create() =>
      CommitWorkspaceChangesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CommitWorkspaceChangesRequest._();
  @$core.override
  CommitWorkspaceChangesRequest createEmptyInstance() =>
      CommitWorkspaceChangesRequest._();
  @$core.pragma('dart2js:noInline')
  static CommitWorkspaceChangesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommitWorkspaceChangesRequest>(
          CommitWorkspaceChangesRequest.$_createMessage);
  static CommitWorkspaceChangesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get amend => $_getBF(2);
  @$pb.TagNumber(3)
  set amend($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAmend() => $_has(2);
  @$pb.TagNumber(3)
  void clearAmend() => $_clearField(3);
}

class CommitWorkspaceChangesResponse extends $pb.GeneratedMessage {
  factory CommitWorkspaceChangesResponse({
    $core.String? commitHash,
    GetGitStatusResponse? status,
  }) {
    final result = CommitWorkspaceChangesResponse._();
    if (commitHash != null) result.commitHash = commitHash;
    if (status != null) result.status = status;
    return result;
  }

  CommitWorkspaceChangesResponse._();

  factory CommitWorkspaceChangesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommitWorkspaceChangesResponse()..mergeFromBuffer(data, registry);
  factory CommitWorkspaceChangesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommitWorkspaceChangesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommitWorkspaceChangesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CommitWorkspaceChangesResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'commitHash')
    ..aOM<GetGitStatusResponse>(2, _omitFieldNames ? '' : 'status',
        subBuilder: GetGitStatusResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommitWorkspaceChangesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommitWorkspaceChangesResponse copyWith(
          void Function(CommitWorkspaceChangesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CommitWorkspaceChangesResponse))
          as CommitWorkspaceChangesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CommitWorkspaceChangesResponse() / CommitWorkspaceChangesResponse.new instead')
  static CommitWorkspaceChangesResponse create() =>
      CommitWorkspaceChangesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CommitWorkspaceChangesResponse._();
  @$core.override
  CommitWorkspaceChangesResponse createEmptyInstance() =>
      CommitWorkspaceChangesResponse._();
  @$core.pragma('dart2js:noInline')
  static CommitWorkspaceChangesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommitWorkspaceChangesResponse>(
          CommitWorkspaceChangesResponse.$_createMessage);
  static CommitWorkspaceChangesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get commitHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set commitHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommitHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommitHash() => $_clearField(1);

  @$pb.TagNumber(2)
  GetGitStatusResponse get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(GetGitStatusResponse value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);
  @$pb.TagNumber(2)
  GetGitStatusResponse ensureStatus() => $_ensure(1);
}

class DirectoryEntry extends $pb.GeneratedMessage {
  factory DirectoryEntry({
    $core.String? name,
    $core.String? path,
    $core.bool? isDir,
    $fixnum.Int64? sizeBytes,
    $fixnum.Int64? modTimeUnixMs,
    $core.bool? isIgnored,
    $core.String? gitStatus,
  }) {
    final result = DirectoryEntry._();
    if (name != null) result.name = name;
    if (path != null) result.path = path;
    if (isDir != null) result.isDir = isDir;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    if (modTimeUnixMs != null) result.modTimeUnixMs = modTimeUnixMs;
    if (isIgnored != null) result.isIgnored = isIgnored;
    if (gitStatus != null) result.gitStatus = gitStatus;
    return result;
  }

  DirectoryEntry._();

  factory DirectoryEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectoryEntry()..mergeFromBuffer(data, registry);
  factory DirectoryEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectoryEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DirectoryEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DirectoryEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'path')
    ..aOB(3, _omitFieldNames ? '' : 'isDir')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'sizeBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(5, _omitFieldNames ? '' : 'modTimeUnixMs')
    ..aOB(6, _omitFieldNames ? '' : 'isIgnored')
    ..aOS(7, _omitFieldNames ? '' : 'gitStatus')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectoryEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectoryEntry copyWith(void Function(DirectoryEntry) updates) =>
      super.copyWith((message) => updates(message as DirectoryEntry))
          as DirectoryEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DirectoryEntry() / DirectoryEntry.new instead')
  static DirectoryEntry create() => DirectoryEntry._();
  static $pb.GeneratedMessage $_createMessage() => DirectoryEntry._();
  @$core.override
  DirectoryEntry createEmptyInstance() => DirectoryEntry._();
  @$core.pragma('dart2js:noInline')
  static DirectoryEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DirectoryEntry>(
          DirectoryEntry.$_createMessage);
  static DirectoryEntry? _defaultInstance;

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
  $core.bool get isDir => $_getBF(2);
  @$pb.TagNumber(3)
  set isDir($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsDir() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsDir() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get sizeBytes => $_getI64(3);
  @$pb.TagNumber(4)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSizeBytes() => $_has(3);
  @$pb.TagNumber(4)
  void clearSizeBytes() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get modTimeUnixMs => $_getI64(4);
  @$pb.TagNumber(5)
  set modTimeUnixMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasModTimeUnixMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearModTimeUnixMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isIgnored => $_getBF(5);
  @$pb.TagNumber(6)
  set isIgnored($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsIgnored() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsIgnored() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get gitStatus => $_getSZ(6);
  @$pb.TagNumber(7)
  set gitStatus($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasGitStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearGitStatus() => $_clearField(7);
}

class ListDirectoryRequest extends $pb.GeneratedMessage {
  factory ListDirectoryRequest({
    $core.String? workspaceRoot,
    $core.String? relativeDir,
    $core.bool? includeIgnored,
  }) {
    final result = ListDirectoryRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (relativeDir != null) result.relativeDir = relativeDir;
    if (includeIgnored != null) result.includeIgnored = includeIgnored;
    return result;
  }

  ListDirectoryRequest._();

  factory ListDirectoryRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDirectoryRequest()..mergeFromBuffer(data, registry);
  factory ListDirectoryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDirectoryRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDirectoryRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListDirectoryRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'relativeDir')
    ..aOB(3, _omitFieldNames ? '' : 'includeIgnored')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDirectoryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDirectoryRequest copyWith(void Function(ListDirectoryRequest) updates) =>
      super.copyWith((message) => updates(message as ListDirectoryRequest))
          as ListDirectoryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListDirectoryRequest() / ListDirectoryRequest.new instead')
  static ListDirectoryRequest create() => ListDirectoryRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListDirectoryRequest._();
  @$core.override
  ListDirectoryRequest createEmptyInstance() => ListDirectoryRequest._();
  @$core.pragma('dart2js:noInline')
  static ListDirectoryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDirectoryRequest>(
          ListDirectoryRequest.$_createMessage);
  static ListDirectoryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get relativeDir => $_getSZ(1);
  @$pb.TagNumber(2)
  set relativeDir($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRelativeDir() => $_has(1);
  @$pb.TagNumber(2)
  void clearRelativeDir() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get includeIgnored => $_getBF(2);
  @$pb.TagNumber(3)
  set includeIgnored($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludeIgnored() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncludeIgnored() => $_clearField(3);
}

class ListDirectoryResponse extends $pb.GeneratedMessage {
  factory ListDirectoryResponse({
    $core.Iterable<DirectoryEntry>? entries,
    $core.bool? truncated,
  }) {
    final result = ListDirectoryResponse._();
    if (entries != null) result.entries.addAll(entries);
    if (truncated != null) result.truncated = truncated;
    return result;
  }

  ListDirectoryResponse._();

  factory ListDirectoryResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDirectoryResponse()..mergeFromBuffer(data, registry);
  factory ListDirectoryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDirectoryResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDirectoryResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListDirectoryResponse.$_createMessage)
    ..pPM<DirectoryEntry>(1, _omitFieldNames ? '' : 'entries',
        subBuilder: DirectoryEntry.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'truncated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDirectoryResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDirectoryResponse copyWith(
          void Function(ListDirectoryResponse) updates) =>
      super.copyWith((message) => updates(message as ListDirectoryResponse))
          as ListDirectoryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListDirectoryResponse() / ListDirectoryResponse.new instead')
  static ListDirectoryResponse create() => ListDirectoryResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListDirectoryResponse._();
  @$core.override
  ListDirectoryResponse createEmptyInstance() => ListDirectoryResponse._();
  @$core.pragma('dart2js:noInline')
  static ListDirectoryResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDirectoryResponse>(
          ListDirectoryResponse.$_createMessage);
  static ListDirectoryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DirectoryEntry> get entries => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get truncated => $_getBF(1);
  @$pb.TagNumber(2)
  set truncated($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTruncated() => $_has(1);
  @$pb.TagNumber(2)
  void clearTruncated() => $_clearField(2);
}

class ReadWorkspaceFileRequest extends $pb.GeneratedMessage {
  factory ReadWorkspaceFileRequest({
    $core.String? workspaceRoot,
    $core.String? relativePath,
    $core.int? offsetBytes,
    $core.int? maxBytes,
    $core.bool? allowBinaryImage,
  }) {
    final result = ReadWorkspaceFileRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (relativePath != null) result.relativePath = relativePath;
    if (offsetBytes != null) result.offsetBytes = offsetBytes;
    if (maxBytes != null) result.maxBytes = maxBytes;
    if (allowBinaryImage != null) result.allowBinaryImage = allowBinaryImage;
    return result;
  }

  ReadWorkspaceFileRequest._();

  factory ReadWorkspaceFileRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadWorkspaceFileRequest()..mergeFromBuffer(data, registry);
  factory ReadWorkspaceFileRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadWorkspaceFileRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadWorkspaceFileRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadWorkspaceFileRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'relativePath')
    ..aI(3, _omitFieldNames ? '' : 'offsetBytes',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'maxBytes', fieldType: $pb.PbFieldType.OU3)
    ..aOB(5, _omitFieldNames ? '' : 'allowBinaryImage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadWorkspaceFileRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadWorkspaceFileRequest copyWith(
          void Function(ReadWorkspaceFileRequest) updates) =>
      super.copyWith((message) => updates(message as ReadWorkspaceFileRequest))
          as ReadWorkspaceFileRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadWorkspaceFileRequest() / ReadWorkspaceFileRequest.new instead')
  static ReadWorkspaceFileRequest create() => ReadWorkspaceFileRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReadWorkspaceFileRequest._();
  @$core.override
  ReadWorkspaceFileRequest createEmptyInstance() =>
      ReadWorkspaceFileRequest._();
  @$core.pragma('dart2js:noInline')
  static ReadWorkspaceFileRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadWorkspaceFileRequest>(
          ReadWorkspaceFileRequest.$_createMessage);
  static ReadWorkspaceFileRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get relativePath => $_getSZ(1);
  @$pb.TagNumber(2)
  set relativePath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRelativePath() => $_has(1);
  @$pb.TagNumber(2)
  void clearRelativePath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get offsetBytes => $_getIZ(2);
  @$pb.TagNumber(3)
  set offsetBytes($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOffsetBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearOffsetBytes() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get maxBytes => $_getIZ(3);
  @$pb.TagNumber(4)
  set maxBytes($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMaxBytes() => $_has(3);
  @$pb.TagNumber(4)
  void clearMaxBytes() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get allowBinaryImage => $_getBF(4);
  @$pb.TagNumber(5)
  set allowBinaryImage($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAllowBinaryImage() => $_has(4);
  @$pb.TagNumber(5)
  void clearAllowBinaryImage() => $_clearField(5);
}

class ReadWorkspaceFileResponse extends $pb.GeneratedMessage {
  factory ReadWorkspaceFileResponse({
    $core.String? textContent,
    $core.List<$core.int>? binaryData,
    $core.bool? truncated,
    $core.bool? isBinary,
    $core.String? detectedMime,
    $fixnum.Int64? totalBytes,
    $core.String? sha256,
  }) {
    final result = ReadWorkspaceFileResponse._();
    if (textContent != null) result.textContent = textContent;
    if (binaryData != null) result.binaryData = binaryData;
    if (truncated != null) result.truncated = truncated;
    if (isBinary != null) result.isBinary = isBinary;
    if (detectedMime != null) result.detectedMime = detectedMime;
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (sha256 != null) result.sha256 = sha256;
    return result;
  }

  ReadWorkspaceFileResponse._();

  factory ReadWorkspaceFileResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadWorkspaceFileResponse()..mergeFromBuffer(data, registry);
  factory ReadWorkspaceFileResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadWorkspaceFileResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadWorkspaceFileResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadWorkspaceFileResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'textContent')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'binaryData', $pb.PbFieldType.OY)
    ..aOB(3, _omitFieldNames ? '' : 'truncated')
    ..aOB(4, _omitFieldNames ? '' : 'isBinary')
    ..aOS(5, _omitFieldNames ? '' : 'detectedMime')
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(7, _omitFieldNames ? '' : 'sha256')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadWorkspaceFileResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadWorkspaceFileResponse copyWith(
          void Function(ReadWorkspaceFileResponse) updates) =>
      super.copyWith((message) => updates(message as ReadWorkspaceFileResponse))
          as ReadWorkspaceFileResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadWorkspaceFileResponse() / ReadWorkspaceFileResponse.new instead')
  static ReadWorkspaceFileResponse create() => ReadWorkspaceFileResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReadWorkspaceFileResponse._();
  @$core.override
  ReadWorkspaceFileResponse createEmptyInstance() =>
      ReadWorkspaceFileResponse._();
  @$core.pragma('dart2js:noInline')
  static ReadWorkspaceFileResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadWorkspaceFileResponse>(
          ReadWorkspaceFileResponse.$_createMessage);
  static ReadWorkspaceFileResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get textContent => $_getSZ(0);
  @$pb.TagNumber(1)
  set textContent($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTextContent() => $_has(0);
  @$pb.TagNumber(1)
  void clearTextContent() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get binaryData => $_getN(1);
  @$pb.TagNumber(2)
  set binaryData($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBinaryData() => $_has(1);
  @$pb.TagNumber(2)
  void clearBinaryData() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get truncated => $_getBF(2);
  @$pb.TagNumber(3)
  set truncated($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTruncated() => $_has(2);
  @$pb.TagNumber(3)
  void clearTruncated() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isBinary => $_getBF(3);
  @$pb.TagNumber(4)
  set isBinary($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsBinary() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsBinary() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get detectedMime => $_getSZ(4);
  @$pb.TagNumber(5)
  set detectedMime($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDetectedMime() => $_has(4);
  @$pb.TagNumber(5)
  void clearDetectedMime() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get totalBytes => $_getI64(5);
  @$pb.TagNumber(6)
  set totalBytes($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTotalBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearTotalBytes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sha256 => $_getSZ(6);
  @$pb.TagNumber(7)
  set sha256($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSha256() => $_has(6);
  @$pb.TagNumber(7)
  void clearSha256() => $_clearField(7);
}

class ReadExternalFileRequest extends $pb.GeneratedMessage {
  factory ReadExternalFileRequest({
    $core.String? path,
    $core.int? offsetBytes,
    $core.int? maxBytes,
    $core.bool? allowBinaryImage,
  }) {
    final result = ReadExternalFileRequest._();
    if (path != null) result.path = path;
    if (offsetBytes != null) result.offsetBytes = offsetBytes;
    if (maxBytes != null) result.maxBytes = maxBytes;
    if (allowBinaryImage != null) result.allowBinaryImage = allowBinaryImage;
    return result;
  }

  ReadExternalFileRequest._();

  factory ReadExternalFileRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadExternalFileRequest()..mergeFromBuffer(data, registry);
  factory ReadExternalFileRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadExternalFileRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadExternalFileRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadExternalFileRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aI(2, _omitFieldNames ? '' : 'offsetBytes',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'maxBytes', fieldType: $pb.PbFieldType.OU3)
    ..aOB(4, _omitFieldNames ? '' : 'allowBinaryImage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadExternalFileRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadExternalFileRequest copyWith(
          void Function(ReadExternalFileRequest) updates) =>
      super.copyWith((message) => updates(message as ReadExternalFileRequest))
          as ReadExternalFileRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadExternalFileRequest() / ReadExternalFileRequest.new instead')
  static ReadExternalFileRequest create() => ReadExternalFileRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReadExternalFileRequest._();
  @$core.override
  ReadExternalFileRequest createEmptyInstance() => ReadExternalFileRequest._();
  @$core.pragma('dart2js:noInline')
  static ReadExternalFileRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadExternalFileRequest>(
          ReadExternalFileRequest.$_createMessage);
  static ReadExternalFileRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get offsetBytes => $_getIZ(1);
  @$pb.TagNumber(2)
  set offsetBytes($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffsetBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffsetBytes() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get maxBytes => $_getIZ(2);
  @$pb.TagNumber(3)
  set maxBytes($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMaxBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearMaxBytes() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get allowBinaryImage => $_getBF(3);
  @$pb.TagNumber(4)
  set allowBinaryImage($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAllowBinaryImage() => $_has(3);
  @$pb.TagNumber(4)
  void clearAllowBinaryImage() => $_clearField(4);
}

class ReadExternalFileResponse extends $pb.GeneratedMessage {
  factory ReadExternalFileResponse({
    $core.String? textContent,
    $core.List<$core.int>? binaryData,
    $core.bool? truncated,
    $core.bool? isBinary,
    $core.String? detectedMime,
    $fixnum.Int64? totalBytes,
    $core.String? sha256,
    $core.String? resolvedPath,
  }) {
    final result = ReadExternalFileResponse._();
    if (textContent != null) result.textContent = textContent;
    if (binaryData != null) result.binaryData = binaryData;
    if (truncated != null) result.truncated = truncated;
    if (isBinary != null) result.isBinary = isBinary;
    if (detectedMime != null) result.detectedMime = detectedMime;
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (sha256 != null) result.sha256 = sha256;
    if (resolvedPath != null) result.resolvedPath = resolvedPath;
    return result;
  }

  ReadExternalFileResponse._();

  factory ReadExternalFileResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadExternalFileResponse()..mergeFromBuffer(data, registry);
  factory ReadExternalFileResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadExternalFileResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadExternalFileResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadExternalFileResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'textContent')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'binaryData', $pb.PbFieldType.OY)
    ..aOB(3, _omitFieldNames ? '' : 'truncated')
    ..aOB(4, _omitFieldNames ? '' : 'isBinary')
    ..aOS(5, _omitFieldNames ? '' : 'detectedMime')
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(7, _omitFieldNames ? '' : 'sha256')
    ..aOS(8, _omitFieldNames ? '' : 'resolvedPath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadExternalFileResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadExternalFileResponse copyWith(
          void Function(ReadExternalFileResponse) updates) =>
      super.copyWith((message) => updates(message as ReadExternalFileResponse))
          as ReadExternalFileResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadExternalFileResponse() / ReadExternalFileResponse.new instead')
  static ReadExternalFileResponse create() => ReadExternalFileResponse._();
  static $pb.GeneratedMessage $_createMessage() => ReadExternalFileResponse._();
  @$core.override
  ReadExternalFileResponse createEmptyInstance() =>
      ReadExternalFileResponse._();
  @$core.pragma('dart2js:noInline')
  static ReadExternalFileResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadExternalFileResponse>(
          ReadExternalFileResponse.$_createMessage);
  static ReadExternalFileResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get textContent => $_getSZ(0);
  @$pb.TagNumber(1)
  set textContent($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTextContent() => $_has(0);
  @$pb.TagNumber(1)
  void clearTextContent() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get binaryData => $_getN(1);
  @$pb.TagNumber(2)
  set binaryData($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBinaryData() => $_has(1);
  @$pb.TagNumber(2)
  void clearBinaryData() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get truncated => $_getBF(2);
  @$pb.TagNumber(3)
  set truncated($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTruncated() => $_has(2);
  @$pb.TagNumber(3)
  void clearTruncated() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isBinary => $_getBF(3);
  @$pb.TagNumber(4)
  set isBinary($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsBinary() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsBinary() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get detectedMime => $_getSZ(4);
  @$pb.TagNumber(5)
  set detectedMime($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDetectedMime() => $_has(4);
  @$pb.TagNumber(5)
  void clearDetectedMime() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get totalBytes => $_getI64(5);
  @$pb.TagNumber(6)
  set totalBytes($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTotalBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearTotalBytes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sha256 => $_getSZ(6);
  @$pb.TagNumber(7)
  set sha256($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSha256() => $_has(6);
  @$pb.TagNumber(7)
  void clearSha256() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get resolvedPath => $_getSZ(7);
  @$pb.TagNumber(8)
  set resolvedPath($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasResolvedPath() => $_has(7);
  @$pb.TagNumber(8)
  void clearResolvedPath() => $_clearField(8);
}

class WatchWorkspaceDirsRequest extends $pb.GeneratedMessage {
  factory WatchWorkspaceDirsRequest({
    $core.String? workspaceRoot,
    $core.Iterable<$core.String>? relativeDirs,
    $core.bool? includeGitDir,
  }) {
    final result = WatchWorkspaceDirsRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (relativeDirs != null) result.relativeDirs.addAll(relativeDirs);
    if (includeGitDir != null) result.includeGitDir = includeGitDir;
    return result;
  }

  WatchWorkspaceDirsRequest._();

  factory WatchWorkspaceDirsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchWorkspaceDirsRequest()..mergeFromBuffer(data, registry);
  factory WatchWorkspaceDirsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchWorkspaceDirsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchWorkspaceDirsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WatchWorkspaceDirsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..pPS(2, _omitFieldNames ? '' : 'relativeDirs')
    ..aOB(3, _omitFieldNames ? '' : 'includeGitDir')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchWorkspaceDirsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchWorkspaceDirsRequest copyWith(
          void Function(WatchWorkspaceDirsRequest) updates) =>
      super.copyWith((message) => updates(message as WatchWorkspaceDirsRequest))
          as WatchWorkspaceDirsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WatchWorkspaceDirsRequest() / WatchWorkspaceDirsRequest.new instead')
  static WatchWorkspaceDirsRequest create() => WatchWorkspaceDirsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      WatchWorkspaceDirsRequest._();
  @$core.override
  WatchWorkspaceDirsRequest createEmptyInstance() =>
      WatchWorkspaceDirsRequest._();
  @$core.pragma('dart2js:noInline')
  static WatchWorkspaceDirsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchWorkspaceDirsRequest>(
          WatchWorkspaceDirsRequest.$_createMessage);
  static WatchWorkspaceDirsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get relativeDirs => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get includeGitDir => $_getBF(2);
  @$pb.TagNumber(3)
  set includeGitDir($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludeGitDir() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncludeGitDir() => $_clearField(3);
}

class WatchWorkspaceDirsResponse extends $pb.GeneratedMessage {
  factory WatchWorkspaceDirsResponse({
    $core.int? watchedCount,
    $core.bool? truncated,
    $core.String? workspaceRoot,
  }) {
    final result = WatchWorkspaceDirsResponse._();
    if (watchedCount != null) result.watchedCount = watchedCount;
    if (truncated != null) result.truncated = truncated;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  WatchWorkspaceDirsResponse._();

  factory WatchWorkspaceDirsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchWorkspaceDirsResponse()..mergeFromBuffer(data, registry);
  factory WatchWorkspaceDirsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchWorkspaceDirsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchWorkspaceDirsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WatchWorkspaceDirsResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'watchedCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(2, _omitFieldNames ? '' : 'truncated')
    ..aOS(3, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchWorkspaceDirsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchWorkspaceDirsResponse copyWith(
          void Function(WatchWorkspaceDirsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as WatchWorkspaceDirsResponse))
          as WatchWorkspaceDirsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WatchWorkspaceDirsResponse() / WatchWorkspaceDirsResponse.new instead')
  static WatchWorkspaceDirsResponse create() => WatchWorkspaceDirsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      WatchWorkspaceDirsResponse._();
  @$core.override
  WatchWorkspaceDirsResponse createEmptyInstance() =>
      WatchWorkspaceDirsResponse._();
  @$core.pragma('dart2js:noInline')
  static WatchWorkspaceDirsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchWorkspaceDirsResponse>(
          WatchWorkspaceDirsResponse.$_createMessage);
  static WatchWorkspaceDirsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get watchedCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set watchedCount($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWatchedCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearWatchedCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get truncated => $_getBF(1);
  @$pb.TagNumber(2)
  set truncated($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTruncated() => $_has(1);
  @$pb.TagNumber(2)
  void clearTruncated() => $_clearField(2);

  /// Canonical root used by WorkspaceFsChangedNotice and workspace-scoped tasks.
  @$pb.TagNumber(3)
  $core.String get workspaceRoot => $_getSZ(2);
  @$pb.TagNumber(3)
  set workspaceRoot($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkspaceRoot() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkspaceRoot() => $_clearField(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
