// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/workspace.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'workspace.pb.dart' as $0;

export 'workspace.pb.dart';

/// WorkspaceService provides workspace file completion, direct filesystem/Git access, worktree management, skills and commands.
@$pb.GrpcServiceName('verdor.core.v1.WorkspaceService')
class WorkspaceServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  WorkspaceServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.CompleteMentionResponse> completeMention(
    $0.CompleteMentionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$completeMention, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetGitStatusResponse> getGitStatus(
    $0.GetGitStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getGitStatus, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListWorktreesResponse> listWorktrees(
    $0.ListWorktreesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listWorktrees, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreateWorktreeResponse> createWorktree(
    $0.CreateWorktreeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createWorktree, request, options: options);
  }

  $grpc.ResponseFuture<$0.RemoveWorktreeResponse> removeWorktree(
    $0.RemoveWorktreeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$removeWorktree, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListSkillsResponse> listSkills(
    $0.ListSkillsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listSkills, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateSessionSkillsResponse> updateSessionSkills(
    $0.UpdateSessionSkillsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateSessionSkills, request, options: options);
  }

  $grpc.ResponseFuture<$0.ReadSkillContentResponse> readSkillContent(
    $0.ReadSkillContentRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$readSkillContent, request, options: options);
  }

  $grpc.ResponseFuture<$0.ScanLocalSkillsResponse> scanLocalSkills(
    $0.ScanLocalSkillsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$scanLocalSkills, request, options: options);
  }

  $grpc.ResponseFuture<$0.ImportSkillResponse> importSkill(
    $0.ImportSkillRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$importSkill, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListCommandsResponse> listCommands(
    $0.ListCommandsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listCommands, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetFileDiffResponse> getFileDiff(
    $0.GetFileDiffRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getFileDiff, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetFileDiffContentsResponse> getFileDiffContents(
    $0.GetFileDiffContentsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getFileDiffContents, request, options: options);
  }

  $grpc.ResponseFuture<$0.StageWorkspaceFilesResponse> stageWorkspaceFiles(
    $0.StageWorkspaceFilesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$stageWorkspaceFiles, request, options: options);
  }

  $grpc.ResponseFuture<$0.DiscardWorkspaceFilesResponse> discardWorkspaceFiles(
    $0.DiscardWorkspaceFilesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$discardWorkspaceFiles, request, options: options);
  }

  $grpc.ResponseFuture<$0.CommitWorkspaceChangesResponse>
      commitWorkspaceChanges(
    $0.CommitWorkspaceChangesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$commitWorkspaceChanges, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.SuggestCommitMessageResponse> suggestCommitMessage(
    $0.SuggestCommitMessageRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$suggestCommitMessage, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListDirectoryResponse> listDirectory(
    $0.ListDirectoryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listDirectory, request, options: options);
  }

  $grpc.ResponseFuture<$0.ReadWorkspaceFileResponse> readWorkspaceFile(
    $0.ReadWorkspaceFileRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$readWorkspaceFile, request, options: options);
  }

  $grpc.ResponseFuture<$0.WriteWorkspaceFileResponse> writeWorkspaceFile(
    $0.WriteWorkspaceFileRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$writeWorkspaceFile, request, options: options);
  }

  $grpc.ResponseFuture<$0.ReadExternalFileResponse> readExternalFile(
    $0.ReadExternalFileRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$readExternalFile, request, options: options);
  }

  $grpc.ResponseFuture<$0.WatchWorkspaceDirsResponse> watchWorkspaceDirs(
    $0.WatchWorkspaceDirsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$watchWorkspaceDirs, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListGitCommitsResponse> listGitCommits(
    $0.ListGitCommitsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listGitCommits, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetGitCommitDetailResponse> getGitCommitDetail(
    $0.GetGitCommitDetailRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getGitCommitDetail, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetFileDiffResponse> getGitCommitFileDiff(
    $0.GetGitCommitFileDiffRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getGitCommitFileDiff, request, options: options);
  }

  // method descriptors

  static final _$completeMention =
      $grpc.ClientMethod<$0.CompleteMentionRequest, $0.CompleteMentionResponse>(
          '/verdor.core.v1.WorkspaceService/CompleteMention',
          ($0.CompleteMentionRequest value) => value.writeToBuffer(),
          $0.CompleteMentionResponse.fromBuffer);
  static final _$getGitStatus =
      $grpc.ClientMethod<$0.GetGitStatusRequest, $0.GetGitStatusResponse>(
          '/verdor.core.v1.WorkspaceService/GetGitStatus',
          ($0.GetGitStatusRequest value) => value.writeToBuffer(),
          $0.GetGitStatusResponse.fromBuffer);
  static final _$listWorktrees =
      $grpc.ClientMethod<$0.ListWorktreesRequest, $0.ListWorktreesResponse>(
          '/verdor.core.v1.WorkspaceService/ListWorktrees',
          ($0.ListWorktreesRequest value) => value.writeToBuffer(),
          $0.ListWorktreesResponse.fromBuffer);
  static final _$createWorktree =
      $grpc.ClientMethod<$0.CreateWorktreeRequest, $0.CreateWorktreeResponse>(
          '/verdor.core.v1.WorkspaceService/CreateWorktree',
          ($0.CreateWorktreeRequest value) => value.writeToBuffer(),
          $0.CreateWorktreeResponse.fromBuffer);
  static final _$removeWorktree =
      $grpc.ClientMethod<$0.RemoveWorktreeRequest, $0.RemoveWorktreeResponse>(
          '/verdor.core.v1.WorkspaceService/RemoveWorktree',
          ($0.RemoveWorktreeRequest value) => value.writeToBuffer(),
          $0.RemoveWorktreeResponse.fromBuffer);
  static final _$listSkills =
      $grpc.ClientMethod<$0.ListSkillsRequest, $0.ListSkillsResponse>(
          '/verdor.core.v1.WorkspaceService/ListSkills',
          ($0.ListSkillsRequest value) => value.writeToBuffer(),
          $0.ListSkillsResponse.fromBuffer);
  static final _$updateSessionSkills = $grpc.ClientMethod<
          $0.UpdateSessionSkillsRequest, $0.UpdateSessionSkillsResponse>(
      '/verdor.core.v1.WorkspaceService/UpdateSessionSkills',
      ($0.UpdateSessionSkillsRequest value) => value.writeToBuffer(),
      $0.UpdateSessionSkillsResponse.fromBuffer);
  static final _$readSkillContent = $grpc.ClientMethod<
          $0.ReadSkillContentRequest, $0.ReadSkillContentResponse>(
      '/verdor.core.v1.WorkspaceService/ReadSkillContent',
      ($0.ReadSkillContentRequest value) => value.writeToBuffer(),
      $0.ReadSkillContentResponse.fromBuffer);
  static final _$scanLocalSkills =
      $grpc.ClientMethod<$0.ScanLocalSkillsRequest, $0.ScanLocalSkillsResponse>(
          '/verdor.core.v1.WorkspaceService/ScanLocalSkills',
          ($0.ScanLocalSkillsRequest value) => value.writeToBuffer(),
          $0.ScanLocalSkillsResponse.fromBuffer);
  static final _$importSkill =
      $grpc.ClientMethod<$0.ImportSkillRequest, $0.ImportSkillResponse>(
          '/verdor.core.v1.WorkspaceService/ImportSkill',
          ($0.ImportSkillRequest value) => value.writeToBuffer(),
          $0.ImportSkillResponse.fromBuffer);
  static final _$listCommands =
      $grpc.ClientMethod<$0.ListCommandsRequest, $0.ListCommandsResponse>(
          '/verdor.core.v1.WorkspaceService/ListCommands',
          ($0.ListCommandsRequest value) => value.writeToBuffer(),
          $0.ListCommandsResponse.fromBuffer);
  static final _$getFileDiff =
      $grpc.ClientMethod<$0.GetFileDiffRequest, $0.GetFileDiffResponse>(
          '/verdor.core.v1.WorkspaceService/GetFileDiff',
          ($0.GetFileDiffRequest value) => value.writeToBuffer(),
          $0.GetFileDiffResponse.fromBuffer);
  static final _$getFileDiffContents = $grpc.ClientMethod<
          $0.GetFileDiffContentsRequest, $0.GetFileDiffContentsResponse>(
      '/verdor.core.v1.WorkspaceService/GetFileDiffContents',
      ($0.GetFileDiffContentsRequest value) => value.writeToBuffer(),
      $0.GetFileDiffContentsResponse.fromBuffer);
  static final _$stageWorkspaceFiles = $grpc.ClientMethod<
          $0.StageWorkspaceFilesRequest, $0.StageWorkspaceFilesResponse>(
      '/verdor.core.v1.WorkspaceService/StageWorkspaceFiles',
      ($0.StageWorkspaceFilesRequest value) => value.writeToBuffer(),
      $0.StageWorkspaceFilesResponse.fromBuffer);
  static final _$discardWorkspaceFiles = $grpc.ClientMethod<
          $0.DiscardWorkspaceFilesRequest, $0.DiscardWorkspaceFilesResponse>(
      '/verdor.core.v1.WorkspaceService/DiscardWorkspaceFiles',
      ($0.DiscardWorkspaceFilesRequest value) => value.writeToBuffer(),
      $0.DiscardWorkspaceFilesResponse.fromBuffer);
  static final _$commitWorkspaceChanges = $grpc.ClientMethod<
          $0.CommitWorkspaceChangesRequest, $0.CommitWorkspaceChangesResponse>(
      '/verdor.core.v1.WorkspaceService/CommitWorkspaceChanges',
      ($0.CommitWorkspaceChangesRequest value) => value.writeToBuffer(),
      $0.CommitWorkspaceChangesResponse.fromBuffer);
  static final _$suggestCommitMessage = $grpc.ClientMethod<
          $0.SuggestCommitMessageRequest, $0.SuggestCommitMessageResponse>(
      '/verdor.core.v1.WorkspaceService/SuggestCommitMessage',
      ($0.SuggestCommitMessageRequest value) => value.writeToBuffer(),
      $0.SuggestCommitMessageResponse.fromBuffer);
  static final _$listDirectory =
      $grpc.ClientMethod<$0.ListDirectoryRequest, $0.ListDirectoryResponse>(
          '/verdor.core.v1.WorkspaceService/ListDirectory',
          ($0.ListDirectoryRequest value) => value.writeToBuffer(),
          $0.ListDirectoryResponse.fromBuffer);
  static final _$readWorkspaceFile = $grpc.ClientMethod<
          $0.ReadWorkspaceFileRequest, $0.ReadWorkspaceFileResponse>(
      '/verdor.core.v1.WorkspaceService/ReadWorkspaceFile',
      ($0.ReadWorkspaceFileRequest value) => value.writeToBuffer(),
      $0.ReadWorkspaceFileResponse.fromBuffer);
  static final _$writeWorkspaceFile = $grpc.ClientMethod<
          $0.WriteWorkspaceFileRequest, $0.WriteWorkspaceFileResponse>(
      '/verdor.core.v1.WorkspaceService/WriteWorkspaceFile',
      ($0.WriteWorkspaceFileRequest value) => value.writeToBuffer(),
      $0.WriteWorkspaceFileResponse.fromBuffer);
  static final _$readExternalFile = $grpc.ClientMethod<
          $0.ReadExternalFileRequest, $0.ReadExternalFileResponse>(
      '/verdor.core.v1.WorkspaceService/ReadExternalFile',
      ($0.ReadExternalFileRequest value) => value.writeToBuffer(),
      $0.ReadExternalFileResponse.fromBuffer);
  static final _$watchWorkspaceDirs = $grpc.ClientMethod<
          $0.WatchWorkspaceDirsRequest, $0.WatchWorkspaceDirsResponse>(
      '/verdor.core.v1.WorkspaceService/WatchWorkspaceDirs',
      ($0.WatchWorkspaceDirsRequest value) => value.writeToBuffer(),
      $0.WatchWorkspaceDirsResponse.fromBuffer);
  static final _$listGitCommits =
      $grpc.ClientMethod<$0.ListGitCommitsRequest, $0.ListGitCommitsResponse>(
          '/verdor.core.v1.WorkspaceService/ListGitCommits',
          ($0.ListGitCommitsRequest value) => value.writeToBuffer(),
          $0.ListGitCommitsResponse.fromBuffer);
  static final _$getGitCommitDetail = $grpc.ClientMethod<
          $0.GetGitCommitDetailRequest, $0.GetGitCommitDetailResponse>(
      '/verdor.core.v1.WorkspaceService/GetGitCommitDetail',
      ($0.GetGitCommitDetailRequest value) => value.writeToBuffer(),
      $0.GetGitCommitDetailResponse.fromBuffer);
  static final _$getGitCommitFileDiff = $grpc.ClientMethod<
          $0.GetGitCommitFileDiffRequest, $0.GetFileDiffResponse>(
      '/verdor.core.v1.WorkspaceService/GetGitCommitFileDiff',
      ($0.GetGitCommitFileDiffRequest value) => value.writeToBuffer(),
      $0.GetFileDiffResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.WorkspaceService')
abstract class WorkspaceServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.WorkspaceService';

  WorkspaceServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.CompleteMentionRequest,
            $0.CompleteMentionResponse>(
        'CompleteMention',
        completeMention_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CompleteMentionRequest.fromBuffer(value),
        ($0.CompleteMentionResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.GetGitStatusRequest, $0.GetGitStatusResponse>(
            'GetGitStatus',
            getGitStatus_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetGitStatusRequest.fromBuffer(value),
            ($0.GetGitStatusResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ListWorktreesRequest, $0.ListWorktreesResponse>(
            'ListWorktrees',
            listWorktrees_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListWorktreesRequest.fromBuffer(value),
            ($0.ListWorktreesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateWorktreeRequest,
            $0.CreateWorktreeResponse>(
        'CreateWorktree',
        createWorktree_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateWorktreeRequest.fromBuffer(value),
        ($0.CreateWorktreeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RemoveWorktreeRequest,
            $0.RemoveWorktreeResponse>(
        'RemoveWorktree',
        removeWorktree_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RemoveWorktreeRequest.fromBuffer(value),
        ($0.RemoveWorktreeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListSkillsRequest, $0.ListSkillsResponse>(
        'ListSkills',
        listSkills_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ListSkillsRequest.fromBuffer(value),
        ($0.ListSkillsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateSessionSkillsRequest,
            $0.UpdateSessionSkillsResponse>(
        'UpdateSessionSkills',
        updateSessionSkills_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateSessionSkillsRequest.fromBuffer(value),
        ($0.UpdateSessionSkillsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReadSkillContentRequest,
            $0.ReadSkillContentResponse>(
        'ReadSkillContent',
        readSkillContent_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReadSkillContentRequest.fromBuffer(value),
        ($0.ReadSkillContentResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ScanLocalSkillsRequest,
            $0.ScanLocalSkillsResponse>(
        'ScanLocalSkills',
        scanLocalSkills_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ScanLocalSkillsRequest.fromBuffer(value),
        ($0.ScanLocalSkillsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ImportSkillRequest, $0.ImportSkillResponse>(
            'ImportSkill',
            importSkill_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ImportSkillRequest.fromBuffer(value),
            ($0.ImportSkillResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ListCommandsRequest, $0.ListCommandsResponse>(
            'ListCommands',
            listCommands_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListCommandsRequest.fromBuffer(value),
            ($0.ListCommandsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.GetFileDiffRequest, $0.GetFileDiffResponse>(
            'GetFileDiff',
            getFileDiff_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetFileDiffRequest.fromBuffer(value),
            ($0.GetFileDiffResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetFileDiffContentsRequest,
            $0.GetFileDiffContentsResponse>(
        'GetFileDiffContents',
        getFileDiffContents_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetFileDiffContentsRequest.fromBuffer(value),
        ($0.GetFileDiffContentsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.StageWorkspaceFilesRequest,
            $0.StageWorkspaceFilesResponse>(
        'StageWorkspaceFiles',
        stageWorkspaceFiles_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.StageWorkspaceFilesRequest.fromBuffer(value),
        ($0.StageWorkspaceFilesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DiscardWorkspaceFilesRequest,
            $0.DiscardWorkspaceFilesResponse>(
        'DiscardWorkspaceFiles',
        discardWorkspaceFiles_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DiscardWorkspaceFilesRequest.fromBuffer(value),
        ($0.DiscardWorkspaceFilesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CommitWorkspaceChangesRequest,
            $0.CommitWorkspaceChangesResponse>(
        'CommitWorkspaceChanges',
        commitWorkspaceChanges_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CommitWorkspaceChangesRequest.fromBuffer(value),
        ($0.CommitWorkspaceChangesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SuggestCommitMessageRequest,
            $0.SuggestCommitMessageResponse>(
        'SuggestCommitMessage',
        suggestCommitMessage_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SuggestCommitMessageRequest.fromBuffer(value),
        ($0.SuggestCommitMessageResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ListDirectoryRequest, $0.ListDirectoryResponse>(
            'ListDirectory',
            listDirectory_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListDirectoryRequest.fromBuffer(value),
            ($0.ListDirectoryResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReadWorkspaceFileRequest,
            $0.ReadWorkspaceFileResponse>(
        'ReadWorkspaceFile',
        readWorkspaceFile_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReadWorkspaceFileRequest.fromBuffer(value),
        ($0.ReadWorkspaceFileResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.WriteWorkspaceFileRequest,
            $0.WriteWorkspaceFileResponse>(
        'WriteWorkspaceFile',
        writeWorkspaceFile_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.WriteWorkspaceFileRequest.fromBuffer(value),
        ($0.WriteWorkspaceFileResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReadExternalFileRequest,
            $0.ReadExternalFileResponse>(
        'ReadExternalFile',
        readExternalFile_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReadExternalFileRequest.fromBuffer(value),
        ($0.ReadExternalFileResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.WatchWorkspaceDirsRequest,
            $0.WatchWorkspaceDirsResponse>(
        'WatchWorkspaceDirs',
        watchWorkspaceDirs_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.WatchWorkspaceDirsRequest.fromBuffer(value),
        ($0.WatchWorkspaceDirsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListGitCommitsRequest,
            $0.ListGitCommitsResponse>(
        'ListGitCommits',
        listGitCommits_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListGitCommitsRequest.fromBuffer(value),
        ($0.ListGitCommitsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetGitCommitDetailRequest,
            $0.GetGitCommitDetailResponse>(
        'GetGitCommitDetail',
        getGitCommitDetail_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetGitCommitDetailRequest.fromBuffer(value),
        ($0.GetGitCommitDetailResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetGitCommitFileDiffRequest,
            $0.GetFileDiffResponse>(
        'GetGitCommitFileDiff',
        getGitCommitFileDiff_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetGitCommitFileDiffRequest.fromBuffer(value),
        ($0.GetFileDiffResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.CompleteMentionResponse> completeMention_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CompleteMentionRequest> $request) async {
    return completeMention($call, await $request);
  }

  $async.Future<$0.CompleteMentionResponse> completeMention(
      $grpc.ServiceCall call, $0.CompleteMentionRequest request);

  $async.Future<$0.GetGitStatusResponse> getGitStatus_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetGitStatusRequest> $request) async {
    return getGitStatus($call, await $request);
  }

  $async.Future<$0.GetGitStatusResponse> getGitStatus(
      $grpc.ServiceCall call, $0.GetGitStatusRequest request);

  $async.Future<$0.ListWorktreesResponse> listWorktrees_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListWorktreesRequest> $request) async {
    return listWorktrees($call, await $request);
  }

  $async.Future<$0.ListWorktreesResponse> listWorktrees(
      $grpc.ServiceCall call, $0.ListWorktreesRequest request);

  $async.Future<$0.CreateWorktreeResponse> createWorktree_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateWorktreeRequest> $request) async {
    return createWorktree($call, await $request);
  }

  $async.Future<$0.CreateWorktreeResponse> createWorktree(
      $grpc.ServiceCall call, $0.CreateWorktreeRequest request);

  $async.Future<$0.RemoveWorktreeResponse> removeWorktree_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RemoveWorktreeRequest> $request) async {
    return removeWorktree($call, await $request);
  }

  $async.Future<$0.RemoveWorktreeResponse> removeWorktree(
      $grpc.ServiceCall call, $0.RemoveWorktreeRequest request);

  $async.Future<$0.ListSkillsResponse> listSkills_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ListSkillsRequest> $request) async {
    return listSkills($call, await $request);
  }

  $async.Future<$0.ListSkillsResponse> listSkills(
      $grpc.ServiceCall call, $0.ListSkillsRequest request);

  $async.Future<$0.UpdateSessionSkillsResponse> updateSessionSkills_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateSessionSkillsRequest> $request) async {
    return updateSessionSkills($call, await $request);
  }

  $async.Future<$0.UpdateSessionSkillsResponse> updateSessionSkills(
      $grpc.ServiceCall call, $0.UpdateSessionSkillsRequest request);

  $async.Future<$0.ReadSkillContentResponse> readSkillContent_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReadSkillContentRequest> $request) async {
    return readSkillContent($call, await $request);
  }

  $async.Future<$0.ReadSkillContentResponse> readSkillContent(
      $grpc.ServiceCall call, $0.ReadSkillContentRequest request);

  $async.Future<$0.ScanLocalSkillsResponse> scanLocalSkills_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ScanLocalSkillsRequest> $request) async {
    return scanLocalSkills($call, await $request);
  }

  $async.Future<$0.ScanLocalSkillsResponse> scanLocalSkills(
      $grpc.ServiceCall call, $0.ScanLocalSkillsRequest request);

  $async.Future<$0.ImportSkillResponse> importSkill_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ImportSkillRequest> $request) async {
    return importSkill($call, await $request);
  }

  $async.Future<$0.ImportSkillResponse> importSkill(
      $grpc.ServiceCall call, $0.ImportSkillRequest request);

  $async.Future<$0.ListCommandsResponse> listCommands_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListCommandsRequest> $request) async {
    return listCommands($call, await $request);
  }

  $async.Future<$0.ListCommandsResponse> listCommands(
      $grpc.ServiceCall call, $0.ListCommandsRequest request);

  $async.Future<$0.GetFileDiffResponse> getFileDiff_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetFileDiffRequest> $request) async {
    return getFileDiff($call, await $request);
  }

  $async.Future<$0.GetFileDiffResponse> getFileDiff(
      $grpc.ServiceCall call, $0.GetFileDiffRequest request);

  $async.Future<$0.GetFileDiffContentsResponse> getFileDiffContents_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetFileDiffContentsRequest> $request) async {
    return getFileDiffContents($call, await $request);
  }

  $async.Future<$0.GetFileDiffContentsResponse> getFileDiffContents(
      $grpc.ServiceCall call, $0.GetFileDiffContentsRequest request);

  $async.Future<$0.StageWorkspaceFilesResponse> stageWorkspaceFiles_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.StageWorkspaceFilesRequest> $request) async {
    return stageWorkspaceFiles($call, await $request);
  }

  $async.Future<$0.StageWorkspaceFilesResponse> stageWorkspaceFiles(
      $grpc.ServiceCall call, $0.StageWorkspaceFilesRequest request);

  $async.Future<$0.DiscardWorkspaceFilesResponse> discardWorkspaceFiles_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DiscardWorkspaceFilesRequest> $request) async {
    return discardWorkspaceFiles($call, await $request);
  }

  $async.Future<$0.DiscardWorkspaceFilesResponse> discardWorkspaceFiles(
      $grpc.ServiceCall call, $0.DiscardWorkspaceFilesRequest request);

  $async.Future<$0.CommitWorkspaceChangesResponse> commitWorkspaceChanges_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CommitWorkspaceChangesRequest> $request) async {
    return commitWorkspaceChanges($call, await $request);
  }

  $async.Future<$0.CommitWorkspaceChangesResponse> commitWorkspaceChanges(
      $grpc.ServiceCall call, $0.CommitWorkspaceChangesRequest request);

  $async.Future<$0.SuggestCommitMessageResponse> suggestCommitMessage_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SuggestCommitMessageRequest> $request) async {
    return suggestCommitMessage($call, await $request);
  }

  $async.Future<$0.SuggestCommitMessageResponse> suggestCommitMessage(
      $grpc.ServiceCall call, $0.SuggestCommitMessageRequest request);

  $async.Future<$0.ListDirectoryResponse> listDirectory_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListDirectoryRequest> $request) async {
    return listDirectory($call, await $request);
  }

  $async.Future<$0.ListDirectoryResponse> listDirectory(
      $grpc.ServiceCall call, $0.ListDirectoryRequest request);

  $async.Future<$0.ReadWorkspaceFileResponse> readWorkspaceFile_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReadWorkspaceFileRequest> $request) async {
    return readWorkspaceFile($call, await $request);
  }

  $async.Future<$0.ReadWorkspaceFileResponse> readWorkspaceFile(
      $grpc.ServiceCall call, $0.ReadWorkspaceFileRequest request);

  $async.Future<$0.WriteWorkspaceFileResponse> writeWorkspaceFile_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.WriteWorkspaceFileRequest> $request) async {
    return writeWorkspaceFile($call, await $request);
  }

  $async.Future<$0.WriteWorkspaceFileResponse> writeWorkspaceFile(
      $grpc.ServiceCall call, $0.WriteWorkspaceFileRequest request);

  $async.Future<$0.ReadExternalFileResponse> readExternalFile_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReadExternalFileRequest> $request) async {
    return readExternalFile($call, await $request);
  }

  $async.Future<$0.ReadExternalFileResponse> readExternalFile(
      $grpc.ServiceCall call, $0.ReadExternalFileRequest request);

  $async.Future<$0.WatchWorkspaceDirsResponse> watchWorkspaceDirs_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.WatchWorkspaceDirsRequest> $request) async {
    return watchWorkspaceDirs($call, await $request);
  }

  $async.Future<$0.WatchWorkspaceDirsResponse> watchWorkspaceDirs(
      $grpc.ServiceCall call, $0.WatchWorkspaceDirsRequest request);

  $async.Future<$0.ListGitCommitsResponse> listGitCommits_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListGitCommitsRequest> $request) async {
    return listGitCommits($call, await $request);
  }

  $async.Future<$0.ListGitCommitsResponse> listGitCommits(
      $grpc.ServiceCall call, $0.ListGitCommitsRequest request);

  $async.Future<$0.GetGitCommitDetailResponse> getGitCommitDetail_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetGitCommitDetailRequest> $request) async {
    return getGitCommitDetail($call, await $request);
  }

  $async.Future<$0.GetGitCommitDetailResponse> getGitCommitDetail(
      $grpc.ServiceCall call, $0.GetGitCommitDetailRequest request);

  $async.Future<$0.GetFileDiffResponse> getGitCommitFileDiff_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetGitCommitFileDiffRequest> $request) async {
    return getGitCommitFileDiff($call, await $request);
  }

  $async.Future<$0.GetFileDiffResponse> getGitCommitFileDiff(
      $grpc.ServiceCall call, $0.GetGitCommitFileDiffRequest request);
}
