// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/artifact.proto.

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

import 'artifact.pb.dart' as $0;

export 'artifact.pb.dart';

/// ArtifactService manages persistent content-addressed artifacts, version history,
/// E2EE chunked blob transfer, unified comment threads, and open artifact type catalogs.
@$pb.GrpcServiceName('verdor.core.v1.ArtifactService')
class ArtifactServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ArtifactServiceClient(super.channel, {super.options, super.interceptors});

  /// Listing, inspection, version history, and authoritative content diff.
  $grpc.ResponseFuture<$0.ListArtifactsResponse> listArtifacts(
    $0.ListArtifactsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listArtifacts, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetArtifactResponse> getArtifact(
    $0.GetArtifactRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getArtifact, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListArtifactVersionsResponse> listArtifactVersions(
    $0.ListArtifactVersionsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listArtifactVersions, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetArtifactVersionResponse> getArtifactVersion(
    $0.GetArtifactVersionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getArtifactVersion, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetArtifactDiffResponse> getArtifactDiff(
    $0.GetArtifactDiffRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getArtifactDiff, request, options: options);
  }

  /// Dual-runtime (gRPC + Connect HTTP/1.1) chunked blob transfer and mutations.
  $grpc.ResponseFuture<$0.UploadArtifactBlobChunkResponse>
      uploadArtifactBlobChunk(
    $0.UploadArtifactBlobChunkRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$uploadArtifactBlobChunk, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.AbortArtifactBlobUploadResponse>
      abortArtifactBlobUpload(
    $0.AbortArtifactBlobUploadRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$abortArtifactBlobUpload, request,
        options: options);
  }

  $grpc.ResponseStream<$0.PullArtifactBlobResponse> pullArtifactBlob(
    $0.PullArtifactBlobRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$pullArtifactBlob, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.CreateArtifactResponse> createArtifact(
    $0.CreateArtifactRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createArtifact, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateArtifactResponse> updateArtifact(
    $0.UpdateArtifactRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateArtifact, request, options: options);
  }

  $grpc.ResponseFuture<$0.RestoreArtifactVersionResponse>
      restoreArtifactVersion(
    $0.RestoreArtifactVersionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$restoreArtifactVersion, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.RenameArtifactResponse> renameArtifact(
    $0.RenameArtifactRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$renameArtifact, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteArtifactResponse> deleteArtifact(
    $0.DeleteArtifactRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteArtifact, request, options: options);
  }

  $grpc.ResponseFuture<$0.RestoreDeletedArtifactResponse>
      restoreDeletedArtifact(
    $0.RestoreDeletedArtifactRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$restoreDeletedArtifact, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.EraseArtifactResponse> eraseArtifact(
    $0.EraseArtifactRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$eraseArtifact, request, options: options);
  }

  $grpc.ResponseFuture<$0.PurgeExpiredArtifactsResponse> purgeExpiredArtifacts(
    $0.PurgeExpiredArtifactsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$purgeExpiredArtifacts, request, options: options);
  }

  /// Cross-device read watermark and real-time event stream.
  $grpc.ResponseFuture<$0.MarkArtifactSeenResponse> markArtifactSeen(
    $0.MarkArtifactSeenRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$markArtifactSeen, request, options: options);
  }

  $grpc.ResponseStream<$0.WatchArtifactEventsResponse> watchArtifactEvents(
    $0.WatchArtifactEventsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$watchArtifactEvents, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// Unified persistent comment threads (shared by Artifacts and workspace Markdown files).
  $grpc.ResponseFuture<$0.ListCommentThreadsResponse> listCommentThreads(
    $0.ListCommentThreadsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listCommentThreads, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreateCommentThreadResponse> createCommentThread(
    $0.CreateCommentThreadRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createCommentThread, request, options: options);
  }

  $grpc.ResponseFuture<$0.ReplyCommentThreadResponse> replyCommentThread(
    $0.ReplyCommentThreadRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$replyCommentThread, request, options: options);
  }

  $grpc.ResponseFuture<$0.SetCommentThreadResolvedResponse>
      setCommentThreadResolved(
    $0.SetCommentThreadResolvedRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setCommentThreadResolved, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.DeleteCommentThreadResponse> deleteCommentThread(
    $0.DeleteCommentThreadRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteCommentThread, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteUnsentCommentResponse> deleteUnsentComment(
    $0.DeleteUnsentCommentRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteUnsentComment, request, options: options);
  }

  $grpc.ResponseFuture<$0.MarkCommentsSentResponse> markCommentsSent(
    $0.MarkCommentsSentRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$markCommentsSent, request, options: options);
  }

  /// Built-in and open plugin artifact type catalog and progressive-disclosure guidance.
  $grpc.ResponseFuture<$0.ListArtifactTypesResponse> listArtifactTypes(
    $0.ListArtifactTypesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listArtifactTypes, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetArtifactTypeGuidanceResponse>
      getArtifactTypeGuidance(
    $0.GetArtifactTypeGuidanceRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getArtifactTypeGuidance, request,
        options: options);
  }

  // method descriptors

  static final _$listArtifacts =
      $grpc.ClientMethod<$0.ListArtifactsRequest, $0.ListArtifactsResponse>(
          '/verdor.core.v1.ArtifactService/ListArtifacts',
          ($0.ListArtifactsRequest value) => value.writeToBuffer(),
          $0.ListArtifactsResponse.fromBuffer);
  static final _$getArtifact =
      $grpc.ClientMethod<$0.GetArtifactRequest, $0.GetArtifactResponse>(
          '/verdor.core.v1.ArtifactService/GetArtifact',
          ($0.GetArtifactRequest value) => value.writeToBuffer(),
          $0.GetArtifactResponse.fromBuffer);
  static final _$listArtifactVersions = $grpc.ClientMethod<
          $0.ListArtifactVersionsRequest, $0.ListArtifactVersionsResponse>(
      '/verdor.core.v1.ArtifactService/ListArtifactVersions',
      ($0.ListArtifactVersionsRequest value) => value.writeToBuffer(),
      $0.ListArtifactVersionsResponse.fromBuffer);
  static final _$getArtifactVersion = $grpc.ClientMethod<
          $0.GetArtifactVersionRequest, $0.GetArtifactVersionResponse>(
      '/verdor.core.v1.ArtifactService/GetArtifactVersion',
      ($0.GetArtifactVersionRequest value) => value.writeToBuffer(),
      $0.GetArtifactVersionResponse.fromBuffer);
  static final _$getArtifactDiff =
      $grpc.ClientMethod<$0.GetArtifactDiffRequest, $0.GetArtifactDiffResponse>(
          '/verdor.core.v1.ArtifactService/GetArtifactDiff',
          ($0.GetArtifactDiffRequest value) => value.writeToBuffer(),
          $0.GetArtifactDiffResponse.fromBuffer);
  static final _$uploadArtifactBlobChunk = $grpc.ClientMethod<
          $0.UploadArtifactBlobChunkRequest,
          $0.UploadArtifactBlobChunkResponse>(
      '/verdor.core.v1.ArtifactService/UploadArtifactBlobChunk',
      ($0.UploadArtifactBlobChunkRequest value) => value.writeToBuffer(),
      $0.UploadArtifactBlobChunkResponse.fromBuffer);
  static final _$abortArtifactBlobUpload = $grpc.ClientMethod<
          $0.AbortArtifactBlobUploadRequest,
          $0.AbortArtifactBlobUploadResponse>(
      '/verdor.core.v1.ArtifactService/AbortArtifactBlobUpload',
      ($0.AbortArtifactBlobUploadRequest value) => value.writeToBuffer(),
      $0.AbortArtifactBlobUploadResponse.fromBuffer);
  static final _$pullArtifactBlob = $grpc.ClientMethod<
          $0.PullArtifactBlobRequest, $0.PullArtifactBlobResponse>(
      '/verdor.core.v1.ArtifactService/PullArtifactBlob',
      ($0.PullArtifactBlobRequest value) => value.writeToBuffer(),
      $0.PullArtifactBlobResponse.fromBuffer);
  static final _$createArtifact =
      $grpc.ClientMethod<$0.CreateArtifactRequest, $0.CreateArtifactResponse>(
          '/verdor.core.v1.ArtifactService/CreateArtifact',
          ($0.CreateArtifactRequest value) => value.writeToBuffer(),
          $0.CreateArtifactResponse.fromBuffer);
  static final _$updateArtifact =
      $grpc.ClientMethod<$0.UpdateArtifactRequest, $0.UpdateArtifactResponse>(
          '/verdor.core.v1.ArtifactService/UpdateArtifact',
          ($0.UpdateArtifactRequest value) => value.writeToBuffer(),
          $0.UpdateArtifactResponse.fromBuffer);
  static final _$restoreArtifactVersion = $grpc.ClientMethod<
          $0.RestoreArtifactVersionRequest, $0.RestoreArtifactVersionResponse>(
      '/verdor.core.v1.ArtifactService/RestoreArtifactVersion',
      ($0.RestoreArtifactVersionRequest value) => value.writeToBuffer(),
      $0.RestoreArtifactVersionResponse.fromBuffer);
  static final _$renameArtifact =
      $grpc.ClientMethod<$0.RenameArtifactRequest, $0.RenameArtifactResponse>(
          '/verdor.core.v1.ArtifactService/RenameArtifact',
          ($0.RenameArtifactRequest value) => value.writeToBuffer(),
          $0.RenameArtifactResponse.fromBuffer);
  static final _$deleteArtifact =
      $grpc.ClientMethod<$0.DeleteArtifactRequest, $0.DeleteArtifactResponse>(
          '/verdor.core.v1.ArtifactService/DeleteArtifact',
          ($0.DeleteArtifactRequest value) => value.writeToBuffer(),
          $0.DeleteArtifactResponse.fromBuffer);
  static final _$restoreDeletedArtifact = $grpc.ClientMethod<
          $0.RestoreDeletedArtifactRequest, $0.RestoreDeletedArtifactResponse>(
      '/verdor.core.v1.ArtifactService/RestoreDeletedArtifact',
      ($0.RestoreDeletedArtifactRequest value) => value.writeToBuffer(),
      $0.RestoreDeletedArtifactResponse.fromBuffer);
  static final _$eraseArtifact =
      $grpc.ClientMethod<$0.EraseArtifactRequest, $0.EraseArtifactResponse>(
          '/verdor.core.v1.ArtifactService/EraseArtifact',
          ($0.EraseArtifactRequest value) => value.writeToBuffer(),
          $0.EraseArtifactResponse.fromBuffer);
  static final _$purgeExpiredArtifacts = $grpc.ClientMethod<
          $0.PurgeExpiredArtifactsRequest, $0.PurgeExpiredArtifactsResponse>(
      '/verdor.core.v1.ArtifactService/PurgeExpiredArtifacts',
      ($0.PurgeExpiredArtifactsRequest value) => value.writeToBuffer(),
      $0.PurgeExpiredArtifactsResponse.fromBuffer);
  static final _$markArtifactSeen = $grpc.ClientMethod<
          $0.MarkArtifactSeenRequest, $0.MarkArtifactSeenResponse>(
      '/verdor.core.v1.ArtifactService/MarkArtifactSeen',
      ($0.MarkArtifactSeenRequest value) => value.writeToBuffer(),
      $0.MarkArtifactSeenResponse.fromBuffer);
  static final _$watchArtifactEvents = $grpc.ClientMethod<
          $0.WatchArtifactEventsRequest, $0.WatchArtifactEventsResponse>(
      '/verdor.core.v1.ArtifactService/WatchArtifactEvents',
      ($0.WatchArtifactEventsRequest value) => value.writeToBuffer(),
      $0.WatchArtifactEventsResponse.fromBuffer);
  static final _$listCommentThreads = $grpc.ClientMethod<
          $0.ListCommentThreadsRequest, $0.ListCommentThreadsResponse>(
      '/verdor.core.v1.ArtifactService/ListCommentThreads',
      ($0.ListCommentThreadsRequest value) => value.writeToBuffer(),
      $0.ListCommentThreadsResponse.fromBuffer);
  static final _$createCommentThread = $grpc.ClientMethod<
          $0.CreateCommentThreadRequest, $0.CreateCommentThreadResponse>(
      '/verdor.core.v1.ArtifactService/CreateCommentThread',
      ($0.CreateCommentThreadRequest value) => value.writeToBuffer(),
      $0.CreateCommentThreadResponse.fromBuffer);
  static final _$replyCommentThread = $grpc.ClientMethod<
          $0.ReplyCommentThreadRequest, $0.ReplyCommentThreadResponse>(
      '/verdor.core.v1.ArtifactService/ReplyCommentThread',
      ($0.ReplyCommentThreadRequest value) => value.writeToBuffer(),
      $0.ReplyCommentThreadResponse.fromBuffer);
  static final _$setCommentThreadResolved = $grpc.ClientMethod<
          $0.SetCommentThreadResolvedRequest,
          $0.SetCommentThreadResolvedResponse>(
      '/verdor.core.v1.ArtifactService/SetCommentThreadResolved',
      ($0.SetCommentThreadResolvedRequest value) => value.writeToBuffer(),
      $0.SetCommentThreadResolvedResponse.fromBuffer);
  static final _$deleteCommentThread = $grpc.ClientMethod<
          $0.DeleteCommentThreadRequest, $0.DeleteCommentThreadResponse>(
      '/verdor.core.v1.ArtifactService/DeleteCommentThread',
      ($0.DeleteCommentThreadRequest value) => value.writeToBuffer(),
      $0.DeleteCommentThreadResponse.fromBuffer);
  static final _$deleteUnsentComment = $grpc.ClientMethod<
          $0.DeleteUnsentCommentRequest, $0.DeleteUnsentCommentResponse>(
      '/verdor.core.v1.ArtifactService/DeleteUnsentComment',
      ($0.DeleteUnsentCommentRequest value) => value.writeToBuffer(),
      $0.DeleteUnsentCommentResponse.fromBuffer);
  static final _$markCommentsSent = $grpc.ClientMethod<
          $0.MarkCommentsSentRequest, $0.MarkCommentsSentResponse>(
      '/verdor.core.v1.ArtifactService/MarkCommentsSent',
      ($0.MarkCommentsSentRequest value) => value.writeToBuffer(),
      $0.MarkCommentsSentResponse.fromBuffer);
  static final _$listArtifactTypes = $grpc.ClientMethod<
          $0.ListArtifactTypesRequest, $0.ListArtifactTypesResponse>(
      '/verdor.core.v1.ArtifactService/ListArtifactTypes',
      ($0.ListArtifactTypesRequest value) => value.writeToBuffer(),
      $0.ListArtifactTypesResponse.fromBuffer);
  static final _$getArtifactTypeGuidance = $grpc.ClientMethod<
          $0.GetArtifactTypeGuidanceRequest,
          $0.GetArtifactTypeGuidanceResponse>(
      '/verdor.core.v1.ArtifactService/GetArtifactTypeGuidance',
      ($0.GetArtifactTypeGuidanceRequest value) => value.writeToBuffer(),
      $0.GetArtifactTypeGuidanceResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.ArtifactService')
abstract class ArtifactServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.ArtifactService';

  ArtifactServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.ListArtifactsRequest, $0.ListArtifactsResponse>(
            'ListArtifacts',
            listArtifacts_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListArtifactsRequest.fromBuffer(value),
            ($0.ListArtifactsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.GetArtifactRequest, $0.GetArtifactResponse>(
            'GetArtifact',
            getArtifact_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetArtifactRequest.fromBuffer(value),
            ($0.GetArtifactResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListArtifactVersionsRequest,
            $0.ListArtifactVersionsResponse>(
        'ListArtifactVersions',
        listArtifactVersions_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListArtifactVersionsRequest.fromBuffer(value),
        ($0.ListArtifactVersionsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetArtifactVersionRequest,
            $0.GetArtifactVersionResponse>(
        'GetArtifactVersion',
        getArtifactVersion_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetArtifactVersionRequest.fromBuffer(value),
        ($0.GetArtifactVersionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetArtifactDiffRequest,
            $0.GetArtifactDiffResponse>(
        'GetArtifactDiff',
        getArtifactDiff_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetArtifactDiffRequest.fromBuffer(value),
        ($0.GetArtifactDiffResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UploadArtifactBlobChunkRequest,
            $0.UploadArtifactBlobChunkResponse>(
        'UploadArtifactBlobChunk',
        uploadArtifactBlobChunk_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UploadArtifactBlobChunkRequest.fromBuffer(value),
        ($0.UploadArtifactBlobChunkResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.AbortArtifactBlobUploadRequest,
            $0.AbortArtifactBlobUploadResponse>(
        'AbortArtifactBlobUpload',
        abortArtifactBlobUpload_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.AbortArtifactBlobUploadRequest.fromBuffer(value),
        ($0.AbortArtifactBlobUploadResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PullArtifactBlobRequest,
            $0.PullArtifactBlobResponse>(
        'PullArtifactBlob',
        pullArtifactBlob_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.PullArtifactBlobRequest.fromBuffer(value),
        ($0.PullArtifactBlobResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateArtifactRequest,
            $0.CreateArtifactResponse>(
        'CreateArtifact',
        createArtifact_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateArtifactRequest.fromBuffer(value),
        ($0.CreateArtifactResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateArtifactRequest,
            $0.UpdateArtifactResponse>(
        'UpdateArtifact',
        updateArtifact_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateArtifactRequest.fromBuffer(value),
        ($0.UpdateArtifactResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RestoreArtifactVersionRequest,
            $0.RestoreArtifactVersionResponse>(
        'RestoreArtifactVersion',
        restoreArtifactVersion_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RestoreArtifactVersionRequest.fromBuffer(value),
        ($0.RestoreArtifactVersionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RenameArtifactRequest,
            $0.RenameArtifactResponse>(
        'RenameArtifact',
        renameArtifact_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RenameArtifactRequest.fromBuffer(value),
        ($0.RenameArtifactResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteArtifactRequest,
            $0.DeleteArtifactResponse>(
        'DeleteArtifact',
        deleteArtifact_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteArtifactRequest.fromBuffer(value),
        ($0.DeleteArtifactResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RestoreDeletedArtifactRequest,
            $0.RestoreDeletedArtifactResponse>(
        'RestoreDeletedArtifact',
        restoreDeletedArtifact_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RestoreDeletedArtifactRequest.fromBuffer(value),
        ($0.RestoreDeletedArtifactResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.EraseArtifactRequest, $0.EraseArtifactResponse>(
            'EraseArtifact',
            eraseArtifact_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.EraseArtifactRequest.fromBuffer(value),
            ($0.EraseArtifactResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PurgeExpiredArtifactsRequest,
            $0.PurgeExpiredArtifactsResponse>(
        'PurgeExpiredArtifacts',
        purgeExpiredArtifacts_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.PurgeExpiredArtifactsRequest.fromBuffer(value),
        ($0.PurgeExpiredArtifactsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MarkArtifactSeenRequest,
            $0.MarkArtifactSeenResponse>(
        'MarkArtifactSeen',
        markArtifactSeen_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.MarkArtifactSeenRequest.fromBuffer(value),
        ($0.MarkArtifactSeenResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.WatchArtifactEventsRequest,
            $0.WatchArtifactEventsResponse>(
        'WatchArtifactEvents',
        watchArtifactEvents_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.WatchArtifactEventsRequest.fromBuffer(value),
        ($0.WatchArtifactEventsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListCommentThreadsRequest,
            $0.ListCommentThreadsResponse>(
        'ListCommentThreads',
        listCommentThreads_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListCommentThreadsRequest.fromBuffer(value),
        ($0.ListCommentThreadsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateCommentThreadRequest,
            $0.CreateCommentThreadResponse>(
        'CreateCommentThread',
        createCommentThread_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateCommentThreadRequest.fromBuffer(value),
        ($0.CreateCommentThreadResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReplyCommentThreadRequest,
            $0.ReplyCommentThreadResponse>(
        'ReplyCommentThread',
        replyCommentThread_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ReplyCommentThreadRequest.fromBuffer(value),
        ($0.ReplyCommentThreadResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetCommentThreadResolvedRequest,
            $0.SetCommentThreadResolvedResponse>(
        'SetCommentThreadResolved',
        setCommentThreadResolved_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetCommentThreadResolvedRequest.fromBuffer(value),
        ($0.SetCommentThreadResolvedResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteCommentThreadRequest,
            $0.DeleteCommentThreadResponse>(
        'DeleteCommentThread',
        deleteCommentThread_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteCommentThreadRequest.fromBuffer(value),
        ($0.DeleteCommentThreadResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteUnsentCommentRequest,
            $0.DeleteUnsentCommentResponse>(
        'DeleteUnsentComment',
        deleteUnsentComment_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteUnsentCommentRequest.fromBuffer(value),
        ($0.DeleteUnsentCommentResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MarkCommentsSentRequest,
            $0.MarkCommentsSentResponse>(
        'MarkCommentsSent',
        markCommentsSent_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.MarkCommentsSentRequest.fromBuffer(value),
        ($0.MarkCommentsSentResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListArtifactTypesRequest,
            $0.ListArtifactTypesResponse>(
        'ListArtifactTypes',
        listArtifactTypes_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListArtifactTypesRequest.fromBuffer(value),
        ($0.ListArtifactTypesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetArtifactTypeGuidanceRequest,
            $0.GetArtifactTypeGuidanceResponse>(
        'GetArtifactTypeGuidance',
        getArtifactTypeGuidance_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetArtifactTypeGuidanceRequest.fromBuffer(value),
        ($0.GetArtifactTypeGuidanceResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ListArtifactsResponse> listArtifacts_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListArtifactsRequest> $request) async {
    return listArtifacts($call, await $request);
  }

  $async.Future<$0.ListArtifactsResponse> listArtifacts(
      $grpc.ServiceCall call, $0.ListArtifactsRequest request);

  $async.Future<$0.GetArtifactResponse> getArtifact_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetArtifactRequest> $request) async {
    return getArtifact($call, await $request);
  }

  $async.Future<$0.GetArtifactResponse> getArtifact(
      $grpc.ServiceCall call, $0.GetArtifactRequest request);

  $async.Future<$0.ListArtifactVersionsResponse> listArtifactVersions_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListArtifactVersionsRequest> $request) async {
    return listArtifactVersions($call, await $request);
  }

  $async.Future<$0.ListArtifactVersionsResponse> listArtifactVersions(
      $grpc.ServiceCall call, $0.ListArtifactVersionsRequest request);

  $async.Future<$0.GetArtifactVersionResponse> getArtifactVersion_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetArtifactVersionRequest> $request) async {
    return getArtifactVersion($call, await $request);
  }

  $async.Future<$0.GetArtifactVersionResponse> getArtifactVersion(
      $grpc.ServiceCall call, $0.GetArtifactVersionRequest request);

  $async.Future<$0.GetArtifactDiffResponse> getArtifactDiff_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetArtifactDiffRequest> $request) async {
    return getArtifactDiff($call, await $request);
  }

  $async.Future<$0.GetArtifactDiffResponse> getArtifactDiff(
      $grpc.ServiceCall call, $0.GetArtifactDiffRequest request);

  $async.Future<$0.UploadArtifactBlobChunkResponse> uploadArtifactBlobChunk_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UploadArtifactBlobChunkRequest> $request) async {
    return uploadArtifactBlobChunk($call, await $request);
  }

  $async.Future<$0.UploadArtifactBlobChunkResponse> uploadArtifactBlobChunk(
      $grpc.ServiceCall call, $0.UploadArtifactBlobChunkRequest request);

  $async.Future<$0.AbortArtifactBlobUploadResponse> abortArtifactBlobUpload_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.AbortArtifactBlobUploadRequest> $request) async {
    return abortArtifactBlobUpload($call, await $request);
  }

  $async.Future<$0.AbortArtifactBlobUploadResponse> abortArtifactBlobUpload(
      $grpc.ServiceCall call, $0.AbortArtifactBlobUploadRequest request);

  $async.Stream<$0.PullArtifactBlobResponse> pullArtifactBlob_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.PullArtifactBlobRequest> $request) async* {
    yield* pullArtifactBlob($call, await $request);
  }

  $async.Stream<$0.PullArtifactBlobResponse> pullArtifactBlob(
      $grpc.ServiceCall call, $0.PullArtifactBlobRequest request);

  $async.Future<$0.CreateArtifactResponse> createArtifact_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateArtifactRequest> $request) async {
    return createArtifact($call, await $request);
  }

  $async.Future<$0.CreateArtifactResponse> createArtifact(
      $grpc.ServiceCall call, $0.CreateArtifactRequest request);

  $async.Future<$0.UpdateArtifactResponse> updateArtifact_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateArtifactRequest> $request) async {
    return updateArtifact($call, await $request);
  }

  $async.Future<$0.UpdateArtifactResponse> updateArtifact(
      $grpc.ServiceCall call, $0.UpdateArtifactRequest request);

  $async.Future<$0.RestoreArtifactVersionResponse> restoreArtifactVersion_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RestoreArtifactVersionRequest> $request) async {
    return restoreArtifactVersion($call, await $request);
  }

  $async.Future<$0.RestoreArtifactVersionResponse> restoreArtifactVersion(
      $grpc.ServiceCall call, $0.RestoreArtifactVersionRequest request);

  $async.Future<$0.RenameArtifactResponse> renameArtifact_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RenameArtifactRequest> $request) async {
    return renameArtifact($call, await $request);
  }

  $async.Future<$0.RenameArtifactResponse> renameArtifact(
      $grpc.ServiceCall call, $0.RenameArtifactRequest request);

  $async.Future<$0.DeleteArtifactResponse> deleteArtifact_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteArtifactRequest> $request) async {
    return deleteArtifact($call, await $request);
  }

  $async.Future<$0.DeleteArtifactResponse> deleteArtifact(
      $grpc.ServiceCall call, $0.DeleteArtifactRequest request);

  $async.Future<$0.RestoreDeletedArtifactResponse> restoreDeletedArtifact_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RestoreDeletedArtifactRequest> $request) async {
    return restoreDeletedArtifact($call, await $request);
  }

  $async.Future<$0.RestoreDeletedArtifactResponse> restoreDeletedArtifact(
      $grpc.ServiceCall call, $0.RestoreDeletedArtifactRequest request);

  $async.Future<$0.EraseArtifactResponse> eraseArtifact_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.EraseArtifactRequest> $request) async {
    return eraseArtifact($call, await $request);
  }

  $async.Future<$0.EraseArtifactResponse> eraseArtifact(
      $grpc.ServiceCall call, $0.EraseArtifactRequest request);

  $async.Future<$0.PurgeExpiredArtifactsResponse> purgeExpiredArtifacts_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.PurgeExpiredArtifactsRequest> $request) async {
    return purgeExpiredArtifacts($call, await $request);
  }

  $async.Future<$0.PurgeExpiredArtifactsResponse> purgeExpiredArtifacts(
      $grpc.ServiceCall call, $0.PurgeExpiredArtifactsRequest request);

  $async.Future<$0.MarkArtifactSeenResponse> markArtifactSeen_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.MarkArtifactSeenRequest> $request) async {
    return markArtifactSeen($call, await $request);
  }

  $async.Future<$0.MarkArtifactSeenResponse> markArtifactSeen(
      $grpc.ServiceCall call, $0.MarkArtifactSeenRequest request);

  $async.Stream<$0.WatchArtifactEventsResponse> watchArtifactEvents_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.WatchArtifactEventsRequest> $request) async* {
    yield* watchArtifactEvents($call, await $request);
  }

  $async.Stream<$0.WatchArtifactEventsResponse> watchArtifactEvents(
      $grpc.ServiceCall call, $0.WatchArtifactEventsRequest request);

  $async.Future<$0.ListCommentThreadsResponse> listCommentThreads_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListCommentThreadsRequest> $request) async {
    return listCommentThreads($call, await $request);
  }

  $async.Future<$0.ListCommentThreadsResponse> listCommentThreads(
      $grpc.ServiceCall call, $0.ListCommentThreadsRequest request);

  $async.Future<$0.CreateCommentThreadResponse> createCommentThread_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateCommentThreadRequest> $request) async {
    return createCommentThread($call, await $request);
  }

  $async.Future<$0.CreateCommentThreadResponse> createCommentThread(
      $grpc.ServiceCall call, $0.CreateCommentThreadRequest request);

  $async.Future<$0.ReplyCommentThreadResponse> replyCommentThread_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ReplyCommentThreadRequest> $request) async {
    return replyCommentThread($call, await $request);
  }

  $async.Future<$0.ReplyCommentThreadResponse> replyCommentThread(
      $grpc.ServiceCall call, $0.ReplyCommentThreadRequest request);

  $async.Future<$0.SetCommentThreadResolvedResponse>
      setCommentThreadResolved_Pre($grpc.ServiceCall $call,
          $async.Future<$0.SetCommentThreadResolvedRequest> $request) async {
    return setCommentThreadResolved($call, await $request);
  }

  $async.Future<$0.SetCommentThreadResolvedResponse> setCommentThreadResolved(
      $grpc.ServiceCall call, $0.SetCommentThreadResolvedRequest request);

  $async.Future<$0.DeleteCommentThreadResponse> deleteCommentThread_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteCommentThreadRequest> $request) async {
    return deleteCommentThread($call, await $request);
  }

  $async.Future<$0.DeleteCommentThreadResponse> deleteCommentThread(
      $grpc.ServiceCall call, $0.DeleteCommentThreadRequest request);

  $async.Future<$0.DeleteUnsentCommentResponse> deleteUnsentComment_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteUnsentCommentRequest> $request) async {
    return deleteUnsentComment($call, await $request);
  }

  $async.Future<$0.DeleteUnsentCommentResponse> deleteUnsentComment(
      $grpc.ServiceCall call, $0.DeleteUnsentCommentRequest request);

  $async.Future<$0.MarkCommentsSentResponse> markCommentsSent_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.MarkCommentsSentRequest> $request) async {
    return markCommentsSent($call, await $request);
  }

  $async.Future<$0.MarkCommentsSentResponse> markCommentsSent(
      $grpc.ServiceCall call, $0.MarkCommentsSentRequest request);

  $async.Future<$0.ListArtifactTypesResponse> listArtifactTypes_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListArtifactTypesRequest> $request) async {
    return listArtifactTypes($call, await $request);
  }

  $async.Future<$0.ListArtifactTypesResponse> listArtifactTypes(
      $grpc.ServiceCall call, $0.ListArtifactTypesRequest request);

  $async.Future<$0.GetArtifactTypeGuidanceResponse> getArtifactTypeGuidance_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetArtifactTypeGuidanceRequest> $request) async {
    return getArtifactTypeGuidance($call, await $request);
  }

  $async.Future<$0.GetArtifactTypeGuidanceResponse> getArtifactTypeGuidance(
      $grpc.ServiceCall call, $0.GetArtifactTypeGuidanceRequest request);
}
