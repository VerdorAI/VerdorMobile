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
import 'workspace.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'workspace.pbenum.dart';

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

class GitUnpushedCommit extends $pb.GeneratedMessage {
  factory GitUnpushedCommit({
    $core.String? hash,
    $core.String? shortHash,
    $core.String? summary,
  }) {
    final result = GitUnpushedCommit._();
    if (hash != null) result.hash = hash;
    if (shortHash != null) result.shortHash = shortHash;
    if (summary != null) result.summary = summary;
    return result;
  }

  GitUnpushedCommit._();

  factory GitUnpushedCommit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitUnpushedCommit()..mergeFromBuffer(data, registry);
  factory GitUnpushedCommit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitUnpushedCommit()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GitUnpushedCommit',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GitUnpushedCommit.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'hash')
    ..aOS(2, _omitFieldNames ? '' : 'shortHash')
    ..aOS(3, _omitFieldNames ? '' : 'summary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitUnpushedCommit clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitUnpushedCommit copyWith(void Function(GitUnpushedCommit) updates) =>
      super.copyWith((message) => updates(message as GitUnpushedCommit))
          as GitUnpushedCommit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GitUnpushedCommit() / GitUnpushedCommit.new instead')
  static GitUnpushedCommit create() => GitUnpushedCommit._();
  static $pb.GeneratedMessage $_createMessage() => GitUnpushedCommit._();
  @$core.override
  GitUnpushedCommit createEmptyInstance() => GitUnpushedCommit._();
  @$core.pragma('dart2js:noInline')
  static GitUnpushedCommit getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GitUnpushedCommit>(
          GitUnpushedCommit.$_createMessage);
  static GitUnpushedCommit? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get hash => $_getSZ(0);
  @$pb.TagNumber(1)
  set hash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHash() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get shortHash => $_getSZ(1);
  @$pb.TagNumber(2)
  set shortHash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShortHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearShortHash() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get summary => $_getSZ(2);
  @$pb.TagNumber(3)
  set summary($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSummary() => $_has(2);
  @$pb.TagNumber(3)
  void clearSummary() => $_clearField(3);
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
    $core.Iterable<GitUnpushedCommit>? unpushedCommits,
  }) {
    final result = GetGitStatusResponse._();
    if (isGitRepo != null) result.isGitRepo = isGitRepo;
    if (branch != null) result.branch = branch;
    if (headCommit != null) result.headCommit = headCommit;
    if (dirty != null) result.dirty = dirty;
    if (ahead != null) result.ahead = ahead;
    if (behind != null) result.behind = behind;
    if (changes != null) result.changes.addAll(changes);
    if (unpushedCommits != null) result.unpushedCommits.addAll(unpushedCommits);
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
    ..pPM<GitUnpushedCommit>(8, _omitFieldNames ? '' : 'unpushedCommits',
        subBuilder: GitUnpushedCommit.$_createMessage)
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

  @$pb.TagNumber(8)
  $pb.PbList<GitUnpushedCommit> get unpushedCommits => $_getList(7);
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
    $core.String? originEcosystem,
    $core.bool? readonlyExternal,
    $core.String? originKey,
    $core.String? discoveryApprovalState,
    $core.Iterable<$core.String>? shadowedEcosystems,
    $core.String? sourceSha256,
    $core.String? originScope,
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
    if (originEcosystem != null) result.originEcosystem = originEcosystem;
    if (readonlyExternal != null) result.readonlyExternal = readonlyExternal;
    if (originKey != null) result.originKey = originKey;
    if (discoveryApprovalState != null)
      result.discoveryApprovalState = discoveryApprovalState;
    if (shadowedEcosystems != null)
      result.shadowedEcosystems.addAll(shadowedEcosystems);
    if (sourceSha256 != null) result.sourceSha256 = sourceSha256;
    if (originScope != null) result.originScope = originScope;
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
    ..aOS(9, _omitFieldNames ? '' : 'originEcosystem')
    ..aOB(10, _omitFieldNames ? '' : 'readonlyExternal')
    ..aOS(11, _omitFieldNames ? '' : 'originKey')
    ..aOS(12, _omitFieldNames ? '' : 'discoveryApprovalState')
    ..pPS(13, _omitFieldNames ? '' : 'shadowedEcosystems')
    ..aOS(14, _omitFieldNames ? '' : 'sourceSha256')
    ..aOS(15, _omitFieldNames ? '' : 'originScope')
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

  @$pb.TagNumber(9)
  $core.String get originEcosystem => $_getSZ(8);
  @$pb.TagNumber(9)
  set originEcosystem($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasOriginEcosystem() => $_has(8);
  @$pb.TagNumber(9)
  void clearOriginEcosystem() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get readonlyExternal => $_getBF(9);
  @$pb.TagNumber(10)
  set readonlyExternal($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasReadonlyExternal() => $_has(9);
  @$pb.TagNumber(10)
  void clearReadonlyExternal() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get originKey => $_getSZ(10);
  @$pb.TagNumber(11)
  set originKey($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasOriginKey() => $_has(10);
  @$pb.TagNumber(11)
  void clearOriginKey() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get discoveryApprovalState => $_getSZ(11);
  @$pb.TagNumber(12)
  set discoveryApprovalState($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDiscoveryApprovalState() => $_has(11);
  @$pb.TagNumber(12)
  void clearDiscoveryApprovalState() => $_clearField(12);

  @$pb.TagNumber(13)
  $pb.PbList<$core.String> get shadowedEcosystems => $_getList(12);

  @$pb.TagNumber(14)
  $core.String get sourceSha256 => $_getSZ(13);
  @$pb.TagNumber(14)
  set sourceSha256($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasSourceSha256() => $_has(13);
  @$pb.TagNumber(14)
  void clearSourceSha256() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get originScope => $_getSZ(14);
  @$pb.TagNumber(15)
  set originScope($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasOriginScope() => $_has(14);
  @$pb.TagNumber(15)
  void clearOriginScope() => $_clearField(15);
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

class ScanLocalSkillsRequest extends $pb.GeneratedMessage {
  factory ScanLocalSkillsRequest({
    $core.String? workspaceRoot,
  }) {
    final result = ScanLocalSkillsRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  ScanLocalSkillsRequest._();

  factory ScanLocalSkillsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScanLocalSkillsRequest()..mergeFromBuffer(data, registry);
  factory ScanLocalSkillsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScanLocalSkillsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScanLocalSkillsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ScanLocalSkillsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScanLocalSkillsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScanLocalSkillsRequest copyWith(
          void Function(ScanLocalSkillsRequest) updates) =>
      super.copyWith((message) => updates(message as ScanLocalSkillsRequest))
          as ScanLocalSkillsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ScanLocalSkillsRequest() / ScanLocalSkillsRequest.new instead')
  static ScanLocalSkillsRequest create() => ScanLocalSkillsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ScanLocalSkillsRequest._();
  @$core.override
  ScanLocalSkillsRequest createEmptyInstance() => ScanLocalSkillsRequest._();
  @$core.pragma('dart2js:noInline')
  static ScanLocalSkillsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ScanLocalSkillsRequest>(
          ScanLocalSkillsRequest.$_createMessage);
  static ScanLocalSkillsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);
}

class LocalSkillCandidate extends $pb.GeneratedMessage {
  factory LocalSkillCandidate({
    $core.String? slug,
    $core.String? name,
    $core.String? description,
    $core.String? sourcePath,
    $core.String? sourceOrigin,
    $core.bool? alreadyManaged,
    $core.bool? hasReferences,
  }) {
    final result = LocalSkillCandidate._();
    if (slug != null) result.slug = slug;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (sourcePath != null) result.sourcePath = sourcePath;
    if (sourceOrigin != null) result.sourceOrigin = sourceOrigin;
    if (alreadyManaged != null) result.alreadyManaged = alreadyManaged;
    if (hasReferences != null) result.hasReferences = hasReferences;
    return result;
  }

  LocalSkillCandidate._();

  factory LocalSkillCandidate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LocalSkillCandidate()..mergeFromBuffer(data, registry);
  factory LocalSkillCandidate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LocalSkillCandidate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LocalSkillCandidate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LocalSkillCandidate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'slug')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'sourcePath')
    ..aOS(5, _omitFieldNames ? '' : 'sourceOrigin')
    ..aOB(6, _omitFieldNames ? '' : 'alreadyManaged')
    ..aOB(7, _omitFieldNames ? '' : 'hasReferences')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocalSkillCandidate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocalSkillCandidate copyWith(void Function(LocalSkillCandidate) updates) =>
      super.copyWith((message) => updates(message as LocalSkillCandidate))
          as LocalSkillCandidate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use LocalSkillCandidate() / LocalSkillCandidate.new instead')
  static LocalSkillCandidate create() => LocalSkillCandidate._();
  static $pb.GeneratedMessage $_createMessage() => LocalSkillCandidate._();
  @$core.override
  LocalSkillCandidate createEmptyInstance() => LocalSkillCandidate._();
  @$core.pragma('dart2js:noInline')
  static LocalSkillCandidate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LocalSkillCandidate>(
          LocalSkillCandidate.$_createMessage);
  static LocalSkillCandidate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get slug => $_getSZ(0);
  @$pb.TagNumber(1)
  set slug($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSlug() => $_has(0);
  @$pb.TagNumber(1)
  void clearSlug() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sourcePath => $_getSZ(3);
  @$pb.TagNumber(4)
  set sourcePath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSourcePath() => $_has(3);
  @$pb.TagNumber(4)
  void clearSourcePath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get sourceOrigin => $_getSZ(4);
  @$pb.TagNumber(5)
  set sourceOrigin($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSourceOrigin() => $_has(4);
  @$pb.TagNumber(5)
  void clearSourceOrigin() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get alreadyManaged => $_getBF(5);
  @$pb.TagNumber(6)
  set alreadyManaged($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAlreadyManaged() => $_has(5);
  @$pb.TagNumber(6)
  void clearAlreadyManaged() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get hasReferences => $_getBF(6);
  @$pb.TagNumber(7)
  set hasReferences($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHasReferences() => $_has(6);
  @$pb.TagNumber(7)
  void clearHasReferences() => $_clearField(7);
}

class ScanLocalSkillsResponse extends $pb.GeneratedMessage {
  factory ScanLocalSkillsResponse({
    $core.Iterable<LocalSkillCandidate>? candidates,
  }) {
    final result = ScanLocalSkillsResponse._();
    if (candidates != null) result.candidates.addAll(candidates);
    return result;
  }

  ScanLocalSkillsResponse._();

  factory ScanLocalSkillsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScanLocalSkillsResponse()..mergeFromBuffer(data, registry);
  factory ScanLocalSkillsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScanLocalSkillsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScanLocalSkillsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ScanLocalSkillsResponse.$_createMessage)
    ..pPM<LocalSkillCandidate>(1, _omitFieldNames ? '' : 'candidates',
        subBuilder: LocalSkillCandidate.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScanLocalSkillsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScanLocalSkillsResponse copyWith(
          void Function(ScanLocalSkillsResponse) updates) =>
      super.copyWith((message) => updates(message as ScanLocalSkillsResponse))
          as ScanLocalSkillsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ScanLocalSkillsResponse() / ScanLocalSkillsResponse.new instead')
  static ScanLocalSkillsResponse create() => ScanLocalSkillsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ScanLocalSkillsResponse._();
  @$core.override
  ScanLocalSkillsResponse createEmptyInstance() => ScanLocalSkillsResponse._();
  @$core.pragma('dart2js:noInline')
  static ScanLocalSkillsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ScanLocalSkillsResponse>(
          ScanLocalSkillsResponse.$_createMessage);
  static ScanLocalSkillsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<LocalSkillCandidate> get candidates => $_getList(0);
}

class ImportSkillRequest extends $pb.GeneratedMessage {
  factory ImportSkillRequest({
    $core.String? sourceKind,
    $core.String? sourceUri,
    $core.String? targetScope,
    $core.String? workspaceRoot,
    $core.bool? overwrite,
    $core.String? slug,
  }) {
    final result = ImportSkillRequest._();
    if (sourceKind != null) result.sourceKind = sourceKind;
    if (sourceUri != null) result.sourceUri = sourceUri;
    if (targetScope != null) result.targetScope = targetScope;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (overwrite != null) result.overwrite = overwrite;
    if (slug != null) result.slug = slug;
    return result;
  }

  ImportSkillRequest._();

  factory ImportSkillRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportSkillRequest()..mergeFromBuffer(data, registry);
  factory ImportSkillRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportSkillRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportSkillRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ImportSkillRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceKind')
    ..aOS(2, _omitFieldNames ? '' : 'sourceUri')
    ..aOS(3, _omitFieldNames ? '' : 'targetScope')
    ..aOS(4, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOB(5, _omitFieldNames ? '' : 'overwrite')
    ..aOS(6, _omitFieldNames ? '' : 'slug')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportSkillRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportSkillRequest copyWith(void Function(ImportSkillRequest) updates) =>
      super.copyWith((message) => updates(message as ImportSkillRequest))
          as ImportSkillRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ImportSkillRequest() / ImportSkillRequest.new instead')
  static ImportSkillRequest create() => ImportSkillRequest._();
  static $pb.GeneratedMessage $_createMessage() => ImportSkillRequest._();
  @$core.override
  ImportSkillRequest createEmptyInstance() => ImportSkillRequest._();
  @$core.pragma('dart2js:noInline')
  static ImportSkillRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImportSkillRequest>(
          ImportSkillRequest.$_createMessage);
  static ImportSkillRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceKind => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceKind($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sourceUri => $_getSZ(1);
  @$pb.TagNumber(2)
  set sourceUri($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSourceUri() => $_has(1);
  @$pb.TagNumber(2)
  void clearSourceUri() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get targetScope => $_getSZ(2);
  @$pb.TagNumber(3)
  set targetScope($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetScope() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetScope() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get workspaceRoot => $_getSZ(3);
  @$pb.TagNumber(4)
  set workspaceRoot($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWorkspaceRoot() => $_has(3);
  @$pb.TagNumber(4)
  void clearWorkspaceRoot() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get overwrite => $_getBF(4);
  @$pb.TagNumber(5)
  set overwrite($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOverwrite() => $_has(4);
  @$pb.TagNumber(5)
  void clearOverwrite() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get slug => $_getSZ(5);
  @$pb.TagNumber(6)
  set slug($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSlug() => $_has(5);
  @$pb.TagNumber(6)
  void clearSlug() => $_clearField(6);
}

class ImportSkillResponse extends $pb.GeneratedMessage {
  factory ImportSkillResponse({
    SkillInfo? skill,
    $core.String? installedPath,
    $core.bool? overwritten,
  }) {
    final result = ImportSkillResponse._();
    if (skill != null) result.skill = skill;
    if (installedPath != null) result.installedPath = installedPath;
    if (overwritten != null) result.overwritten = overwritten;
    return result;
  }

  ImportSkillResponse._();

  factory ImportSkillResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportSkillResponse()..mergeFromBuffer(data, registry);
  factory ImportSkillResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportSkillResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportSkillResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ImportSkillResponse.$_createMessage)
    ..aOM<SkillInfo>(1, _omitFieldNames ? '' : 'skill',
        subBuilder: SkillInfo.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'installedPath')
    ..aOB(3, _omitFieldNames ? '' : 'overwritten')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportSkillResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportSkillResponse copyWith(void Function(ImportSkillResponse) updates) =>
      super.copyWith((message) => updates(message as ImportSkillResponse))
          as ImportSkillResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ImportSkillResponse() / ImportSkillResponse.new instead')
  static ImportSkillResponse create() => ImportSkillResponse._();
  static $pb.GeneratedMessage $_createMessage() => ImportSkillResponse._();
  @$core.override
  ImportSkillResponse createEmptyInstance() => ImportSkillResponse._();
  @$core.pragma('dart2js:noInline')
  static ImportSkillResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImportSkillResponse>(
          ImportSkillResponse.$_createMessage);
  static ImportSkillResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SkillInfo get skill => $_getN(0);
  @$pb.TagNumber(1)
  set skill(SkillInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSkill() => $_has(0);
  @$pb.TagNumber(1)
  void clearSkill() => $_clearField(1);
  @$pb.TagNumber(1)
  SkillInfo ensureSkill() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get installedPath => $_getSZ(1);
  @$pb.TagNumber(2)
  set installedPath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasInstalledPath() => $_has(1);
  @$pb.TagNumber(2)
  void clearInstalledPath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get overwritten => $_getBF(2);
  @$pb.TagNumber(3)
  set overwritten($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOverwritten() => $_has(2);
  @$pb.TagNumber(3)
  void clearOverwritten() => $_clearField(3);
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

class GetFileDiffContentsRequest extends $pb.GeneratedMessage {
  factory GetFileDiffContentsRequest({
    $core.String? workspaceRoot,
    $core.String? relativePath,
    $core.bool? staged,
    $core.String? commitHash,
    $core.int? maxSideBytes,
    $core.int? parentIndex,
    $core.String? oldRelativePath,
  }) {
    final result = GetFileDiffContentsRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (relativePath != null) result.relativePath = relativePath;
    if (staged != null) result.staged = staged;
    if (commitHash != null) result.commitHash = commitHash;
    if (maxSideBytes != null) result.maxSideBytes = maxSideBytes;
    if (parentIndex != null) result.parentIndex = parentIndex;
    if (oldRelativePath != null) result.oldRelativePath = oldRelativePath;
    return result;
  }

  GetFileDiffContentsRequest._();

  factory GetFileDiffContentsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileDiffContentsRequest()..mergeFromBuffer(data, registry);
  factory GetFileDiffContentsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileDiffContentsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetFileDiffContentsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetFileDiffContentsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'relativePath')
    ..aOB(3, _omitFieldNames ? '' : 'staged')
    ..aOS(4, _omitFieldNames ? '' : 'commitHash')
    ..aI(5, _omitFieldNames ? '' : 'maxSideBytes',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'parentIndex',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(7, _omitFieldNames ? '' : 'oldRelativePath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileDiffContentsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileDiffContentsRequest copyWith(
          void Function(GetFileDiffContentsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetFileDiffContentsRequest))
          as GetFileDiffContentsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetFileDiffContentsRequest() / GetFileDiffContentsRequest.new instead')
  static GetFileDiffContentsRequest create() => GetFileDiffContentsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetFileDiffContentsRequest._();
  @$core.override
  GetFileDiffContentsRequest createEmptyInstance() =>
      GetFileDiffContentsRequest._();
  @$core.pragma('dart2js:noInline')
  static GetFileDiffContentsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFileDiffContentsRequest>(
          GetFileDiffContentsRequest.$_createMessage);
  static GetFileDiffContentsRequest? _defaultInstance;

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

  /// Non-empty reads the full file comparison between the commit and its parent.
  @$pb.TagNumber(4)
  $core.String get commitHash => $_getSZ(3);
  @$pb.TagNumber(4)
  set commitHash($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCommitHash() => $_has(3);
  @$pb.TagNumber(4)
  void clearCommitHash() => $_clearField(4);

  /// Server-clamped per-side byte ceiling (<= 1.5 MiB for 2-pane, <= 768 KiB for 3-way conflict).
  @$pb.TagNumber(5)
  $core.int get maxSideBytes => $_getIZ(4);
  @$pb.TagNumber(5)
  set maxSideBytes($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaxSideBytes() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaxSideBytes() => $_clearField(5);

  /// 0-based parent index for merge commits (matches GetGitCommitFileDiffRequest).
  @$pb.TagNumber(6)
  $core.int get parentIndex => $_getIZ(5);
  @$pb.TagNumber(6)
  set parentIndex($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasParentIndex() => $_has(5);
  @$pb.TagNumber(6)
  void clearParentIndex() => $_clearField(6);

  /// Optional old path for renames/copies (R/C); auto-resolved from GitStatus in workspace mode when empty.
  @$pb.TagNumber(7)
  $core.String get oldRelativePath => $_getSZ(6);
  @$pb.TagNumber(7)
  set oldRelativePath($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOldRelativePath() => $_has(6);
  @$pb.TagNumber(7)
  void clearOldRelativePath() => $_clearField(7);
}

class GetFileDiffContentsResponse extends $pb.GeneratedMessage {
  factory GetFileDiffContentsResponse({
    $core.String? oldContent,
    $core.String? newContent,
    $core.String? baseContent,
    $core.String? oursContent,
    $core.String? theirsContent,
    $core.bool? oldMissing,
    $core.bool? newMissing,
    $core.bool? isBinary,
    $core.bool? isConflict,
    $core.bool? truncated,
    $core.String? newSha256,
    $core.String? oldLabel,
    $core.String? newLabel,
    $core.bool? baseMissing,
    $core.bool? oursMissing,
    $core.bool? theirsMissing,
    $core.String? conflictStatus,
  }) {
    final result = GetFileDiffContentsResponse._();
    if (oldContent != null) result.oldContent = oldContent;
    if (newContent != null) result.newContent = newContent;
    if (baseContent != null) result.baseContent = baseContent;
    if (oursContent != null) result.oursContent = oursContent;
    if (theirsContent != null) result.theirsContent = theirsContent;
    if (oldMissing != null) result.oldMissing = oldMissing;
    if (newMissing != null) result.newMissing = newMissing;
    if (isBinary != null) result.isBinary = isBinary;
    if (isConflict != null) result.isConflict = isConflict;
    if (truncated != null) result.truncated = truncated;
    if (newSha256 != null) result.newSha256 = newSha256;
    if (oldLabel != null) result.oldLabel = oldLabel;
    if (newLabel != null) result.newLabel = newLabel;
    if (baseMissing != null) result.baseMissing = baseMissing;
    if (oursMissing != null) result.oursMissing = oursMissing;
    if (theirsMissing != null) result.theirsMissing = theirsMissing;
    if (conflictStatus != null) result.conflictStatus = conflictStatus;
    return result;
  }

  GetFileDiffContentsResponse._();

  factory GetFileDiffContentsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileDiffContentsResponse()..mergeFromBuffer(data, registry);
  factory GetFileDiffContentsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileDiffContentsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetFileDiffContentsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetFileDiffContentsResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'oldContent')
    ..aOS(2, _omitFieldNames ? '' : 'newContent')
    ..aOS(3, _omitFieldNames ? '' : 'baseContent')
    ..aOS(4, _omitFieldNames ? '' : 'oursContent')
    ..aOS(5, _omitFieldNames ? '' : 'theirsContent')
    ..aOB(6, _omitFieldNames ? '' : 'oldMissing')
    ..aOB(7, _omitFieldNames ? '' : 'newMissing')
    ..aOB(8, _omitFieldNames ? '' : 'isBinary')
    ..aOB(9, _omitFieldNames ? '' : 'isConflict')
    ..aOB(10, _omitFieldNames ? '' : 'truncated')
    ..aOS(11, _omitFieldNames ? '' : 'newSha256')
    ..aOS(12, _omitFieldNames ? '' : 'oldLabel')
    ..aOS(13, _omitFieldNames ? '' : 'newLabel')
    ..aOB(14, _omitFieldNames ? '' : 'baseMissing')
    ..aOB(15, _omitFieldNames ? '' : 'oursMissing')
    ..aOB(16, _omitFieldNames ? '' : 'theirsMissing')
    ..aOS(17, _omitFieldNames ? '' : 'conflictStatus')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileDiffContentsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileDiffContentsResponse copyWith(
          void Function(GetFileDiffContentsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetFileDiffContentsResponse))
          as GetFileDiffContentsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetFileDiffContentsResponse() / GetFileDiffContentsResponse.new instead')
  static GetFileDiffContentsResponse create() =>
      GetFileDiffContentsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetFileDiffContentsResponse._();
  @$core.override
  GetFileDiffContentsResponse createEmptyInstance() =>
      GetFileDiffContentsResponse._();
  @$core.pragma('dart2js:noInline')
  static GetFileDiffContentsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFileDiffContentsResponse>(
          GetFileDiffContentsResponse.$_createMessage);
  static GetFileDiffContentsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get oldContent => $_getSZ(0);
  @$pb.TagNumber(1)
  set oldContent($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOldContent() => $_has(0);
  @$pb.TagNumber(1)
  void clearOldContent() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get newContent => $_getSZ(1);
  @$pb.TagNumber(2)
  set newContent($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNewContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearNewContent() => $_clearField(2);

  /// Populated only when is_conflict = true (:1: base / :2: ours / :3: theirs); old_content is left empty.
  @$pb.TagNumber(3)
  $core.String get baseContent => $_getSZ(2);
  @$pb.TagNumber(3)
  set baseContent($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBaseContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearBaseContent() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get oursContent => $_getSZ(3);
  @$pb.TagNumber(4)
  set oursContent($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOursContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearOursContent() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get theirsContent => $_getSZ(4);
  @$pb.TagNumber(5)
  set theirsContent($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTheirsContent() => $_has(4);
  @$pb.TagNumber(5)
  void clearTheirsContent() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get oldMissing => $_getBF(5);
  @$pb.TagNumber(6)
  set oldMissing($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOldMissing() => $_has(5);
  @$pb.TagNumber(6)
  void clearOldMissing() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get newMissing => $_getBF(6);
  @$pb.TagNumber(7)
  set newMissing($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasNewMissing() => $_has(6);
  @$pb.TagNumber(7)
  void clearNewMissing() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isBinary => $_getBF(7);
  @$pb.TagNumber(8)
  set isBinary($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsBinary() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsBinary() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get isConflict => $_getBF(8);
  @$pb.TagNumber(9)
  set isConflict($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIsConflict() => $_has(8);
  @$pb.TagNumber(9)
  void clearIsConflict() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get truncated => $_getBF(9);
  @$pb.TagNumber(10)
  set truncated($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasTruncated() => $_has(9);
  @$pb.TagNumber(10)
  void clearTruncated() => $_clearField(10);

  /// Worktree file SHA-256 for optimistic locking via WriteWorkspaceFileRequest.expected_sha256;
  /// empty when staged = true, commit_hash != "", or new_missing = true.
  @$pb.TagNumber(11)
  $core.String get newSha256 => $_getSZ(10);
  @$pb.TagNumber(11)
  set newSha256($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasNewSha256() => $_has(10);
  @$pb.TagNumber(11)
  void clearNewSha256() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get oldLabel => $_getSZ(11);
  @$pb.TagNumber(12)
  set oldLabel($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasOldLabel() => $_has(11);
  @$pb.TagNumber(12)
  void clearOldLabel() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get newLabel => $_getSZ(12);
  @$pb.TagNumber(13)
  set newLabel($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasNewLabel() => $_has(12);
  @$pb.TagNumber(13)
  void clearNewLabel() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get baseMissing => $_getBF(13);
  @$pb.TagNumber(14)
  set baseMissing($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasBaseMissing() => $_has(13);
  @$pb.TagNumber(14)
  void clearBaseMissing() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get oursMissing => $_getBF(14);
  @$pb.TagNumber(15)
  set oursMissing($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasOursMissing() => $_has(14);
  @$pb.TagNumber(15)
  void clearOursMissing() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get theirsMissing => $_getBF(15);
  @$pb.TagNumber(16)
  set theirsMissing($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasTheirsMissing() => $_has(15);
  @$pb.TagNumber(16)
  void clearTheirsMissing() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get conflictStatus => $_getSZ(16);
  @$pb.TagNumber(17)
  set conflictStatus($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasConflictStatus() => $_has(16);
  @$pb.TagNumber(17)
  void clearConflictStatus() => $_clearField(17);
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

class WriteWorkspaceFileRequest extends $pb.GeneratedMessage {
  factory WriteWorkspaceFileRequest({
    $core.String? workspaceRoot,
    $core.String? relativePath,
    $core.String? textContent,
    $core.String? expectedSha256,
    $core.bool? createIfMissing,
    $core.bool? forceOverwrite,
  }) {
    final result = WriteWorkspaceFileRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (relativePath != null) result.relativePath = relativePath;
    if (textContent != null) result.textContent = textContent;
    if (expectedSha256 != null) result.expectedSha256 = expectedSha256;
    if (createIfMissing != null) result.createIfMissing = createIfMissing;
    if (forceOverwrite != null) result.forceOverwrite = forceOverwrite;
    return result;
  }

  WriteWorkspaceFileRequest._();

  factory WriteWorkspaceFileRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WriteWorkspaceFileRequest()..mergeFromBuffer(data, registry);
  factory WriteWorkspaceFileRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WriteWorkspaceFileRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WriteWorkspaceFileRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WriteWorkspaceFileRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'relativePath')
    ..aOS(3, _omitFieldNames ? '' : 'textContent')
    ..aOS(4, _omitFieldNames ? '' : 'expectedSha256')
    ..aOB(5, _omitFieldNames ? '' : 'createIfMissing')
    ..aOB(6, _omitFieldNames ? '' : 'forceOverwrite')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WriteWorkspaceFileRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WriteWorkspaceFileRequest copyWith(
          void Function(WriteWorkspaceFileRequest) updates) =>
      super.copyWith((message) => updates(message as WriteWorkspaceFileRequest))
          as WriteWorkspaceFileRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WriteWorkspaceFileRequest() / WriteWorkspaceFileRequest.new instead')
  static WriteWorkspaceFileRequest create() => WriteWorkspaceFileRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      WriteWorkspaceFileRequest._();
  @$core.override
  WriteWorkspaceFileRequest createEmptyInstance() =>
      WriteWorkspaceFileRequest._();
  @$core.pragma('dart2js:noInline')
  static WriteWorkspaceFileRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WriteWorkspaceFileRequest>(
          WriteWorkspaceFileRequest.$_createMessage);
  static WriteWorkspaceFileRequest? _defaultInstance;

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
  $core.String get textContent => $_getSZ(2);
  @$pb.TagNumber(3)
  set textContent($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTextContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearTextContent() => $_clearField(3);

  /// Optional optimistic concurrency guard: when non-empty, must match current file sha256.
  /// Empty string is only allowed for creating a new file when create_if_missing=true, or force_overwrite=true.
  @$pb.TagNumber(4)
  $core.String get expectedSha256 => $_getSZ(3);
  @$pb.TagNumber(4)
  set expectedSha256($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExpectedSha256() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpectedSha256() => $_clearField(4);

  /// When true and expected_sha256 is empty, allow atomically creating a missing file inside workspace_root.
  @$pb.TagNumber(5)
  $core.bool get createIfMissing => $_getBF(4);
  @$pb.TagNumber(5)
  set createIfMissing($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCreateIfMissing() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreateIfMissing() => $_clearField(5);

  /// When true, bypass expected_sha256 conflict rejection and overwrite the target regular file.
  @$pb.TagNumber(6)
  $core.bool get forceOverwrite => $_getBF(5);
  @$pb.TagNumber(6)
  set forceOverwrite($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasForceOverwrite() => $_has(5);
  @$pb.TagNumber(6)
  void clearForceOverwrite() => $_clearField(6);
}

class WriteWorkspaceFileResponse extends $pb.GeneratedMessage {
  factory WriteWorkspaceFileResponse({
    $fixnum.Int64? totalBytes,
    $core.String? sha256,
    $fixnum.Int64? modTimeUnixMs,
    $core.bool? conflict,
    $core.String? latestTextContent,
    $core.String? latestSha256,
  }) {
    final result = WriteWorkspaceFileResponse._();
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (sha256 != null) result.sha256 = sha256;
    if (modTimeUnixMs != null) result.modTimeUnixMs = modTimeUnixMs;
    if (conflict != null) result.conflict = conflict;
    if (latestTextContent != null) result.latestTextContent = latestTextContent;
    if (latestSha256 != null) result.latestSha256 = latestSha256;
    return result;
  }

  WriteWorkspaceFileResponse._();

  factory WriteWorkspaceFileResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WriteWorkspaceFileResponse()..mergeFromBuffer(data, registry);
  factory WriteWorkspaceFileResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WriteWorkspaceFileResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WriteWorkspaceFileResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WriteWorkspaceFileResponse.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'sha256')
    ..aInt64(3, _omitFieldNames ? '' : 'modTimeUnixMs')
    ..aOB(4, _omitFieldNames ? '' : 'conflict')
    ..aOS(5, _omitFieldNames ? '' : 'latestTextContent')
    ..aOS(6, _omitFieldNames ? '' : 'latestSha256')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WriteWorkspaceFileResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WriteWorkspaceFileResponse copyWith(
          void Function(WriteWorkspaceFileResponse) updates) =>
      super.copyWith(
              (message) => updates(message as WriteWorkspaceFileResponse))
          as WriteWorkspaceFileResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WriteWorkspaceFileResponse() / WriteWorkspaceFileResponse.new instead')
  static WriteWorkspaceFileResponse create() => WriteWorkspaceFileResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      WriteWorkspaceFileResponse._();
  @$core.override
  WriteWorkspaceFileResponse createEmptyInstance() =>
      WriteWorkspaceFileResponse._();
  @$core.pragma('dart2js:noInline')
  static WriteWorkspaceFileResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WriteWorkspaceFileResponse>(
          WriteWorkspaceFileResponse.$_createMessage);
  static WriteWorkspaceFileResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get totalBytes => $_getI64(0);
  @$pb.TagNumber(1)
  set totalBytes($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTotalBytes() => $_has(0);
  @$pb.TagNumber(1)
  void clearTotalBytes() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sha256 => $_getSZ(1);
  @$pb.TagNumber(2)
  set sha256($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSha256() => $_has(1);
  @$pb.TagNumber(2)
  void clearSha256() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get modTimeUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set modTimeUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasModTimeUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearModTimeUnixMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get conflict => $_getBF(3);
  @$pb.TagNumber(4)
  set conflict($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasConflict() => $_has(3);
  @$pb.TagNumber(4)
  void clearConflict() => $_clearField(4);

  /// Populated when conflict=true so the client can render latest-disk vs local-draft diff.
  @$pb.TagNumber(5)
  $core.String get latestTextContent => $_getSZ(4);
  @$pb.TagNumber(5)
  set latestTextContent($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLatestTextContent() => $_has(4);
  @$pb.TagNumber(5)
  void clearLatestTextContent() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get latestSha256 => $_getSZ(5);
  @$pb.TagNumber(6)
  set latestSha256($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLatestSha256() => $_has(5);
  @$pb.TagNumber(6)
  void clearLatestSha256() => $_clearField(6);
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
    $core.String? subscriptionId,
    $core.String? clientInstanceId,
    $fixnum.Int64? subscriptionRevision,
  }) {
    final result = WatchWorkspaceDirsRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (relativeDirs != null) result.relativeDirs.addAll(relativeDirs);
    if (includeGitDir != null) result.includeGitDir = includeGitDir;
    if (subscriptionId != null) result.subscriptionId = subscriptionId;
    if (clientInstanceId != null) result.clientInstanceId = clientInstanceId;
    if (subscriptionRevision != null)
      result.subscriptionRevision = subscriptionRevision;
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
    ..aOS(4, _omitFieldNames ? '' : 'subscriptionId')
    ..aOS(5, _omitFieldNames ? '' : 'clientInstanceId')
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'subscriptionRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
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

  @$pb.TagNumber(4)
  $core.String get subscriptionId => $_getSZ(3);
  @$pb.TagNumber(4)
  set subscriptionId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSubscriptionId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSubscriptionId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get clientInstanceId => $_getSZ(4);
  @$pb.TagNumber(5)
  set clientInstanceId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasClientInstanceId() => $_has(4);
  @$pb.TagNumber(5)
  void clearClientInstanceId() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get subscriptionRevision => $_getI64(5);
  @$pb.TagNumber(6)
  set subscriptionRevision($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSubscriptionRevision() => $_has(5);
  @$pb.TagNumber(6)
  void clearSubscriptionRevision() => $_clearField(6);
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

class SuggestCommitMessageRequest extends $pb.GeneratedMessage {
  factory SuggestCommitMessageRequest({
    $core.String? workspaceRoot,
    $core.String? projectId,
    $core.String? mountId,
    $core.String? locale,
    $core.String? preferSource,
  }) {
    final result = SuggestCommitMessageRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (projectId != null) result.projectId = projectId;
    if (mountId != null) result.mountId = mountId;
    if (locale != null) result.locale = locale;
    if (preferSource != null) result.preferSource = preferSource;
    return result;
  }

  SuggestCommitMessageRequest._();

  factory SuggestCommitMessageRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestCommitMessageRequest()..mergeFromBuffer(data, registry);
  factory SuggestCommitMessageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestCommitMessageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestCommitMessageRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestCommitMessageRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'projectId')
    ..aOS(3, _omitFieldNames ? '' : 'mountId')
    ..aOS(4, _omitFieldNames ? '' : 'locale')
    ..aOS(5, _omitFieldNames ? '' : 'preferSource')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestCommitMessageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestCommitMessageRequest copyWith(
          void Function(SuggestCommitMessageRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SuggestCommitMessageRequest))
          as SuggestCommitMessageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestCommitMessageRequest() / SuggestCommitMessageRequest.new instead')
  static SuggestCommitMessageRequest create() =>
      SuggestCommitMessageRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SuggestCommitMessageRequest._();
  @$core.override
  SuggestCommitMessageRequest createEmptyInstance() =>
      SuggestCommitMessageRequest._();
  @$core.pragma('dart2js:noInline')
  static SuggestCommitMessageRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestCommitMessageRequest>(
          SuggestCommitMessageRequest.$_createMessage);
  static SuggestCommitMessageRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get projectId => $_getSZ(1);
  @$pb.TagNumber(2)
  set projectId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProjectId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProjectId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get mountId => $_getSZ(2);
  @$pb.TagNumber(3)
  set mountId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMountId() => $_has(2);
  @$pb.TagNumber(3)
  void clearMountId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get locale => $_getSZ(3);
  @$pb.TagNumber(4)
  set locale($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLocale() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocale() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get preferSource => $_getSZ(4);
  @$pb.TagNumber(5)
  set preferSource($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPreferSource() => $_has(4);
  @$pb.TagNumber(5)
  void clearPreferSource() => $_clearField(5);
}

class SuggestCommitMessageResponse extends $pb.GeneratedMessage {
  factory SuggestCommitMessageResponse({
    $core.bool? ok,
    $core.String? source,
    $core.String? providerLabel,
    $core.String? subject,
    $core.String? body,
    $core.String? errorMessage,
  }) {
    final result = SuggestCommitMessageResponse._();
    if (ok != null) result.ok = ok;
    if (source != null) result.source = source;
    if (providerLabel != null) result.providerLabel = providerLabel;
    if (subject != null) result.subject = subject;
    if (body != null) result.body = body;
    if (errorMessage != null) result.errorMessage = errorMessage;
    return result;
  }

  SuggestCommitMessageResponse._();

  factory SuggestCommitMessageResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestCommitMessageResponse()..mergeFromBuffer(data, registry);
  factory SuggestCommitMessageResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestCommitMessageResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestCommitMessageResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestCommitMessageResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aOS(2, _omitFieldNames ? '' : 'source')
    ..aOS(3, _omitFieldNames ? '' : 'providerLabel')
    ..aOS(4, _omitFieldNames ? '' : 'subject')
    ..aOS(5, _omitFieldNames ? '' : 'body')
    ..aOS(6, _omitFieldNames ? '' : 'errorMessage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestCommitMessageResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestCommitMessageResponse copyWith(
          void Function(SuggestCommitMessageResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SuggestCommitMessageResponse))
          as SuggestCommitMessageResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestCommitMessageResponse() / SuggestCommitMessageResponse.new instead')
  static SuggestCommitMessageResponse create() =>
      SuggestCommitMessageResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SuggestCommitMessageResponse._();
  @$core.override
  SuggestCommitMessageResponse createEmptyInstance() =>
      SuggestCommitMessageResponse._();
  @$core.pragma('dart2js:noInline')
  static SuggestCommitMessageResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestCommitMessageResponse>(
          SuggestCommitMessageResponse.$_createMessage);
  static SuggestCommitMessageResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get source => $_getSZ(1);
  @$pb.TagNumber(2)
  set source($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSource() => $_has(1);
  @$pb.TagNumber(2)
  void clearSource() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get providerLabel => $_getSZ(2);
  @$pb.TagNumber(3)
  set providerLabel($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProviderLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearProviderLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get subject => $_getSZ(3);
  @$pb.TagNumber(4)
  set subject($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSubject() => $_has(3);
  @$pb.TagNumber(4)
  void clearSubject() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get body => $_getSZ(4);
  @$pb.TagNumber(5)
  set body($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBody() => $_has(4);
  @$pb.TagNumber(5)
  void clearBody() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get errorMessage => $_getSZ(5);
  @$pb.TagNumber(6)
  set errorMessage($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasErrorMessage() => $_has(5);
  @$pb.TagNumber(6)
  void clearErrorMessage() => $_clearField(6);
}

class GitRefDecoration extends $pb.GeneratedMessage {
  factory GitRefDecoration({
    $core.String? name,
    $core.String? fullRef,
    $core.String? kind,
    $core.bool? isCurrent,
  }) {
    final result = GitRefDecoration._();
    if (name != null) result.name = name;
    if (fullRef != null) result.fullRef = fullRef;
    if (kind != null) result.kind = kind;
    if (isCurrent != null) result.isCurrent = isCurrent;
    return result;
  }

  GitRefDecoration._();

  factory GitRefDecoration.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitRefDecoration()..mergeFromBuffer(data, registry);
  factory GitRefDecoration.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitRefDecoration()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GitRefDecoration',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GitRefDecoration.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'fullRef')
    ..aOS(3, _omitFieldNames ? '' : 'kind')
    ..aOB(4, _omitFieldNames ? '' : 'isCurrent')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitRefDecoration clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitRefDecoration copyWith(void Function(GitRefDecoration) updates) =>
      super.copyWith((message) => updates(message as GitRefDecoration))
          as GitRefDecoration;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GitRefDecoration() / GitRefDecoration.new instead')
  static GitRefDecoration create() => GitRefDecoration._();
  static $pb.GeneratedMessage $_createMessage() => GitRefDecoration._();
  @$core.override
  GitRefDecoration createEmptyInstance() => GitRefDecoration._();
  @$core.pragma('dart2js:noInline')
  static GitRefDecoration getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GitRefDecoration>(
          GitRefDecoration.$_createMessage);
  static GitRefDecoration? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fullRef => $_getSZ(1);
  @$pb.TagNumber(2)
  set fullRef($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFullRef() => $_has(1);
  @$pb.TagNumber(2)
  void clearFullRef() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get kind => $_getSZ(2);
  @$pb.TagNumber(3)
  set kind($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isCurrent => $_getBF(3);
  @$pb.TagNumber(4)
  set isCurrent($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsCurrent() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsCurrent() => $_clearField(4);
}

class GitCommitSummary extends $pb.GeneratedMessage {
  factory GitCommitSummary({
    $core.String? hash,
    $core.String? shortHash,
    $core.Iterable<$core.String>? parentHashes,
    $core.String? subject,
    $core.String? authorName,
    $core.String? authorEmail,
    $fixnum.Int64? authorTimeUnix,
    $core.Iterable<GitRefDecoration>? refs,
    $core.bool? isHead,
  }) {
    final result = GitCommitSummary._();
    if (hash != null) result.hash = hash;
    if (shortHash != null) result.shortHash = shortHash;
    if (parentHashes != null) result.parentHashes.addAll(parentHashes);
    if (subject != null) result.subject = subject;
    if (authorName != null) result.authorName = authorName;
    if (authorEmail != null) result.authorEmail = authorEmail;
    if (authorTimeUnix != null) result.authorTimeUnix = authorTimeUnix;
    if (refs != null) result.refs.addAll(refs);
    if (isHead != null) result.isHead = isHead;
    return result;
  }

  GitCommitSummary._();

  factory GitCommitSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitCommitSummary()..mergeFromBuffer(data, registry);
  factory GitCommitSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitCommitSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GitCommitSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GitCommitSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'hash')
    ..aOS(2, _omitFieldNames ? '' : 'shortHash')
    ..pPS(3, _omitFieldNames ? '' : 'parentHashes')
    ..aOS(4, _omitFieldNames ? '' : 'subject')
    ..aOS(5, _omitFieldNames ? '' : 'authorName')
    ..aOS(6, _omitFieldNames ? '' : 'authorEmail')
    ..aInt64(7, _omitFieldNames ? '' : 'authorTimeUnix')
    ..pPM<GitRefDecoration>(8, _omitFieldNames ? '' : 'refs',
        subBuilder: GitRefDecoration.$_createMessage)
    ..aOB(9, _omitFieldNames ? '' : 'isHead')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitCommitSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitCommitSummary copyWith(void Function(GitCommitSummary) updates) =>
      super.copyWith((message) => updates(message as GitCommitSummary))
          as GitCommitSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GitCommitSummary() / GitCommitSummary.new instead')
  static GitCommitSummary create() => GitCommitSummary._();
  static $pb.GeneratedMessage $_createMessage() => GitCommitSummary._();
  @$core.override
  GitCommitSummary createEmptyInstance() => GitCommitSummary._();
  @$core.pragma('dart2js:noInline')
  static GitCommitSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GitCommitSummary>(
          GitCommitSummary.$_createMessage);
  static GitCommitSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get hash => $_getSZ(0);
  @$pb.TagNumber(1)
  set hash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHash() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get shortHash => $_getSZ(1);
  @$pb.TagNumber(2)
  set shortHash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShortHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearShortHash() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get parentHashes => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get subject => $_getSZ(3);
  @$pb.TagNumber(4)
  set subject($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSubject() => $_has(3);
  @$pb.TagNumber(4)
  void clearSubject() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get authorName => $_getSZ(4);
  @$pb.TagNumber(5)
  set authorName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAuthorName() => $_has(4);
  @$pb.TagNumber(5)
  void clearAuthorName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get authorEmail => $_getSZ(5);
  @$pb.TagNumber(6)
  set authorEmail($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAuthorEmail() => $_has(5);
  @$pb.TagNumber(6)
  void clearAuthorEmail() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get authorTimeUnix => $_getI64(6);
  @$pb.TagNumber(7)
  set authorTimeUnix($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAuthorTimeUnix() => $_has(6);
  @$pb.TagNumber(7)
  void clearAuthorTimeUnix() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<GitRefDecoration> get refs => $_getList(7);

  @$pb.TagNumber(9)
  $core.bool get isHead => $_getBF(8);
  @$pb.TagNumber(9)
  set isHead($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIsHead() => $_has(8);
  @$pb.TagNumber(9)
  void clearIsHead() => $_clearField(9);
}

class ListGitCommitsRequest extends $pb.GeneratedMessage {
  factory ListGitCommitsRequest({
    $core.String? workspaceRoot,
    $core.String? refFilter,
    $core.String? searchQuery,
    $core.int? pageSize,
    $core.int? skip,
    GitCommitSortOrder? sortOrder,
  }) {
    final result = ListGitCommitsRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (refFilter != null) result.refFilter = refFilter;
    if (searchQuery != null) result.searchQuery = searchQuery;
    if (pageSize != null) result.pageSize = pageSize;
    if (skip != null) result.skip = skip;
    if (sortOrder != null) result.sortOrder = sortOrder;
    return result;
  }

  ListGitCommitsRequest._();

  factory ListGitCommitsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListGitCommitsRequest()..mergeFromBuffer(data, registry);
  factory ListGitCommitsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListGitCommitsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListGitCommitsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListGitCommitsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'refFilter')
    ..aOS(3, _omitFieldNames ? '' : 'searchQuery')
    ..aI(4, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'skip', fieldType: $pb.PbFieldType.OU3)
    ..aE<GitCommitSortOrder>(6, _omitFieldNames ? '' : 'sortOrder',
        enumValues: GitCommitSortOrder.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListGitCommitsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListGitCommitsRequest copyWith(
          void Function(ListGitCommitsRequest) updates) =>
      super.copyWith((message) => updates(message as ListGitCommitsRequest))
          as ListGitCommitsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListGitCommitsRequest() / ListGitCommitsRequest.new instead')
  static ListGitCommitsRequest create() => ListGitCommitsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListGitCommitsRequest._();
  @$core.override
  ListGitCommitsRequest createEmptyInstance() => ListGitCommitsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListGitCommitsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListGitCommitsRequest>(
          ListGitCommitsRequest.$_createMessage);
  static ListGitCommitsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get refFilter => $_getSZ(1);
  @$pb.TagNumber(2)
  set refFilter($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRefFilter() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefFilter() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get searchQuery => $_getSZ(2);
  @$pb.TagNumber(3)
  set searchQuery($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSearchQuery() => $_has(2);
  @$pb.TagNumber(3)
  void clearSearchQuery() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get pageSize => $_getIZ(3);
  @$pb.TagNumber(4)
  set pageSize($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageSize() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageSize() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get skip => $_getIZ(4);
  @$pb.TagNumber(5)
  set skip($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSkip() => $_has(4);
  @$pb.TagNumber(5)
  void clearSkip() => $_clearField(5);

  @$pb.TagNumber(6)
  GitCommitSortOrder get sortOrder => $_getN(5);
  @$pb.TagNumber(6)
  set sortOrder(GitCommitSortOrder value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSortOrder() => $_has(5);
  @$pb.TagNumber(6)
  void clearSortOrder() => $_clearField(6);
}

class ListGitCommitsResponse extends $pb.GeneratedMessage {
  factory ListGitCommitsResponse({
    $core.bool? isGitRepo,
    $core.String? headCommit,
    $core.String? currentBranch,
    $core.Iterable<GitCommitSummary>? commits,
    $core.bool? hasMore,
    $core.int? nextSkip,
    $core.bool? isShallow,
    $core.Iterable<GitRefDecoration>? availableRefs,
  }) {
    final result = ListGitCommitsResponse._();
    if (isGitRepo != null) result.isGitRepo = isGitRepo;
    if (headCommit != null) result.headCommit = headCommit;
    if (currentBranch != null) result.currentBranch = currentBranch;
    if (commits != null) result.commits.addAll(commits);
    if (hasMore != null) result.hasMore = hasMore;
    if (nextSkip != null) result.nextSkip = nextSkip;
    if (isShallow != null) result.isShallow = isShallow;
    if (availableRefs != null) result.availableRefs.addAll(availableRefs);
    return result;
  }

  ListGitCommitsResponse._();

  factory ListGitCommitsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListGitCommitsResponse()..mergeFromBuffer(data, registry);
  factory ListGitCommitsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListGitCommitsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListGitCommitsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListGitCommitsResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isGitRepo')
    ..aOS(2, _omitFieldNames ? '' : 'headCommit')
    ..aOS(3, _omitFieldNames ? '' : 'currentBranch')
    ..pPM<GitCommitSummary>(4, _omitFieldNames ? '' : 'commits',
        subBuilder: GitCommitSummary.$_createMessage)
    ..aOB(5, _omitFieldNames ? '' : 'hasMore')
    ..aI(6, _omitFieldNames ? '' : 'nextSkip', fieldType: $pb.PbFieldType.OU3)
    ..aOB(7, _omitFieldNames ? '' : 'isShallow')
    ..pPM<GitRefDecoration>(8, _omitFieldNames ? '' : 'availableRefs',
        subBuilder: GitRefDecoration.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListGitCommitsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListGitCommitsResponse copyWith(
          void Function(ListGitCommitsResponse) updates) =>
      super.copyWith((message) => updates(message as ListGitCommitsResponse))
          as ListGitCommitsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListGitCommitsResponse() / ListGitCommitsResponse.new instead')
  static ListGitCommitsResponse create() => ListGitCommitsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListGitCommitsResponse._();
  @$core.override
  ListGitCommitsResponse createEmptyInstance() => ListGitCommitsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListGitCommitsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListGitCommitsResponse>(
          ListGitCommitsResponse.$_createMessage);
  static ListGitCommitsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isGitRepo => $_getBF(0);
  @$pb.TagNumber(1)
  set isGitRepo($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsGitRepo() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsGitRepo() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get headCommit => $_getSZ(1);
  @$pb.TagNumber(2)
  set headCommit($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHeadCommit() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeadCommit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get currentBranch => $_getSZ(2);
  @$pb.TagNumber(3)
  set currentBranch($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCurrentBranch() => $_has(2);
  @$pb.TagNumber(3)
  void clearCurrentBranch() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<GitCommitSummary> get commits => $_getList(3);

  @$pb.TagNumber(5)
  $core.bool get hasMore => $_getBF(4);
  @$pb.TagNumber(5)
  set hasMore($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHasMore() => $_has(4);
  @$pb.TagNumber(5)
  void clearHasMore() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get nextSkip => $_getIZ(5);
  @$pb.TagNumber(6)
  set nextSkip($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasNextSkip() => $_has(5);
  @$pb.TagNumber(6)
  void clearNextSkip() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isShallow => $_getBF(6);
  @$pb.TagNumber(7)
  set isShallow($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsShallow() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsShallow() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<GitRefDecoration> get availableRefs => $_getList(7);
}

class GitCommitFileChange extends $pb.GeneratedMessage {
  factory GitCommitFileChange({
    $core.String? path,
    $core.String? oldPath,
    $core.String? status,
    $core.int? additions,
    $core.int? deletions,
    $core.bool? hasStats,
    $core.bool? isBinary,
  }) {
    final result = GitCommitFileChange._();
    if (path != null) result.path = path;
    if (oldPath != null) result.oldPath = oldPath;
    if (status != null) result.status = status;
    if (additions != null) result.additions = additions;
    if (deletions != null) result.deletions = deletions;
    if (hasStats != null) result.hasStats = hasStats;
    if (isBinary != null) result.isBinary = isBinary;
    return result;
  }

  GitCommitFileChange._();

  factory GitCommitFileChange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitCommitFileChange()..mergeFromBuffer(data, registry);
  factory GitCommitFileChange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GitCommitFileChange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GitCommitFileChange',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GitCommitFileChange.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'oldPath')
    ..aOS(3, _omitFieldNames ? '' : 'status')
    ..aI(4, _omitFieldNames ? '' : 'additions', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'deletions', fieldType: $pb.PbFieldType.OU3)
    ..aOB(6, _omitFieldNames ? '' : 'hasStats')
    ..aOB(7, _omitFieldNames ? '' : 'isBinary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitCommitFileChange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GitCommitFileChange copyWith(void Function(GitCommitFileChange) updates) =>
      super.copyWith((message) => updates(message as GitCommitFileChange))
          as GitCommitFileChange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GitCommitFileChange() / GitCommitFileChange.new instead')
  static GitCommitFileChange create() => GitCommitFileChange._();
  static $pb.GeneratedMessage $_createMessage() => GitCommitFileChange._();
  @$core.override
  GitCommitFileChange createEmptyInstance() => GitCommitFileChange._();
  @$core.pragma('dart2js:noInline')
  static GitCommitFileChange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GitCommitFileChange>(
          GitCommitFileChange.$_createMessage);
  static GitCommitFileChange? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get oldPath => $_getSZ(1);
  @$pb.TagNumber(2)
  set oldPath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOldPath() => $_has(1);
  @$pb.TagNumber(2)
  void clearOldPath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get status => $_getSZ(2);
  @$pb.TagNumber(3)
  set status($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStatus() => $_has(2);
  @$pb.TagNumber(3)
  void clearStatus() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get additions => $_getIZ(3);
  @$pb.TagNumber(4)
  set additions($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAdditions() => $_has(3);
  @$pb.TagNumber(4)
  void clearAdditions() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get deletions => $_getIZ(4);
  @$pb.TagNumber(5)
  set deletions($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDeletions() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeletions() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get hasStats => $_getBF(5);
  @$pb.TagNumber(6)
  set hasStats($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHasStats() => $_has(5);
  @$pb.TagNumber(6)
  void clearHasStats() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isBinary => $_getBF(6);
  @$pb.TagNumber(7)
  set isBinary($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsBinary() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsBinary() => $_clearField(7);
}

class GetGitCommitDetailRequest extends $pb.GeneratedMessage {
  factory GetGitCommitDetailRequest({
    $core.String? workspaceRoot,
    $core.String? commitHash,
    $core.int? parentIndex,
  }) {
    final result = GetGitCommitDetailRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (commitHash != null) result.commitHash = commitHash;
    if (parentIndex != null) result.parentIndex = parentIndex;
    return result;
  }

  GetGitCommitDetailRequest._();

  factory GetGitCommitDetailRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitCommitDetailRequest()..mergeFromBuffer(data, registry);
  factory GetGitCommitDetailRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitCommitDetailRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetGitCommitDetailRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetGitCommitDetailRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'commitHash')
    ..aI(3, _omitFieldNames ? '' : 'parentIndex',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitCommitDetailRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitCommitDetailRequest copyWith(
          void Function(GetGitCommitDetailRequest) updates) =>
      super.copyWith((message) => updates(message as GetGitCommitDetailRequest))
          as GetGitCommitDetailRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetGitCommitDetailRequest() / GetGitCommitDetailRequest.new instead')
  static GetGitCommitDetailRequest create() => GetGitCommitDetailRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetGitCommitDetailRequest._();
  @$core.override
  GetGitCommitDetailRequest createEmptyInstance() =>
      GetGitCommitDetailRequest._();
  @$core.pragma('dart2js:noInline')
  static GetGitCommitDetailRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetGitCommitDetailRequest>(
          GetGitCommitDetailRequest.$_createMessage);
  static GetGitCommitDetailRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get commitHash => $_getSZ(1);
  @$pb.TagNumber(2)
  set commitHash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCommitHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommitHash() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get parentIndex => $_getIZ(2);
  @$pb.TagNumber(3)
  set parentIndex($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasParentIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearParentIndex() => $_clearField(3);
}

class GetGitCommitDetailResponse extends $pb.GeneratedMessage {
  factory GetGitCommitDetailResponse({
    GitCommitSummary? commit,
    $core.String? body,
    $core.String? committerName,
    $core.String? committerEmail,
    $fixnum.Int64? committerTimeUnix,
    $core.Iterable<GitCommitFileChange>? files,
    $core.bool? filesTruncated,
  }) {
    final result = GetGitCommitDetailResponse._();
    if (commit != null) result.commit = commit;
    if (body != null) result.body = body;
    if (committerName != null) result.committerName = committerName;
    if (committerEmail != null) result.committerEmail = committerEmail;
    if (committerTimeUnix != null) result.committerTimeUnix = committerTimeUnix;
    if (files != null) result.files.addAll(files);
    if (filesTruncated != null) result.filesTruncated = filesTruncated;
    return result;
  }

  GetGitCommitDetailResponse._();

  factory GetGitCommitDetailResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitCommitDetailResponse()..mergeFromBuffer(data, registry);
  factory GetGitCommitDetailResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitCommitDetailResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetGitCommitDetailResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetGitCommitDetailResponse.$_createMessage)
    ..aOM<GitCommitSummary>(1, _omitFieldNames ? '' : 'commit',
        subBuilder: GitCommitSummary.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'body')
    ..aOS(3, _omitFieldNames ? '' : 'committerName')
    ..aOS(4, _omitFieldNames ? '' : 'committerEmail')
    ..aInt64(5, _omitFieldNames ? '' : 'committerTimeUnix')
    ..pPM<GitCommitFileChange>(6, _omitFieldNames ? '' : 'files',
        subBuilder: GitCommitFileChange.$_createMessage)
    ..aOB(7, _omitFieldNames ? '' : 'filesTruncated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitCommitDetailResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitCommitDetailResponse copyWith(
          void Function(GetGitCommitDetailResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetGitCommitDetailResponse))
          as GetGitCommitDetailResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetGitCommitDetailResponse() / GetGitCommitDetailResponse.new instead')
  static GetGitCommitDetailResponse create() => GetGitCommitDetailResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetGitCommitDetailResponse._();
  @$core.override
  GetGitCommitDetailResponse createEmptyInstance() =>
      GetGitCommitDetailResponse._();
  @$core.pragma('dart2js:noInline')
  static GetGitCommitDetailResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetGitCommitDetailResponse>(
          GetGitCommitDetailResponse.$_createMessage);
  static GetGitCommitDetailResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GitCommitSummary get commit => $_getN(0);
  @$pb.TagNumber(1)
  set commit(GitCommitSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCommit() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommit() => $_clearField(1);
  @$pb.TagNumber(1)
  GitCommitSummary ensureCommit() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get body => $_getSZ(1);
  @$pb.TagNumber(2)
  set body($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBody() => $_has(1);
  @$pb.TagNumber(2)
  void clearBody() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get committerName => $_getSZ(2);
  @$pb.TagNumber(3)
  set committerName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCommitterName() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommitterName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get committerEmail => $_getSZ(3);
  @$pb.TagNumber(4)
  set committerEmail($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCommitterEmail() => $_has(3);
  @$pb.TagNumber(4)
  void clearCommitterEmail() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get committerTimeUnix => $_getI64(4);
  @$pb.TagNumber(5)
  set committerTimeUnix($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCommitterTimeUnix() => $_has(4);
  @$pb.TagNumber(5)
  void clearCommitterTimeUnix() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<GitCommitFileChange> get files => $_getList(5);

  @$pb.TagNumber(7)
  $core.bool get filesTruncated => $_getBF(6);
  @$pb.TagNumber(7)
  set filesTruncated($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFilesTruncated() => $_has(6);
  @$pb.TagNumber(7)
  void clearFilesTruncated() => $_clearField(7);
}

class GetGitCommitFileDiffRequest extends $pb.GeneratedMessage {
  factory GetGitCommitFileDiffRequest({
    $core.String? workspaceRoot,
    $core.String? commitHash,
    $core.String? relativePath,
    $core.int? parentIndex,
    $core.int? contextLines,
    $core.int? maxBytes,
    $core.String? oldRelativePath,
  }) {
    final result = GetGitCommitFileDiffRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (commitHash != null) result.commitHash = commitHash;
    if (relativePath != null) result.relativePath = relativePath;
    if (parentIndex != null) result.parentIndex = parentIndex;
    if (contextLines != null) result.contextLines = contextLines;
    if (maxBytes != null) result.maxBytes = maxBytes;
    if (oldRelativePath != null) result.oldRelativePath = oldRelativePath;
    return result;
  }

  GetGitCommitFileDiffRequest._();

  factory GetGitCommitFileDiffRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitCommitFileDiffRequest()..mergeFromBuffer(data, registry);
  factory GetGitCommitFileDiffRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetGitCommitFileDiffRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetGitCommitFileDiffRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetGitCommitFileDiffRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'commitHash')
    ..aOS(3, _omitFieldNames ? '' : 'relativePath')
    ..aI(4, _omitFieldNames ? '' : 'parentIndex',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'contextLines',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'maxBytes', fieldType: $pb.PbFieldType.OU3)
    ..aOS(7, _omitFieldNames ? '' : 'oldRelativePath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitCommitFileDiffRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGitCommitFileDiffRequest copyWith(
          void Function(GetGitCommitFileDiffRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetGitCommitFileDiffRequest))
          as GetGitCommitFileDiffRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetGitCommitFileDiffRequest() / GetGitCommitFileDiffRequest.new instead')
  static GetGitCommitFileDiffRequest create() =>
      GetGitCommitFileDiffRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetGitCommitFileDiffRequest._();
  @$core.override
  GetGitCommitFileDiffRequest createEmptyInstance() =>
      GetGitCommitFileDiffRequest._();
  @$core.pragma('dart2js:noInline')
  static GetGitCommitFileDiffRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetGitCommitFileDiffRequest>(
          GetGitCommitFileDiffRequest.$_createMessage);
  static GetGitCommitFileDiffRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get commitHash => $_getSZ(1);
  @$pb.TagNumber(2)
  set commitHash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCommitHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommitHash() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get relativePath => $_getSZ(2);
  @$pb.TagNumber(3)
  set relativePath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRelativePath() => $_has(2);
  @$pb.TagNumber(3)
  void clearRelativePath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get parentIndex => $_getIZ(3);
  @$pb.TagNumber(4)
  set parentIndex($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasParentIndex() => $_has(3);
  @$pb.TagNumber(4)
  void clearParentIndex() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get contextLines => $_getIZ(4);
  @$pb.TagNumber(5)
  set contextLines($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasContextLines() => $_has(4);
  @$pb.TagNumber(5)
  void clearContextLines() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get maxBytes => $_getIZ(5);
  @$pb.TagNumber(6)
  set maxBytes($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMaxBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearMaxBytes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get oldRelativePath => $_getSZ(6);
  @$pb.TagNumber(7)
  set oldRelativePath($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOldRelativePath() => $_has(6);
  @$pb.TagNumber(7)
  void clearOldRelativePath() => $_clearField(7);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
