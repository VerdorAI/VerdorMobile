// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/workspace.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use mentionCandidateDescriptor instead')
const MentionCandidate$json = {
  '1': 'MentionCandidate',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'kind', '3': 2, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'label', '3': 3, '4': 1, '5': 9, '10': 'label'},
    {'1': 'score', '3': 4, '4': 1, '5': 1, '10': 'score'},
  ],
};

/// Descriptor for `MentionCandidate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mentionCandidateDescriptor = $convert.base64Decode(
    'ChBNZW50aW9uQ2FuZGlkYXRlEhIKBHBhdGgYASABKAlSBHBhdGgSEgoEa2luZBgCIAEoCVIEa2'
    'luZBIUCgVsYWJlbBgDIAEoCVIFbGFiZWwSFAoFc2NvcmUYBCABKAFSBXNjb3Jl');

@$core.Deprecated('Use completeMentionRequestDescriptor instead')
const CompleteMentionRequest$json = {
  '1': 'CompleteMentionRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'query', '3': 2, '4': 1, '5': 9, '10': 'query'},
    {'1': 'limit', '3': 3, '4': 1, '5': 13, '10': 'limit'},
  ],
};

/// Descriptor for `CompleteMentionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List completeMentionRequestDescriptor = $convert.base64Decode(
    'ChZDb21wbGV0ZU1lbnRpb25SZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg13b3Jrc3'
    'BhY2VSb290EhQKBXF1ZXJ5GAIgASgJUgVxdWVyeRIUCgVsaW1pdBgDIAEoDVIFbGltaXQ=');

@$core.Deprecated('Use completeMentionResponseDescriptor instead')
const CompleteMentionResponse$json = {
  '1': 'CompleteMentionResponse',
  '2': [
    {
      '1': 'candidates',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.MentionCandidate',
      '10': 'candidates'
    },
  ],
};

/// Descriptor for `CompleteMentionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List completeMentionResponseDescriptor =
    $convert.base64Decode(
        'ChdDb21wbGV0ZU1lbnRpb25SZXNwb25zZRJACgpjYW5kaWRhdGVzGAEgAygLMiAudmVyZG9yLm'
        'NvcmUudjEuTWVudGlvbkNhbmRpZGF0ZVIKY2FuZGlkYXRlcw==');

@$core.Deprecated('Use gitFileChangeDescriptor instead')
const GitFileChange$json = {
  '1': 'GitFileChange',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'status', '3': 2, '4': 1, '5': 9, '10': 'status'},
    {'1': 'staged', '3': 3, '4': 1, '5': 8, '10': 'staged'},
    {'1': 'old_path', '3': 4, '4': 1, '5': 9, '10': 'oldPath'},
    {'1': 'additions', '3': 5, '4': 1, '5': 13, '10': 'additions'},
    {'1': 'deletions', '3': 6, '4': 1, '5': 13, '10': 'deletions'},
    {'1': 'has_stats', '3': 7, '4': 1, '5': 8, '10': 'hasStats'},
    {'1': 'is_binary', '3': 8, '4': 1, '5': 8, '10': 'isBinary'},
    {'1': 'staged_additions', '3': 9, '4': 1, '5': 13, '10': 'stagedAdditions'},
    {
      '1': 'staged_deletions',
      '3': 10,
      '4': 1,
      '5': 13,
      '10': 'stagedDeletions'
    },
    {'1': 'has_staged_stats', '3': 11, '4': 1, '5': 8, '10': 'hasStagedStats'},
    {'1': 'staged_is_binary', '3': 12, '4': 1, '5': 8, '10': 'stagedIsBinary'},
  ],
};

/// Descriptor for `GitFileChange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List gitFileChangeDescriptor = $convert.base64Decode(
    'Cg1HaXRGaWxlQ2hhbmdlEhIKBHBhdGgYASABKAlSBHBhdGgSFgoGc3RhdHVzGAIgASgJUgZzdG'
    'F0dXMSFgoGc3RhZ2VkGAMgASgIUgZzdGFnZWQSGQoIb2xkX3BhdGgYBCABKAlSB29sZFBhdGgS'
    'HAoJYWRkaXRpb25zGAUgASgNUglhZGRpdGlvbnMSHAoJZGVsZXRpb25zGAYgASgNUglkZWxldG'
    'lvbnMSGwoJaGFzX3N0YXRzGAcgASgIUghoYXNTdGF0cxIbCglpc19iaW5hcnkYCCABKAhSCGlz'
    'QmluYXJ5EikKEHN0YWdlZF9hZGRpdGlvbnMYCSABKA1SD3N0YWdlZEFkZGl0aW9ucxIpChBzdG'
    'FnZWRfZGVsZXRpb25zGAogASgNUg9zdGFnZWREZWxldGlvbnMSKAoQaGFzX3N0YWdlZF9zdGF0'
    'cxgLIAEoCFIOaGFzU3RhZ2VkU3RhdHMSKAoQc3RhZ2VkX2lzX2JpbmFyeRgMIAEoCFIOc3RhZ2'
    'VkSXNCaW5hcnk=');

@$core.Deprecated('Use getGitStatusRequestDescriptor instead')
const GetGitStatusRequest$json = {
  '1': 'GetGitStatusRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
  ],
};

/// Descriptor for `GetGitStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getGitStatusRequestDescriptor = $convert.base64Decode(
    'ChNHZXRHaXRTdGF0dXNSZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg13b3Jrc3BhY2'
    'VSb290');

@$core.Deprecated('Use getGitStatusResponseDescriptor instead')
const GetGitStatusResponse$json = {
  '1': 'GetGitStatusResponse',
  '2': [
    {'1': 'is_git_repo', '3': 1, '4': 1, '5': 8, '10': 'isGitRepo'},
    {'1': 'branch', '3': 2, '4': 1, '5': 9, '10': 'branch'},
    {'1': 'head_commit', '3': 3, '4': 1, '5': 9, '10': 'headCommit'},
    {'1': 'dirty', '3': 4, '4': 1, '5': 8, '10': 'dirty'},
    {'1': 'ahead', '3': 5, '4': 1, '5': 5, '10': 'ahead'},
    {'1': 'behind', '3': 6, '4': 1, '5': 5, '10': 'behind'},
    {
      '1': 'changes',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.GitFileChange',
      '10': 'changes'
    },
  ],
};

/// Descriptor for `GetGitStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getGitStatusResponseDescriptor = $convert.base64Decode(
    'ChRHZXRHaXRTdGF0dXNSZXNwb25zZRIeCgtpc19naXRfcmVwbxgBIAEoCFIJaXNHaXRSZXBvEh'
    'YKBmJyYW5jaBgCIAEoCVIGYnJhbmNoEh8KC2hlYWRfY29tbWl0GAMgASgJUgpoZWFkQ29tbWl0'
    'EhQKBWRpcnR5GAQgASgIUgVkaXJ0eRIUCgVhaGVhZBgFIAEoBVIFYWhlYWQSFgoGYmVoaW5kGA'
    'YgASgFUgZiZWhpbmQSNwoHY2hhbmdlcxgHIAMoCzIdLnZlcmRvci5jb3JlLnYxLkdpdEZpbGVD'
    'aGFuZ2VSB2NoYW5nZXM=');

@$core.Deprecated('Use worktreeInfoDescriptor instead')
const WorktreeInfo$json = {
  '1': 'WorktreeInfo',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'branch', '3': 2, '4': 1, '5': 9, '10': 'branch'},
    {'1': 'head_commit', '3': 3, '4': 1, '5': 9, '10': 'headCommit'},
    {'1': 'is_main', '3': 4, '4': 1, '5': 8, '10': 'isMain'},
    {'1': 'is_detached', '3': 5, '4': 1, '5': 8, '10': 'isDetached'},
    {'1': 'dirty', '3': 6, '4': 1, '5': 8, '10': 'dirty'},
  ],
};

/// Descriptor for `WorktreeInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List worktreeInfoDescriptor = $convert.base64Decode(
    'CgxXb3JrdHJlZUluZm8SEgoEcGF0aBgBIAEoCVIEcGF0aBIWCgZicmFuY2gYAiABKAlSBmJyYW'
    '5jaBIfCgtoZWFkX2NvbW1pdBgDIAEoCVIKaGVhZENvbW1pdBIXCgdpc19tYWluGAQgASgIUgZp'
    'c01haW4SHwoLaXNfZGV0YWNoZWQYBSABKAhSCmlzRGV0YWNoZWQSFAoFZGlydHkYBiABKAhSBW'
    'RpcnR5');

@$core.Deprecated('Use listWorktreesRequestDescriptor instead')
const ListWorktreesRequest$json = {
  '1': 'ListWorktreesRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
  ],
};

/// Descriptor for `ListWorktreesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listWorktreesRequestDescriptor = $convert.base64Decode(
    'ChRMaXN0V29ya3RyZWVzUmVxdWVzdBIlCg53b3Jrc3BhY2Vfcm9vdBgBIAEoCVINd29ya3NwYW'
    'NlUm9vdA==');

@$core.Deprecated('Use listWorktreesResponseDescriptor instead')
const ListWorktreesResponse$json = {
  '1': 'ListWorktreesResponse',
  '2': [
    {
      '1': 'worktrees',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.WorktreeInfo',
      '10': 'worktrees'
    },
  ],
};

/// Descriptor for `ListWorktreesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listWorktreesResponseDescriptor = $convert.base64Decode(
    'ChVMaXN0V29ya3RyZWVzUmVzcG9uc2USOgoJd29ya3RyZWVzGAEgAygLMhwudmVyZG9yLmNvcm'
    'UudjEuV29ya3RyZWVJbmZvUgl3b3JrdHJlZXM=');

@$core.Deprecated('Use createWorktreeRequestDescriptor instead')
const CreateWorktreeRequest$json = {
  '1': 'CreateWorktreeRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'branch', '3': 2, '4': 1, '5': 9, '10': 'branch'},
    {'1': 'base_ref', '3': 3, '4': 1, '5': 9, '10': 'baseRef'},
    {'1': 'path', '3': 4, '4': 1, '5': 9, '10': 'path'},
  ],
};

/// Descriptor for `CreateWorktreeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createWorktreeRequestDescriptor = $convert.base64Decode(
    'ChVDcmVhdGVXb3JrdHJlZVJlcXVlc3QSJQoOd29ya3NwYWNlX3Jvb3QYASABKAlSDXdvcmtzcG'
    'FjZVJvb3QSFgoGYnJhbmNoGAIgASgJUgZicmFuY2gSGQoIYmFzZV9yZWYYAyABKAlSB2Jhc2VS'
    'ZWYSEgoEcGF0aBgEIAEoCVIEcGF0aA==');

@$core.Deprecated('Use createWorktreeResponseDescriptor instead')
const CreateWorktreeResponse$json = {
  '1': 'CreateWorktreeResponse',
  '2': [
    {
      '1': 'worktree',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.WorktreeInfo',
      '10': 'worktree'
    },
  ],
};

/// Descriptor for `CreateWorktreeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createWorktreeResponseDescriptor =
    $convert.base64Decode(
        'ChZDcmVhdGVXb3JrdHJlZVJlc3BvbnNlEjgKCHdvcmt0cmVlGAEgASgLMhwudmVyZG9yLmNvcm'
        'UudjEuV29ya3RyZWVJbmZvUgh3b3JrdHJlZQ==');

@$core.Deprecated('Use removeWorktreeRequestDescriptor instead')
const RemoveWorktreeRequest$json = {
  '1': 'RemoveWorktreeRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'worktree_path', '3': 2, '4': 1, '5': 9, '10': 'worktreePath'},
    {'1': 'force', '3': 3, '4': 1, '5': 8, '10': 'force'},
  ],
};

/// Descriptor for `RemoveWorktreeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeWorktreeRequestDescriptor = $convert.base64Decode(
    'ChVSZW1vdmVXb3JrdHJlZVJlcXVlc3QSJQoOd29ya3NwYWNlX3Jvb3QYASABKAlSDXdvcmtzcG'
    'FjZVJvb3QSIwoNd29ya3RyZWVfcGF0aBgCIAEoCVIMd29ya3RyZWVQYXRoEhQKBWZvcmNlGAMg'
    'ASgIUgVmb3JjZQ==');

@$core.Deprecated('Use removeWorktreeResponseDescriptor instead')
const RemoveWorktreeResponse$json = {
  '1': 'RemoveWorktreeResponse',
  '2': [
    {'1': 'removed', '3': 1, '4': 1, '5': 8, '10': 'removed'},
  ],
};

/// Descriptor for `RemoveWorktreeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeWorktreeResponseDescriptor =
    $convert.base64Decode(
        'ChZSZW1vdmVXb3JrdHJlZVJlc3BvbnNlEhgKB3JlbW92ZWQYASABKAhSB3JlbW92ZWQ=');

@$core.Deprecated('Use skillInfoDescriptor instead')
const SkillInfo$json = {
  '1': 'SkillInfo',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
    {'1': 'scope', '3': 3, '4': 1, '5': 9, '10': 'scope'},
    {'1': 'path', '3': 4, '4': 1, '5': 9, '10': 'path'},
    {'1': 'enabled', '3': 5, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'has_references', '3': 6, '4': 1, '5': 8, '10': 'hasReferences'},
    {'1': 'source_plugin_id', '3': 7, '4': 1, '5': 9, '10': 'sourcePluginId'},
    {'1': 'source_market_id', '3': 8, '4': 1, '5': 9, '10': 'sourceMarketId'},
  ],
};

/// Descriptor for `SkillInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List skillInfoDescriptor = $convert.base64Decode(
    'CglTa2lsbEluZm8SEgoEbmFtZRgBIAEoCVIEbmFtZRIgCgtkZXNjcmlwdGlvbhgCIAEoCVILZG'
    'VzY3JpcHRpb24SFAoFc2NvcGUYAyABKAlSBXNjb3BlEhIKBHBhdGgYBCABKAlSBHBhdGgSGAoH'
    'ZW5hYmxlZBgFIAEoCFIHZW5hYmxlZBIlCg5oYXNfcmVmZXJlbmNlcxgGIAEoCFINaGFzUmVmZX'
    'JlbmNlcxIoChBzb3VyY2VfcGx1Z2luX2lkGAcgASgJUg5zb3VyY2VQbHVnaW5JZBIoChBzb3Vy'
    'Y2VfbWFya2V0X2lkGAggASgJUg5zb3VyY2VNYXJrZXRJZA==');

@$core.Deprecated('Use listSkillsRequestDescriptor instead')
const ListSkillsRequest$json = {
  '1': 'ListSkillsRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'project_id', '3': 3, '4': 1, '5': 9, '10': 'projectId'},
  ],
};

/// Descriptor for `ListSkillsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSkillsRequestDescriptor = $convert.base64Decode(
    'ChFMaXN0U2tpbGxzUmVxdWVzdBIlCg53b3Jrc3BhY2Vfcm9vdBgBIAEoCVINd29ya3NwYWNlUm'
    '9vdBIdCgpzZXNzaW9uX2lkGAIgASgJUglzZXNzaW9uSWQSHQoKcHJvamVjdF9pZBgDIAEoCVIJ'
    'cHJvamVjdElk');

@$core.Deprecated('Use listSkillsResponseDescriptor instead')
const ListSkillsResponse$json = {
  '1': 'ListSkillsResponse',
  '2': [
    {
      '1': 'skills',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SkillInfo',
      '10': 'skills'
    },
  ],
};

/// Descriptor for `ListSkillsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSkillsResponseDescriptor = $convert.base64Decode(
    'ChJMaXN0U2tpbGxzUmVzcG9uc2USMQoGc2tpbGxzGAEgAygLMhkudmVyZG9yLmNvcmUudjEuU2'
    'tpbGxJbmZvUgZza2lsbHM=');

@$core.Deprecated('Use updateSessionSkillsRequestDescriptor instead')
const UpdateSessionSkillsRequest$json = {
  '1': 'UpdateSessionSkillsRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {
      '1': 'enabled_skill_names',
      '3': 2,
      '4': 3,
      '5': 9,
      '10': 'enabledSkillNames'
    },
    {
      '1': 'disabled_skill_names',
      '3': 3,
      '4': 3,
      '5': 9,
      '10': 'disabledSkillNames'
    },
  ],
};

/// Descriptor for `UpdateSessionSkillsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateSessionSkillsRequestDescriptor =
    $convert.base64Decode(
        'ChpVcGRhdGVTZXNzaW9uU2tpbGxzUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW'
        '9uSWQSLgoTZW5hYmxlZF9za2lsbF9uYW1lcxgCIAMoCVIRZW5hYmxlZFNraWxsTmFtZXMSMAoU'
        'ZGlzYWJsZWRfc2tpbGxfbmFtZXMYAyADKAlSEmRpc2FibGVkU2tpbGxOYW1lcw==');

@$core.Deprecated('Use updateSessionSkillsResponseDescriptor instead')
const UpdateSessionSkillsResponse$json = {
  '1': 'UpdateSessionSkillsResponse',
  '2': [
    {
      '1': 'active_skills',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SkillInfo',
      '10': 'activeSkills'
    },
  ],
};

/// Descriptor for `UpdateSessionSkillsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateSessionSkillsResponseDescriptor =
    $convert.base64Decode(
        'ChtVcGRhdGVTZXNzaW9uU2tpbGxzUmVzcG9uc2USPgoNYWN0aXZlX3NraWxscxgBIAMoCzIZLn'
        'ZlcmRvci5jb3JlLnYxLlNraWxsSW5mb1IMYWN0aXZlU2tpbGxz');

@$core.Deprecated('Use readSkillContentRequestDescriptor instead')
const ReadSkillContentRequest$json = {
  '1': 'ReadSkillContentRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'scope', '3': 2, '4': 1, '5': 9, '10': 'scope'},
    {'1': 'workspace_root', '3': 3, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'session_id', '3': 4, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'project_id', '3': 5, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'resource_path', '3': 6, '4': 1, '5': 9, '10': 'resourcePath'},
  ],
};

/// Descriptor for `ReadSkillContentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readSkillContentRequestDescriptor = $convert.base64Decode(
    'ChdSZWFkU2tpbGxDb250ZW50UmVxdWVzdBISCgRuYW1lGAEgASgJUgRuYW1lEhQKBXNjb3BlGA'
    'IgASgJUgVzY29wZRIlCg53b3Jrc3BhY2Vfcm9vdBgDIAEoCVINd29ya3NwYWNlUm9vdBIdCgpz'
    'ZXNzaW9uX2lkGAQgASgJUglzZXNzaW9uSWQSHQoKcHJvamVjdF9pZBgFIAEoCVIJcHJvamVjdE'
    'lkEiMKDXJlc291cmNlX3BhdGgYBiABKAlSDHJlc291cmNlUGF0aA==');

@$core.Deprecated('Use readSkillContentResponseDescriptor instead')
const ReadSkillContentResponse$json = {
  '1': 'ReadSkillContentResponse',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'resource_path', '3': 2, '4': 1, '5': 9, '10': 'resourcePath'},
    {'1': 'content', '3': 3, '4': 1, '5': 9, '10': 'content'},
    {'1': 'truncated', '3': 4, '4': 1, '5': 8, '10': 'truncated'},
    {'1': 'references', '3': 5, '4': 3, '5': 9, '10': 'references'},
    {'1': 'source_plugin_id', '3': 6, '4': 1, '5': 9, '10': 'sourcePluginId'},
    {'1': 'source_market_id', '3': 7, '4': 1, '5': 9, '10': 'sourceMarketId'},
    {'1': 'path', '3': 8, '4': 1, '5': 9, '10': 'path'},
  ],
};

/// Descriptor for `ReadSkillContentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readSkillContentResponseDescriptor = $convert.base64Decode(
    'ChhSZWFkU2tpbGxDb250ZW50UmVzcG9uc2USEgoEbmFtZRgBIAEoCVIEbmFtZRIjCg1yZXNvdX'
    'JjZV9wYXRoGAIgASgJUgxyZXNvdXJjZVBhdGgSGAoHY29udGVudBgDIAEoCVIHY29udGVudBIc'
    'Cgl0cnVuY2F0ZWQYBCABKAhSCXRydW5jYXRlZBIeCgpyZWZlcmVuY2VzGAUgAygJUgpyZWZlcm'
    'VuY2VzEigKEHNvdXJjZV9wbHVnaW5faWQYBiABKAlSDnNvdXJjZVBsdWdpbklkEigKEHNvdXJj'
    'ZV9tYXJrZXRfaWQYByABKAlSDnNvdXJjZU1hcmtldElkEhIKBHBhdGgYCCABKAlSBHBhdGg=');

@$core.Deprecated('Use listCommandsRequestDescriptor instead')
const ListCommandsRequest$json = {
  '1': 'ListCommandsRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `ListCommandsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommandsRequestDescriptor = $convert.base64Decode(
    'ChNMaXN0Q29tbWFuZHNSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb25JZA==');

@$core.Deprecated('Use listCommandsResponseDescriptor instead')
const ListCommandsResponse$json = {
  '1': 'ListCommandsResponse',
  '2': [
    {
      '1': 'commands',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SlashCommandInfo',
      '10': 'commands'
    },
  ],
};

/// Descriptor for `ListCommandsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommandsResponseDescriptor = $convert.base64Decode(
    'ChRMaXN0Q29tbWFuZHNSZXNwb25zZRI8Cghjb21tYW5kcxgBIAMoCzIgLnZlcmRvci5jb3JlLn'
    'YxLlNsYXNoQ29tbWFuZEluZm9SCGNvbW1hbmRz');

@$core.Deprecated('Use getFileDiffRequestDescriptor instead')
const GetFileDiffRequest$json = {
  '1': 'GetFileDiffRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'relative_path', '3': 2, '4': 1, '5': 9, '10': 'relativePath'},
    {'1': 'staged', '3': 3, '4': 1, '5': 8, '10': 'staged'},
    {'1': 'context_lines', '3': 4, '4': 1, '5': 13, '10': 'contextLines'},
    {'1': 'max_bytes', '3': 5, '4': 1, '5': 13, '10': 'maxBytes'},
  ],
};

/// Descriptor for `GetFileDiffRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getFileDiffRequestDescriptor = $convert.base64Decode(
    'ChJHZXRGaWxlRGlmZlJlcXVlc3QSJQoOd29ya3NwYWNlX3Jvb3QYASABKAlSDXdvcmtzcGFjZV'
    'Jvb3QSIwoNcmVsYXRpdmVfcGF0aBgCIAEoCVIMcmVsYXRpdmVQYXRoEhYKBnN0YWdlZBgDIAEo'
    'CFIGc3RhZ2VkEiMKDWNvbnRleHRfbGluZXMYBCABKA1SDGNvbnRleHRMaW5lcxIbCgltYXhfYn'
    'l0ZXMYBSABKA1SCG1heEJ5dGVz');

@$core.Deprecated('Use getFileDiffResponseDescriptor instead')
const GetFileDiffResponse$json = {
  '1': 'GetFileDiffResponse',
  '2': [
    {'1': 'unified_diff', '3': 1, '4': 1, '5': 9, '10': 'unifiedDiff'},
    {'1': 'additions', '3': 2, '4': 1, '5': 13, '10': 'additions'},
    {'1': 'deletions', '3': 3, '4': 1, '5': 13, '10': 'deletions'},
    {'1': 'hunk_count', '3': 4, '4': 1, '5': 13, '10': 'hunkCount'},
    {'1': 'is_binary', '3': 5, '4': 1, '5': 8, '10': 'isBinary'},
    {'1': 'truncated', '3': 6, '4': 1, '5': 8, '10': 'truncated'},
  ],
};

/// Descriptor for `GetFileDiffResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getFileDiffResponseDescriptor = $convert.base64Decode(
    'ChNHZXRGaWxlRGlmZlJlc3BvbnNlEiEKDHVuaWZpZWRfZGlmZhgBIAEoCVILdW5pZmllZERpZm'
    'YSHAoJYWRkaXRpb25zGAIgASgNUglhZGRpdGlvbnMSHAoJZGVsZXRpb25zGAMgASgNUglkZWxl'
    'dGlvbnMSHQoKaHVua19jb3VudBgEIAEoDVIJaHVua0NvdW50EhsKCWlzX2JpbmFyeRgFIAEoCF'
    'IIaXNCaW5hcnkSHAoJdHJ1bmNhdGVkGAYgASgIUgl0cnVuY2F0ZWQ=');

@$core.Deprecated('Use stageWorkspaceFilesRequestDescriptor instead')
const StageWorkspaceFilesRequest$json = {
  '1': 'StageWorkspaceFilesRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'paths', '3': 2, '4': 3, '5': 9, '10': 'paths'},
    {'1': 'unstage', '3': 3, '4': 1, '5': 8, '10': 'unstage'},
  ],
};

/// Descriptor for `StageWorkspaceFilesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List stageWorkspaceFilesRequestDescriptor =
    $convert.base64Decode(
        'ChpTdGFnZVdvcmtzcGFjZUZpbGVzUmVxdWVzdBIlCg53b3Jrc3BhY2Vfcm9vdBgBIAEoCVINd2'
        '9ya3NwYWNlUm9vdBIUCgVwYXRocxgCIAMoCVIFcGF0aHMSGAoHdW5zdGFnZRgDIAEoCFIHdW5z'
        'dGFnZQ==');

@$core.Deprecated('Use stageWorkspaceFilesResponseDescriptor instead')
const StageWorkspaceFilesResponse$json = {
  '1': 'StageWorkspaceFilesResponse',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.GetGitStatusResponse',
      '10': 'status'
    },
  ],
};

/// Descriptor for `StageWorkspaceFilesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List stageWorkspaceFilesResponseDescriptor =
    $convert.base64Decode(
        'ChtTdGFnZVdvcmtzcGFjZUZpbGVzUmVzcG9uc2USPAoGc3RhdHVzGAEgASgLMiQudmVyZG9yLm'
        'NvcmUudjEuR2V0R2l0U3RhdHVzUmVzcG9uc2VSBnN0YXR1cw==');

@$core.Deprecated('Use discardWorkspaceFilesRequestDescriptor instead')
const DiscardWorkspaceFilesRequest$json = {
  '1': 'DiscardWorkspaceFilesRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'paths', '3': 2, '4': 3, '5': 9, '10': 'paths'},
  ],
};

/// Descriptor for `DiscardWorkspaceFilesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List discardWorkspaceFilesRequestDescriptor =
    $convert.base64Decode(
        'ChxEaXNjYXJkV29ya3NwYWNlRmlsZXNSZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg'
        '13b3Jrc3BhY2VSb290EhQKBXBhdGhzGAIgAygJUgVwYXRocw==');

@$core.Deprecated('Use discardWorkspaceFilesResponseDescriptor instead')
const DiscardWorkspaceFilesResponse$json = {
  '1': 'DiscardWorkspaceFilesResponse',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.GetGitStatusResponse',
      '10': 'status'
    },
  ],
};

/// Descriptor for `DiscardWorkspaceFilesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List discardWorkspaceFilesResponseDescriptor =
    $convert.base64Decode(
        'Ch1EaXNjYXJkV29ya3NwYWNlRmlsZXNSZXNwb25zZRI8CgZzdGF0dXMYASABKAsyJC52ZXJkb3'
        'IuY29yZS52MS5HZXRHaXRTdGF0dXNSZXNwb25zZVIGc3RhdHVz');

@$core.Deprecated('Use commitWorkspaceChangesRequestDescriptor instead')
const CommitWorkspaceChangesRequest$json = {
  '1': 'CommitWorkspaceChangesRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
    {'1': 'amend', '3': 3, '4': 1, '5': 8, '10': 'amend'},
  ],
};

/// Descriptor for `CommitWorkspaceChangesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commitWorkspaceChangesRequestDescriptor =
    $convert.base64Decode(
        'Ch1Db21taXRXb3Jrc3BhY2VDaGFuZ2VzUmVxdWVzdBIlCg53b3Jrc3BhY2Vfcm9vdBgBIAEoCV'
        'INd29ya3NwYWNlUm9vdBIYCgdtZXNzYWdlGAIgASgJUgdtZXNzYWdlEhQKBWFtZW5kGAMgASgI'
        'UgVhbWVuZA==');

@$core.Deprecated('Use commitWorkspaceChangesResponseDescriptor instead')
const CommitWorkspaceChangesResponse$json = {
  '1': 'CommitWorkspaceChangesResponse',
  '2': [
    {'1': 'commit_hash', '3': 1, '4': 1, '5': 9, '10': 'commitHash'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.GetGitStatusResponse',
      '10': 'status'
    },
  ],
};

/// Descriptor for `CommitWorkspaceChangesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commitWorkspaceChangesResponseDescriptor =
    $convert.base64Decode(
        'Ch5Db21taXRXb3Jrc3BhY2VDaGFuZ2VzUmVzcG9uc2USHwoLY29tbWl0X2hhc2gYASABKAlSCm'
        'NvbW1pdEhhc2gSPAoGc3RhdHVzGAIgASgLMiQudmVyZG9yLmNvcmUudjEuR2V0R2l0U3RhdHVz'
        'UmVzcG9uc2VSBnN0YXR1cw==');

@$core.Deprecated('Use directoryEntryDescriptor instead')
const DirectoryEntry$json = {
  '1': 'DirectoryEntry',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'path', '3': 2, '4': 1, '5': 9, '10': 'path'},
    {'1': 'is_dir', '3': 3, '4': 1, '5': 8, '10': 'isDir'},
    {'1': 'size_bytes', '3': 4, '4': 1, '5': 4, '10': 'sizeBytes'},
    {'1': 'mod_time_unix_ms', '3': 5, '4': 1, '5': 3, '10': 'modTimeUnixMs'},
    {'1': 'is_ignored', '3': 6, '4': 1, '5': 8, '10': 'isIgnored'},
    {'1': 'git_status', '3': 7, '4': 1, '5': 9, '10': 'gitStatus'},
  ],
};

/// Descriptor for `DirectoryEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List directoryEntryDescriptor = $convert.base64Decode(
    'Cg5EaXJlY3RvcnlFbnRyeRISCgRuYW1lGAEgASgJUgRuYW1lEhIKBHBhdGgYAiABKAlSBHBhdG'
    'gSFQoGaXNfZGlyGAMgASgIUgVpc0RpchIdCgpzaXplX2J5dGVzGAQgASgEUglzaXplQnl0ZXMS'
    'JwoQbW9kX3RpbWVfdW5peF9tcxgFIAEoA1INbW9kVGltZVVuaXhNcxIdCgppc19pZ25vcmVkGA'
    'YgASgIUglpc0lnbm9yZWQSHQoKZ2l0X3N0YXR1cxgHIAEoCVIJZ2l0U3RhdHVz');

@$core.Deprecated('Use listDirectoryRequestDescriptor instead')
const ListDirectoryRequest$json = {
  '1': 'ListDirectoryRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'relative_dir', '3': 2, '4': 1, '5': 9, '10': 'relativeDir'},
    {'1': 'include_ignored', '3': 3, '4': 1, '5': 8, '10': 'includeIgnored'},
  ],
};

/// Descriptor for `ListDirectoryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDirectoryRequestDescriptor = $convert.base64Decode(
    'ChRMaXN0RGlyZWN0b3J5UmVxdWVzdBIlCg53b3Jrc3BhY2Vfcm9vdBgBIAEoCVINd29ya3NwYW'
    'NlUm9vdBIhCgxyZWxhdGl2ZV9kaXIYAiABKAlSC3JlbGF0aXZlRGlyEicKD2luY2x1ZGVfaWdu'
    'b3JlZBgDIAEoCFIOaW5jbHVkZUlnbm9yZWQ=');

@$core.Deprecated('Use listDirectoryResponseDescriptor instead')
const ListDirectoryResponse$json = {
  '1': 'ListDirectoryResponse',
  '2': [
    {
      '1': 'entries',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.DirectoryEntry',
      '10': 'entries'
    },
    {'1': 'truncated', '3': 2, '4': 1, '5': 8, '10': 'truncated'},
  ],
};

/// Descriptor for `ListDirectoryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDirectoryResponseDescriptor = $convert.base64Decode(
    'ChVMaXN0RGlyZWN0b3J5UmVzcG9uc2USOAoHZW50cmllcxgBIAMoCzIeLnZlcmRvci5jb3JlLn'
    'YxLkRpcmVjdG9yeUVudHJ5UgdlbnRyaWVzEhwKCXRydW5jYXRlZBgCIAEoCFIJdHJ1bmNhdGVk');

@$core.Deprecated('Use readWorkspaceFileRequestDescriptor instead')
const ReadWorkspaceFileRequest$json = {
  '1': 'ReadWorkspaceFileRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'relative_path', '3': 2, '4': 1, '5': 9, '10': 'relativePath'},
    {'1': 'offset_bytes', '3': 3, '4': 1, '5': 13, '10': 'offsetBytes'},
    {'1': 'max_bytes', '3': 4, '4': 1, '5': 13, '10': 'maxBytes'},
    {
      '1': 'allow_binary_image',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'allowBinaryImage'
    },
  ],
};

/// Descriptor for `ReadWorkspaceFileRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readWorkspaceFileRequestDescriptor = $convert.base64Decode(
    'ChhSZWFkV29ya3NwYWNlRmlsZVJlcXVlc3QSJQoOd29ya3NwYWNlX3Jvb3QYASABKAlSDXdvcm'
    'tzcGFjZVJvb3QSIwoNcmVsYXRpdmVfcGF0aBgCIAEoCVIMcmVsYXRpdmVQYXRoEiEKDG9mZnNl'
    'dF9ieXRlcxgDIAEoDVILb2Zmc2V0Qnl0ZXMSGwoJbWF4X2J5dGVzGAQgASgNUghtYXhCeXRlcx'
    'IsChJhbGxvd19iaW5hcnlfaW1hZ2UYBSABKAhSEGFsbG93QmluYXJ5SW1hZ2U=');

@$core.Deprecated('Use readWorkspaceFileResponseDescriptor instead')
const ReadWorkspaceFileResponse$json = {
  '1': 'ReadWorkspaceFileResponse',
  '2': [
    {'1': 'text_content', '3': 1, '4': 1, '5': 9, '10': 'textContent'},
    {'1': 'binary_data', '3': 2, '4': 1, '5': 12, '10': 'binaryData'},
    {'1': 'truncated', '3': 3, '4': 1, '5': 8, '10': 'truncated'},
    {'1': 'is_binary', '3': 4, '4': 1, '5': 8, '10': 'isBinary'},
    {'1': 'detected_mime', '3': 5, '4': 1, '5': 9, '10': 'detectedMime'},
    {'1': 'total_bytes', '3': 6, '4': 1, '5': 4, '10': 'totalBytes'},
    {'1': 'sha256', '3': 7, '4': 1, '5': 9, '10': 'sha256'},
  ],
};

/// Descriptor for `ReadWorkspaceFileResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readWorkspaceFileResponseDescriptor = $convert.base64Decode(
    'ChlSZWFkV29ya3NwYWNlRmlsZVJlc3BvbnNlEiEKDHRleHRfY29udGVudBgBIAEoCVILdGV4dE'
    'NvbnRlbnQSHwoLYmluYXJ5X2RhdGEYAiABKAxSCmJpbmFyeURhdGESHAoJdHJ1bmNhdGVkGAMg'
    'ASgIUgl0cnVuY2F0ZWQSGwoJaXNfYmluYXJ5GAQgASgIUghpc0JpbmFyeRIjCg1kZXRlY3RlZF'
    '9taW1lGAUgASgJUgxkZXRlY3RlZE1pbWUSHwoLdG90YWxfYnl0ZXMYBiABKARSCnRvdGFsQnl0'
    'ZXMSFgoGc2hhMjU2GAcgASgJUgZzaGEyNTY=');

@$core.Deprecated('Use readExternalFileRequestDescriptor instead')
const ReadExternalFileRequest$json = {
  '1': 'ReadExternalFileRequest',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'offset_bytes', '3': 2, '4': 1, '5': 13, '10': 'offsetBytes'},
    {'1': 'max_bytes', '3': 3, '4': 1, '5': 13, '10': 'maxBytes'},
    {
      '1': 'allow_binary_image',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'allowBinaryImage'
    },
  ],
};

/// Descriptor for `ReadExternalFileRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readExternalFileRequestDescriptor = $convert.base64Decode(
    'ChdSZWFkRXh0ZXJuYWxGaWxlUmVxdWVzdBISCgRwYXRoGAEgASgJUgRwYXRoEiEKDG9mZnNldF'
    '9ieXRlcxgCIAEoDVILb2Zmc2V0Qnl0ZXMSGwoJbWF4X2J5dGVzGAMgASgNUghtYXhCeXRlcxIs'
    'ChJhbGxvd19iaW5hcnlfaW1hZ2UYBCABKAhSEGFsbG93QmluYXJ5SW1hZ2U=');

@$core.Deprecated('Use readExternalFileResponseDescriptor instead')
const ReadExternalFileResponse$json = {
  '1': 'ReadExternalFileResponse',
  '2': [
    {'1': 'text_content', '3': 1, '4': 1, '5': 9, '10': 'textContent'},
    {'1': 'binary_data', '3': 2, '4': 1, '5': 12, '10': 'binaryData'},
    {'1': 'truncated', '3': 3, '4': 1, '5': 8, '10': 'truncated'},
    {'1': 'is_binary', '3': 4, '4': 1, '5': 8, '10': 'isBinary'},
    {'1': 'detected_mime', '3': 5, '4': 1, '5': 9, '10': 'detectedMime'},
    {'1': 'total_bytes', '3': 6, '4': 1, '5': 4, '10': 'totalBytes'},
    {'1': 'sha256', '3': 7, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'resolved_path', '3': 8, '4': 1, '5': 9, '10': 'resolvedPath'},
  ],
};

/// Descriptor for `ReadExternalFileResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readExternalFileResponseDescriptor = $convert.base64Decode(
    'ChhSZWFkRXh0ZXJuYWxGaWxlUmVzcG9uc2USIQoMdGV4dF9jb250ZW50GAEgASgJUgt0ZXh0Q2'
    '9udGVudBIfCgtiaW5hcnlfZGF0YRgCIAEoDFIKYmluYXJ5RGF0YRIcCgl0cnVuY2F0ZWQYAyAB'
    'KAhSCXRydW5jYXRlZBIbCglpc19iaW5hcnkYBCABKAhSCGlzQmluYXJ5EiMKDWRldGVjdGVkX2'
    '1pbWUYBSABKAlSDGRldGVjdGVkTWltZRIfCgt0b3RhbF9ieXRlcxgGIAEoBFIKdG90YWxCeXRl'
    'cxIWCgZzaGEyNTYYByABKAlSBnNoYTI1NhIjCg1yZXNvbHZlZF9wYXRoGAggASgJUgxyZXNvbH'
    'ZlZFBhdGg=');

@$core.Deprecated('Use watchWorkspaceDirsRequestDescriptor instead')
const WatchWorkspaceDirsRequest$json = {
  '1': 'WatchWorkspaceDirsRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'relative_dirs', '3': 2, '4': 3, '5': 9, '10': 'relativeDirs'},
    {'1': 'include_git_dir', '3': 3, '4': 1, '5': 8, '10': 'includeGitDir'},
  ],
};

/// Descriptor for `WatchWorkspaceDirsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchWorkspaceDirsRequestDescriptor = $convert.base64Decode(
    'ChlXYXRjaFdvcmtzcGFjZURpcnNSZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg13b3'
    'Jrc3BhY2VSb290EiMKDXJlbGF0aXZlX2RpcnMYAiADKAlSDHJlbGF0aXZlRGlycxImCg9pbmNs'
    'dWRlX2dpdF9kaXIYAyABKAhSDWluY2x1ZGVHaXREaXI=');

@$core.Deprecated('Use watchWorkspaceDirsResponseDescriptor instead')
const WatchWorkspaceDirsResponse$json = {
  '1': 'WatchWorkspaceDirsResponse',
  '2': [
    {'1': 'watched_count', '3': 1, '4': 1, '5': 13, '10': 'watchedCount'},
    {'1': 'truncated', '3': 2, '4': 1, '5': 8, '10': 'truncated'},
    {'1': 'workspace_root', '3': 3, '4': 1, '5': 9, '10': 'workspaceRoot'},
  ],
};

/// Descriptor for `WatchWorkspaceDirsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchWorkspaceDirsResponseDescriptor =
    $convert.base64Decode(
        'ChpXYXRjaFdvcmtzcGFjZURpcnNSZXNwb25zZRIjCg13YXRjaGVkX2NvdW50GAEgASgNUgx3YX'
        'RjaGVkQ291bnQSHAoJdHJ1bmNhdGVkGAIgASgIUgl0cnVuY2F0ZWQSJQoOd29ya3NwYWNlX3Jv'
        'b3QYAyABKAlSDXdvcmtzcGFjZVJvb3Q=');
