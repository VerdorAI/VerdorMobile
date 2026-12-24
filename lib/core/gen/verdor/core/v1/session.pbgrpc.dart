// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/session.proto.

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

import 'session.pb.dart' as $0;

export 'session.pb.dart';

/// SessionService manages session lifecycle, snapshot hydration, event streaming and commands.
@$pb.GrpcServiceName('verdor.core.v1.SessionService')
class SessionServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  SessionServiceClient(super.channel, {super.options, super.interceptors});

  /// buf:lint:ignore RPC_REQUEST_RESPONSE_UNIQUE
  $grpc.ResponseFuture<$0.CreateSessionResponse> createSession(
    $0.CreateSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createSession, request, options: options);
  }

  /// buf:lint:ignore RPC_REQUEST_RESPONSE_UNIQUE
  /// buf:lint:ignore RPC_REQUEST_STANDARD_NAME
  /// buf:lint:ignore RPC_RESPONSE_STANDARD_NAME
  $grpc.ResponseStream<$0.CreateSessionStreamFrame> createSessionStream(
    $0.CreateSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$createSessionStream, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.ListSessionsResponse> listSessions(
    $0.ListSessionsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listSessions, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetSessionSnapshotResponse> getSessionSnapshot(
    $0.GetSessionSnapshotRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getSessionSnapshot, request, options: options);
  }

  $grpc.ResponseFuture<$0.ClearSessionRecapResponse> clearSessionRecap(
    $0.ClearSessionRecapRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$clearSessionRecap, request, options: options);
  }

  $grpc.ResponseFuture<$0.RefreshSessionRecapResponse> refreshSessionRecap(
    $0.RefreshSessionRecapRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$refreshSessionRecap, request, options: options);
  }

  $grpc.ResponseFuture<$0.RegenerateSessionTitleResponse>
      regenerateSessionTitle(
    $0.RegenerateSessionTitleRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$regenerateSessionTitle, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.SuggestSessionTagsResponse> suggestSessionTags(
    $0.SuggestSessionTagsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$suggestSessionTags, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListSessionMessagesResponse> listSessionMessages(
    $0.ListSessionMessagesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listSessionMessages, request, options: options);
  }

  $grpc.ResponseFuture<$0.PreviewArchiveSessionResponse> previewArchiveSession(
    $0.PreviewArchiveSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$previewArchiveSession, request, options: options);
  }

  $grpc.ResponseFuture<$0.ArchiveSessionResponse> archiveSession(
    $0.ArchiveSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$archiveSession, request, options: options);
  }

  $grpc.ResponseFuture<$0.UnarchiveSessionResponse> unarchiveSession(
    $0.UnarchiveSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$unarchiveSession, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetSessionArchiveSnapshotResponse>
      getSessionArchiveSnapshot(
    $0.GetSessionArchiveSnapshotRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getSessionArchiveSnapshot, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.ReclaimArchivedWorktreeResponse>
      reclaimArchivedWorktree(
    $0.ReclaimArchivedWorktreeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$reclaimArchivedWorktree, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.DeleteSessionResponse> deleteSession(
    $0.DeleteSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteSession, request, options: options);
  }

  /// buf:lint:ignore RPC_RESPONSE_STANDARD_NAME
  $grpc.ResponseStream<$0.SessionServerFrame> watchSession(
    $0.WatchSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$watchSession, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.SendSessionCommandResponse> sendSessionCommand(
    $0.SendSessionCommandRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sendSessionCommand, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetSessionCommandResultResponse>
      getSessionCommandResult(
    $0.GetSessionCommandResultRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getSessionCommandResult, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.UpdateSessionMetadataResponse> updateSessionMetadata(
    $0.UpdateSessionMetadataRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateSessionMetadata, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListTagDefinitionsResponse> listTagDefinitions(
    $0.ListTagDefinitionsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listTagDefinitions, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpsertTagDefinitionResponse> upsertTagDefinition(
    $0.UpsertTagDefinitionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertTagDefinition, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteTagDefinitionResponse> deleteTagDefinition(
    $0.DeleteTagDefinitionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteTagDefinition, request, options: options);
  }

  $grpc.ResponseFuture<$0.BatchDeleteTagDefinitionsResponse>
      batchDeleteTagDefinitions(
    $0.BatchDeleteTagDefinitionsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$batchDeleteTagDefinitions, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.MergeTagDefinitionsResponse> mergeTagDefinitions(
    $0.MergeTagDefinitionsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$mergeTagDefinitions, request, options: options);
  }

  $grpc.ResponseFuture<$0.BatchUpdateSessionTagsResponse>
      batchUpdateSessionTags(
    $0.BatchUpdateSessionTagsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$batchUpdateSessionTags, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.ListSessionForkPointsResponse> listSessionForkPoints(
    $0.ListSessionForkPointsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listSessionForkPoints, request, options: options);
  }

  $grpc.ResponseFuture<$0.ForkSessionResponse> forkSession(
    $0.ForkSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$forkSession, request, options: options);
  }

  $grpc.ResponseFuture<$0.RollbackSessionResponse> rollbackSession(
    $0.RollbackSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$rollbackSession, request, options: options);
  }

  $grpc.ResponseFuture<$0.RedoSessionResponse> redoSession(
    $0.RedoSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$redoSession, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListTurnCheckpointsResponse> listTurnCheckpoints(
    $0.ListTurnCheckpointsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listTurnCheckpoints, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetTurnCheckpointDiffResponse> getTurnCheckpointDiff(
    $0.GetTurnCheckpointDiffRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getTurnCheckpointDiff, request, options: options);
  }

  $grpc.ResponseFuture<$0.PrepareContinuationResponse> prepareContinuation(
    $0.PrepareContinuationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$prepareContinuation, request, options: options);
  }

  $grpc.ResponseFuture<$0.ReadContinuationPreviewResponse>
      readContinuationPreview(
    $0.ReadContinuationPreviewRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$readContinuationPreview, request,
        options: options);
  }

  /// buf:lint:ignore RPC_RESPONSE_STANDARD_NAME
  $grpc.ResponseStream<$0.ContinuationSummaryFrame> generateContinuationSummary(
    $0.GenerateContinuationSummaryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$generateContinuationSummary, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.CommitContinuationResponse> commitContinuation(
    $0.CommitContinuationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$commitContinuation, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetContinuationResponse> getContinuation(
    $0.GetContinuationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getContinuation, request, options: options);
  }

  $grpc.ResponseFuture<$0.CancelContinuationResponse> cancelContinuation(
    $0.CancelContinuationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$cancelContinuation, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetComposerDraftResponse> getComposerDraft(
    $0.GetComposerDraftRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getComposerDraft, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpsertComposerDraftResponse> upsertComposerDraft(
    $0.UpsertComposerDraftRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertComposerDraft, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteComposerDraftResponse> deleteComposerDraft(
    $0.DeleteComposerDraftRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteComposerDraft, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetSessionRightSideStateResponse>
      getSessionRightSideState(
    $0.GetSessionRightSideStateRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getSessionRightSideState, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.UpsertSessionRightSideStateResponse>
      upsertSessionRightSideState(
    $0.UpsertSessionRightSideStateRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertSessionRightSideState, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.DeleteSessionRightSideStateResponse>
      deleteSessionRightSideState(
    $0.DeleteSessionRightSideStateRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteSessionRightSideState, request,
        options: options);
  }

  // method descriptors

  static final _$createSession =
      $grpc.ClientMethod<$0.CreateSessionRequest, $0.CreateSessionResponse>(
          '/verdor.core.v1.SessionService/CreateSession',
          ($0.CreateSessionRequest value) => value.writeToBuffer(),
          $0.CreateSessionResponse.fromBuffer);
  static final _$createSessionStream =
      $grpc.ClientMethod<$0.CreateSessionRequest, $0.CreateSessionStreamFrame>(
          '/verdor.core.v1.SessionService/CreateSessionStream',
          ($0.CreateSessionRequest value) => value.writeToBuffer(),
          $0.CreateSessionStreamFrame.fromBuffer);
  static final _$listSessions =
      $grpc.ClientMethod<$0.ListSessionsRequest, $0.ListSessionsResponse>(
          '/verdor.core.v1.SessionService/ListSessions',
          ($0.ListSessionsRequest value) => value.writeToBuffer(),
          $0.ListSessionsResponse.fromBuffer);
  static final _$getSessionSnapshot = $grpc.ClientMethod<
          $0.GetSessionSnapshotRequest, $0.GetSessionSnapshotResponse>(
      '/verdor.core.v1.SessionService/GetSessionSnapshot',
      ($0.GetSessionSnapshotRequest value) => value.writeToBuffer(),
      $0.GetSessionSnapshotResponse.fromBuffer);
  static final _$clearSessionRecap = $grpc.ClientMethod<
          $0.ClearSessionRecapRequest, $0.ClearSessionRecapResponse>(
      '/verdor.core.v1.SessionService/ClearSessionRecap',
      ($0.ClearSessionRecapRequest value) => value.writeToBuffer(),
      $0.ClearSessionRecapResponse.fromBuffer);
  static final _$refreshSessionRecap = $grpc.ClientMethod<
          $0.RefreshSessionRecapRequest, $0.RefreshSessionRecapResponse>(
      '/verdor.core.v1.SessionService/RefreshSessionRecap',
      ($0.RefreshSessionRecapRequest value) => value.writeToBuffer(),
      $0.RefreshSessionRecapResponse.fromBuffer);
  static final _$regenerateSessionTitle = $grpc.ClientMethod<
          $0.RegenerateSessionTitleRequest, $0.RegenerateSessionTitleResponse>(
      '/verdor.core.v1.SessionService/RegenerateSessionTitle',
      ($0.RegenerateSessionTitleRequest value) => value.writeToBuffer(),
      $0.RegenerateSessionTitleResponse.fromBuffer);
  static final _$suggestSessionTags = $grpc.ClientMethod<
          $0.SuggestSessionTagsRequest, $0.SuggestSessionTagsResponse>(
      '/verdor.core.v1.SessionService/SuggestSessionTags',
      ($0.SuggestSessionTagsRequest value) => value.writeToBuffer(),
      $0.SuggestSessionTagsResponse.fromBuffer);
  static final _$listSessionMessages = $grpc.ClientMethod<
          $0.ListSessionMessagesRequest, $0.ListSessionMessagesResponse>(
      '/verdor.core.v1.SessionService/ListSessionMessages',
      ($0.ListSessionMessagesRequest value) => value.writeToBuffer(),
      $0.ListSessionMessagesResponse.fromBuffer);
  static final _$previewArchiveSession = $grpc.ClientMethod<
          $0.PreviewArchiveSessionRequest, $0.PreviewArchiveSessionResponse>(
      '/verdor.core.v1.SessionService/PreviewArchiveSession',
      ($0.PreviewArchiveSessionRequest value) => value.writeToBuffer(),
      $0.PreviewArchiveSessionResponse.fromBuffer);
  static final _$archiveSession =
      $grpc.ClientMethod<$0.ArchiveSessionRequest, $0.ArchiveSessionResponse>(
          '/verdor.core.v1.SessionService/ArchiveSession',
          ($0.ArchiveSessionRequest value) => value.writeToBuffer(),
          $0.ArchiveSessionResponse.fromBuffer);
  static final _$unarchiveSession = $grpc.ClientMethod<
          $0.UnarchiveSessionRequest, $0.UnarchiveSessionResponse>(
      '/verdor.core.v1.SessionService/UnarchiveSession',
      ($0.UnarchiveSessionRequest value) => value.writeToBuffer(),
      $0.UnarchiveSessionResponse.fromBuffer);
  static final _$getSessionArchiveSnapshot = $grpc.ClientMethod<
          $0.GetSessionArchiveSnapshotRequest,
          $0.GetSessionArchiveSnapshotResponse>(
      '/verdor.core.v1.SessionService/GetSessionArchiveSnapshot',
      ($0.GetSessionArchiveSnapshotRequest value) => value.writeToBuffer(),
      $0.GetSessionArchiveSnapshotResponse.fromBuffer);
  static final _$reclaimArchivedWorktree = $grpc.ClientMethod<
          $0.ReclaimArchivedWorktreeRequest,
          $0.ReclaimArchivedWorktreeResponse>(
      '/verdor.core.v1.SessionService/ReclaimArchivedWorktree',
      ($0.ReclaimArchivedWorktreeRequest value) => value.writeToBuffer(),
      $0.ReclaimArchivedWorktreeResponse.fromBuffer);
  static final _$deleteSession =
      $grpc.ClientMethod<$0.DeleteSessionRequest, $0.DeleteSessionResponse>(
          '/verdor.core.v1.SessionService/DeleteSession',
          ($0.DeleteSessionRequest value) => value.writeToBuffer(),
          $0.DeleteSessionResponse.fromBuffer);
  static final _$watchSession =
      $grpc.ClientMethod<$0.WatchSessionRequest, $0.SessionServerFrame>(
          '/verdor.core.v1.SessionService/WatchSession',
          ($0.WatchSessionRequest value) => value.writeToBuffer(),
          $0.SessionServerFrame.fromBuffer);
  static final _$sendSessionCommand = $grpc.ClientMethod<
          $0.SendSessionCommandRequest, $0.SendSessionCommandResponse>(
      '/verdor.core.v1.SessionService/SendSessionCommand',
      ($0.SendSessionCommandRequest value) => value.writeToBuffer(),
      $0.SendSessionCommandResponse.fromBuffer);
  static final _$getSessionCommandResult = $grpc.ClientMethod<
          $0.GetSessionCommandResultRequest,
          $0.GetSessionCommandResultResponse>(
      '/verdor.core.v1.SessionService/GetSessionCommandResult',
      ($0.GetSessionCommandResultRequest value) => value.writeToBuffer(),
      $0.GetSessionCommandResultResponse.fromBuffer);
  static final _$updateSessionMetadata = $grpc.ClientMethod<
          $0.UpdateSessionMetadataRequest, $0.UpdateSessionMetadataResponse>(
      '/verdor.core.v1.SessionService/UpdateSessionMetadata',
      ($0.UpdateSessionMetadataRequest value) => value.writeToBuffer(),
      $0.UpdateSessionMetadataResponse.fromBuffer);
  static final _$listTagDefinitions = $grpc.ClientMethod<
          $0.ListTagDefinitionsRequest, $0.ListTagDefinitionsResponse>(
      '/verdor.core.v1.SessionService/ListTagDefinitions',
      ($0.ListTagDefinitionsRequest value) => value.writeToBuffer(),
      $0.ListTagDefinitionsResponse.fromBuffer);
  static final _$upsertTagDefinition = $grpc.ClientMethod<
          $0.UpsertTagDefinitionRequest, $0.UpsertTagDefinitionResponse>(
      '/verdor.core.v1.SessionService/UpsertTagDefinition',
      ($0.UpsertTagDefinitionRequest value) => value.writeToBuffer(),
      $0.UpsertTagDefinitionResponse.fromBuffer);
  static final _$deleteTagDefinition = $grpc.ClientMethod<
          $0.DeleteTagDefinitionRequest, $0.DeleteTagDefinitionResponse>(
      '/verdor.core.v1.SessionService/DeleteTagDefinition',
      ($0.DeleteTagDefinitionRequest value) => value.writeToBuffer(),
      $0.DeleteTagDefinitionResponse.fromBuffer);
  static final _$batchDeleteTagDefinitions = $grpc.ClientMethod<
          $0.BatchDeleteTagDefinitionsRequest,
          $0.BatchDeleteTagDefinitionsResponse>(
      '/verdor.core.v1.SessionService/BatchDeleteTagDefinitions',
      ($0.BatchDeleteTagDefinitionsRequest value) => value.writeToBuffer(),
      $0.BatchDeleteTagDefinitionsResponse.fromBuffer);
  static final _$mergeTagDefinitions = $grpc.ClientMethod<
          $0.MergeTagDefinitionsRequest, $0.MergeTagDefinitionsResponse>(
      '/verdor.core.v1.SessionService/MergeTagDefinitions',
      ($0.MergeTagDefinitionsRequest value) => value.writeToBuffer(),
      $0.MergeTagDefinitionsResponse.fromBuffer);
  static final _$batchUpdateSessionTags = $grpc.ClientMethod<
          $0.BatchUpdateSessionTagsRequest, $0.BatchUpdateSessionTagsResponse>(
      '/verdor.core.v1.SessionService/BatchUpdateSessionTags',
      ($0.BatchUpdateSessionTagsRequest value) => value.writeToBuffer(),
      $0.BatchUpdateSessionTagsResponse.fromBuffer);
  static final _$listSessionForkPoints = $grpc.ClientMethod<
          $0.ListSessionForkPointsRequest, $0.ListSessionForkPointsResponse>(
      '/verdor.core.v1.SessionService/ListSessionForkPoints',
      ($0.ListSessionForkPointsRequest value) => value.writeToBuffer(),
      $0.ListSessionForkPointsResponse.fromBuffer);
  static final _$forkSession =
      $grpc.ClientMethod<$0.ForkSessionRequest, $0.ForkSessionResponse>(
          '/verdor.core.v1.SessionService/ForkSession',
          ($0.ForkSessionRequest value) => value.writeToBuffer(),
          $0.ForkSessionResponse.fromBuffer);
  static final _$rollbackSession =
      $grpc.ClientMethod<$0.RollbackSessionRequest, $0.RollbackSessionResponse>(
          '/verdor.core.v1.SessionService/RollbackSession',
          ($0.RollbackSessionRequest value) => value.writeToBuffer(),
          $0.RollbackSessionResponse.fromBuffer);
  static final _$redoSession =
      $grpc.ClientMethod<$0.RedoSessionRequest, $0.RedoSessionResponse>(
          '/verdor.core.v1.SessionService/RedoSession',
          ($0.RedoSessionRequest value) => value.writeToBuffer(),
          $0.RedoSessionResponse.fromBuffer);
  static final _$listTurnCheckpoints = $grpc.ClientMethod<
          $0.ListTurnCheckpointsRequest, $0.ListTurnCheckpointsResponse>(
      '/verdor.core.v1.SessionService/ListTurnCheckpoints',
      ($0.ListTurnCheckpointsRequest value) => value.writeToBuffer(),
      $0.ListTurnCheckpointsResponse.fromBuffer);
  static final _$getTurnCheckpointDiff = $grpc.ClientMethod<
          $0.GetTurnCheckpointDiffRequest, $0.GetTurnCheckpointDiffResponse>(
      '/verdor.core.v1.SessionService/GetTurnCheckpointDiff',
      ($0.GetTurnCheckpointDiffRequest value) => value.writeToBuffer(),
      $0.GetTurnCheckpointDiffResponse.fromBuffer);
  static final _$prepareContinuation = $grpc.ClientMethod<
          $0.PrepareContinuationRequest, $0.PrepareContinuationResponse>(
      '/verdor.core.v1.SessionService/PrepareContinuation',
      ($0.PrepareContinuationRequest value) => value.writeToBuffer(),
      $0.PrepareContinuationResponse.fromBuffer);
  static final _$readContinuationPreview = $grpc.ClientMethod<
          $0.ReadContinuationPreviewRequest,
          $0.ReadContinuationPreviewResponse>(
      '/verdor.core.v1.SessionService/ReadContinuationPreview',
      ($0.ReadContinuationPreviewRequest value) => value.writeToBuffer(),
      $0.ReadContinuationPreviewResponse.fromBuffer);
  static final _$generateContinuationSummary = $grpc.ClientMethod<
          $0.GenerateContinuationSummaryRequest, $0.ContinuationSummaryFrame>(
      '/verdor.core.v1.SessionService/GenerateContinuationSummary',
      ($0.GenerateContinuationSummaryRequest value) => value.writeToBuffer(),
      $0.ContinuationSummaryFrame.fromBuffer);
  static final _$commitContinuation = $grpc.ClientMethod<
          $0.CommitContinuationRequest, $0.CommitContinuationResponse>(
      '/verdor.core.v1.SessionService/CommitContinuation',
      ($0.CommitContinuationRequest value) => value.writeToBuffer(),
      $0.CommitContinuationResponse.fromBuffer);
  static final _$getContinuation =
      $grpc.ClientMethod<$0.GetContinuationRequest, $0.GetContinuationResponse>(
          '/verdor.core.v1.SessionService/GetContinuation',
          ($0.GetContinuationRequest value) => value.writeToBuffer(),
          $0.GetContinuationResponse.fromBuffer);
  static final _$cancelContinuation = $grpc.ClientMethod<
          $0.CancelContinuationRequest, $0.CancelContinuationResponse>(
      '/verdor.core.v1.SessionService/CancelContinuation',
      ($0.CancelContinuationRequest value) => value.writeToBuffer(),
      $0.CancelContinuationResponse.fromBuffer);
  static final _$getComposerDraft = $grpc.ClientMethod<
          $0.GetComposerDraftRequest, $0.GetComposerDraftResponse>(
      '/verdor.core.v1.SessionService/GetComposerDraft',
      ($0.GetComposerDraftRequest value) => value.writeToBuffer(),
      $0.GetComposerDraftResponse.fromBuffer);
  static final _$upsertComposerDraft = $grpc.ClientMethod<
          $0.UpsertComposerDraftRequest, $0.UpsertComposerDraftResponse>(
      '/verdor.core.v1.SessionService/UpsertComposerDraft',
      ($0.UpsertComposerDraftRequest value) => value.writeToBuffer(),
      $0.UpsertComposerDraftResponse.fromBuffer);
  static final _$deleteComposerDraft = $grpc.ClientMethod<
          $0.DeleteComposerDraftRequest, $0.DeleteComposerDraftResponse>(
      '/verdor.core.v1.SessionService/DeleteComposerDraft',
      ($0.DeleteComposerDraftRequest value) => value.writeToBuffer(),
      $0.DeleteComposerDraftResponse.fromBuffer);
  static final _$getSessionRightSideState = $grpc.ClientMethod<
          $0.GetSessionRightSideStateRequest,
          $0.GetSessionRightSideStateResponse>(
      '/verdor.core.v1.SessionService/GetSessionRightSideState',
      ($0.GetSessionRightSideStateRequest value) => value.writeToBuffer(),
      $0.GetSessionRightSideStateResponse.fromBuffer);
  static final _$upsertSessionRightSideState = $grpc.ClientMethod<
          $0.UpsertSessionRightSideStateRequest,
          $0.UpsertSessionRightSideStateResponse>(
      '/verdor.core.v1.SessionService/UpsertSessionRightSideState',
      ($0.UpsertSessionRightSideStateRequest value) => value.writeToBuffer(),
      $0.UpsertSessionRightSideStateResponse.fromBuffer);
  static final _$deleteSessionRightSideState = $grpc.ClientMethod<
          $0.DeleteSessionRightSideStateRequest,
          $0.DeleteSessionRightSideStateResponse>(
      '/verdor.core.v1.SessionService/DeleteSessionRightSideState',
      ($0.DeleteSessionRightSideStateRequest value) => value.writeToBuffer(),
      $0.DeleteSessionRightSideStateResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.SessionService')
abstract class SessionServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.SessionService';

  SessionServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.CreateSessionRequest, $0.CreateSessionResponse>(
            'CreateSession',
            createSession_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.CreateSessionRequest.fromBuffer(value),
            ($0.CreateSessionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateSessionRequest,
            $0.CreateSessionStreamFrame>(
        'CreateSessionStream',
        createSessionStream_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.CreateSessionRequest.fromBuffer(value),
        ($0.CreateSessionStreamFrame value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ListSessionsRequest, $0.ListSessionsResponse>(
            'ListSessions',
            listSessions_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListSessionsRequest.fromBuffer(value),
            ($0.ListSessionsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetSessionSnapshotRequest,
            $0.GetSessionSnapshotResponse>(
        'GetSessionSnapshot',
        getSessionSnapshot_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetSessionSnapshotRequest.fromBuffer(value),
        ($0.GetSessionSnapshotResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ClearSessionRecapRequest,
            $0.ClearSessionRecapResponse>(
        'ClearSessionRecap',
        clearSessionRecap_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ClearSessionRecapRequest.fromBuffer(value),
        ($0.ClearSessionRecapResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RefreshSessionRecapRequest,
            $0.RefreshSessionRecapResponse>(
        'RefreshSessionRecap',
        refreshSessionRecap_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RefreshSessionRecapRequest.fromBuffer(value),
        ($0.RefreshSessionRecapResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RegenerateSessionTitleRequest,
            $0.RegenerateSessionTitleResponse>(
        'RegenerateSessionTitle',
        regenerateSessionTitle_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RegenerateSessionTitleRequest.fromBuffer(value),
        ($0.RegenerateSessionTitleResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SuggestSessionTagsRequest,
            $0.SuggestSessionTagsResponse>(
        'SuggestSessionTags',
        suggestSessionTags_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SuggestSessionTagsRequest.fromBuffer(value),
        ($0.SuggestSessionTagsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListSessionMessagesRequest,
            $0.ListSessionMessagesResponse>(
        'ListSessionMessages',
        listSessionMessages_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListSessionMessagesRequest.fromBuffer(value),
        ($0.ListSessionMessagesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PreviewArchiveSessionRequest,
            $0.PreviewArchiveSessionResponse>(
        'PreviewArchiveSession',
        previewArchiveSession_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.PreviewArchiveSessionRequest.fromBuffer(value),
        ($0.PreviewArchiveSessionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ArchiveSessionRequest,
            $0.ArchiveSessionResponse>(
        'ArchiveSession',
        archiveSession_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ArchiveSessionRequest.fromBuffer(value),
        ($0.ArchiveSessionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UnarchiveSessionRequest,
            $0.UnarchiveSessionResponse>(
        'UnarchiveSession',
        unarchiveSession_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UnarchiveSessionRequest.fromBuffer(value),
        ($0.UnarchiveSessionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetSessionArchiveSnapshotRequest,
            $0.GetSessionArchiveSnapshotResponse>(
        'GetSessionArchiveSnapshot',
        getSessionArchiveSnapshot_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetSessionArchiveSnapshotRequest.fromBuffer(value),
        ($0.GetSessionArchiveSnapshotResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReclaimArchivedWorktreeRequest,
            $0.ReclaimArchivedWorktreeResponse>(
        'ReclaimArchivedWorktree',
        reclaimArchivedWorktree_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReclaimArchivedWorktreeRequest.fromBuffer(value),
        ($0.ReclaimArchivedWorktreeResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.DeleteSessionRequest, $0.DeleteSessionResponse>(
            'DeleteSession',
            deleteSession_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.DeleteSessionRequest.fromBuffer(value),
            ($0.DeleteSessionResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.WatchSessionRequest, $0.SessionServerFrame>(
            'WatchSession',
            watchSession_Pre,
            false,
            true,
            ($core.List<$core.int> value) =>
                $0.WatchSessionRequest.fromBuffer(value),
            ($0.SessionServerFrame value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SendSessionCommandRequest,
            $0.SendSessionCommandResponse>(
        'SendSessionCommand',
        sendSessionCommand_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SendSessionCommandRequest.fromBuffer(value),
        ($0.SendSessionCommandResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetSessionCommandResultRequest,
            $0.GetSessionCommandResultResponse>(
        'GetSessionCommandResult',
        getSessionCommandResult_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetSessionCommandResultRequest.fromBuffer(value),
        ($0.GetSessionCommandResultResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateSessionMetadataRequest,
            $0.UpdateSessionMetadataResponse>(
        'UpdateSessionMetadata',
        updateSessionMetadata_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateSessionMetadataRequest.fromBuffer(value),
        ($0.UpdateSessionMetadataResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListTagDefinitionsRequest,
            $0.ListTagDefinitionsResponse>(
        'ListTagDefinitions',
        listTagDefinitions_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListTagDefinitionsRequest.fromBuffer(value),
        ($0.ListTagDefinitionsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertTagDefinitionRequest,
            $0.UpsertTagDefinitionResponse>(
        'UpsertTagDefinition',
        upsertTagDefinition_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpsertTagDefinitionRequest.fromBuffer(value),
        ($0.UpsertTagDefinitionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteTagDefinitionRequest,
            $0.DeleteTagDefinitionResponse>(
        'DeleteTagDefinition',
        deleteTagDefinition_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteTagDefinitionRequest.fromBuffer(value),
        ($0.DeleteTagDefinitionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BatchDeleteTagDefinitionsRequest,
            $0.BatchDeleteTagDefinitionsResponse>(
        'BatchDeleteTagDefinitions',
        batchDeleteTagDefinitions_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BatchDeleteTagDefinitionsRequest.fromBuffer(value),
        ($0.BatchDeleteTagDefinitionsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MergeTagDefinitionsRequest,
            $0.MergeTagDefinitionsResponse>(
        'MergeTagDefinitions',
        mergeTagDefinitions_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.MergeTagDefinitionsRequest.fromBuffer(value),
        ($0.MergeTagDefinitionsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BatchUpdateSessionTagsRequest,
            $0.BatchUpdateSessionTagsResponse>(
        'BatchUpdateSessionTags',
        batchUpdateSessionTags_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BatchUpdateSessionTagsRequest.fromBuffer(value),
        ($0.BatchUpdateSessionTagsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListSessionForkPointsRequest,
            $0.ListSessionForkPointsResponse>(
        'ListSessionForkPoints',
        listSessionForkPoints_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListSessionForkPointsRequest.fromBuffer(value),
        ($0.ListSessionForkPointsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ForkSessionRequest, $0.ForkSessionResponse>(
            'ForkSession',
            forkSession_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ForkSessionRequest.fromBuffer(value),
            ($0.ForkSessionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RollbackSessionRequest,
            $0.RollbackSessionResponse>(
        'RollbackSession',
        rollbackSession_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RollbackSessionRequest.fromBuffer(value),
        ($0.RollbackSessionResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.RedoSessionRequest, $0.RedoSessionResponse>(
            'RedoSession',
            redoSession_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.RedoSessionRequest.fromBuffer(value),
            ($0.RedoSessionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListTurnCheckpointsRequest,
            $0.ListTurnCheckpointsResponse>(
        'ListTurnCheckpoints',
        listTurnCheckpoints_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListTurnCheckpointsRequest.fromBuffer(value),
        ($0.ListTurnCheckpointsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetTurnCheckpointDiffRequest,
            $0.GetTurnCheckpointDiffResponse>(
        'GetTurnCheckpointDiff',
        getTurnCheckpointDiff_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetTurnCheckpointDiffRequest.fromBuffer(value),
        ($0.GetTurnCheckpointDiffResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PrepareContinuationRequest,
            $0.PrepareContinuationResponse>(
        'PrepareContinuation',
        prepareContinuation_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.PrepareContinuationRequest.fromBuffer(value),
        ($0.PrepareContinuationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReadContinuationPreviewRequest,
            $0.ReadContinuationPreviewResponse>(
        'ReadContinuationPreview',
        readContinuationPreview_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReadContinuationPreviewRequest.fromBuffer(value),
        ($0.ReadContinuationPreviewResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GenerateContinuationSummaryRequest,
            $0.ContinuationSummaryFrame>(
        'GenerateContinuationSummary',
        generateContinuationSummary_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.GenerateContinuationSummaryRequest.fromBuffer(value),
        ($0.ContinuationSummaryFrame value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CommitContinuationRequest,
            $0.CommitContinuationResponse>(
        'CommitContinuation',
        commitContinuation_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CommitContinuationRequest.fromBuffer(value),
        ($0.CommitContinuationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetContinuationRequest,
            $0.GetContinuationResponse>(
        'GetContinuation',
        getContinuation_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetContinuationRequest.fromBuffer(value),
        ($0.GetContinuationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CancelContinuationRequest,
            $0.CancelContinuationResponse>(
        'CancelContinuation',
        cancelContinuation_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CancelContinuationRequest.fromBuffer(value),
        ($0.CancelContinuationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetComposerDraftRequest,
            $0.GetComposerDraftResponse>(
        'GetComposerDraft',
        getComposerDraft_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetComposerDraftRequest.fromBuffer(value),
        ($0.GetComposerDraftResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertComposerDraftRequest,
            $0.UpsertComposerDraftResponse>(
        'UpsertComposerDraft',
        upsertComposerDraft_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpsertComposerDraftRequest.fromBuffer(value),
        ($0.UpsertComposerDraftResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteComposerDraftRequest,
            $0.DeleteComposerDraftResponse>(
        'DeleteComposerDraft',
        deleteComposerDraft_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteComposerDraftRequest.fromBuffer(value),
        ($0.DeleteComposerDraftResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetSessionRightSideStateRequest,
            $0.GetSessionRightSideStateResponse>(
        'GetSessionRightSideState',
        getSessionRightSideState_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetSessionRightSideStateRequest.fromBuffer(value),
        ($0.GetSessionRightSideStateResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertSessionRightSideStateRequest,
            $0.UpsertSessionRightSideStateResponse>(
        'UpsertSessionRightSideState',
        upsertSessionRightSideState_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpsertSessionRightSideStateRequest.fromBuffer(value),
        ($0.UpsertSessionRightSideStateResponse value) =>
            value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteSessionRightSideStateRequest,
            $0.DeleteSessionRightSideStateResponse>(
        'DeleteSessionRightSideState',
        deleteSessionRightSideState_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteSessionRightSideStateRequest.fromBuffer(value),
        ($0.DeleteSessionRightSideStateResponse value) =>
            value.writeToBuffer()));
  }

  $async.Future<$0.CreateSessionResponse> createSession_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateSessionRequest> $request) async {
    return createSession($call, await $request);
  }

  $async.Future<$0.CreateSessionResponse> createSession(
      $grpc.ServiceCall call, $0.CreateSessionRequest request);

  $async.Stream<$0.CreateSessionStreamFrame> createSessionStream_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateSessionRequest> $request) async* {
    yield* createSessionStream($call, await $request);
  }

  $async.Stream<$0.CreateSessionStreamFrame> createSessionStream(
      $grpc.ServiceCall call, $0.CreateSessionRequest request);

  $async.Future<$0.ListSessionsResponse> listSessions_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListSessionsRequest> $request) async {
    return listSessions($call, await $request);
  }

  $async.Future<$0.ListSessionsResponse> listSessions(
      $grpc.ServiceCall call, $0.ListSessionsRequest request);

  $async.Future<$0.GetSessionSnapshotResponse> getSessionSnapshot_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetSessionSnapshotRequest> $request) async {
    return getSessionSnapshot($call, await $request);
  }

  $async.Future<$0.GetSessionSnapshotResponse> getSessionSnapshot(
      $grpc.ServiceCall call, $0.GetSessionSnapshotRequest request);

  $async.Future<$0.ClearSessionRecapResponse> clearSessionRecap_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ClearSessionRecapRequest> $request) async {
    return clearSessionRecap($call, await $request);
  }

  $async.Future<$0.ClearSessionRecapResponse> clearSessionRecap(
      $grpc.ServiceCall call, $0.ClearSessionRecapRequest request);

  $async.Future<$0.RefreshSessionRecapResponse> refreshSessionRecap_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RefreshSessionRecapRequest> $request) async {
    return refreshSessionRecap($call, await $request);
  }

  $async.Future<$0.RefreshSessionRecapResponse> refreshSessionRecap(
      $grpc.ServiceCall call, $0.RefreshSessionRecapRequest request);

  $async.Future<$0.RegenerateSessionTitleResponse> regenerateSessionTitle_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RegenerateSessionTitleRequest> $request) async {
    return regenerateSessionTitle($call, await $request);
  }

  $async.Future<$0.RegenerateSessionTitleResponse> regenerateSessionTitle(
      $grpc.ServiceCall call, $0.RegenerateSessionTitleRequest request);

  $async.Future<$0.SuggestSessionTagsResponse> suggestSessionTags_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SuggestSessionTagsRequest> $request) async {
    return suggestSessionTags($call, await $request);
  }

  $async.Future<$0.SuggestSessionTagsResponse> suggestSessionTags(
      $grpc.ServiceCall call, $0.SuggestSessionTagsRequest request);

  $async.Future<$0.ListSessionMessagesResponse> listSessionMessages_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListSessionMessagesRequest> $request) async {
    return listSessionMessages($call, await $request);
  }

  $async.Future<$0.ListSessionMessagesResponse> listSessionMessages(
      $grpc.ServiceCall call, $0.ListSessionMessagesRequest request);

  $async.Future<$0.PreviewArchiveSessionResponse> previewArchiveSession_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.PreviewArchiveSessionRequest> $request) async {
    return previewArchiveSession($call, await $request);
  }

  $async.Future<$0.PreviewArchiveSessionResponse> previewArchiveSession(
      $grpc.ServiceCall call, $0.PreviewArchiveSessionRequest request);

  $async.Future<$0.ArchiveSessionResponse> archiveSession_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ArchiveSessionRequest> $request) async {
    return archiveSession($call, await $request);
  }

  $async.Future<$0.ArchiveSessionResponse> archiveSession(
      $grpc.ServiceCall call, $0.ArchiveSessionRequest request);

  $async.Future<$0.UnarchiveSessionResponse> unarchiveSession_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UnarchiveSessionRequest> $request) async {
    return unarchiveSession($call, await $request);
  }

  $async.Future<$0.UnarchiveSessionResponse> unarchiveSession(
      $grpc.ServiceCall call, $0.UnarchiveSessionRequest request);

  $async.Future<$0.GetSessionArchiveSnapshotResponse>
      getSessionArchiveSnapshot_Pre($grpc.ServiceCall $call,
          $async.Future<$0.GetSessionArchiveSnapshotRequest> $request) async {
    return getSessionArchiveSnapshot($call, await $request);
  }

  $async.Future<$0.GetSessionArchiveSnapshotResponse> getSessionArchiveSnapshot(
      $grpc.ServiceCall call, $0.GetSessionArchiveSnapshotRequest request);

  $async.Future<$0.ReclaimArchivedWorktreeResponse> reclaimArchivedWorktree_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReclaimArchivedWorktreeRequest> $request) async {
    return reclaimArchivedWorktree($call, await $request);
  }

  $async.Future<$0.ReclaimArchivedWorktreeResponse> reclaimArchivedWorktree(
      $grpc.ServiceCall call, $0.ReclaimArchivedWorktreeRequest request);

  $async.Future<$0.DeleteSessionResponse> deleteSession_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteSessionRequest> $request) async {
    return deleteSession($call, await $request);
  }

  $async.Future<$0.DeleteSessionResponse> deleteSession(
      $grpc.ServiceCall call, $0.DeleteSessionRequest request);

  $async.Stream<$0.SessionServerFrame> watchSession_Pre($grpc.ServiceCall $call,
      $async.Future<$0.WatchSessionRequest> $request) async* {
    yield* watchSession($call, await $request);
  }

  $async.Stream<$0.SessionServerFrame> watchSession(
      $grpc.ServiceCall call, $0.WatchSessionRequest request);

  $async.Future<$0.SendSessionCommandResponse> sendSessionCommand_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SendSessionCommandRequest> $request) async {
    return sendSessionCommand($call, await $request);
  }

  $async.Future<$0.SendSessionCommandResponse> sendSessionCommand(
      $grpc.ServiceCall call, $0.SendSessionCommandRequest request);

  $async.Future<$0.GetSessionCommandResultResponse> getSessionCommandResult_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetSessionCommandResultRequest> $request) async {
    return getSessionCommandResult($call, await $request);
  }

  $async.Future<$0.GetSessionCommandResultResponse> getSessionCommandResult(
      $grpc.ServiceCall call, $0.GetSessionCommandResultRequest request);

  $async.Future<$0.UpdateSessionMetadataResponse> updateSessionMetadata_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateSessionMetadataRequest> $request) async {
    return updateSessionMetadata($call, await $request);
  }

  $async.Future<$0.UpdateSessionMetadataResponse> updateSessionMetadata(
      $grpc.ServiceCall call, $0.UpdateSessionMetadataRequest request);

  $async.Future<$0.ListTagDefinitionsResponse> listTagDefinitions_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListTagDefinitionsRequest> $request) async {
    return listTagDefinitions($call, await $request);
  }

  $async.Future<$0.ListTagDefinitionsResponse> listTagDefinitions(
      $grpc.ServiceCall call, $0.ListTagDefinitionsRequest request);

  $async.Future<$0.UpsertTagDefinitionResponse> upsertTagDefinition_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpsertTagDefinitionRequest> $request) async {
    return upsertTagDefinition($call, await $request);
  }

  $async.Future<$0.UpsertTagDefinitionResponse> upsertTagDefinition(
      $grpc.ServiceCall call, $0.UpsertTagDefinitionRequest request);

  $async.Future<$0.DeleteTagDefinitionResponse> deleteTagDefinition_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteTagDefinitionRequest> $request) async {
    return deleteTagDefinition($call, await $request);
  }

  $async.Future<$0.DeleteTagDefinitionResponse> deleteTagDefinition(
      $grpc.ServiceCall call, $0.DeleteTagDefinitionRequest request);

  $async.Future<$0.BatchDeleteTagDefinitionsResponse>
      batchDeleteTagDefinitions_Pre($grpc.ServiceCall $call,
          $async.Future<$0.BatchDeleteTagDefinitionsRequest> $request) async {
    return batchDeleteTagDefinitions($call, await $request);
  }

  $async.Future<$0.BatchDeleteTagDefinitionsResponse> batchDeleteTagDefinitions(
      $grpc.ServiceCall call, $0.BatchDeleteTagDefinitionsRequest request);

  $async.Future<$0.MergeTagDefinitionsResponse> mergeTagDefinitions_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.MergeTagDefinitionsRequest> $request) async {
    return mergeTagDefinitions($call, await $request);
  }

  $async.Future<$0.MergeTagDefinitionsResponse> mergeTagDefinitions(
      $grpc.ServiceCall call, $0.MergeTagDefinitionsRequest request);

  $async.Future<$0.BatchUpdateSessionTagsResponse> batchUpdateSessionTags_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.BatchUpdateSessionTagsRequest> $request) async {
    return batchUpdateSessionTags($call, await $request);
  }

  $async.Future<$0.BatchUpdateSessionTagsResponse> batchUpdateSessionTags(
      $grpc.ServiceCall call, $0.BatchUpdateSessionTagsRequest request);

  $async.Future<$0.ListSessionForkPointsResponse> listSessionForkPoints_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListSessionForkPointsRequest> $request) async {
    return listSessionForkPoints($call, await $request);
  }

  $async.Future<$0.ListSessionForkPointsResponse> listSessionForkPoints(
      $grpc.ServiceCall call, $0.ListSessionForkPointsRequest request);

  $async.Future<$0.ForkSessionResponse> forkSession_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ForkSessionRequest> $request) async {
    return forkSession($call, await $request);
  }

  $async.Future<$0.ForkSessionResponse> forkSession(
      $grpc.ServiceCall call, $0.ForkSessionRequest request);

  $async.Future<$0.RollbackSessionResponse> rollbackSession_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RollbackSessionRequest> $request) async {
    return rollbackSession($call, await $request);
  }

  $async.Future<$0.RollbackSessionResponse> rollbackSession(
      $grpc.ServiceCall call, $0.RollbackSessionRequest request);

  $async.Future<$0.RedoSessionResponse> redoSession_Pre($grpc.ServiceCall $call,
      $async.Future<$0.RedoSessionRequest> $request) async {
    return redoSession($call, await $request);
  }

  $async.Future<$0.RedoSessionResponse> redoSession(
      $grpc.ServiceCall call, $0.RedoSessionRequest request);

  $async.Future<$0.ListTurnCheckpointsResponse> listTurnCheckpoints_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListTurnCheckpointsRequest> $request) async {
    return listTurnCheckpoints($call, await $request);
  }

  $async.Future<$0.ListTurnCheckpointsResponse> listTurnCheckpoints(
      $grpc.ServiceCall call, $0.ListTurnCheckpointsRequest request);

  $async.Future<$0.GetTurnCheckpointDiffResponse> getTurnCheckpointDiff_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetTurnCheckpointDiffRequest> $request) async {
    return getTurnCheckpointDiff($call, await $request);
  }

  $async.Future<$0.GetTurnCheckpointDiffResponse> getTurnCheckpointDiff(
      $grpc.ServiceCall call, $0.GetTurnCheckpointDiffRequest request);

  $async.Future<$0.PrepareContinuationResponse> prepareContinuation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.PrepareContinuationRequest> $request) async {
    return prepareContinuation($call, await $request);
  }

  $async.Future<$0.PrepareContinuationResponse> prepareContinuation(
      $grpc.ServiceCall call, $0.PrepareContinuationRequest request);

  $async.Future<$0.ReadContinuationPreviewResponse> readContinuationPreview_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReadContinuationPreviewRequest> $request) async {
    return readContinuationPreview($call, await $request);
  }

  $async.Future<$0.ReadContinuationPreviewResponse> readContinuationPreview(
      $grpc.ServiceCall call, $0.ReadContinuationPreviewRequest request);

  $async.Stream<$0.ContinuationSummaryFrame> generateContinuationSummary_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GenerateContinuationSummaryRequest> $request) async* {
    yield* generateContinuationSummary($call, await $request);
  }

  $async.Stream<$0.ContinuationSummaryFrame> generateContinuationSummary(
      $grpc.ServiceCall call, $0.GenerateContinuationSummaryRequest request);

  $async.Future<$0.CommitContinuationResponse> commitContinuation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CommitContinuationRequest> $request) async {
    return commitContinuation($call, await $request);
  }

  $async.Future<$0.CommitContinuationResponse> commitContinuation(
      $grpc.ServiceCall call, $0.CommitContinuationRequest request);

  $async.Future<$0.GetContinuationResponse> getContinuation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetContinuationRequest> $request) async {
    return getContinuation($call, await $request);
  }

  $async.Future<$0.GetContinuationResponse> getContinuation(
      $grpc.ServiceCall call, $0.GetContinuationRequest request);

  $async.Future<$0.CancelContinuationResponse> cancelContinuation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CancelContinuationRequest> $request) async {
    return cancelContinuation($call, await $request);
  }

  $async.Future<$0.CancelContinuationResponse> cancelContinuation(
      $grpc.ServiceCall call, $0.CancelContinuationRequest request);

  $async.Future<$0.GetComposerDraftResponse> getComposerDraft_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetComposerDraftRequest> $request) async {
    return getComposerDraft($call, await $request);
  }

  $async.Future<$0.GetComposerDraftResponse> getComposerDraft(
      $grpc.ServiceCall call, $0.GetComposerDraftRequest request);

  $async.Future<$0.UpsertComposerDraftResponse> upsertComposerDraft_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpsertComposerDraftRequest> $request) async {
    return upsertComposerDraft($call, await $request);
  }

  $async.Future<$0.UpsertComposerDraftResponse> upsertComposerDraft(
      $grpc.ServiceCall call, $0.UpsertComposerDraftRequest request);

  $async.Future<$0.DeleteComposerDraftResponse> deleteComposerDraft_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteComposerDraftRequest> $request) async {
    return deleteComposerDraft($call, await $request);
  }

  $async.Future<$0.DeleteComposerDraftResponse> deleteComposerDraft(
      $grpc.ServiceCall call, $0.DeleteComposerDraftRequest request);

  $async.Future<$0.GetSessionRightSideStateResponse>
      getSessionRightSideState_Pre($grpc.ServiceCall $call,
          $async.Future<$0.GetSessionRightSideStateRequest> $request) async {
    return getSessionRightSideState($call, await $request);
  }

  $async.Future<$0.GetSessionRightSideStateResponse> getSessionRightSideState(
      $grpc.ServiceCall call, $0.GetSessionRightSideStateRequest request);

  $async.Future<$0.UpsertSessionRightSideStateResponse>
      upsertSessionRightSideState_Pre($grpc.ServiceCall $call,
          $async.Future<$0.UpsertSessionRightSideStateRequest> $request) async {
    return upsertSessionRightSideState($call, await $request);
  }

  $async.Future<$0.UpsertSessionRightSideStateResponse>
      upsertSessionRightSideState($grpc.ServiceCall call,
          $0.UpsertSessionRightSideStateRequest request);

  $async.Future<$0.DeleteSessionRightSideStateResponse>
      deleteSessionRightSideState_Pre($grpc.ServiceCall $call,
          $async.Future<$0.DeleteSessionRightSideStateRequest> $request) async {
    return deleteSessionRightSideState($call, await $request);
  }

  $async.Future<$0.DeleteSessionRightSideStateResponse>
      deleteSessionRightSideState($grpc.ServiceCall call,
          $0.DeleteSessionRightSideStateRequest request);
}
