// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/automation.proto.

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

import 'automation.pb.dart' as $0;

export 'automation.pb.dart';

/// AutomationService manages durable daemon-side scheduled, manual, Git branch, and webhook automations.
@$pb.GrpcServiceName('verdor.core.v1.AutomationService')
class AutomationServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  AutomationServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.ListAutomationsResponse> listAutomations(
    $0.ListAutomationsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listAutomations, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetAutomationResponse> getAutomation(
    $0.GetAutomationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getAutomation, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreateAutomationResponse> createAutomation(
    $0.CreateAutomationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createAutomation, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateAutomationResponse> updateAutomation(
    $0.UpdateAutomationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateAutomation, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteAutomationResponse> deleteAutomation(
    $0.DeleteAutomationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteAutomation, request, options: options);
  }

  $grpc.ResponseFuture<$0.PreviewAutomationScheduleResponse>
      previewAutomationSchedule(
    $0.PreviewAutomationScheduleRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$previewAutomationSchedule, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.RunAutomationResponse> runAutomation(
    $0.RunAutomationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$runAutomation, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListAutomationRunsResponse> listAutomationRuns(
    $0.ListAutomationRunsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listAutomationRuns, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetAutomationRunResponse> getAutomationRun(
    $0.GetAutomationRunRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getAutomationRun, request, options: options);
  }

  $grpc.ResponseFuture<$0.RotateAutomationWebhookSecretResponse>
      rotateAutomationWebhookSecret(
    $0.RotateAutomationWebhookSecretRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$rotateAutomationWebhookSecret, request,
        options: options);
  }

  // method descriptors

  static final _$listAutomations =
      $grpc.ClientMethod<$0.ListAutomationsRequest, $0.ListAutomationsResponse>(
          '/verdor.core.v1.AutomationService/ListAutomations',
          ($0.ListAutomationsRequest value) => value.writeToBuffer(),
          $0.ListAutomationsResponse.fromBuffer);
  static final _$getAutomation =
      $grpc.ClientMethod<$0.GetAutomationRequest, $0.GetAutomationResponse>(
          '/verdor.core.v1.AutomationService/GetAutomation',
          ($0.GetAutomationRequest value) => value.writeToBuffer(),
          $0.GetAutomationResponse.fromBuffer);
  static final _$createAutomation = $grpc.ClientMethod<
          $0.CreateAutomationRequest, $0.CreateAutomationResponse>(
      '/verdor.core.v1.AutomationService/CreateAutomation',
      ($0.CreateAutomationRequest value) => value.writeToBuffer(),
      $0.CreateAutomationResponse.fromBuffer);
  static final _$updateAutomation = $grpc.ClientMethod<
          $0.UpdateAutomationRequest, $0.UpdateAutomationResponse>(
      '/verdor.core.v1.AutomationService/UpdateAutomation',
      ($0.UpdateAutomationRequest value) => value.writeToBuffer(),
      $0.UpdateAutomationResponse.fromBuffer);
  static final _$deleteAutomation = $grpc.ClientMethod<
          $0.DeleteAutomationRequest, $0.DeleteAutomationResponse>(
      '/verdor.core.v1.AutomationService/DeleteAutomation',
      ($0.DeleteAutomationRequest value) => value.writeToBuffer(),
      $0.DeleteAutomationResponse.fromBuffer);
  static final _$previewAutomationSchedule = $grpc.ClientMethod<
          $0.PreviewAutomationScheduleRequest,
          $0.PreviewAutomationScheduleResponse>(
      '/verdor.core.v1.AutomationService/PreviewAutomationSchedule',
      ($0.PreviewAutomationScheduleRequest value) => value.writeToBuffer(),
      $0.PreviewAutomationScheduleResponse.fromBuffer);
  static final _$runAutomation =
      $grpc.ClientMethod<$0.RunAutomationRequest, $0.RunAutomationResponse>(
          '/verdor.core.v1.AutomationService/RunAutomation',
          ($0.RunAutomationRequest value) => value.writeToBuffer(),
          $0.RunAutomationResponse.fromBuffer);
  static final _$listAutomationRuns = $grpc.ClientMethod<
          $0.ListAutomationRunsRequest, $0.ListAutomationRunsResponse>(
      '/verdor.core.v1.AutomationService/ListAutomationRuns',
      ($0.ListAutomationRunsRequest value) => value.writeToBuffer(),
      $0.ListAutomationRunsResponse.fromBuffer);
  static final _$getAutomationRun = $grpc.ClientMethod<
          $0.GetAutomationRunRequest, $0.GetAutomationRunResponse>(
      '/verdor.core.v1.AutomationService/GetAutomationRun',
      ($0.GetAutomationRunRequest value) => value.writeToBuffer(),
      $0.GetAutomationRunResponse.fromBuffer);
  static final _$rotateAutomationWebhookSecret = $grpc.ClientMethod<
          $0.RotateAutomationWebhookSecretRequest,
          $0.RotateAutomationWebhookSecretResponse>(
      '/verdor.core.v1.AutomationService/RotateAutomationWebhookSecret',
      ($0.RotateAutomationWebhookSecretRequest value) => value.writeToBuffer(),
      $0.RotateAutomationWebhookSecretResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.AutomationService')
abstract class AutomationServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.AutomationService';

  AutomationServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.ListAutomationsRequest,
            $0.ListAutomationsResponse>(
        'ListAutomations',
        listAutomations_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListAutomationsRequest.fromBuffer(value),
        ($0.ListAutomationsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.GetAutomationRequest, $0.GetAutomationResponse>(
            'GetAutomation',
            getAutomation_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetAutomationRequest.fromBuffer(value),
            ($0.GetAutomationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateAutomationRequest,
            $0.CreateAutomationResponse>(
        'CreateAutomation',
        createAutomation_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateAutomationRequest.fromBuffer(value),
        ($0.CreateAutomationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateAutomationRequest,
            $0.UpdateAutomationResponse>(
        'UpdateAutomation',
        updateAutomation_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateAutomationRequest.fromBuffer(value),
        ($0.UpdateAutomationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteAutomationRequest,
            $0.DeleteAutomationResponse>(
        'DeleteAutomation',
        deleteAutomation_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteAutomationRequest.fromBuffer(value),
        ($0.DeleteAutomationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PreviewAutomationScheduleRequest,
            $0.PreviewAutomationScheduleResponse>(
        'PreviewAutomationSchedule',
        previewAutomationSchedule_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.PreviewAutomationScheduleRequest.fromBuffer(value),
        ($0.PreviewAutomationScheduleResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.RunAutomationRequest, $0.RunAutomationResponse>(
            'RunAutomation',
            runAutomation_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.RunAutomationRequest.fromBuffer(value),
            ($0.RunAutomationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListAutomationRunsRequest,
            $0.ListAutomationRunsResponse>(
        'ListAutomationRuns',
        listAutomationRuns_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListAutomationRunsRequest.fromBuffer(value),
        ($0.ListAutomationRunsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetAutomationRunRequest,
            $0.GetAutomationRunResponse>(
        'GetAutomationRun',
        getAutomationRun_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetAutomationRunRequest.fromBuffer(value),
        ($0.GetAutomationRunResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RotateAutomationWebhookSecretRequest,
            $0.RotateAutomationWebhookSecretResponse>(
        'RotateAutomationWebhookSecret',
        rotateAutomationWebhookSecret_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RotateAutomationWebhookSecretRequest.fromBuffer(value),
        ($0.RotateAutomationWebhookSecretResponse value) =>
            value.writeToBuffer()));
  }

  $async.Future<$0.ListAutomationsResponse> listAutomations_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListAutomationsRequest> $request) async {
    return listAutomations($call, await $request);
  }

  $async.Future<$0.ListAutomationsResponse> listAutomations(
      $grpc.ServiceCall call, $0.ListAutomationsRequest request);

  $async.Future<$0.GetAutomationResponse> getAutomation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetAutomationRequest> $request) async {
    return getAutomation($call, await $request);
  }

  $async.Future<$0.GetAutomationResponse> getAutomation(
      $grpc.ServiceCall call, $0.GetAutomationRequest request);

  $async.Future<$0.CreateAutomationResponse> createAutomation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateAutomationRequest> $request) async {
    return createAutomation($call, await $request);
  }

  $async.Future<$0.CreateAutomationResponse> createAutomation(
      $grpc.ServiceCall call, $0.CreateAutomationRequest request);

  $async.Future<$0.UpdateAutomationResponse> updateAutomation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateAutomationRequest> $request) async {
    return updateAutomation($call, await $request);
  }

  $async.Future<$0.UpdateAutomationResponse> updateAutomation(
      $grpc.ServiceCall call, $0.UpdateAutomationRequest request);

  $async.Future<$0.DeleteAutomationResponse> deleteAutomation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteAutomationRequest> $request) async {
    return deleteAutomation($call, await $request);
  }

  $async.Future<$0.DeleteAutomationResponse> deleteAutomation(
      $grpc.ServiceCall call, $0.DeleteAutomationRequest request);

  $async.Future<$0.PreviewAutomationScheduleResponse>
      previewAutomationSchedule_Pre($grpc.ServiceCall $call,
          $async.Future<$0.PreviewAutomationScheduleRequest> $request) async {
    return previewAutomationSchedule($call, await $request);
  }

  $async.Future<$0.PreviewAutomationScheduleResponse> previewAutomationSchedule(
      $grpc.ServiceCall call, $0.PreviewAutomationScheduleRequest request);

  $async.Future<$0.RunAutomationResponse> runAutomation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RunAutomationRequest> $request) async {
    return runAutomation($call, await $request);
  }

  $async.Future<$0.RunAutomationResponse> runAutomation(
      $grpc.ServiceCall call, $0.RunAutomationRequest request);

  $async.Future<$0.ListAutomationRunsResponse> listAutomationRuns_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListAutomationRunsRequest> $request) async {
    return listAutomationRuns($call, await $request);
  }

  $async.Future<$0.ListAutomationRunsResponse> listAutomationRuns(
      $grpc.ServiceCall call, $0.ListAutomationRunsRequest request);

  $async.Future<$0.GetAutomationRunResponse> getAutomationRun_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetAutomationRunRequest> $request) async {
    return getAutomationRun($call, await $request);
  }

  $async.Future<$0.GetAutomationRunResponse> getAutomationRun(
      $grpc.ServiceCall call, $0.GetAutomationRunRequest request);

  $async.Future<$0.RotateAutomationWebhookSecretResponse>
      rotateAutomationWebhookSecret_Pre(
          $grpc.ServiceCall $call,
          $async.Future<$0.RotateAutomationWebhookSecretRequest>
              $request) async {
    return rotateAutomationWebhookSecret($call, await $request);
  }

  $async.Future<$0.RotateAutomationWebhookSecretResponse>
      rotateAutomationWebhookSecret($grpc.ServiceCall call,
          $0.RotateAutomationWebhookSecretRequest request);
}
