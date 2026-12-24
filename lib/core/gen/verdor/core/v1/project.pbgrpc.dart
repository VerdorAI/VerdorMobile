// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/project.proto.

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

import 'project.pb.dart' as $0;

export 'project.pb.dart';

/// ProjectService 管理用户授权的项目库（registered_repos）、虚拟项目投影（p/<hash>/）及动态软链挂载。
@$pb.GrpcServiceName('verdor.core.v1.ProjectService')
class ProjectServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ProjectServiceClient(super.channel, {super.options, super.interceptors});

  /// 项目库（唯一授权源）
  $grpc.ResponseFuture<$0.RegisterRepoResponse> registerRepo(
    $0.RegisterRepoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$registerRepo, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListRegisteredReposResponse> listRegisteredRepos(
    $0.ListRegisteredReposRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listRegisteredRepos, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateRegisteredRepoResponse> updateRegisteredRepo(
    $0.UpdateRegisteredRepoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateRegisteredRepo, request, options: options);
  }

  $grpc.ResponseFuture<$0.InspectRegisteredRepoResponse> inspectRegisteredRepo(
    $0.InspectRegisteredRepoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$inspectRegisteredRepo, request, options: options);
  }

  $grpc.ResponseFuture<$0.SuggestRepoNameResponse> suggestRepoName(
    $0.SuggestRepoNameRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$suggestRepoName, request, options: options);
  }

  $grpc.ResponseFuture<$0.SuggestRepoDescriptionResponse>
      suggestRepoDescription(
    $0.SuggestRepoDescriptionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$suggestRepoDescription, request,
        options: options);
  }

  $grpc.ResponseFuture<$0.ApplyRepoNameResponse> applyRepoName(
    $0.ApplyRepoNameRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$applyRepoName, request, options: options);
  }

  $grpc.ResponseFuture<$0.UnregisterRepoResponse> unregisterRepo(
    $0.UnregisterRepoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$unregisterRepo, request, options: options);
  }

  $grpc.ResponseFuture<$0.BatchUpdateRepoTagsResponse> batchUpdateRepoTags(
    $0.BatchUpdateRepoTagsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$batchUpdateRepoTags, request, options: options);
  }

  /// 设备专属的项目清单；仅用户显式加入时改变已有会话的挂载。
  $grpc.ResponseFuture<$0.ListWorkspacePresetsResponse> listWorkspacePresets(
    $0.ListWorkspacePresetsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listWorkspacePresets, request, options: options);
  }

  $grpc.ResponseFuture<$0.SaveWorkspacePresetResponse> saveWorkspacePreset(
    $0.SaveWorkspacePresetRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$saveWorkspacePreset, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteWorkspacePresetResponse> deleteWorkspacePreset(
    $0.DeleteWorkspacePresetRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteWorkspacePreset, request, options: options);
  }

  $grpc.ResponseFuture<$0.AddWorkspaceToSessionResponse> addWorkspaceToSession(
    $0.AddWorkspaceToSessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$addWorkspaceToSession, request, options: options);
  }

  /// 虚拟项目与动态软链/Junction 投影
  $grpc.ResponseFuture<$0.CreateProjectResponse> createProject(
    $0.CreateProjectRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createProject, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListProjectsResponse> listProjects(
    $0.ListProjectsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listProjects, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetProjectResponse> getProject(
    $0.GetProjectRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getProject, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteProjectResponse> deleteProject(
    $0.DeleteProjectRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteProject, request, options: options);
  }

  $grpc.ResponseFuture<$0.UnarchiveProjectResponse> unarchiveProject(
    $0.UnarchiveProjectRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$unarchiveProject, request, options: options);
  }

  /// 动态挂载、热切 Worktree 与双向路径转义
  $grpc.ResponseFuture<$0.AttachProjectMountResponse> attachProjectMount(
    $0.AttachProjectMountRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$attachProjectMount, request, options: options);
  }

  $grpc.ResponseFuture<$0.DetachProjectMountResponse> detachProjectMount(
    $0.DetachProjectMountRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$detachProjectMount, request, options: options);
  }

  $grpc.ResponseFuture<$0.SwitchMountWorktreeResponse> switchMountWorktree(
    $0.SwitchMountWorktreeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$switchMountWorktree, request, options: options);
  }

  $grpc.ResponseFuture<$0.TranslateProjectPathsResponse> translateProjectPaths(
    $0.TranslateProjectPathsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$translateProjectPaths, request, options: options);
  }

  // method descriptors

  static final _$registerRepo =
      $grpc.ClientMethod<$0.RegisterRepoRequest, $0.RegisterRepoResponse>(
          '/verdor.core.v1.ProjectService/RegisterRepo',
          ($0.RegisterRepoRequest value) => value.writeToBuffer(),
          $0.RegisterRepoResponse.fromBuffer);
  static final _$listRegisteredRepos = $grpc.ClientMethod<
          $0.ListRegisteredReposRequest, $0.ListRegisteredReposResponse>(
      '/verdor.core.v1.ProjectService/ListRegisteredRepos',
      ($0.ListRegisteredReposRequest value) => value.writeToBuffer(),
      $0.ListRegisteredReposResponse.fromBuffer);
  static final _$updateRegisteredRepo = $grpc.ClientMethod<
          $0.UpdateRegisteredRepoRequest, $0.UpdateRegisteredRepoResponse>(
      '/verdor.core.v1.ProjectService/UpdateRegisteredRepo',
      ($0.UpdateRegisteredRepoRequest value) => value.writeToBuffer(),
      $0.UpdateRegisteredRepoResponse.fromBuffer);
  static final _$inspectRegisteredRepo = $grpc.ClientMethod<
          $0.InspectRegisteredRepoRequest, $0.InspectRegisteredRepoResponse>(
      '/verdor.core.v1.ProjectService/InspectRegisteredRepo',
      ($0.InspectRegisteredRepoRequest value) => value.writeToBuffer(),
      $0.InspectRegisteredRepoResponse.fromBuffer);
  static final _$suggestRepoName =
      $grpc.ClientMethod<$0.SuggestRepoNameRequest, $0.SuggestRepoNameResponse>(
          '/verdor.core.v1.ProjectService/SuggestRepoName',
          ($0.SuggestRepoNameRequest value) => value.writeToBuffer(),
          $0.SuggestRepoNameResponse.fromBuffer);
  static final _$suggestRepoDescription = $grpc.ClientMethod<
          $0.SuggestRepoDescriptionRequest, $0.SuggestRepoDescriptionResponse>(
      '/verdor.core.v1.ProjectService/SuggestRepoDescription',
      ($0.SuggestRepoDescriptionRequest value) => value.writeToBuffer(),
      $0.SuggestRepoDescriptionResponse.fromBuffer);
  static final _$applyRepoName =
      $grpc.ClientMethod<$0.ApplyRepoNameRequest, $0.ApplyRepoNameResponse>(
          '/verdor.core.v1.ProjectService/ApplyRepoName',
          ($0.ApplyRepoNameRequest value) => value.writeToBuffer(),
          $0.ApplyRepoNameResponse.fromBuffer);
  static final _$unregisterRepo =
      $grpc.ClientMethod<$0.UnregisterRepoRequest, $0.UnregisterRepoResponse>(
          '/verdor.core.v1.ProjectService/UnregisterRepo',
          ($0.UnregisterRepoRequest value) => value.writeToBuffer(),
          $0.UnregisterRepoResponse.fromBuffer);
  static final _$batchUpdateRepoTags = $grpc.ClientMethod<
          $0.BatchUpdateRepoTagsRequest, $0.BatchUpdateRepoTagsResponse>(
      '/verdor.core.v1.ProjectService/BatchUpdateRepoTags',
      ($0.BatchUpdateRepoTagsRequest value) => value.writeToBuffer(),
      $0.BatchUpdateRepoTagsResponse.fromBuffer);
  static final _$listWorkspacePresets = $grpc.ClientMethod<
          $0.ListWorkspacePresetsRequest, $0.ListWorkspacePresetsResponse>(
      '/verdor.core.v1.ProjectService/ListWorkspacePresets',
      ($0.ListWorkspacePresetsRequest value) => value.writeToBuffer(),
      $0.ListWorkspacePresetsResponse.fromBuffer);
  static final _$saveWorkspacePreset = $grpc.ClientMethod<
          $0.SaveWorkspacePresetRequest, $0.SaveWorkspacePresetResponse>(
      '/verdor.core.v1.ProjectService/SaveWorkspacePreset',
      ($0.SaveWorkspacePresetRequest value) => value.writeToBuffer(),
      $0.SaveWorkspacePresetResponse.fromBuffer);
  static final _$deleteWorkspacePreset = $grpc.ClientMethod<
          $0.DeleteWorkspacePresetRequest, $0.DeleteWorkspacePresetResponse>(
      '/verdor.core.v1.ProjectService/DeleteWorkspacePreset',
      ($0.DeleteWorkspacePresetRequest value) => value.writeToBuffer(),
      $0.DeleteWorkspacePresetResponse.fromBuffer);
  static final _$addWorkspaceToSession = $grpc.ClientMethod<
          $0.AddWorkspaceToSessionRequest, $0.AddWorkspaceToSessionResponse>(
      '/verdor.core.v1.ProjectService/AddWorkspaceToSession',
      ($0.AddWorkspaceToSessionRequest value) => value.writeToBuffer(),
      $0.AddWorkspaceToSessionResponse.fromBuffer);
  static final _$createProject =
      $grpc.ClientMethod<$0.CreateProjectRequest, $0.CreateProjectResponse>(
          '/verdor.core.v1.ProjectService/CreateProject',
          ($0.CreateProjectRequest value) => value.writeToBuffer(),
          $0.CreateProjectResponse.fromBuffer);
  static final _$listProjects =
      $grpc.ClientMethod<$0.ListProjectsRequest, $0.ListProjectsResponse>(
          '/verdor.core.v1.ProjectService/ListProjects',
          ($0.ListProjectsRequest value) => value.writeToBuffer(),
          $0.ListProjectsResponse.fromBuffer);
  static final _$getProject =
      $grpc.ClientMethod<$0.GetProjectRequest, $0.GetProjectResponse>(
          '/verdor.core.v1.ProjectService/GetProject',
          ($0.GetProjectRequest value) => value.writeToBuffer(),
          $0.GetProjectResponse.fromBuffer);
  static final _$deleteProject =
      $grpc.ClientMethod<$0.DeleteProjectRequest, $0.DeleteProjectResponse>(
          '/verdor.core.v1.ProjectService/DeleteProject',
          ($0.DeleteProjectRequest value) => value.writeToBuffer(),
          $0.DeleteProjectResponse.fromBuffer);
  static final _$unarchiveProject = $grpc.ClientMethod<
          $0.UnarchiveProjectRequest, $0.UnarchiveProjectResponse>(
      '/verdor.core.v1.ProjectService/UnarchiveProject',
      ($0.UnarchiveProjectRequest value) => value.writeToBuffer(),
      $0.UnarchiveProjectResponse.fromBuffer);
  static final _$attachProjectMount = $grpc.ClientMethod<
          $0.AttachProjectMountRequest, $0.AttachProjectMountResponse>(
      '/verdor.core.v1.ProjectService/AttachProjectMount',
      ($0.AttachProjectMountRequest value) => value.writeToBuffer(),
      $0.AttachProjectMountResponse.fromBuffer);
  static final _$detachProjectMount = $grpc.ClientMethod<
          $0.DetachProjectMountRequest, $0.DetachProjectMountResponse>(
      '/verdor.core.v1.ProjectService/DetachProjectMount',
      ($0.DetachProjectMountRequest value) => value.writeToBuffer(),
      $0.DetachProjectMountResponse.fromBuffer);
  static final _$switchMountWorktree = $grpc.ClientMethod<
          $0.SwitchMountWorktreeRequest, $0.SwitchMountWorktreeResponse>(
      '/verdor.core.v1.ProjectService/SwitchMountWorktree',
      ($0.SwitchMountWorktreeRequest value) => value.writeToBuffer(),
      $0.SwitchMountWorktreeResponse.fromBuffer);
  static final _$translateProjectPaths = $grpc.ClientMethod<
          $0.TranslateProjectPathsRequest, $0.TranslateProjectPathsResponse>(
      '/verdor.core.v1.ProjectService/TranslateProjectPaths',
      ($0.TranslateProjectPathsRequest value) => value.writeToBuffer(),
      $0.TranslateProjectPathsResponse.fromBuffer);
}

@$pb.GrpcServiceName('verdor.core.v1.ProjectService')
abstract class ProjectServiceBase extends $grpc.Service {
  $core.String get $name => 'verdor.core.v1.ProjectService';

  ProjectServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.RegisterRepoRequest, $0.RegisterRepoResponse>(
            'RegisterRepo',
            registerRepo_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.RegisterRepoRequest.fromBuffer(value),
            ($0.RegisterRepoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListRegisteredReposRequest,
            $0.ListRegisteredReposResponse>(
        'ListRegisteredRepos',
        listRegisteredRepos_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListRegisteredReposRequest.fromBuffer(value),
        ($0.ListRegisteredReposResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateRegisteredRepoRequest,
            $0.UpdateRegisteredRepoResponse>(
        'UpdateRegisteredRepo',
        updateRegisteredRepo_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateRegisteredRepoRequest.fromBuffer(value),
        ($0.UpdateRegisteredRepoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.InspectRegisteredRepoRequest,
            $0.InspectRegisteredRepoResponse>(
        'InspectRegisteredRepo',
        inspectRegisteredRepo_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.InspectRegisteredRepoRequest.fromBuffer(value),
        ($0.InspectRegisteredRepoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SuggestRepoNameRequest,
            $0.SuggestRepoNameResponse>(
        'SuggestRepoName',
        suggestRepoName_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SuggestRepoNameRequest.fromBuffer(value),
        ($0.SuggestRepoNameResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SuggestRepoDescriptionRequest,
            $0.SuggestRepoDescriptionResponse>(
        'SuggestRepoDescription',
        suggestRepoDescription_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SuggestRepoDescriptionRequest.fromBuffer(value),
        ($0.SuggestRepoDescriptionResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ApplyRepoNameRequest, $0.ApplyRepoNameResponse>(
            'ApplyRepoName',
            applyRepoName_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ApplyRepoNameRequest.fromBuffer(value),
            ($0.ApplyRepoNameResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UnregisterRepoRequest,
            $0.UnregisterRepoResponse>(
        'UnregisterRepo',
        unregisterRepo_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UnregisterRepoRequest.fromBuffer(value),
        ($0.UnregisterRepoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BatchUpdateRepoTagsRequest,
            $0.BatchUpdateRepoTagsResponse>(
        'BatchUpdateRepoTags',
        batchUpdateRepoTags_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BatchUpdateRepoTagsRequest.fromBuffer(value),
        ($0.BatchUpdateRepoTagsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListWorkspacePresetsRequest,
            $0.ListWorkspacePresetsResponse>(
        'ListWorkspacePresets',
        listWorkspacePresets_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListWorkspacePresetsRequest.fromBuffer(value),
        ($0.ListWorkspacePresetsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SaveWorkspacePresetRequest,
            $0.SaveWorkspacePresetResponse>(
        'SaveWorkspacePreset',
        saveWorkspacePreset_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SaveWorkspacePresetRequest.fromBuffer(value),
        ($0.SaveWorkspacePresetResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteWorkspacePresetRequest,
            $0.DeleteWorkspacePresetResponse>(
        'DeleteWorkspacePreset',
        deleteWorkspacePreset_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteWorkspacePresetRequest.fromBuffer(value),
        ($0.DeleteWorkspacePresetResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.AddWorkspaceToSessionRequest,
            $0.AddWorkspaceToSessionResponse>(
        'AddWorkspaceToSession',
        addWorkspaceToSession_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.AddWorkspaceToSessionRequest.fromBuffer(value),
        ($0.AddWorkspaceToSessionResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.CreateProjectRequest, $0.CreateProjectResponse>(
            'CreateProject',
            createProject_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.CreateProjectRequest.fromBuffer(value),
            ($0.CreateProjectResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ListProjectsRequest, $0.ListProjectsResponse>(
            'ListProjects',
            listProjects_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListProjectsRequest.fromBuffer(value),
            ($0.ListProjectsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetProjectRequest, $0.GetProjectResponse>(
        'GetProject',
        getProject_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GetProjectRequest.fromBuffer(value),
        ($0.GetProjectResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.DeleteProjectRequest, $0.DeleteProjectResponse>(
            'DeleteProject',
            deleteProject_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.DeleteProjectRequest.fromBuffer(value),
            ($0.DeleteProjectResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UnarchiveProjectRequest,
            $0.UnarchiveProjectResponse>(
        'UnarchiveProject',
        unarchiveProject_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UnarchiveProjectRequest.fromBuffer(value),
        ($0.UnarchiveProjectResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.AttachProjectMountRequest,
            $0.AttachProjectMountResponse>(
        'AttachProjectMount',
        attachProjectMount_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.AttachProjectMountRequest.fromBuffer(value),
        ($0.AttachProjectMountResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DetachProjectMountRequest,
            $0.DetachProjectMountResponse>(
        'DetachProjectMount',
        detachProjectMount_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DetachProjectMountRequest.fromBuffer(value),
        ($0.DetachProjectMountResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SwitchMountWorktreeRequest,
            $0.SwitchMountWorktreeResponse>(
        'SwitchMountWorktree',
        switchMountWorktree_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SwitchMountWorktreeRequest.fromBuffer(value),
        ($0.SwitchMountWorktreeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TranslateProjectPathsRequest,
            $0.TranslateProjectPathsResponse>(
        'TranslateProjectPaths',
        translateProjectPaths_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.TranslateProjectPathsRequest.fromBuffer(value),
        ($0.TranslateProjectPathsResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.RegisterRepoResponse> registerRepo_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RegisterRepoRequest> $request) async {
    return registerRepo($call, await $request);
  }

  $async.Future<$0.RegisterRepoResponse> registerRepo(
      $grpc.ServiceCall call, $0.RegisterRepoRequest request);

  $async.Future<$0.ListRegisteredReposResponse> listRegisteredRepos_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListRegisteredReposRequest> $request) async {
    return listRegisteredRepos($call, await $request);
  }

  $async.Future<$0.ListRegisteredReposResponse> listRegisteredRepos(
      $grpc.ServiceCall call, $0.ListRegisteredReposRequest request);

  $async.Future<$0.UpdateRegisteredRepoResponse> updateRegisteredRepo_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateRegisteredRepoRequest> $request) async {
    return updateRegisteredRepo($call, await $request);
  }

  $async.Future<$0.UpdateRegisteredRepoResponse> updateRegisteredRepo(
      $grpc.ServiceCall call, $0.UpdateRegisteredRepoRequest request);

  $async.Future<$0.InspectRegisteredRepoResponse> inspectRegisteredRepo_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.InspectRegisteredRepoRequest> $request) async {
    return inspectRegisteredRepo($call, await $request);
  }

  $async.Future<$0.InspectRegisteredRepoResponse> inspectRegisteredRepo(
      $grpc.ServiceCall call, $0.InspectRegisteredRepoRequest request);

  $async.Future<$0.SuggestRepoNameResponse> suggestRepoName_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SuggestRepoNameRequest> $request) async {
    return suggestRepoName($call, await $request);
  }

  $async.Future<$0.SuggestRepoNameResponse> suggestRepoName(
      $grpc.ServiceCall call, $0.SuggestRepoNameRequest request);

  $async.Future<$0.SuggestRepoDescriptionResponse> suggestRepoDescription_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SuggestRepoDescriptionRequest> $request) async {
    return suggestRepoDescription($call, await $request);
  }

  $async.Future<$0.SuggestRepoDescriptionResponse> suggestRepoDescription(
      $grpc.ServiceCall call, $0.SuggestRepoDescriptionRequest request);

  $async.Future<$0.ApplyRepoNameResponse> applyRepoName_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ApplyRepoNameRequest> $request) async {
    return applyRepoName($call, await $request);
  }

  $async.Future<$0.ApplyRepoNameResponse> applyRepoName(
      $grpc.ServiceCall call, $0.ApplyRepoNameRequest request);

  $async.Future<$0.UnregisterRepoResponse> unregisterRepo_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UnregisterRepoRequest> $request) async {
    return unregisterRepo($call, await $request);
  }

  $async.Future<$0.UnregisterRepoResponse> unregisterRepo(
      $grpc.ServiceCall call, $0.UnregisterRepoRequest request);

  $async.Future<$0.BatchUpdateRepoTagsResponse> batchUpdateRepoTags_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.BatchUpdateRepoTagsRequest> $request) async {
    return batchUpdateRepoTags($call, await $request);
  }

  $async.Future<$0.BatchUpdateRepoTagsResponse> batchUpdateRepoTags(
      $grpc.ServiceCall call, $0.BatchUpdateRepoTagsRequest request);

  $async.Future<$0.ListWorkspacePresetsResponse> listWorkspacePresets_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListWorkspacePresetsRequest> $request) async {
    return listWorkspacePresets($call, await $request);
  }

  $async.Future<$0.ListWorkspacePresetsResponse> listWorkspacePresets(
      $grpc.ServiceCall call, $0.ListWorkspacePresetsRequest request);

  $async.Future<$0.SaveWorkspacePresetResponse> saveWorkspacePreset_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SaveWorkspacePresetRequest> $request) async {
    return saveWorkspacePreset($call, await $request);
  }

  $async.Future<$0.SaveWorkspacePresetResponse> saveWorkspacePreset(
      $grpc.ServiceCall call, $0.SaveWorkspacePresetRequest request);

  $async.Future<$0.DeleteWorkspacePresetResponse> deleteWorkspacePreset_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteWorkspacePresetRequest> $request) async {
    return deleteWorkspacePreset($call, await $request);
  }

  $async.Future<$0.DeleteWorkspacePresetResponse> deleteWorkspacePreset(
      $grpc.ServiceCall call, $0.DeleteWorkspacePresetRequest request);

  $async.Future<$0.AddWorkspaceToSessionResponse> addWorkspaceToSession_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.AddWorkspaceToSessionRequest> $request) async {
    return addWorkspaceToSession($call, await $request);
  }

  $async.Future<$0.AddWorkspaceToSessionResponse> addWorkspaceToSession(
      $grpc.ServiceCall call, $0.AddWorkspaceToSessionRequest request);

  $async.Future<$0.CreateProjectResponse> createProject_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateProjectRequest> $request) async {
    return createProject($call, await $request);
  }

  $async.Future<$0.CreateProjectResponse> createProject(
      $grpc.ServiceCall call, $0.CreateProjectRequest request);

  $async.Future<$0.ListProjectsResponse> listProjects_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListProjectsRequest> $request) async {
    return listProjects($call, await $request);
  }

  $async.Future<$0.ListProjectsResponse> listProjects(
      $grpc.ServiceCall call, $0.ListProjectsRequest request);

  $async.Future<$0.GetProjectResponse> getProject_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetProjectRequest> $request) async {
    return getProject($call, await $request);
  }

  $async.Future<$0.GetProjectResponse> getProject(
      $grpc.ServiceCall call, $0.GetProjectRequest request);

  $async.Future<$0.DeleteProjectResponse> deleteProject_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteProjectRequest> $request) async {
    return deleteProject($call, await $request);
  }

  $async.Future<$0.DeleteProjectResponse> deleteProject(
      $grpc.ServiceCall call, $0.DeleteProjectRequest request);

  $async.Future<$0.UnarchiveProjectResponse> unarchiveProject_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UnarchiveProjectRequest> $request) async {
    return unarchiveProject($call, await $request);
  }

  $async.Future<$0.UnarchiveProjectResponse> unarchiveProject(
      $grpc.ServiceCall call, $0.UnarchiveProjectRequest request);

  $async.Future<$0.AttachProjectMountResponse> attachProjectMount_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.AttachProjectMountRequest> $request) async {
    return attachProjectMount($call, await $request);
  }

  $async.Future<$0.AttachProjectMountResponse> attachProjectMount(
      $grpc.ServiceCall call, $0.AttachProjectMountRequest request);

  $async.Future<$0.DetachProjectMountResponse> detachProjectMount_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DetachProjectMountRequest> $request) async {
    return detachProjectMount($call, await $request);
  }

  $async.Future<$0.DetachProjectMountResponse> detachProjectMount(
      $grpc.ServiceCall call, $0.DetachProjectMountRequest request);

  $async.Future<$0.SwitchMountWorktreeResponse> switchMountWorktree_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SwitchMountWorktreeRequest> $request) async {
    return switchMountWorktree($call, await $request);
  }

  $async.Future<$0.SwitchMountWorktreeResponse> switchMountWorktree(
      $grpc.ServiceCall call, $0.SwitchMountWorktreeRequest request);

  $async.Future<$0.TranslateProjectPathsResponse> translateProjectPaths_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.TranslateProjectPathsRequest> $request) async {
    return translateProjectPaths($call, await $request);
  }

  $async.Future<$0.TranslateProjectPathsResponse> translateProjectPaths(
      $grpc.ServiceCall call, $0.TranslateProjectPathsRequest request);
}
