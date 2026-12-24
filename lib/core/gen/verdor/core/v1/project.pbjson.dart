// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/project.proto.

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

@$core.Deprecated('Use pathTranslateDirectionDescriptor instead')
const PathTranslateDirection$json = {
  '1': 'PathTranslateDirection',
  '2': [
    {'1': 'PATH_TRANSLATE_DIRECTION_UNSPECIFIED', '2': 0},
    {'1': 'PATH_TRANSLATE_DIRECTION_VIRTUAL_TO_REAL', '2': 1},
    {'1': 'PATH_TRANSLATE_DIRECTION_REAL_TO_VIRTUAL', '2': 2},
  ],
};

/// Descriptor for `PathTranslateDirection`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pathTranslateDirectionDescriptor = $convert.base64Decode(
    'ChZQYXRoVHJhbnNsYXRlRGlyZWN0aW9uEigKJFBBVEhfVFJBTlNMQVRFX0RJUkVDVElPTl9VTl'
    'NQRUNJRklFRBAAEiwKKFBBVEhfVFJBTlNMQVRFX0RJUkVDVElPTl9WSVJUVUFMX1RPX1JFQUwQ'
    'ARIsCihQQVRIX1RSQU5TTEFURV9ESVJFQ1RJT05fUkVBTF9UT19WSVJUVUFMEAI=');

@$core.Deprecated('Use workspacePresetDescriptor instead')
const WorkspacePreset$json = {
  '1': 'WorkspacePreset',
  '2': [
    {'1': 'workspace_id', '3': 1, '4': 1, '5': 9, '10': 'workspaceId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'repo_ids', '3': 3, '4': 3, '5': 9, '10': 'repoIds'},
    {'1': 'revision', '3': 4, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'created_unix_ms', '3': 5, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {'1': 'description', '3': 7, '4': 1, '5': 9, '10': 'description'},
    {'1': 'pinned', '3': 8, '4': 1, '5': 8, '10': 'pinned'},
  ],
};

/// Descriptor for `WorkspacePreset`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workspacePresetDescriptor = $convert.base64Decode(
    'Cg9Xb3Jrc3BhY2VQcmVzZXQSIQoMd29ya3NwYWNlX2lkGAEgASgJUgt3b3Jrc3BhY2VJZBISCg'
    'RuYW1lGAIgASgJUgRuYW1lEhkKCHJlcG9faWRzGAMgAygJUgdyZXBvSWRzEhoKCHJldmlzaW9u'
    'GAQgASgEUghyZXZpc2lvbhImCg9jcmVhdGVkX3VuaXhfbXMYBSABKANSDWNyZWF0ZWRVbml4TX'
    'MSJgoPdXBkYXRlZF91bml4X21zGAYgASgDUg11cGRhdGVkVW5peE1zEiAKC2Rlc2NyaXB0aW9u'
    'GAcgASgJUgtkZXNjcmlwdGlvbhIWCgZwaW5uZWQYCCABKAhSBnBpbm5lZA==');

@$core.Deprecated('Use listWorkspacePresetsRequestDescriptor instead')
const ListWorkspacePresetsRequest$json = {
  '1': 'ListWorkspacePresetsRequest',
};

/// Descriptor for `ListWorkspacePresetsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listWorkspacePresetsRequestDescriptor =
    $convert.base64Decode('ChtMaXN0V29ya3NwYWNlUHJlc2V0c1JlcXVlc3Q=');

@$core.Deprecated('Use listWorkspacePresetsResponseDescriptor instead')
const ListWorkspacePresetsResponse$json = {
  '1': 'ListWorkspacePresetsResponse',
  '2': [
    {
      '1': 'presets',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.WorkspacePreset',
      '10': 'presets'
    },
  ],
};

/// Descriptor for `ListWorkspacePresetsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listWorkspacePresetsResponseDescriptor =
    $convert.base64Decode(
        'ChxMaXN0V29ya3NwYWNlUHJlc2V0c1Jlc3BvbnNlEjkKB3ByZXNldHMYASADKAsyHy52ZXJkb3'
        'IuY29yZS52MS5Xb3Jrc3BhY2VQcmVzZXRSB3ByZXNldHM=');

@$core.Deprecated('Use saveWorkspacePresetRequestDescriptor instead')
const SaveWorkspacePresetRequest$json = {
  '1': 'SaveWorkspacePresetRequest',
  '2': [
    {'1': 'workspace_id', '3': 1, '4': 1, '5': 9, '10': 'workspaceId'},
    {
      '1': 'expected_revision',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'repo_ids', '3': 4, '4': 3, '5': 9, '10': 'repoIds'},
    {'1': 'description', '3': 5, '4': 1, '5': 9, '10': 'description'},
    {'1': 'pinned', '3': 6, '4': 1, '5': 8, '10': 'pinned'},
  ],
};

/// Descriptor for `SaveWorkspacePresetRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List saveWorkspacePresetRequestDescriptor = $convert.base64Decode(
    'ChpTYXZlV29ya3NwYWNlUHJlc2V0UmVxdWVzdBIhCgx3b3Jrc3BhY2VfaWQYASABKAlSC3dvcm'
    'tzcGFjZUlkEisKEWV4cGVjdGVkX3JldmlzaW9uGAIgASgEUhBleHBlY3RlZFJldmlzaW9uEhIK'
    'BG5hbWUYAyABKAlSBG5hbWUSGQoIcmVwb19pZHMYBCADKAlSB3JlcG9JZHMSIAoLZGVzY3JpcH'
    'Rpb24YBSABKAlSC2Rlc2NyaXB0aW9uEhYKBnBpbm5lZBgGIAEoCFIGcGlubmVk');

@$core.Deprecated('Use saveWorkspacePresetResponseDescriptor instead')
const SaveWorkspacePresetResponse$json = {
  '1': 'SaveWorkspacePresetResponse',
  '2': [
    {
      '1': 'preset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.WorkspacePreset',
      '10': 'preset'
    },
  ],
};

/// Descriptor for `SaveWorkspacePresetResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List saveWorkspacePresetResponseDescriptor =
    $convert.base64Decode(
        'ChtTYXZlV29ya3NwYWNlUHJlc2V0UmVzcG9uc2USNwoGcHJlc2V0GAEgASgLMh8udmVyZG9yLm'
        'NvcmUudjEuV29ya3NwYWNlUHJlc2V0UgZwcmVzZXQ=');

@$core.Deprecated('Use deleteWorkspacePresetRequestDescriptor instead')
const DeleteWorkspacePresetRequest$json = {
  '1': 'DeleteWorkspacePresetRequest',
  '2': [
    {'1': 'workspace_id', '3': 1, '4': 1, '5': 9, '10': 'workspaceId'},
    {
      '1': 'expected_revision',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
  ],
};

/// Descriptor for `DeleteWorkspacePresetRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteWorkspacePresetRequestDescriptor =
    $convert.base64Decode(
        'ChxEZWxldGVXb3Jrc3BhY2VQcmVzZXRSZXF1ZXN0EiEKDHdvcmtzcGFjZV9pZBgBIAEoCVILd2'
        '9ya3NwYWNlSWQSKwoRZXhwZWN0ZWRfcmV2aXNpb24YAiABKARSEGV4cGVjdGVkUmV2aXNpb24=');

@$core.Deprecated('Use deleteWorkspacePresetResponseDescriptor instead')
const DeleteWorkspacePresetResponse$json = {
  '1': 'DeleteWorkspacePresetResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
  ],
};

/// Descriptor for `DeleteWorkspacePresetResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteWorkspacePresetResponseDescriptor =
    $convert.base64Decode(
        'Ch1EZWxldGVXb3Jrc3BhY2VQcmVzZXRSZXNwb25zZRIYCgdkZWxldGVkGAEgASgIUgdkZWxldG'
        'Vk');

@$core.Deprecated('Use addWorkspaceToSessionRequestDescriptor instead')
const AddWorkspaceToSessionRequest$json = {
  '1': 'AddWorkspaceToSessionRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {
      '1': 'expected_project_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'expectedProjectId'
    },
    {'1': 'workspace_id', '3': 3, '4': 1, '5': 9, '10': 'workspaceId'},
    {
      '1': 'expected_revision',
      '3': 4,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
  ],
};

/// Descriptor for `AddWorkspaceToSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addWorkspaceToSessionRequestDescriptor = $convert.base64Decode(
    'ChxBZGRXb3Jrc3BhY2VUb1Nlc3Npb25SZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3'
    'Npb25JZBIuChNleHBlY3RlZF9wcm9qZWN0X2lkGAIgASgJUhFleHBlY3RlZFByb2plY3RJZBIh'
    'Cgx3b3Jrc3BhY2VfaWQYAyABKAlSC3dvcmtzcGFjZUlkEisKEWV4cGVjdGVkX3JldmlzaW9uGA'
    'QgASgEUhBleHBlY3RlZFJldmlzaW9u');

@$core.Deprecated('Use addWorkspaceToSessionResponseDescriptor instead')
const AddWorkspaceToSessionResponse$json = {
  '1': 'AddWorkspaceToSessionResponse',
  '2': [
    {
      '1': 'project',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectSummary',
      '10': 'project'
    },
    {'1': 'added_repo_ids', '3': 2, '4': 3, '5': 9, '10': 'addedRepoIds'},
    {'1': 'existing_repo_ids', '3': 3, '4': 3, '5': 9, '10': 'existingRepoIds'},
  ],
};

/// Descriptor for `AddWorkspaceToSessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addWorkspaceToSessionResponseDescriptor = $convert.base64Decode(
    'Ch1BZGRXb3Jrc3BhY2VUb1Nlc3Npb25SZXNwb25zZRI4Cgdwcm9qZWN0GAEgASgLMh4udmVyZG'
    '9yLmNvcmUudjEuUHJvamVjdFN1bW1hcnlSB3Byb2plY3QSJAoOYWRkZWRfcmVwb19pZHMYAiAD'
    'KAlSDGFkZGVkUmVwb0lkcxIqChFleGlzdGluZ19yZXBvX2lkcxgDIAMoCVIPZXhpc3RpbmdSZX'
    'BvSWRz');

@$core.Deprecated('Use repoGitMetaDescriptor instead')
const RepoGitMeta$json = {
  '1': 'RepoGitMeta',
  '2': [
    {'1': 'is_git_repo', '3': 1, '4': 1, '5': 8, '10': 'isGitRepo'},
    {'1': 'host_kind', '3': 2, '4': 1, '5': 9, '10': 'hostKind'},
    {'1': 'remote_owner', '3': 3, '4': 1, '5': 9, '10': 'remoteOwner'},
    {'1': 'remote_repo', '3': 4, '4': 1, '5': 9, '10': 'remoteRepo'},
    {'1': 'remote_web_url', '3': 5, '4': 1, '5': 9, '10': 'remoteWebUrl'},
    {'1': 'current_branch', '3': 6, '4': 1, '5': 9, '10': 'currentBranch'},
  ],
};

/// Descriptor for `RepoGitMeta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List repoGitMetaDescriptor = $convert.base64Decode(
    'CgtSZXBvR2l0TWV0YRIeCgtpc19naXRfcmVwbxgBIAEoCFIJaXNHaXRSZXBvEhsKCWhvc3Rfa2'
    'luZBgCIAEoCVIIaG9zdEtpbmQSIQoMcmVtb3RlX293bmVyGAMgASgJUgtyZW1vdGVPd25lchIf'
    'CgtyZW1vdGVfcmVwbxgEIAEoCVIKcmVtb3RlUmVwbxIkCg5yZW1vdGVfd2ViX3VybBgFIAEoCV'
    'IMcmVtb3RlV2ViVXJsEiUKDmN1cnJlbnRfYnJhbmNoGAYgASgJUg1jdXJyZW50QnJhbmNo');

@$core.Deprecated('Use repoContextFileDescriptor instead')
const RepoContextFile$json = {
  '1': 'RepoContextFile',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'path', '3': 2, '4': 1, '5': 9, '10': 'path'},
    {'1': 'size_bytes', '3': 3, '4': 1, '5': 3, '10': 'sizeBytes'},
  ],
};

/// Descriptor for `RepoContextFile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List repoContextFileDescriptor = $convert.base64Decode(
    'Cg9SZXBvQ29udGV4dEZpbGUSEgoEbmFtZRgBIAEoCVIEbmFtZRISCgRwYXRoGAIgASgJUgRwYX'
    'RoEh0KCnNpemVfYnl0ZXMYAyABKANSCXNpemVCeXRlcw==');

@$core.Deprecated('Use repoTagRefDescriptor instead')
const RepoTagRef$json = {
  '1': 'RepoTagRef',
  '2': [
    {'1': 'tag_id', '3': 1, '4': 1, '5': 9, '10': 'tagId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'color_token', '3': 4, '4': 1, '5': 9, '10': 'colorToken'},
  ],
};

/// Descriptor for `RepoTagRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List repoTagRefDescriptor = $convert.base64Decode(
    'CgpSZXBvVGFnUmVmEhUKBnRhZ19pZBgBIAEoCVIFdGFnSWQSEgoEbmFtZRgCIAEoCVIEbmFtZR'
    'ISCgRpY29uGAMgASgJUgRpY29uEh8KC2NvbG9yX3Rva2VuGAQgASgJUgpjb2xvclRva2Vu');

@$core.Deprecated('Use registeredRepoDescriptor instead')
const RegisteredRepo$json = {
  '1': 'RegisteredRepo',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'origin_root_path', '3': 3, '4': 1, '5': 9, '10': 'originRootPath'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '10': 'description'},
    {'1': 'tags', '3': 5, '4': 3, '5': 9, '10': 'tags'},
    {'1': 'created_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {'1': 'revision', '3': 8, '4': 1, '5': 4, '10': 'revision'},
    {
      '1': 'git_meta',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RepoGitMeta',
      '10': 'gitMeta'
    },
    {'1': 'icon_data_url', '3': 10, '4': 1, '5': 9, '10': 'iconDataUrl'},
    {'1': 'icon_source', '3': 11, '4': 1, '5': 9, '10': 'iconSource'},
    {
      '1': 'tag_refs',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.RepoTagRef',
      '10': 'tagRefs'
    },
  ],
};

/// Descriptor for `RegisteredRepo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registeredRepoDescriptor = $convert.base64Decode(
    'Cg5SZWdpc3RlcmVkUmVwbxIXCgdyZXBvX2lkGAEgASgJUgZyZXBvSWQSIQoMZGlzcGxheV9uYW'
    '1lGAIgASgJUgtkaXNwbGF5TmFtZRIoChBvcmlnaW5fcm9vdF9wYXRoGAMgASgJUg5vcmlnaW5S'
    'b290UGF0aBIgCgtkZXNjcmlwdGlvbhgEIAEoCVILZGVzY3JpcHRpb24SEgoEdGFncxgFIAMoCV'
    'IEdGFncxImCg9jcmVhdGVkX3VuaXhfbXMYBiABKANSDWNyZWF0ZWRVbml4TXMSJgoPdXBkYXRl'
    'ZF91bml4X21zGAcgASgDUg11cGRhdGVkVW5peE1zEhoKCHJldmlzaW9uGAggASgEUghyZXZpc2'
    'lvbhI2CghnaXRfbWV0YRgJIAEoCzIbLnZlcmRvci5jb3JlLnYxLlJlcG9HaXRNZXRhUgdnaXRN'
    'ZXRhEiIKDWljb25fZGF0YV91cmwYCiABKAlSC2ljb25EYXRhVXJsEh8KC2ljb25fc291cmNlGA'
    'sgASgJUgppY29uU291cmNlEjUKCHRhZ19yZWZzGAwgAygLMhoudmVyZG9yLmNvcmUudjEuUmVw'
    'b1RhZ1JlZlIHdGFnUmVmcw==');

@$core.Deprecated('Use inspectRegisteredRepoRequestDescriptor instead')
const InspectRegisteredRepoRequest$json = {
  '1': 'InspectRegisteredRepoRequest',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'refresh_icon', '3': 2, '4': 1, '5': 8, '10': 'refreshIcon'},
  ],
};

/// Descriptor for `InspectRegisteredRepoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inspectRegisteredRepoRequestDescriptor =
    $convert.base64Decode(
        'ChxJbnNwZWN0UmVnaXN0ZXJlZFJlcG9SZXF1ZXN0EhcKB3JlcG9faWQYASABKAlSBnJlcG9JZB'
        'IhCgxyZWZyZXNoX2ljb24YAiABKAhSC3JlZnJlc2hJY29u');

@$core.Deprecated('Use inspectRegisteredRepoResponseDescriptor instead')
const InspectRegisteredRepoResponse$json = {
  '1': 'InspectRegisteredRepoResponse',
  '2': [
    {
      '1': 'repo',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RegisteredRepo',
      '10': 'repo'
    },
    {'1': 'path_exists', '3': 2, '4': 1, '5': 8, '10': 'pathExists'},
    {
      '1': 'rule_files',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.RepoContextFile',
      '10': 'ruleFiles'
    },
    {'1': 'project_skills', '3': 4, '4': 3, '5': 9, '10': 'projectSkills'},
  ],
};

/// Descriptor for `InspectRegisteredRepoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inspectRegisteredRepoResponseDescriptor = $convert.base64Decode(
    'Ch1JbnNwZWN0UmVnaXN0ZXJlZFJlcG9SZXNwb25zZRIyCgRyZXBvGAEgASgLMh4udmVyZG9yLm'
    'NvcmUudjEuUmVnaXN0ZXJlZFJlcG9SBHJlcG8SHwoLcGF0aF9leGlzdHMYAiABKAhSCnBhdGhF'
    'eGlzdHMSPgoKcnVsZV9maWxlcxgDIAMoCzIfLnZlcmRvci5jb3JlLnYxLlJlcG9Db250ZXh0Rm'
    'lsZVIJcnVsZUZpbGVzEiUKDnByb2plY3Rfc2tpbGxzGAQgAygJUg1wcm9qZWN0U2tpbGxz');

@$core.Deprecated('Use projectMountDescriptor instead')
const ProjectMount$json = {
  '1': 'ProjectMount',
  '2': [
    {'1': 'mount_id', '3': 1, '4': 1, '5': 9, '10': 'mountId'},
    {'1': 'repo_id', '3': 2, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'mount_alias', '3': 3, '4': 1, '5': 9, '10': 'mountAlias'},
    {'1': 'origin_root_path', '3': 4, '4': 1, '5': 9, '10': 'originRootPath'},
    {
      '1': 'active_target_path',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'activeTargetPath'
    },
    {
      '1': 'active_worktree_branch',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'activeWorktreeBranch'
    },
    {'1': 'status', '3': 7, '4': 1, '5': 9, '10': 'status'},
    {'1': 'is_worktree', '3': 8, '4': 1, '5': 8, '10': 'isWorktree'},
    {'1': 'sort_order', '3': 9, '4': 1, '5': 5, '10': 'sortOrder'},
  ],
};

/// Descriptor for `ProjectMount`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List projectMountDescriptor = $convert.base64Decode(
    'CgxQcm9qZWN0TW91bnQSGQoIbW91bnRfaWQYASABKAlSB21vdW50SWQSFwoHcmVwb19pZBgCIA'
    'EoCVIGcmVwb0lkEh8KC21vdW50X2FsaWFzGAMgASgJUgptb3VudEFsaWFzEigKEG9yaWdpbl9y'
    'b290X3BhdGgYBCABKAlSDm9yaWdpblJvb3RQYXRoEiwKEmFjdGl2ZV90YXJnZXRfcGF0aBgFIA'
    'EoCVIQYWN0aXZlVGFyZ2V0UGF0aBI0ChZhY3RpdmVfd29ya3RyZWVfYnJhbmNoGAYgASgJUhRh'
    'Y3RpdmVXb3JrdHJlZUJyYW5jaBIWCgZzdGF0dXMYByABKAlSBnN0YXR1cxIfCgtpc193b3JrdH'
    'JlZRgIIAEoCFIKaXNXb3JrdHJlZRIdCgpzb3J0X29yZGVyGAkgASgFUglzb3J0T3JkZXI=');

@$core.Deprecated('Use projectSummaryDescriptor instead')
const ProjectSummary$json = {
  '1': 'ProjectSummary',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'project_hash', '3': 2, '4': 1, '5': 9, '10': 'projectHash'},
    {'1': 'display_name', '3': 3, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'layout_mode', '3': 4, '4': 1, '5': 9, '10': 'layoutMode'},
    {'1': 'projection_dir', '3': 5, '4': 1, '5': 9, '10': 'projectionDir'},
    {
      '1': 'mounts',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ProjectMount',
      '10': 'mounts'
    },
    {'1': 'created_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 8, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {'1': 'archived_unix_ms', '3': 9, '4': 1, '5': 3, '10': 'archivedUnixMs'},
  ],
};

/// Descriptor for `ProjectSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List projectSummaryDescriptor = $convert.base64Decode(
    'Cg5Qcm9qZWN0U3VtbWFyeRIdCgpwcm9qZWN0X2lkGAEgASgJUglwcm9qZWN0SWQSIQoMcHJvam'
    'VjdF9oYXNoGAIgASgJUgtwcm9qZWN0SGFzaBIhCgxkaXNwbGF5X25hbWUYAyABKAlSC2Rpc3Bs'
    'YXlOYW1lEh8KC2xheW91dF9tb2RlGAQgASgJUgpsYXlvdXRNb2RlEiUKDnByb2plY3Rpb25fZG'
    'lyGAUgASgJUg1wcm9qZWN0aW9uRGlyEjQKBm1vdW50cxgGIAMoCzIcLnZlcmRvci5jb3JlLnYx'
    'LlByb2plY3RNb3VudFIGbW91bnRzEiYKD2NyZWF0ZWRfdW5peF9tcxgHIAEoA1INY3JlYXRlZF'
    'VuaXhNcxImCg91cGRhdGVkX3VuaXhfbXMYCCABKANSDXVwZGF0ZWRVbml4TXMSKAoQYXJjaGl2'
    'ZWRfdW5peF9tcxgJIAEoA1IOYXJjaGl2ZWRVbml4TXM=');

@$core.Deprecated('Use registerRepoRequestDescriptor instead')
const RegisterRepoRequest$json = {
  '1': 'RegisterRepoRequest',
  '2': [
    {'1': 'origin_root_path', '3': 1, '4': 1, '5': 9, '10': 'originRootPath'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'tags', '3': 4, '4': 3, '5': 9, '10': 'tags'},
    {
      '1': 'generate_description',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'generateDescription'
    },
    {'1': 'tag_ids', '3': 6, '4': 3, '5': 9, '10': 'tagIds'},
  ],
};

/// Descriptor for `RegisterRepoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registerRepoRequestDescriptor = $convert.base64Decode(
    'ChNSZWdpc3RlclJlcG9SZXF1ZXN0EigKEG9yaWdpbl9yb290X3BhdGgYASABKAlSDm9yaWdpbl'
    'Jvb3RQYXRoEiEKDGRpc3BsYXlfbmFtZRgCIAEoCVILZGlzcGxheU5hbWUSIAoLZGVzY3JpcHRp'
    'b24YAyABKAlSC2Rlc2NyaXB0aW9uEhIKBHRhZ3MYBCADKAlSBHRhZ3MSMQoUZ2VuZXJhdGVfZG'
    'VzY3JpcHRpb24YBSABKAhSE2dlbmVyYXRlRGVzY3JpcHRpb24SFwoHdGFnX2lkcxgGIAMoCVIG'
    'dGFnSWRz');

@$core.Deprecated('Use registerRepoResponseDescriptor instead')
const RegisterRepoResponse$json = {
  '1': 'RegisterRepoResponse',
  '2': [
    {
      '1': 'repo',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RegisteredRepo',
      '10': 'repo'
    },
    {
      '1': 'description_pending',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'descriptionPending'
    },
  ],
};

/// Descriptor for `RegisterRepoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registerRepoResponseDescriptor = $convert.base64Decode(
    'ChRSZWdpc3RlclJlcG9SZXNwb25zZRIyCgRyZXBvGAEgASgLMh4udmVyZG9yLmNvcmUudjEuUm'
    'VnaXN0ZXJlZFJlcG9SBHJlcG8SLwoTZGVzY3JpcHRpb25fcGVuZGluZxgCIAEoCFISZGVzY3Jp'
    'cHRpb25QZW5kaW5n');

@$core.Deprecated('Use suggestRepoNameRequestDescriptor instead')
const SuggestRepoNameRequest$json = {
  '1': 'SuggestRepoNameRequest',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
  ],
};

/// Descriptor for `SuggestRepoNameRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List suggestRepoNameRequestDescriptor =
    $convert.base64Decode(
        'ChZTdWdnZXN0UmVwb05hbWVSZXF1ZXN0EhcKB3JlcG9faWQYASABKAlSBnJlcG9JZA==');

@$core.Deprecated('Use suggestRepoNameResponseDescriptor instead')
const SuggestRepoNameResponse$json = {
  '1': 'SuggestRepoNameResponse',
  '2': [
    {'1': 'suggested_name', '3': 1, '4': 1, '5': 9, '10': 'suggestedName'},
    {'1': 'revision', '3': 2, '4': 1, '5': 4, '10': 'revision'},
  ],
};

/// Descriptor for `SuggestRepoNameResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List suggestRepoNameResponseDescriptor =
    $convert.base64Decode(
        'ChdTdWdnZXN0UmVwb05hbWVSZXNwb25zZRIlCg5zdWdnZXN0ZWRfbmFtZRgBIAEoCVINc3VnZ2'
        'VzdGVkTmFtZRIaCghyZXZpc2lvbhgCIAEoBFIIcmV2aXNpb24=');

@$core.Deprecated('Use applyRepoNameRequestDescriptor instead')
const ApplyRepoNameRequest$json = {
  '1': 'ApplyRepoNameRequest',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
    {
      '1': 'expected_revision',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
    {'1': 'display_name', '3': 3, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'proposal_id', '3': 4, '4': 1, '5': 9, '10': 'proposalId'},
  ],
};

/// Descriptor for `ApplyRepoNameRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List applyRepoNameRequestDescriptor = $convert.base64Decode(
    'ChRBcHBseVJlcG9OYW1lUmVxdWVzdBIXCgdyZXBvX2lkGAEgASgJUgZyZXBvSWQSKwoRZXhwZW'
    'N0ZWRfcmV2aXNpb24YAiABKARSEGV4cGVjdGVkUmV2aXNpb24SIQoMZGlzcGxheV9uYW1lGAMg'
    'ASgJUgtkaXNwbGF5TmFtZRIfCgtwcm9wb3NhbF9pZBgEIAEoCVIKcHJvcG9zYWxJZA==');

@$core.Deprecated('Use applyRepoNameResponseDescriptor instead')
const ApplyRepoNameResponse$json = {
  '1': 'ApplyRepoNameResponse',
  '2': [
    {
      '1': 'repo',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RegisteredRepo',
      '10': 'repo'
    },
  ],
};

/// Descriptor for `ApplyRepoNameResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List applyRepoNameResponseDescriptor = $convert.base64Decode(
    'ChVBcHBseVJlcG9OYW1lUmVzcG9uc2USMgoEcmVwbxgBIAEoCzIeLnZlcmRvci5jb3JlLnYxLl'
    'JlZ2lzdGVyZWRSZXBvUgRyZXBv');

@$core.Deprecated('Use listRegisteredReposRequestDescriptor instead')
const ListRegisteredReposRequest$json = {
  '1': 'ListRegisteredReposRequest',
  '2': [
    {'1': 'query', '3': 1, '4': 1, '5': 9, '10': 'query'},
  ],
};

/// Descriptor for `ListRegisteredReposRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listRegisteredReposRequestDescriptor =
    $convert.base64Decode(
        'ChpMaXN0UmVnaXN0ZXJlZFJlcG9zUmVxdWVzdBIUCgVxdWVyeRgBIAEoCVIFcXVlcnk=');

@$core.Deprecated('Use listRegisteredReposResponseDescriptor instead')
const ListRegisteredReposResponse$json = {
  '1': 'ListRegisteredReposResponse',
  '2': [
    {
      '1': 'repos',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.RegisteredRepo',
      '10': 'repos'
    },
  ],
};

/// Descriptor for `ListRegisteredReposResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listRegisteredReposResponseDescriptor =
    $convert.base64Decode(
        'ChtMaXN0UmVnaXN0ZXJlZFJlcG9zUmVzcG9uc2USNAoFcmVwb3MYASADKAsyHi52ZXJkb3IuY2'
        '9yZS52MS5SZWdpc3RlcmVkUmVwb1IFcmVwb3M=');

@$core.Deprecated('Use updateRegisteredRepoRequestDescriptor instead')
const UpdateRegisteredRepoRequest$json = {
  '1': 'UpdateRegisteredRepoRequest',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'origin_root_path', '3': 3, '4': 1, '5': 9, '10': 'originRootPath'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '10': 'description'},
    {'1': 'tags', '3': 5, '4': 3, '5': 9, '10': 'tags'},
    {'1': 'update_tags', '3': 6, '4': 1, '5': 8, '10': 'updateTags'},
    {
      '1': 'expected_revision',
      '3': 7,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
    {'1': 'tag_ids', '3': 8, '4': 3, '5': 9, '10': 'tagIds'},
    {'1': 'update_tag_ids', '3': 9, '4': 1, '5': 8, '10': 'updateTagIds'},
  ],
};

/// Descriptor for `UpdateRegisteredRepoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateRegisteredRepoRequestDescriptor = $convert.base64Decode(
    'ChtVcGRhdGVSZWdpc3RlcmVkUmVwb1JlcXVlc3QSFwoHcmVwb19pZBgBIAEoCVIGcmVwb0lkEi'
    'EKDGRpc3BsYXlfbmFtZRgCIAEoCVILZGlzcGxheU5hbWUSKAoQb3JpZ2luX3Jvb3RfcGF0aBgD'
    'IAEoCVIOb3JpZ2luUm9vdFBhdGgSIAoLZGVzY3JpcHRpb24YBCABKAlSC2Rlc2NyaXB0aW9uEh'
    'IKBHRhZ3MYBSADKAlSBHRhZ3MSHwoLdXBkYXRlX3RhZ3MYBiABKAhSCnVwZGF0ZVRhZ3MSKwoR'
    'ZXhwZWN0ZWRfcmV2aXNpb24YByABKARSEGV4cGVjdGVkUmV2aXNpb24SFwoHdGFnX2lkcxgIIA'
    'MoCVIGdGFnSWRzEiQKDnVwZGF0ZV90YWdfaWRzGAkgASgIUgx1cGRhdGVUYWdJZHM=');

@$core.Deprecated('Use updateRegisteredRepoResponseDescriptor instead')
const UpdateRegisteredRepoResponse$json = {
  '1': 'UpdateRegisteredRepoResponse',
  '2': [
    {
      '1': 'repo',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RegisteredRepo',
      '10': 'repo'
    },
  ],
};

/// Descriptor for `UpdateRegisteredRepoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateRegisteredRepoResponseDescriptor =
    $convert.base64Decode(
        'ChxVcGRhdGVSZWdpc3RlcmVkUmVwb1Jlc3BvbnNlEjIKBHJlcG8YASABKAsyHi52ZXJkb3IuY2'
        '9yZS52MS5SZWdpc3RlcmVkUmVwb1IEcmVwbw==');

@$core.Deprecated('Use batchUpdateRepoTagsRequestDescriptor instead')
const BatchUpdateRepoTagsRequest$json = {
  '1': 'BatchUpdateRepoTagsRequest',
  '2': [
    {'1': 'repo_ids', '3': 1, '4': 3, '5': 9, '10': 'repoIds'},
    {'1': 'add_tag_ids', '3': 2, '4': 3, '5': 9, '10': 'addTagIds'},
    {'1': 'remove_tag_ids', '3': 3, '4': 3, '5': 9, '10': 'removeTagIds'},
  ],
};

/// Descriptor for `BatchUpdateRepoTagsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchUpdateRepoTagsRequestDescriptor =
    $convert.base64Decode(
        'ChpCYXRjaFVwZGF0ZVJlcG9UYWdzUmVxdWVzdBIZCghyZXBvX2lkcxgBIAMoCVIHcmVwb0lkcx'
        'IeCgthZGRfdGFnX2lkcxgCIAMoCVIJYWRkVGFnSWRzEiQKDnJlbW92ZV90YWdfaWRzGAMgAygJ'
        'UgxyZW1vdmVUYWdJZHM=');

@$core.Deprecated('Use batchUpdateRepoTagsResponseDescriptor instead')
const BatchUpdateRepoTagsResponse$json = {
  '1': 'BatchUpdateRepoTagsResponse',
  '2': [
    {'1': 'updated_count', '3': 1, '4': 1, '5': 13, '10': 'updatedCount'},
    {
      '1': 'skipped_limit_count',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'skippedLimitCount'
    },
  ],
};

/// Descriptor for `BatchUpdateRepoTagsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchUpdateRepoTagsResponseDescriptor =
    $convert.base64Decode(
        'ChtCYXRjaFVwZGF0ZVJlcG9UYWdzUmVzcG9uc2USIwoNdXBkYXRlZF9jb3VudBgBIAEoDVIMdX'
        'BkYXRlZENvdW50Ei4KE3NraXBwZWRfbGltaXRfY291bnQYAiABKA1SEXNraXBwZWRMaW1pdENv'
        'dW50');

@$core.Deprecated('Use unregisterRepoRequestDescriptor instead')
const UnregisterRepoRequest$json = {
  '1': 'UnregisterRepoRequest',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
  ],
};

/// Descriptor for `UnregisterRepoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unregisterRepoRequestDescriptor =
    $convert.base64Decode(
        'ChVVbnJlZ2lzdGVyUmVwb1JlcXVlc3QSFwoHcmVwb19pZBgBIAEoCVIGcmVwb0lk');

@$core.Deprecated('Use unregisterRepoResponseDescriptor instead')
const UnregisterRepoResponse$json = {
  '1': 'UnregisterRepoResponse',
  '2': [
    {'1': 'removed', '3': 1, '4': 1, '5': 8, '10': 'removed'},
  ],
};

/// Descriptor for `UnregisterRepoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unregisterRepoResponseDescriptor =
    $convert.base64Decode(
        'ChZVbnJlZ2lzdGVyUmVwb1Jlc3BvbnNlEhgKB3JlbW92ZWQYASABKAhSB3JlbW92ZWQ=');

@$core.Deprecated('Use createProjectRequestDescriptor instead')
const CreateProjectRequest$json = {
  '1': 'CreateProjectRequest',
  '2': [
    {'1': 'display_name', '3': 1, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'initial_repo_ids', '3': 2, '4': 3, '5': 9, '10': 'initialRepoIds'},
  ],
};

/// Descriptor for `CreateProjectRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createProjectRequestDescriptor = $convert.base64Decode(
    'ChRDcmVhdGVQcm9qZWN0UmVxdWVzdBIhCgxkaXNwbGF5X25hbWUYASABKAlSC2Rpc3BsYXlOYW'
    '1lEigKEGluaXRpYWxfcmVwb19pZHMYAiADKAlSDmluaXRpYWxSZXBvSWRz');

@$core.Deprecated('Use createProjectResponseDescriptor instead')
const CreateProjectResponse$json = {
  '1': 'CreateProjectResponse',
  '2': [
    {
      '1': 'project',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectSummary',
      '10': 'project'
    },
  ],
};

/// Descriptor for `CreateProjectResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createProjectResponseDescriptor = $convert.base64Decode(
    'ChVDcmVhdGVQcm9qZWN0UmVzcG9uc2USOAoHcHJvamVjdBgBIAEoCzIeLnZlcmRvci5jb3JlLn'
    'YxLlByb2plY3RTdW1tYXJ5Ugdwcm9qZWN0');

@$core.Deprecated('Use listProjectsRequestDescriptor instead')
const ListProjectsRequest$json = {
  '1': 'ListProjectsRequest',
  '2': [
    {'1': 'include_archived', '3': 1, '4': 1, '5': 8, '10': 'includeArchived'},
    {'1': 'limit', '3': 2, '4': 1, '5': 13, '10': 'limit'},
    {'1': 'offset', '3': 3, '4': 1, '5': 13, '10': 'offset'},
  ],
};

/// Descriptor for `ListProjectsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listProjectsRequestDescriptor = $convert.base64Decode(
    'ChNMaXN0UHJvamVjdHNSZXF1ZXN0EikKEGluY2x1ZGVfYXJjaGl2ZWQYASABKAhSD2luY2x1ZG'
    'VBcmNoaXZlZBIUCgVsaW1pdBgCIAEoDVIFbGltaXQSFgoGb2Zmc2V0GAMgASgNUgZvZmZzZXQ=');

@$core.Deprecated('Use listProjectsResponseDescriptor instead')
const ListProjectsResponse$json = {
  '1': 'ListProjectsResponse',
  '2': [
    {
      '1': 'projects',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ProjectSummary',
      '10': 'projects'
    },
    {'1': 'total', '3': 2, '4': 1, '5': 13, '10': 'total'},
  ],
};

/// Descriptor for `ListProjectsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listProjectsResponseDescriptor = $convert.base64Decode(
    'ChRMaXN0UHJvamVjdHNSZXNwb25zZRI6Cghwcm9qZWN0cxgBIAMoCzIeLnZlcmRvci5jb3JlLn'
    'YxLlByb2plY3RTdW1tYXJ5Ughwcm9qZWN0cxIUCgV0b3RhbBgCIAEoDVIFdG90YWw=');

@$core.Deprecated('Use getProjectRequestDescriptor instead')
const GetProjectRequest$json = {
  '1': 'GetProjectRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
  ],
};

/// Descriptor for `GetProjectRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getProjectRequestDescriptor = $convert.base64Decode(
    'ChFHZXRQcm9qZWN0UmVxdWVzdBIdCgpwcm9qZWN0X2lkGAEgASgJUglwcm9qZWN0SWQ=');

@$core.Deprecated('Use getProjectResponseDescriptor instead')
const GetProjectResponse$json = {
  '1': 'GetProjectResponse',
  '2': [
    {
      '1': 'project',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectSummary',
      '10': 'project'
    },
  ],
};

/// Descriptor for `GetProjectResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getProjectResponseDescriptor = $convert.base64Decode(
    'ChJHZXRQcm9qZWN0UmVzcG9uc2USOAoHcHJvamVjdBgBIAEoCzIeLnZlcmRvci5jb3JlLnYxLl'
    'Byb2plY3RTdW1tYXJ5Ugdwcm9qZWN0');

@$core.Deprecated('Use unarchiveProjectRequestDescriptor instead')
const UnarchiveProjectRequest$json = {
  '1': 'UnarchiveProjectRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
  ],
};

/// Descriptor for `UnarchiveProjectRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unarchiveProjectRequestDescriptor =
    $convert.base64Decode(
        'ChdVbmFyY2hpdmVQcm9qZWN0UmVxdWVzdBIdCgpwcm9qZWN0X2lkGAEgASgJUglwcm9qZWN0SW'
        'Q=');

@$core.Deprecated('Use unarchiveProjectResponseDescriptor instead')
const UnarchiveProjectResponse$json = {
  '1': 'UnarchiveProjectResponse',
  '2': [
    {
      '1': 'project',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectSummary',
      '10': 'project'
    },
  ],
};

/// Descriptor for `UnarchiveProjectResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unarchiveProjectResponseDescriptor =
    $convert.base64Decode(
        'ChhVbmFyY2hpdmVQcm9qZWN0UmVzcG9uc2USOAoHcHJvamVjdBgBIAEoCzIeLnZlcmRvci5jb3'
        'JlLnYxLlByb2plY3RTdW1tYXJ5Ugdwcm9qZWN0');

@$core.Deprecated('Use deleteProjectRequestDescriptor instead')
const DeleteProjectRequest$json = {
  '1': 'DeleteProjectRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'archive_only', '3': 2, '4': 1, '5': 8, '10': 'archiveOnly'},
  ],
};

/// Descriptor for `DeleteProjectRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteProjectRequestDescriptor = $convert.base64Decode(
    'ChREZWxldGVQcm9qZWN0UmVxdWVzdBIdCgpwcm9qZWN0X2lkGAEgASgJUglwcm9qZWN0SWQSIQ'
    'oMYXJjaGl2ZV9vbmx5GAIgASgIUgthcmNoaXZlT25seQ==');

@$core.Deprecated('Use deleteProjectResponseDescriptor instead')
const DeleteProjectResponse$json = {
  '1': 'DeleteProjectResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
  ],
};

/// Descriptor for `DeleteProjectResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteProjectResponseDescriptor =
    $convert.base64Decode(
        'ChVEZWxldGVQcm9qZWN0UmVzcG9uc2USGAoHZGVsZXRlZBgBIAEoCFIHZGVsZXRlZA==');

@$core.Deprecated('Use attachProjectMountRequestDescriptor instead')
const AttachProjectMountRequest$json = {
  '1': 'AttachProjectMountRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'repo_id', '3': 2, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'mount_alias', '3': 3, '4': 1, '5': 9, '10': 'mountAlias'},
    {'1': 'worktree_path', '3': 4, '4': 1, '5': 9, '10': 'worktreePath'},
    {'1': 'worktree_branch', '3': 5, '4': 1, '5': 9, '10': 'worktreeBranch'},
  ],
};

/// Descriptor for `AttachProjectMountRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attachProjectMountRequestDescriptor = $convert.base64Decode(
    'ChlBdHRhY2hQcm9qZWN0TW91bnRSZXF1ZXN0Eh0KCnByb2plY3RfaWQYASABKAlSCXByb2plY3'
    'RJZBIXCgdyZXBvX2lkGAIgASgJUgZyZXBvSWQSHwoLbW91bnRfYWxpYXMYAyABKAlSCm1vdW50'
    'QWxpYXMSIwoNd29ya3RyZWVfcGF0aBgEIAEoCVIMd29ya3RyZWVQYXRoEicKD3dvcmt0cmVlX2'
    'JyYW5jaBgFIAEoCVIOd29ya3RyZWVCcmFuY2g=');

@$core.Deprecated('Use attachProjectMountResponseDescriptor instead')
const AttachProjectMountResponse$json = {
  '1': 'AttachProjectMountResponse',
  '2': [
    {
      '1': 'project',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectSummary',
      '10': 'project'
    },
    {
      '1': 'mount',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectMount',
      '10': 'mount'
    },
  ],
};

/// Descriptor for `AttachProjectMountResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attachProjectMountResponseDescriptor =
    $convert.base64Decode(
        'ChpBdHRhY2hQcm9qZWN0TW91bnRSZXNwb25zZRI4Cgdwcm9qZWN0GAEgASgLMh4udmVyZG9yLm'
        'NvcmUudjEuUHJvamVjdFN1bW1hcnlSB3Byb2plY3QSMgoFbW91bnQYAiABKAsyHC52ZXJkb3Iu'
        'Y29yZS52MS5Qcm9qZWN0TW91bnRSBW1vdW50');

@$core.Deprecated('Use detachProjectMountRequestDescriptor instead')
const DetachProjectMountRequest$json = {
  '1': 'DetachProjectMountRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'mount_id', '3': 2, '4': 1, '5': 9, '10': 'mountId'},
    {'1': 'force', '3': 3, '4': 1, '5': 8, '10': 'force'},
  ],
};

/// Descriptor for `DetachProjectMountRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List detachProjectMountRequestDescriptor =
    $convert.base64Decode(
        'ChlEZXRhY2hQcm9qZWN0TW91bnRSZXF1ZXN0Eh0KCnByb2plY3RfaWQYASABKAlSCXByb2plY3'
        'RJZBIZCghtb3VudF9pZBgCIAEoCVIHbW91bnRJZBIUCgVmb3JjZRgDIAEoCFIFZm9yY2U=');

@$core.Deprecated('Use detachProjectMountResponseDescriptor instead')
const DetachProjectMountResponse$json = {
  '1': 'DetachProjectMountResponse',
  '2': [
    {
      '1': 'project',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectSummary',
      '10': 'project'
    },
  ],
};

/// Descriptor for `DetachProjectMountResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List detachProjectMountResponseDescriptor =
    $convert.base64Decode(
        'ChpEZXRhY2hQcm9qZWN0TW91bnRSZXNwb25zZRI4Cgdwcm9qZWN0GAEgASgLMh4udmVyZG9yLm'
        'NvcmUudjEuUHJvamVjdFN1bW1hcnlSB3Byb2plY3Q=');

@$core.Deprecated('Use switchMountWorktreeRequestDescriptor instead')
const SwitchMountWorktreeRequest$json = {
  '1': 'SwitchMountWorktreeRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'mount_id', '3': 2, '4': 1, '5': 9, '10': 'mountId'},
    {
      '1': 'target_worktree_path',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'targetWorktreePath'
    },
    {'1': 'create_branch', '3': 4, '4': 1, '5': 9, '10': 'createBranch'},
    {'1': 'base_ref', '3': 5, '4': 1, '5': 9, '10': 'baseRef'},
    {'1': 'reset_to_origin', '3': 6, '4': 1, '5': 8, '10': 'resetToOrigin'},
    {'1': 'force', '3': 7, '4': 1, '5': 8, '10': 'force'},
  ],
};

/// Descriptor for `SwitchMountWorktreeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List switchMountWorktreeRequestDescriptor = $convert.base64Decode(
    'ChpTd2l0Y2hNb3VudFdvcmt0cmVlUmVxdWVzdBIdCgpwcm9qZWN0X2lkGAEgASgJUglwcm9qZW'
    'N0SWQSGQoIbW91bnRfaWQYAiABKAlSB21vdW50SWQSMAoUdGFyZ2V0X3dvcmt0cmVlX3BhdGgY'
    'AyABKAlSEnRhcmdldFdvcmt0cmVlUGF0aBIjCg1jcmVhdGVfYnJhbmNoGAQgASgJUgxjcmVhdG'
    'VCcmFuY2gSGQoIYmFzZV9yZWYYBSABKAlSB2Jhc2VSZWYSJgoPcmVzZXRfdG9fb3JpZ2luGAYg'
    'ASgIUg1yZXNldFRvT3JpZ2luEhQKBWZvcmNlGAcgASgIUgVmb3JjZQ==');

@$core.Deprecated('Use switchMountWorktreeResponseDescriptor instead')
const SwitchMountWorktreeResponse$json = {
  '1': 'SwitchMountWorktreeResponse',
  '2': [
    {
      '1': 'project',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectSummary',
      '10': 'project'
    },
    {
      '1': 'mount',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ProjectMount',
      '10': 'mount'
    },
  ],
};

/// Descriptor for `SwitchMountWorktreeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List switchMountWorktreeResponseDescriptor =
    $convert.base64Decode(
        'ChtTd2l0Y2hNb3VudFdvcmt0cmVlUmVzcG9uc2USOAoHcHJvamVjdBgBIAEoCzIeLnZlcmRvci'
        '5jb3JlLnYxLlByb2plY3RTdW1tYXJ5Ugdwcm9qZWN0EjIKBW1vdW50GAIgASgLMhwudmVyZG9y'
        'LmNvcmUudjEuUHJvamVjdE1vdW50UgVtb3VudA==');

@$core.Deprecated('Use translateProjectPathsRequestDescriptor instead')
const TranslateProjectPathsRequest$json = {
  '1': 'TranslateProjectPathsRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {
      '1': 'direction',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PathTranslateDirection',
      '10': 'direction'
    },
    {'1': 'paths', '3': 3, '4': 3, '5': 9, '10': 'paths'},
    {'1': 'at_unix_ms', '3': 4, '4': 1, '5': 3, '10': 'atUnixMs'},
  ],
};

/// Descriptor for `TranslateProjectPathsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List translateProjectPathsRequestDescriptor = $convert.base64Decode(
    'ChxUcmFuc2xhdGVQcm9qZWN0UGF0aHNSZXF1ZXN0Eh0KCnByb2plY3RfaWQYASABKAlSCXByb2'
    'plY3RJZBJECglkaXJlY3Rpb24YAiABKA4yJi52ZXJkb3IuY29yZS52MS5QYXRoVHJhbnNsYXRl'
    'RGlyZWN0aW9uUglkaXJlY3Rpb24SFAoFcGF0aHMYAyADKAlSBXBhdGhzEhwKCmF0X3VuaXhfbX'
    'MYBCABKANSCGF0VW5peE1z');

@$core.Deprecated('Use translatedPathEntryDescriptor instead')
const TranslatedPathEntry$json = {
  '1': 'TranslatedPathEntry',
  '2': [
    {'1': 'input_path', '3': 1, '4': 1, '5': 9, '10': 'inputPath'},
    {'1': 'translated_path', '3': 2, '4': 1, '5': 9, '10': 'translatedPath'},
    {'1': 'mount_id', '3': 3, '4': 1, '5': 9, '10': 'mountId'},
    {'1': 'mount_alias', '3': 4, '4': 1, '5': 9, '10': 'mountAlias'},
    {'1': 'matched', '3': 5, '4': 1, '5': 8, '10': 'matched'},
  ],
};

/// Descriptor for `TranslatedPathEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List translatedPathEntryDescriptor = $convert.base64Decode(
    'ChNUcmFuc2xhdGVkUGF0aEVudHJ5Eh0KCmlucHV0X3BhdGgYASABKAlSCWlucHV0UGF0aBInCg'
    '90cmFuc2xhdGVkX3BhdGgYAiABKAlSDnRyYW5zbGF0ZWRQYXRoEhkKCG1vdW50X2lkGAMgASgJ'
    'Ugdtb3VudElkEh8KC21vdW50X2FsaWFzGAQgASgJUgptb3VudEFsaWFzEhgKB21hdGNoZWQYBS'
    'ABKAhSB21hdGNoZWQ=');

@$core.Deprecated('Use translateProjectPathsResponseDescriptor instead')
const TranslateProjectPathsResponse$json = {
  '1': 'TranslateProjectPathsResponse',
  '2': [
    {
      '1': 'entries',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TranslatedPathEntry',
      '10': 'entries'
    },
  ],
};

/// Descriptor for `TranslateProjectPathsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List translateProjectPathsResponseDescriptor =
    $convert.base64Decode(
        'Ch1UcmFuc2xhdGVQcm9qZWN0UGF0aHNSZXNwb25zZRI9CgdlbnRyaWVzGAEgAygLMiMudmVyZG'
        '9yLmNvcmUudjEuVHJhbnNsYXRlZFBhdGhFbnRyeVIHZW50cmllcw==');

@$core.Deprecated('Use suggestRepoDescriptionRequestDescriptor instead')
const SuggestRepoDescriptionRequest$json = {
  '1': 'SuggestRepoDescriptionRequest',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
  ],
};

/// Descriptor for `SuggestRepoDescriptionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List suggestRepoDescriptionRequestDescriptor =
    $convert.base64Decode(
        'Ch1TdWdnZXN0UmVwb0Rlc2NyaXB0aW9uUmVxdWVzdBIXCgdyZXBvX2lkGAEgASgJUgZyZXBvSW'
        'Q=');

@$core.Deprecated('Use suggestRepoDescriptionResponseDescriptor instead')
const SuggestRepoDescriptionResponse$json = {
  '1': 'SuggestRepoDescriptionResponse',
  '2': [
    {
      '1': 'suggested_description',
      '3': 1,
      '4': 1,
      '5': 9,
      '10': 'suggestedDescription'
    },
    {'1': 'revision', '3': 2, '4': 1, '5': 4, '10': 'revision'},
  ],
};

/// Descriptor for `SuggestRepoDescriptionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List suggestRepoDescriptionResponseDescriptor =
    $convert.base64Decode(
        'Ch5TdWdnZXN0UmVwb0Rlc2NyaXB0aW9uUmVzcG9uc2USMwoVc3VnZ2VzdGVkX2Rlc2NyaXB0aW'
        '9uGAEgASgJUhRzdWdnZXN0ZWREZXNjcmlwdGlvbhIaCghyZXZpc2lvbhgCIAEoBFIIcmV2aXNp'
        'b24=');
