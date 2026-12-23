// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/artifact.proto.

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

@$core.Deprecated('Use commentTargetKindDescriptor instead')
const CommentTargetKind$json = {
  '1': 'CommentTargetKind',
  '2': [
    {'1': 'COMMENT_TARGET_KIND_UNSPECIFIED', '2': 0},
    {'1': 'COMMENT_TARGET_KIND_ARTIFACT', '2': 1},
    {'1': 'COMMENT_TARGET_KIND_WORKSPACE_FILE', '2': 2},
  ],
};

/// Descriptor for `CommentTargetKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commentTargetKindDescriptor = $convert.base64Decode(
    'ChFDb21tZW50VGFyZ2V0S2luZBIjCh9DT01NRU5UX1RBUkdFVF9LSU5EX1VOU1BFQ0lGSUVEEA'
    'ASIAocQ09NTUVOVF9UQVJHRVRfS0lORF9BUlRJRkFDVBABEiYKIkNPTU1FTlRfVEFSR0VUX0tJ'
    'TkRfV09SS1NQQUNFX0ZJTEUQAg==');

@$core.Deprecated('Use commentThreadStatusDescriptor instead')
const CommentThreadStatus$json = {
  '1': 'CommentThreadStatus',
  '2': [
    {'1': 'COMMENT_THREAD_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'COMMENT_THREAD_STATUS_OPEN', '2': 1},
    {'1': 'COMMENT_THREAD_STATUS_RESOLVED', '2': 2},
  ],
};

/// Descriptor for `CommentThreadStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commentThreadStatusDescriptor = $convert.base64Decode(
    'ChNDb21tZW50VGhyZWFkU3RhdHVzEiUKIUNPTU1FTlRfVEhSRUFEX1NUQVRVU19VTlNQRUNJRk'
    'lFRBAAEh4KGkNPTU1FTlRfVEhSRUFEX1NUQVRVU19PUEVOEAESIgoeQ09NTUVOVF9USFJFQURf'
    'U1RBVFVTX1JFU09MVkVEEAI=');

@$core.Deprecated('Use commentAuthorKindDescriptor instead')
const CommentAuthorKind$json = {
  '1': 'CommentAuthorKind',
  '2': [
    {'1': 'COMMENT_AUTHOR_KIND_UNSPECIFIED', '2': 0},
    {'1': 'COMMENT_AUTHOR_KIND_USER', '2': 1},
    {'1': 'COMMENT_AUTHOR_KIND_AGENT', '2': 2},
  ],
};

/// Descriptor for `CommentAuthorKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commentAuthorKindDescriptor = $convert.base64Decode(
    'ChFDb21tZW50QXV0aG9yS2luZBIjCh9DT01NRU5UX0FVVEhPUl9LSU5EX1VOU1BFQ0lGSUVEEA'
    'ASHAoYQ09NTUVOVF9BVVRIT1JfS0lORF9VU0VSEAESHQoZQ09NTUVOVF9BVVRIT1JfS0lORF9B'
    'R0VOVBAC');

@$core.Deprecated('Use artifactDiffChangeKindDescriptor instead')
const ArtifactDiffChangeKind$json = {
  '1': 'ArtifactDiffChangeKind',
  '2': [
    {'1': 'ARTIFACT_DIFF_CHANGE_KIND_UNSPECIFIED', '2': 0},
    {'1': 'ARTIFACT_DIFF_CHANGE_KIND_ADDED', '2': 1},
    {'1': 'ARTIFACT_DIFF_CHANGE_KIND_REMOVED', '2': 2},
    {'1': 'ARTIFACT_DIFF_CHANGE_KIND_MODIFIED', '2': 3},
  ],
};

/// Descriptor for `ArtifactDiffChangeKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List artifactDiffChangeKindDescriptor = $convert.base64Decode(
    'ChZBcnRpZmFjdERpZmZDaGFuZ2VLaW5kEikKJUFSVElGQUNUX0RJRkZfQ0hBTkdFX0tJTkRfVU'
    '5TUEVDSUZJRUQQABIjCh9BUlRJRkFDVF9ESUZGX0NIQU5HRV9LSU5EX0FEREVEEAESJQohQVJU'
    'SUZBQ1RfRElGRl9DSEFOR0VfS0lORF9SRU1PVkVEEAISJgoiQVJUSUZBQ1RfRElGRl9DSEFOR0'
    'VfS0lORF9NT0RJRklFRBAD');

@$core.Deprecated('Use artifactHoldStateDescriptor instead')
const ArtifactHoldState$json = {
  '1': 'ArtifactHoldState',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 3, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'pieces', '3': 4, '4': 3, '5': 9, '10': 'pieces'},
    {'1': 'updated_unix_ms', '3': 5, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `ArtifactHoldState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactHoldStateDescriptor = $convert.base64Decode(
    'ChFBcnRpZmFjdEhvbGRTdGF0ZRIfCgthcnRpZmFjdF9pZBgBIAEoCVIKYXJ0aWZhY3RJZBIdCg'
    'pzZXNzaW9uX2lkGAIgASgJUglzZXNzaW9uSWQSFwoHdHVybl9pZBgDIAEoCVIGdHVybklkEhYK'
    'BnBpZWNlcxgEIAMoCVIGcGllY2VzEiYKD3VwZGF0ZWRfdW5peF9tcxgFIAEoA1INdXBkYXRlZF'
    'VuaXhNcw==');

@$core.Deprecated('Use artifactSummaryDescriptor instead')
const ArtifactSummary$json = {
  '1': 'ArtifactSummary',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'daemon_id', '3': 2, '4': 1, '5': 9, '10': 'daemonId'},
    {'1': 'project_id', '3': 3, '4': 1, '5': 9, '10': 'projectId'},
    {
      '1': 'creator_session_id',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'creatorSessionId'
    },
    {'1': 'latest_session_id', '3': 5, '4': 1, '5': 9, '10': 'latestSessionId'},
    {'1': 'title', '3': 6, '4': 1, '5': 9, '10': 'title'},
    {'1': 'type_name', '3': 7, '4': 1, '5': 9, '10': 'typeName'},
    {
      '1': 'provider_plugin_id',
      '3': 8,
      '4': 1,
      '5': 9,
      '10': 'providerPluginId'
    },
    {'1': 'head_version', '3': 9, '4': 1, '5': 4, '10': 'headVersion'},
    {'1': 'seen_version', '3': 10, '4': 1, '5': 4, '10': 'seenVersion'},
    {'1': 'linked_mount_id', '3': 11, '4': 1, '5': 9, '10': 'linkedMountId'},
    {
      '1': 'linked_relative_path',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'linkedRelativePath'
    },
    {'1': 'created_unix_ms', '3': 13, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 14, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {'1': 'deleted_unix_ms', '3': 15, '4': 1, '5': 3, '10': 'deletedUnixMs'},
    {
      '1': 'open_comment_count',
      '3': 16,
      '4': 1,
      '5': 13,
      '10': 'openCommentCount'
    },
    {
      '1': 'unsent_comment_count',
      '3': 17,
      '4': 1,
      '5': 13,
      '10': 'unsentCommentCount'
    },
    {
      '1': 'active_hold',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactHoldState',
      '10': 'activeHold'
    },
  ],
};

/// Descriptor for `ArtifactSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactSummaryDescriptor = $convert.base64Decode(
    'Cg9BcnRpZmFjdFN1bW1hcnkSHwoLYXJ0aWZhY3RfaWQYASABKAlSCmFydGlmYWN0SWQSGwoJZG'
    'FlbW9uX2lkGAIgASgJUghkYWVtb25JZBIdCgpwcm9qZWN0X2lkGAMgASgJUglwcm9qZWN0SWQS'
    'LAoSY3JlYXRvcl9zZXNzaW9uX2lkGAQgASgJUhBjcmVhdG9yU2Vzc2lvbklkEioKEWxhdGVzdF'
    '9zZXNzaW9uX2lkGAUgASgJUg9sYXRlc3RTZXNzaW9uSWQSFAoFdGl0bGUYBiABKAlSBXRpdGxl'
    'EhsKCXR5cGVfbmFtZRgHIAEoCVIIdHlwZU5hbWUSLAoScHJvdmlkZXJfcGx1Z2luX2lkGAggAS'
    'gJUhBwcm92aWRlclBsdWdpbklkEiEKDGhlYWRfdmVyc2lvbhgJIAEoBFILaGVhZFZlcnNpb24S'
    'IQoMc2Vlbl92ZXJzaW9uGAogASgEUgtzZWVuVmVyc2lvbhImCg9saW5rZWRfbW91bnRfaWQYCy'
    'ABKAlSDWxpbmtlZE1vdW50SWQSMAoUbGlua2VkX3JlbGF0aXZlX3BhdGgYDCABKAlSEmxpbmtl'
    'ZFJlbGF0aXZlUGF0aBImCg9jcmVhdGVkX3VuaXhfbXMYDSABKANSDWNyZWF0ZWRVbml4TXMSJg'
    'oPdXBkYXRlZF91bml4X21zGA4gASgDUg11cGRhdGVkVW5peE1zEiYKD2RlbGV0ZWRfdW5peF9t'
    'cxgPIAEoA1INZGVsZXRlZFVuaXhNcxIsChJvcGVuX2NvbW1lbnRfY291bnQYECABKA1SEG9wZW'
    '5Db21tZW50Q291bnQSMAoUdW5zZW50X2NvbW1lbnRfY291bnQYESABKA1SEnVuc2VudENvbW1l'
    'bnRDb3VudBJCCgthY3RpdmVfaG9sZBgSIAEoCzIhLnZlcmRvci5jb3JlLnYxLkFydGlmYWN0SG'
    '9sZFN0YXRlUgphY3RpdmVIb2xk');

@$core.Deprecated('Use artifactVersionSummaryDescriptor instead')
const ArtifactVersionSummary$json = {
  '1': 'ArtifactVersionSummary',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'version', '3': 2, '4': 1, '5': 4, '10': 'version'},
    {'1': 'type_name', '3': 3, '4': 1, '5': 9, '10': 'typeName'},
    {'1': 'format_version', '3': 4, '4': 1, '5': 13, '10': 'formatVersion'},
    {'1': 'author_session_id', '3': 5, '4': 1, '5': 9, '10': 'authorSessionId'},
    {'1': 'note', '3': 6, '4': 1, '5': 9, '10': 'note'},
    {'1': 'file_count', '3': 7, '4': 1, '5': 13, '10': 'fileCount'},
    {'1': 'total_bytes', '3': 8, '4': 1, '5': 4, '10': 'totalBytes'},
    {'1': 'created_unix_ms', '3': 9, '4': 1, '5': 3, '10': 'createdUnixMs'},
  ],
};

/// Descriptor for `ArtifactVersionSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactVersionSummaryDescriptor = $convert.base64Decode(
    'ChZBcnRpZmFjdFZlcnNpb25TdW1tYXJ5Eh8KC2FydGlmYWN0X2lkGAEgASgJUgphcnRpZmFjdE'
    'lkEhgKB3ZlcnNpb24YAiABKARSB3ZlcnNpb24SGwoJdHlwZV9uYW1lGAMgASgJUgh0eXBlTmFt'
    'ZRIlCg5mb3JtYXRfdmVyc2lvbhgEIAEoDVINZm9ybWF0VmVyc2lvbhIqChFhdXRob3Jfc2Vzc2'
    'lvbl9pZBgFIAEoCVIPYXV0aG9yU2Vzc2lvbklkEhIKBG5vdGUYBiABKAlSBG5vdGUSHQoKZmls'
    'ZV9jb3VudBgHIAEoDVIJZmlsZUNvdW50Eh8KC3RvdGFsX2J5dGVzGAggASgEUgp0b3RhbEJ5dG'
    'VzEiYKD2NyZWF0ZWRfdW5peF9tcxgJIAEoA1INY3JlYXRlZFVuaXhNcw==');

@$core.Deprecated('Use artifactVersionFileDescriptor instead')
const ArtifactVersionFile$json = {
  '1': 'ArtifactVersionFile',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'blob_sha256', '3': 2, '4': 1, '5': 9, '10': 'blobSha256'},
    {'1': 'size_bytes', '3': 3, '4': 1, '5': 4, '10': 'sizeBytes'},
    {'1': 'mime_type', '3': 4, '4': 1, '5': 9, '10': 'mimeType'},
  ],
};

/// Descriptor for `ArtifactVersionFile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactVersionFileDescriptor = $convert.base64Decode(
    'ChNBcnRpZmFjdFZlcnNpb25GaWxlEhIKBHBhdGgYASABKAlSBHBhdGgSHwoLYmxvYl9zaGEyNT'
    'YYAiABKAlSCmJsb2JTaGEyNTYSHQoKc2l6ZV9ieXRlcxgDIAEoBFIJc2l6ZUJ5dGVzEhsKCW1p'
    'bWVfdHlwZRgEIAEoCVIIbWltZVR5cGU=');

@$core.Deprecated('Use artifactFileInputDescriptor instead')
const ArtifactFileInput$json = {
  '1': 'ArtifactFileInput',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'inline_content', '3': 2, '4': 1, '5': 12, '10': 'inlineContent'},
    {'1': 'blob_sha256', '3': 3, '4': 1, '5': 9, '10': 'blobSha256'},
    {'1': 'source_mount_id', '3': 4, '4': 1, '5': 9, '10': 'sourceMountId'},
    {
      '1': 'source_relative_path',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'sourceRelativePath'
    },
    {'1': 'mime_type', '3': 6, '4': 1, '5': 9, '10': 'mimeType'},
  ],
};

/// Descriptor for `ArtifactFileInput`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactFileInputDescriptor = $convert.base64Decode(
    'ChFBcnRpZmFjdEZpbGVJbnB1dBISCgRwYXRoGAEgASgJUgRwYXRoEiUKDmlubGluZV9jb250ZW'
    '50GAIgASgMUg1pbmxpbmVDb250ZW50Eh8KC2Jsb2Jfc2hhMjU2GAMgASgJUgpibG9iU2hhMjU2'
    'EiYKD3NvdXJjZV9tb3VudF9pZBgEIAEoCVINc291cmNlTW91bnRJZBIwChRzb3VyY2VfcmVsYX'
    'RpdmVfcGF0aBgFIAEoCVISc291cmNlUmVsYXRpdmVQYXRoEhsKCW1pbWVfdHlwZRgGIAEoCVII'
    'bWltZVR5cGU=');

@$core.Deprecated('Use artifactTextEditDescriptor instead')
const ArtifactTextEdit$json = {
  '1': 'ArtifactTextEdit',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'old_text', '3': 2, '4': 1, '5': 9, '10': 'oldText'},
    {'1': 'new_text', '3': 3, '4': 1, '5': 9, '10': 'newText'},
    {'1': 'replace_all', '3': 4, '4': 1, '5': 8, '10': 'replaceAll'},
  ],
};

/// Descriptor for `ArtifactTextEdit`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactTextEditDescriptor = $convert.base64Decode(
    'ChBBcnRpZmFjdFRleHRFZGl0EhIKBHBhdGgYASABKAlSBHBhdGgSGQoIb2xkX3RleHQYAiABKA'
    'lSB29sZFRleHQSGQoIbmV3X3RleHQYAyABKAlSB25ld1RleHQSHwoLcmVwbGFjZV9hbGwYBCAB'
    'KAhSCnJlcGxhY2VBbGw=');

@$core.Deprecated('Use artifactDiffEntryDescriptor instead')
const ArtifactDiffEntry$json = {
  '1': 'ArtifactDiffEntry',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {
      '1': 'change_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArtifactDiffChangeKind',
      '10': 'changeKind'
    },
    {'1': 'section_label', '3': 3, '4': 1, '5': 9, '10': 'sectionLabel'},
    {'1': 'block_index', '3': 4, '4': 1, '5': 13, '10': 'blockIndex'},
    {'1': 'before_excerpt', '3': 5, '4': 1, '5': 9, '10': 'beforeExcerpt'},
    {'1': 'after_excerpt', '3': 6, '4': 1, '5': 9, '10': 'afterExcerpt'},
    {'1': 'from_sha256', '3': 7, '4': 1, '5': 9, '10': 'fromSha256'},
    {'1': 'to_sha256', '3': 8, '4': 1, '5': 9, '10': 'toSha256'},
    {'1': 'from_bytes', '3': 9, '4': 1, '5': 4, '10': 'fromBytes'},
    {'1': 'to_bytes', '3': 10, '4': 1, '5': 4, '10': 'toBytes'},
  ],
};

/// Descriptor for `ArtifactDiffEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactDiffEntryDescriptor = $convert.base64Decode(
    'ChFBcnRpZmFjdERpZmZFbnRyeRISCgRwYXRoGAEgASgJUgRwYXRoEkcKC2NoYW5nZV9raW5kGA'
    'IgASgOMiYudmVyZG9yLmNvcmUudjEuQXJ0aWZhY3REaWZmQ2hhbmdlS2luZFIKY2hhbmdlS2lu'
    'ZBIjCg1zZWN0aW9uX2xhYmVsGAMgASgJUgxzZWN0aW9uTGFiZWwSHwoLYmxvY2tfaW5kZXgYBC'
    'ABKA1SCmJsb2NrSW5kZXgSJQoOYmVmb3JlX2V4Y2VycHQYBSABKAlSDWJlZm9yZUV4Y2VycHQS'
    'IwoNYWZ0ZXJfZXhjZXJwdBgGIAEoCVIMYWZ0ZXJFeGNlcnB0Eh8KC2Zyb21fc2hhMjU2GAcgAS'
    'gJUgpmcm9tU2hhMjU2EhsKCXRvX3NoYTI1NhgIIAEoCVIIdG9TaGEyNTYSHQoKZnJvbV9ieXRl'
    'cxgJIAEoBFIJZnJvbUJ5dGVzEhkKCHRvX2J5dGVzGAogASgEUgd0b0J5dGVz');

@$core.Deprecated('Use listArtifactsRequestDescriptor instead')
const ListArtifactsRequest$json = {
  '1': 'ListArtifactsRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'type_name', '3': 3, '4': 1, '5': 9, '10': 'typeName'},
    {'1': 'include_deleted', '3': 4, '4': 1, '5': 8, '10': 'includeDeleted'},
    {'1': 'only_deleted', '3': 5, '4': 1, '5': 8, '10': 'onlyDeleted'},
    {'1': 'query', '3': 6, '4': 1, '5': 9, '10': 'query'},
    {'1': 'page_size', '3': 7, '4': 1, '5': 13, '10': 'pageSize'},
    {'1': 'cursor', '3': 8, '4': 1, '5': 9, '10': 'cursor'},
  ],
};

/// Descriptor for `ListArtifactsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listArtifactsRequestDescriptor = $convert.base64Decode(
    'ChRMaXN0QXJ0aWZhY3RzUmVxdWVzdBIdCgpwcm9qZWN0X2lkGAEgASgJUglwcm9qZWN0SWQSHQ'
    'oKc2Vzc2lvbl9pZBgCIAEoCVIJc2Vzc2lvbklkEhsKCXR5cGVfbmFtZRgDIAEoCVIIdHlwZU5h'
    'bWUSJwoPaW5jbHVkZV9kZWxldGVkGAQgASgIUg5pbmNsdWRlRGVsZXRlZBIhCgxvbmx5X2RlbG'
    'V0ZWQYBSABKAhSC29ubHlEZWxldGVkEhQKBXF1ZXJ5GAYgASgJUgVxdWVyeRIbCglwYWdlX3Np'
    'emUYByABKA1SCHBhZ2VTaXplEhYKBmN1cnNvchgIIAEoCVIGY3Vyc29y');

@$core.Deprecated('Use listArtifactsResponseDescriptor instead')
const ListArtifactsResponse$json = {
  '1': 'ListArtifactsResponse',
  '2': [
    {
      '1': 'artifacts',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactSummary',
      '10': 'artifacts'
    },
    {'1': 'next_cursor', '3': 2, '4': 1, '5': 9, '10': 'nextCursor'},
  ],
};

/// Descriptor for `ListArtifactsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listArtifactsResponseDescriptor = $convert.base64Decode(
    'ChVMaXN0QXJ0aWZhY3RzUmVzcG9uc2USPQoJYXJ0aWZhY3RzGAEgAygLMh8udmVyZG9yLmNvcm'
    'UudjEuQXJ0aWZhY3RTdW1tYXJ5UglhcnRpZmFjdHMSHwoLbmV4dF9jdXJzb3IYAiABKAlSCm5l'
    'eHRDdXJzb3I=');

@$core.Deprecated('Use getArtifactRequestDescriptor instead')
const GetArtifactRequest$json = {
  '1': 'GetArtifactRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'include_deleted', '3': 2, '4': 1, '5': 8, '10': 'includeDeleted'},
  ],
};

/// Descriptor for `GetArtifactRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getArtifactRequestDescriptor = $convert.base64Decode(
    'ChJHZXRBcnRpZmFjdFJlcXVlc3QSHwoLYXJ0aWZhY3RfaWQYASABKAlSCmFydGlmYWN0SWQSJw'
    'oPaW5jbHVkZV9kZWxldGVkGAIgASgIUg5pbmNsdWRlRGVsZXRlZA==');

@$core.Deprecated('Use getArtifactResponseDescriptor instead')
const GetArtifactResponse$json = {
  '1': 'GetArtifactResponse',
  '2': [
    {
      '1': 'artifact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactSummary',
      '10': 'artifact'
    },
    {
      '1': 'head_version_meta',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionSummary',
      '10': 'headVersionMeta'
    },
    {
      '1': 'head_files',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionFile',
      '10': 'headFiles'
    },
  ],
};

/// Descriptor for `GetArtifactResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getArtifactResponseDescriptor = $convert.base64Decode(
    'ChNHZXRBcnRpZmFjdFJlc3BvbnNlEjsKCGFydGlmYWN0GAEgASgLMh8udmVyZG9yLmNvcmUudj'
    'EuQXJ0aWZhY3RTdW1tYXJ5UghhcnRpZmFjdBJSChFoZWFkX3ZlcnNpb25fbWV0YRgCIAEoCzIm'
    'LnZlcmRvci5jb3JlLnYxLkFydGlmYWN0VmVyc2lvblN1bW1hcnlSD2hlYWRWZXJzaW9uTWV0YR'
    'JCCgpoZWFkX2ZpbGVzGAMgAygLMiMudmVyZG9yLmNvcmUudjEuQXJ0aWZhY3RWZXJzaW9uRmls'
    'ZVIJaGVhZEZpbGVz');

@$core.Deprecated('Use listArtifactVersionsRequestDescriptor instead')
const ListArtifactVersionsRequest$json = {
  '1': 'ListArtifactVersionsRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'page_size', '3': 2, '4': 1, '5': 13, '10': 'pageSize'},
    {'1': 'cursor', '3': 3, '4': 1, '5': 9, '10': 'cursor'},
  ],
};

/// Descriptor for `ListArtifactVersionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listArtifactVersionsRequestDescriptor =
    $convert.base64Decode(
        'ChtMaXN0QXJ0aWZhY3RWZXJzaW9uc1JlcXVlc3QSHwoLYXJ0aWZhY3RfaWQYASABKAlSCmFydG'
        'lmYWN0SWQSGwoJcGFnZV9zaXplGAIgASgNUghwYWdlU2l6ZRIWCgZjdXJzb3IYAyABKAlSBmN1'
        'cnNvcg==');

@$core.Deprecated('Use listArtifactVersionsResponseDescriptor instead')
const ListArtifactVersionsResponse$json = {
  '1': 'ListArtifactVersionsResponse',
  '2': [
    {
      '1': 'versions',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionSummary',
      '10': 'versions'
    },
    {'1': 'next_cursor', '3': 2, '4': 1, '5': 9, '10': 'nextCursor'},
  ],
};

/// Descriptor for `ListArtifactVersionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listArtifactVersionsResponseDescriptor =
    $convert.base64Decode(
        'ChxMaXN0QXJ0aWZhY3RWZXJzaW9uc1Jlc3BvbnNlEkIKCHZlcnNpb25zGAEgAygLMiYudmVyZG'
        '9yLmNvcmUudjEuQXJ0aWZhY3RWZXJzaW9uU3VtbWFyeVIIdmVyc2lvbnMSHwoLbmV4dF9jdXJz'
        'b3IYAiABKAlSCm5leHRDdXJzb3I=');

@$core.Deprecated('Use getArtifactVersionRequestDescriptor instead')
const GetArtifactVersionRequest$json = {
  '1': 'GetArtifactVersionRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'version', '3': 2, '4': 1, '5': 4, '10': 'version'},
  ],
};

/// Descriptor for `GetArtifactVersionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getArtifactVersionRequestDescriptor =
    $convert.base64Decode(
        'ChlHZXRBcnRpZmFjdFZlcnNpb25SZXF1ZXN0Eh8KC2FydGlmYWN0X2lkGAEgASgJUgphcnRpZm'
        'FjdElkEhgKB3ZlcnNpb24YAiABKARSB3ZlcnNpb24=');

@$core.Deprecated('Use getArtifactVersionResponseDescriptor instead')
const GetArtifactVersionResponse$json = {
  '1': 'GetArtifactVersionResponse',
  '2': [
    {
      '1': 'version_meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionSummary',
      '10': 'versionMeta'
    },
    {
      '1': 'files',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionFile',
      '10': 'files'
    },
  ],
};

/// Descriptor for `GetArtifactVersionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getArtifactVersionResponseDescriptor =
    $convert.base64Decode(
        'ChpHZXRBcnRpZmFjdFZlcnNpb25SZXNwb25zZRJJCgx2ZXJzaW9uX21ldGEYASABKAsyJi52ZX'
        'Jkb3IuY29yZS52MS5BcnRpZmFjdFZlcnNpb25TdW1tYXJ5Ugt2ZXJzaW9uTWV0YRI5CgVmaWxl'
        'cxgCIAMoCzIjLnZlcmRvci5jb3JlLnYxLkFydGlmYWN0VmVyc2lvbkZpbGVSBWZpbGVz');

@$core.Deprecated('Use getArtifactDiffRequestDescriptor instead')
const GetArtifactDiffRequest$json = {
  '1': 'GetArtifactDiffRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'from_version', '3': 2, '4': 1, '5': 4, '10': 'fromVersion'},
    {'1': 'to_version', '3': 3, '4': 1, '5': 4, '10': 'toVersion'},
  ],
};

/// Descriptor for `GetArtifactDiffRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getArtifactDiffRequestDescriptor = $convert.base64Decode(
    'ChZHZXRBcnRpZmFjdERpZmZSZXF1ZXN0Eh8KC2FydGlmYWN0X2lkGAEgASgJUgphcnRpZmFjdE'
    'lkEiEKDGZyb21fdmVyc2lvbhgCIAEoBFILZnJvbVZlcnNpb24SHQoKdG9fdmVyc2lvbhgDIAEo'
    'BFIJdG9WZXJzaW9u');

@$core.Deprecated('Use getArtifactDiffResponseDescriptor instead')
const GetArtifactDiffResponse$json = {
  '1': 'GetArtifactDiffResponse',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'from_version', '3': 2, '4': 1, '5': 4, '10': 'fromVersion'},
    {'1': 'to_version', '3': 3, '4': 1, '5': 4, '10': 'toVersion'},
    {
      '1': 'entries',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactDiffEntry',
      '10': 'entries'
    },
    {'1': 'changed_paths', '3': 5, '4': 3, '5': 9, '10': 'changedPaths'},
  ],
};

/// Descriptor for `GetArtifactDiffResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getArtifactDiffResponseDescriptor = $convert.base64Decode(
    'ChdHZXRBcnRpZmFjdERpZmZSZXNwb25zZRIfCgthcnRpZmFjdF9pZBgBIAEoCVIKYXJ0aWZhY3'
    'RJZBIhCgxmcm9tX3ZlcnNpb24YAiABKARSC2Zyb21WZXJzaW9uEh0KCnRvX3ZlcnNpb24YAyAB'
    'KARSCXRvVmVyc2lvbhI7CgdlbnRyaWVzGAQgAygLMiEudmVyZG9yLmNvcmUudjEuQXJ0aWZhY3'
    'REaWZmRW50cnlSB2VudHJpZXMSIwoNY2hhbmdlZF9wYXRocxgFIAMoCVIMY2hhbmdlZFBhdGhz');

@$core.Deprecated('Use uploadArtifactBlobChunkRequestDescriptor instead')
const UploadArtifactBlobChunkRequest$json = {
  '1': 'UploadArtifactBlobChunkRequest',
  '2': [
    {'1': 'upload_id', '3': 1, '4': 1, '5': 9, '10': 'uploadId'},
    {'1': 'offset', '3': 2, '4': 1, '5': 4, '10': 'offset'},
    {'1': 'chunk', '3': 3, '4': 1, '5': 12, '10': 'chunk'},
    {'1': 'total_bytes', '3': 4, '4': 1, '5': 4, '10': 'totalBytes'},
    {'1': 'expected_sha256', '3': 5, '4': 1, '5': 9, '10': 'expectedSha256'},
    {'1': 'is_final', '3': 6, '4': 1, '5': 8, '10': 'isFinal'},
  ],
};

/// Descriptor for `UploadArtifactBlobChunkRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uploadArtifactBlobChunkRequestDescriptor =
    $convert.base64Decode(
        'Ch5VcGxvYWRBcnRpZmFjdEJsb2JDaHVua1JlcXVlc3QSGwoJdXBsb2FkX2lkGAEgASgJUgh1cG'
        'xvYWRJZBIWCgZvZmZzZXQYAiABKARSBm9mZnNldBIUCgVjaHVuaxgDIAEoDFIFY2h1bmsSHwoL'
        'dG90YWxfYnl0ZXMYBCABKARSCnRvdGFsQnl0ZXMSJwoPZXhwZWN0ZWRfc2hhMjU2GAUgASgJUg'
        '5leHBlY3RlZFNoYTI1NhIZCghpc19maW5hbBgGIAEoCFIHaXNGaW5hbA==');

@$core.Deprecated('Use uploadArtifactBlobChunkResponseDescriptor instead')
const UploadArtifactBlobChunkResponse$json = {
  '1': 'UploadArtifactBlobChunkResponse',
  '2': [
    {'1': 'upload_id', '3': 1, '4': 1, '5': 9, '10': 'uploadId'},
    {'1': 'received_bytes', '3': 2, '4': 1, '5': 4, '10': 'receivedBytes'},
    {'1': 'finalized', '3': 3, '4': 1, '5': 8, '10': 'finalized'},
    {'1': 'blob_sha256', '3': 4, '4': 1, '5': 9, '10': 'blobSha256'},
    {'1': 'size_bytes', '3': 5, '4': 1, '5': 4, '10': 'sizeBytes'},
  ],
};

/// Descriptor for `UploadArtifactBlobChunkResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uploadArtifactBlobChunkResponseDescriptor =
    $convert.base64Decode(
        'Ch9VcGxvYWRBcnRpZmFjdEJsb2JDaHVua1Jlc3BvbnNlEhsKCXVwbG9hZF9pZBgBIAEoCVIIdX'
        'Bsb2FkSWQSJQoOcmVjZWl2ZWRfYnl0ZXMYAiABKARSDXJlY2VpdmVkQnl0ZXMSHAoJZmluYWxp'
        'emVkGAMgASgIUglmaW5hbGl6ZWQSHwoLYmxvYl9zaGEyNTYYBCABKAlSCmJsb2JTaGEyNTYSHQ'
        'oKc2l6ZV9ieXRlcxgFIAEoBFIJc2l6ZUJ5dGVz');

@$core.Deprecated('Use abortArtifactBlobUploadRequestDescriptor instead')
const AbortArtifactBlobUploadRequest$json = {
  '1': 'AbortArtifactBlobUploadRequest',
  '2': [
    {'1': 'upload_id', '3': 1, '4': 1, '5': 9, '10': 'uploadId'},
  ],
};

/// Descriptor for `AbortArtifactBlobUploadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List abortArtifactBlobUploadRequestDescriptor =
    $convert.base64Decode(
        'Ch5BYm9ydEFydGlmYWN0QmxvYlVwbG9hZFJlcXVlc3QSGwoJdXBsb2FkX2lkGAEgASgJUgh1cG'
        'xvYWRJZA==');

@$core.Deprecated('Use abortArtifactBlobUploadResponseDescriptor instead')
const AbortArtifactBlobUploadResponse$json = {
  '1': 'AbortArtifactBlobUploadResponse',
  '2': [
    {'1': 'aborted', '3': 1, '4': 1, '5': 8, '10': 'aborted'},
  ],
};

/// Descriptor for `AbortArtifactBlobUploadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List abortArtifactBlobUploadResponseDescriptor =
    $convert.base64Decode(
        'Ch9BYm9ydEFydGlmYWN0QmxvYlVwbG9hZFJlc3BvbnNlEhgKB2Fib3J0ZWQYASABKAhSB2Fib3'
        'J0ZWQ=');

@$core.Deprecated('Use pullArtifactBlobRequestDescriptor instead')
const PullArtifactBlobRequest$json = {
  '1': 'PullArtifactBlobRequest',
  '2': [
    {'1': 'blob_sha256', '3': 1, '4': 1, '5': 9, '10': 'blobSha256'},
    {'1': 'offset', '3': 2, '4': 1, '5': 4, '10': 'offset'},
    {'1': 'chunk_bytes', '3': 3, '4': 1, '5': 13, '10': 'chunkBytes'},
  ],
};

/// Descriptor for `PullArtifactBlobRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pullArtifactBlobRequestDescriptor = $convert.base64Decode(
    'ChdQdWxsQXJ0aWZhY3RCbG9iUmVxdWVzdBIfCgtibG9iX3NoYTI1NhgBIAEoCVIKYmxvYlNoYT'
    'I1NhIWCgZvZmZzZXQYAiABKARSBm9mZnNldBIfCgtjaHVua19ieXRlcxgDIAEoDVIKY2h1bmtC'
    'eXRlcw==');

@$core.Deprecated('Use pullArtifactBlobResponseDescriptor instead')
const PullArtifactBlobResponse$json = {
  '1': 'PullArtifactBlobResponse',
  '2': [
    {'1': 'blob_sha256', '3': 1, '4': 1, '5': 9, '10': 'blobSha256'},
    {'1': 'offset', '3': 2, '4': 1, '5': 4, '10': 'offset'},
    {'1': 'total_bytes', '3': 3, '4': 1, '5': 4, '10': 'totalBytes'},
    {'1': 'chunk', '3': 4, '4': 1, '5': 12, '10': 'chunk'},
    {'1': 'eof', '3': 5, '4': 1, '5': 8, '10': 'eof'},
  ],
};

/// Descriptor for `PullArtifactBlobResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pullArtifactBlobResponseDescriptor = $convert.base64Decode(
    'ChhQdWxsQXJ0aWZhY3RCbG9iUmVzcG9uc2USHwoLYmxvYl9zaGEyNTYYASABKAlSCmJsb2JTaG'
    'EyNTYSFgoGb2Zmc2V0GAIgASgEUgZvZmZzZXQSHwoLdG90YWxfYnl0ZXMYAyABKARSCnRvdGFs'
    'Qnl0ZXMSFAoFY2h1bmsYBCABKAxSBWNodW5rEhAKA2VvZhgFIAEoCFIDZW9m');

@$core.Deprecated('Use createArtifactRequestDescriptor instead')
const CreateArtifactRequest$json = {
  '1': 'CreateArtifactRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'type_name', '3': 4, '4': 1, '5': 9, '10': 'typeName'},
    {'1': 'note', '3': 5, '4': 1, '5': 9, '10': 'note'},
    {
      '1': 'files',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactFileInput',
      '10': 'files'
    },
    {'1': 'linked_mount_id', '3': 7, '4': 1, '5': 9, '10': 'linkedMountId'},
    {
      '1': 'linked_relative_path',
      '3': 8,
      '4': 1,
      '5': 9,
      '10': 'linkedRelativePath'
    },
  ],
};

/// Descriptor for `CreateArtifactRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createArtifactRequestDescriptor = $convert.base64Decode(
    'ChVDcmVhdGVBcnRpZmFjdFJlcXVlc3QSHQoKcHJvamVjdF9pZBgBIAEoCVIJcHJvamVjdElkEh'
    '0KCnNlc3Npb25faWQYAiABKAlSCXNlc3Npb25JZBIUCgV0aXRsZRgDIAEoCVIFdGl0bGUSGwoJ'
    'dHlwZV9uYW1lGAQgASgJUgh0eXBlTmFtZRISCgRub3RlGAUgASgJUgRub3RlEjcKBWZpbGVzGA'
    'YgAygLMiEudmVyZG9yLmNvcmUudjEuQXJ0aWZhY3RGaWxlSW5wdXRSBWZpbGVzEiYKD2xpbmtl'
    'ZF9tb3VudF9pZBgHIAEoCVINbGlua2VkTW91bnRJZBIwChRsaW5rZWRfcmVsYXRpdmVfcGF0aB'
    'gIIAEoCVISbGlua2VkUmVsYXRpdmVQYXRo');

@$core.Deprecated('Use createArtifactResponseDescriptor instead')
const CreateArtifactResponse$json = {
  '1': 'CreateArtifactResponse',
  '2': [
    {
      '1': 'artifact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactSummary',
      '10': 'artifact'
    },
    {
      '1': 'version_meta',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionSummary',
      '10': 'versionMeta'
    },
    {
      '1': 'files',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionFile',
      '10': 'files'
    },
  ],
};

/// Descriptor for `CreateArtifactResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createArtifactResponseDescriptor = $convert.base64Decode(
    'ChZDcmVhdGVBcnRpZmFjdFJlc3BvbnNlEjsKCGFydGlmYWN0GAEgASgLMh8udmVyZG9yLmNvcm'
    'UudjEuQXJ0aWZhY3RTdW1tYXJ5UghhcnRpZmFjdBJJCgx2ZXJzaW9uX21ldGEYAiABKAsyJi52'
    'ZXJkb3IuY29yZS52MS5BcnRpZmFjdFZlcnNpb25TdW1tYXJ5Ugt2ZXJzaW9uTWV0YRI5CgVmaW'
    'xlcxgDIAMoCzIjLnZlcmRvci5jb3JlLnYxLkFydGlmYWN0VmVyc2lvbkZpbGVSBWZpbGVz');

@$core.Deprecated('Use updateArtifactRequestDescriptor instead')
const UpdateArtifactRequest$json = {
  '1': 'UpdateArtifactRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'base_version', '3': 2, '4': 1, '5': 4, '10': 'baseVersion'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'title', '3': 4, '4': 1, '5': 9, '10': 'title'},
    {'1': 'note', '3': 5, '4': 1, '5': 9, '10': 'note'},
    {'1': 'replace_all_files', '3': 6, '4': 1, '5': 8, '10': 'replaceAllFiles'},
    {
      '1': 'files',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactFileInput',
      '10': 'files'
    },
    {
      '1': 'edits',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactTextEdit',
      '10': 'edits'
    },
    {'1': 'delete_paths', '3': 9, '4': 3, '5': 9, '10': 'deletePaths'},
    {
      '1': 'linked_expected_sha256',
      '3': 10,
      '4': 1,
      '5': 9,
      '10': 'linkedExpectedSha256'
    },
  ],
};

/// Descriptor for `UpdateArtifactRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateArtifactRequestDescriptor = $convert.base64Decode(
    'ChVVcGRhdGVBcnRpZmFjdFJlcXVlc3QSHwoLYXJ0aWZhY3RfaWQYASABKAlSCmFydGlmYWN0SW'
    'QSIQoMYmFzZV92ZXJzaW9uGAIgASgEUgtiYXNlVmVyc2lvbhIdCgpzZXNzaW9uX2lkGAMgASgJ'
    'UglzZXNzaW9uSWQSFAoFdGl0bGUYBCABKAlSBXRpdGxlEhIKBG5vdGUYBSABKAlSBG5vdGUSKg'
    'oRcmVwbGFjZV9hbGxfZmlsZXMYBiABKAhSD3JlcGxhY2VBbGxGaWxlcxI3CgVmaWxlcxgHIAMo'
    'CzIhLnZlcmRvci5jb3JlLnYxLkFydGlmYWN0RmlsZUlucHV0UgVmaWxlcxI2CgVlZGl0cxgIIA'
    'MoCzIgLnZlcmRvci5jb3JlLnYxLkFydGlmYWN0VGV4dEVkaXRSBWVkaXRzEiEKDGRlbGV0ZV9w'
    'YXRocxgJIAMoCVILZGVsZXRlUGF0aHMSNAoWbGlua2VkX2V4cGVjdGVkX3NoYTI1NhgKIAEoCV'
    'IUbGlua2VkRXhwZWN0ZWRTaGEyNTY=');

@$core.Deprecated('Use updateArtifactResponseDescriptor instead')
const UpdateArtifactResponse$json = {
  '1': 'UpdateArtifactResponse',
  '2': [
    {
      '1': 'artifact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactSummary',
      '10': 'artifact'
    },
    {
      '1': 'version_meta',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionSummary',
      '10': 'versionMeta'
    },
    {
      '1': 'files',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionFile',
      '10': 'files'
    },
    {'1': 'conflict', '3': 4, '4': 1, '5': 8, '10': 'conflict'},
    {'1': 'latest_version', '3': 5, '4': 1, '5': 4, '10': 'latestVersion'},
    {'1': 'changed_paths', '3': 6, '4': 3, '5': 9, '10': 'changedPaths'},
  ],
};

/// Descriptor for `UpdateArtifactResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateArtifactResponseDescriptor = $convert.base64Decode(
    'ChZVcGRhdGVBcnRpZmFjdFJlc3BvbnNlEjsKCGFydGlmYWN0GAEgASgLMh8udmVyZG9yLmNvcm'
    'UudjEuQXJ0aWZhY3RTdW1tYXJ5UghhcnRpZmFjdBJJCgx2ZXJzaW9uX21ldGEYAiABKAsyJi52'
    'ZXJkb3IuY29yZS52MS5BcnRpZmFjdFZlcnNpb25TdW1tYXJ5Ugt2ZXJzaW9uTWV0YRI5CgVmaW'
    'xlcxgDIAMoCzIjLnZlcmRvci5jb3JlLnYxLkFydGlmYWN0VmVyc2lvbkZpbGVSBWZpbGVzEhoK'
    'CGNvbmZsaWN0GAQgASgIUghjb25mbGljdBIlCg5sYXRlc3RfdmVyc2lvbhgFIAEoBFINbGF0ZX'
    'N0VmVyc2lvbhIjCg1jaGFuZ2VkX3BhdGhzGAYgAygJUgxjaGFuZ2VkUGF0aHM=');

@$core.Deprecated('Use restoreArtifactVersionRequestDescriptor instead')
const RestoreArtifactVersionRequest$json = {
  '1': 'RestoreArtifactVersionRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'target_version', '3': 2, '4': 1, '5': 4, '10': 'targetVersion'},
    {'1': 'base_version', '3': 3, '4': 1, '5': 4, '10': 'baseVersion'},
    {'1': 'session_id', '3': 4, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'note', '3': 5, '4': 1, '5': 9, '10': 'note'},
  ],
};

/// Descriptor for `RestoreArtifactVersionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List restoreArtifactVersionRequestDescriptor = $convert.base64Decode(
    'Ch1SZXN0b3JlQXJ0aWZhY3RWZXJzaW9uUmVxdWVzdBIfCgthcnRpZmFjdF9pZBgBIAEoCVIKYX'
    'J0aWZhY3RJZBIlCg50YXJnZXRfdmVyc2lvbhgCIAEoBFINdGFyZ2V0VmVyc2lvbhIhCgxiYXNl'
    'X3ZlcnNpb24YAyABKARSC2Jhc2VWZXJzaW9uEh0KCnNlc3Npb25faWQYBCABKAlSCXNlc3Npb2'
    '5JZBISCgRub3RlGAUgASgJUgRub3Rl');

@$core.Deprecated('Use restoreArtifactVersionResponseDescriptor instead')
const RestoreArtifactVersionResponse$json = {
  '1': 'RestoreArtifactVersionResponse',
  '2': [
    {
      '1': 'artifact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactSummary',
      '10': 'artifact'
    },
    {
      '1': 'version_meta',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionSummary',
      '10': 'versionMeta'
    },
    {
      '1': 'files',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionFile',
      '10': 'files'
    },
  ],
};

/// Descriptor for `RestoreArtifactVersionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List restoreArtifactVersionResponseDescriptor = $convert.base64Decode(
    'Ch5SZXN0b3JlQXJ0aWZhY3RWZXJzaW9uUmVzcG9uc2USOwoIYXJ0aWZhY3QYASABKAsyHy52ZX'
    'Jkb3IuY29yZS52MS5BcnRpZmFjdFN1bW1hcnlSCGFydGlmYWN0EkkKDHZlcnNpb25fbWV0YRgC'
    'IAEoCzImLnZlcmRvci5jb3JlLnYxLkFydGlmYWN0VmVyc2lvblN1bW1hcnlSC3ZlcnNpb25NZX'
    'RhEjkKBWZpbGVzGAMgAygLMiMudmVyZG9yLmNvcmUudjEuQXJ0aWZhY3RWZXJzaW9uRmlsZVIF'
    'ZmlsZXM=');

@$core.Deprecated('Use renameArtifactRequestDescriptor instead')
const RenameArtifactRequest$json = {
  '1': 'RenameArtifactRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
  ],
};

/// Descriptor for `RenameArtifactRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List renameArtifactRequestDescriptor = $convert.base64Decode(
    'ChVSZW5hbWVBcnRpZmFjdFJlcXVlc3QSHwoLYXJ0aWZhY3RfaWQYASABKAlSCmFydGlmYWN0SW'
    'QSFAoFdGl0bGUYAiABKAlSBXRpdGxl');

@$core.Deprecated('Use renameArtifactResponseDescriptor instead')
const RenameArtifactResponse$json = {
  '1': 'RenameArtifactResponse',
  '2': [
    {
      '1': 'artifact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactSummary',
      '10': 'artifact'
    },
  ],
};

/// Descriptor for `RenameArtifactResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List renameArtifactResponseDescriptor =
    $convert.base64Decode(
        'ChZSZW5hbWVBcnRpZmFjdFJlc3BvbnNlEjsKCGFydGlmYWN0GAEgASgLMh8udmVyZG9yLmNvcm'
        'UudjEuQXJ0aWZhY3RTdW1tYXJ5UghhcnRpZmFjdA==');

@$core.Deprecated('Use deleteArtifactRequestDescriptor instead')
const DeleteArtifactRequest$json = {
  '1': 'DeleteArtifactRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
  ],
};

/// Descriptor for `DeleteArtifactRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteArtifactRequestDescriptor = $convert.base64Decode(
    'ChVEZWxldGVBcnRpZmFjdFJlcXVlc3QSHwoLYXJ0aWZhY3RfaWQYASABKAlSCmFydGlmYWN0SW'
    'Q=');

@$core.Deprecated('Use deleteArtifactResponseDescriptor instead')
const DeleteArtifactResponse$json = {
  '1': 'DeleteArtifactResponse',
  '2': [
    {
      '1': 'artifact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactSummary',
      '10': 'artifact'
    },
  ],
};

/// Descriptor for `DeleteArtifactResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteArtifactResponseDescriptor =
    $convert.base64Decode(
        'ChZEZWxldGVBcnRpZmFjdFJlc3BvbnNlEjsKCGFydGlmYWN0GAEgASgLMh8udmVyZG9yLmNvcm'
        'UudjEuQXJ0aWZhY3RTdW1tYXJ5UghhcnRpZmFjdA==');

@$core.Deprecated('Use restoreDeletedArtifactRequestDescriptor instead')
const RestoreDeletedArtifactRequest$json = {
  '1': 'RestoreDeletedArtifactRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
  ],
};

/// Descriptor for `RestoreDeletedArtifactRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List restoreDeletedArtifactRequestDescriptor =
    $convert.base64Decode(
        'Ch1SZXN0b3JlRGVsZXRlZEFydGlmYWN0UmVxdWVzdBIfCgthcnRpZmFjdF9pZBgBIAEoCVIKYX'
        'J0aWZhY3RJZA==');

@$core.Deprecated('Use restoreDeletedArtifactResponseDescriptor instead')
const RestoreDeletedArtifactResponse$json = {
  '1': 'RestoreDeletedArtifactResponse',
  '2': [
    {
      '1': 'artifact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactSummary',
      '10': 'artifact'
    },
  ],
};

/// Descriptor for `RestoreDeletedArtifactResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List restoreDeletedArtifactResponseDescriptor =
    $convert.base64Decode(
        'Ch5SZXN0b3JlRGVsZXRlZEFydGlmYWN0UmVzcG9uc2USOwoIYXJ0aWZhY3QYASABKAsyHy52ZX'
        'Jkb3IuY29yZS52MS5BcnRpZmFjdFN1bW1hcnlSCGFydGlmYWN0');

@$core.Deprecated('Use eraseArtifactRequestDescriptor instead')
const EraseArtifactRequest$json = {
  '1': 'EraseArtifactRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
  ],
};

/// Descriptor for `EraseArtifactRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List eraseArtifactRequestDescriptor = $convert.base64Decode(
    'ChRFcmFzZUFydGlmYWN0UmVxdWVzdBIfCgthcnRpZmFjdF9pZBgBIAEoCVIKYXJ0aWZhY3RJZA'
    '==');

@$core.Deprecated('Use eraseArtifactResponseDescriptor instead')
const EraseArtifactResponse$json = {
  '1': 'EraseArtifactResponse',
  '2': [
    {'1': 'erased', '3': 1, '4': 1, '5': 8, '10': 'erased'},
    {'1': 'purged_blobs', '3': 2, '4': 1, '5': 4, '10': 'purgedBlobs'},
  ],
};

/// Descriptor for `EraseArtifactResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List eraseArtifactResponseDescriptor = $convert.base64Decode(
    'ChVFcmFzZUFydGlmYWN0UmVzcG9uc2USFgoGZXJhc2VkGAEgASgIUgZlcmFzZWQSIQoMcHVyZ2'
    'VkX2Jsb2JzGAIgASgEUgtwdXJnZWRCbG9icw==');

@$core.Deprecated('Use purgeExpiredArtifactsRequestDescriptor instead')
const PurgeExpiredArtifactsRequest$json = {
  '1': 'PurgeExpiredArtifactsRequest',
  '2': [
    {'1': 'retention_ms', '3': 1, '4': 1, '5': 3, '10': 'retentionMs'},
  ],
};

/// Descriptor for `PurgeExpiredArtifactsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purgeExpiredArtifactsRequestDescriptor =
    $convert.base64Decode(
        'ChxQdXJnZUV4cGlyZWRBcnRpZmFjdHNSZXF1ZXN0EiEKDHJldGVudGlvbl9tcxgBIAEoA1ILcm'
        'V0ZW50aW9uTXM=');

@$core.Deprecated('Use purgeExpiredArtifactsResponseDescriptor instead')
const PurgeExpiredArtifactsResponse$json = {
  '1': 'PurgeExpiredArtifactsResponse',
  '2': [
    {'1': 'purged_artifacts', '3': 1, '4': 1, '5': 4, '10': 'purgedArtifacts'},
    {'1': 'purged_blobs', '3': 2, '4': 1, '5': 4, '10': 'purgedBlobs'},
    {'1': 'reclaimed_bytes', '3': 3, '4': 1, '5': 4, '10': 'reclaimedBytes'},
  ],
};

/// Descriptor for `PurgeExpiredArtifactsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purgeExpiredArtifactsResponseDescriptor =
    $convert.base64Decode(
        'Ch1QdXJnZUV4cGlyZWRBcnRpZmFjdHNSZXNwb25zZRIpChBwdXJnZWRfYXJ0aWZhY3RzGAEgAS'
        'gEUg9wdXJnZWRBcnRpZmFjdHMSIQoMcHVyZ2VkX2Jsb2JzGAIgASgEUgtwdXJnZWRCbG9icxIn'
        'Cg9yZWNsYWltZWRfYnl0ZXMYAyABKARSDnJlY2xhaW1lZEJ5dGVz');

@$core.Deprecated('Use markArtifactSeenRequestDescriptor instead')
const MarkArtifactSeenRequest$json = {
  '1': 'MarkArtifactSeenRequest',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'version', '3': 2, '4': 1, '5': 4, '10': 'version'},
  ],
};

/// Descriptor for `MarkArtifactSeenRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markArtifactSeenRequestDescriptor =
    $convert.base64Decode(
        'ChdNYXJrQXJ0aWZhY3RTZWVuUmVxdWVzdBIfCgthcnRpZmFjdF9pZBgBIAEoCVIKYXJ0aWZhY3'
        'RJZBIYCgd2ZXJzaW9uGAIgASgEUgd2ZXJzaW9u');

@$core.Deprecated('Use markArtifactSeenResponseDescriptor instead')
const MarkArtifactSeenResponse$json = {
  '1': 'MarkArtifactSeenResponse',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'seen_version', '3': 2, '4': 1, '5': 4, '10': 'seenVersion'},
  ],
};

/// Descriptor for `MarkArtifactSeenResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markArtifactSeenResponseDescriptor =
    $convert.base64Decode(
        'ChhNYXJrQXJ0aWZhY3RTZWVuUmVzcG9uc2USHwoLYXJ0aWZhY3RfaWQYASABKAlSCmFydGlmYW'
        'N0SWQSIQoMc2Vlbl92ZXJzaW9uGAIgASgEUgtzZWVuVmVyc2lvbg==');

@$core.Deprecated('Use watchArtifactEventsRequestDescriptor instead')
const WatchArtifactEventsRequest$json = {
  '1': 'WatchArtifactEventsRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'artifact_id', '3': 3, '4': 1, '5': 9, '10': 'artifactId'},
  ],
};

/// Descriptor for `WatchArtifactEventsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchArtifactEventsRequestDescriptor =
    $convert.base64Decode(
        'ChpXYXRjaEFydGlmYWN0RXZlbnRzUmVxdWVzdBIdCgpwcm9qZWN0X2lkGAEgASgJUglwcm9qZW'
        'N0SWQSHQoKc2Vzc2lvbl9pZBgCIAEoCVIJc2Vzc2lvbklkEh8KC2FydGlmYWN0X2lkGAMgASgJ'
        'UgphcnRpZmFjdElk');

@$core.Deprecated('Use artifactWritingEventDescriptor instead')
const ArtifactWritingEvent$json = {
  '1': 'ArtifactWritingEvent',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 3, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'call_id', '3': 4, '4': 1, '5': 9, '10': 'callId'},
    {'1': 'place', '3': 5, '4': 1, '5': 9, '10': 'place'},
    {'1': 'path', '3': 6, '4': 1, '5': 9, '10': 'path'},
    {'1': 'live', '3': 7, '4': 1, '5': 8, '10': 'live'},
    {'1': 'timestamp_unix_ms', '3': 8, '4': 1, '5': 3, '10': 'timestampUnixMs'},
  ],
};

/// Descriptor for `ArtifactWritingEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactWritingEventDescriptor = $convert.base64Decode(
    'ChRBcnRpZmFjdFdyaXRpbmdFdmVudBIfCgthcnRpZmFjdF9pZBgBIAEoCVIKYXJ0aWZhY3RJZB'
    'IdCgpzZXNzaW9uX2lkGAIgASgJUglzZXNzaW9uSWQSFwoHdHVybl9pZBgDIAEoCVIGdHVybklk'
    'EhcKB2NhbGxfaWQYBCABKAlSBmNhbGxJZBIUCgVwbGFjZRgFIAEoCVIFcGxhY2USEgoEcGF0aB'
    'gGIAEoCVIEcGF0aBISCgRsaXZlGAcgASgIUgRsaXZlEioKEXRpbWVzdGFtcF91bml4X21zGAgg'
    'ASgDUg90aW1lc3RhbXBVbml4TXM=');

@$core.Deprecated('Use artifactVersionChangedEventDescriptor instead')
const ArtifactVersionChangedEvent$json = {
  '1': 'ArtifactVersionChangedEvent',
  '2': [
    {
      '1': 'artifact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactSummary',
      '10': 'artifact'
    },
    {'1': 'action', '3': 2, '4': 1, '5': 9, '10': 'action'},
  ],
};

/// Descriptor for `ArtifactVersionChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactVersionChangedEventDescriptor =
    $convert.base64Decode(
        'ChtBcnRpZmFjdFZlcnNpb25DaGFuZ2VkRXZlbnQSOwoIYXJ0aWZhY3QYASABKAsyHy52ZXJkb3'
        'IuY29yZS52MS5BcnRpZmFjdFN1bW1hcnlSCGFydGlmYWN0EhYKBmFjdGlvbhgCIAEoCVIGYWN0'
        'aW9u');

@$core.Deprecated('Use artifactHoldChangedEventDescriptor instead')
const ArtifactHoldChangedEvent$json = {
  '1': 'ArtifactHoldChangedEvent',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'held', '3': 2, '4': 1, '5': 8, '10': 'held'},
    {
      '1': 'hold',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactHoldState',
      '10': 'hold'
    },
  ],
};

/// Descriptor for `ArtifactHoldChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactHoldChangedEventDescriptor = $convert.base64Decode(
    'ChhBcnRpZmFjdEhvbGRDaGFuZ2VkRXZlbnQSHwoLYXJ0aWZhY3RfaWQYASABKAlSCmFydGlmYW'
    'N0SWQSEgoEaGVsZBgCIAEoCFIEaGVsZBI1CgRob2xkGAMgASgLMiEudmVyZG9yLmNvcmUudjEu'
    'QXJ0aWZhY3RIb2xkU3RhdGVSBGhvbGQ=');

@$core.Deprecated('Use commentThreadChangedEventDescriptor instead')
const CommentThreadChangedEvent$json = {
  '1': 'CommentThreadChangedEvent',
  '2': [
    {
      '1': 'target_kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommentTargetKind',
      '10': 'targetKind'
    },
    {'1': 'target_id', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    {'1': 'action', '3': 3, '4': 1, '5': 9, '10': 'action'},
    {
      '1': 'thread',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CommentThread',
      '10': 'thread'
    },
    {'1': 'deleted_thread_id', '3': 5, '4': 1, '5': 9, '10': 'deletedThreadId'},
  ],
};

/// Descriptor for `CommentThreadChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentThreadChangedEventDescriptor = $convert.base64Decode(
    'ChlDb21tZW50VGhyZWFkQ2hhbmdlZEV2ZW50EkIKC3RhcmdldF9raW5kGAEgASgOMiEudmVyZG'
    '9yLmNvcmUudjEuQ29tbWVudFRhcmdldEtpbmRSCnRhcmdldEtpbmQSGwoJdGFyZ2V0X2lkGAIg'
    'ASgJUgh0YXJnZXRJZBIWCgZhY3Rpb24YAyABKAlSBmFjdGlvbhI1CgZ0aHJlYWQYBCABKAsyHS'
    '52ZXJkb3IuY29yZS52MS5Db21tZW50VGhyZWFkUgZ0aHJlYWQSKgoRZGVsZXRlZF90aHJlYWRf'
    'aWQYBSABKAlSD2RlbGV0ZWRUaHJlYWRJZA==');

@$core.Deprecated('Use watchArtifactEventsResponseDescriptor instead')
const WatchArtifactEventsResponse$json = {
  '1': 'WatchArtifactEventsResponse',
  '2': [
    {'1': 'event_seq', '3': 1, '4': 1, '5': 4, '10': 'eventSeq'},
    {'1': 'timestamp_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'timestampUnixMs'},
    {
      '1': 'version_changed',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactVersionChangedEvent',
      '9': 0,
      '10': 'versionChanged'
    },
    {
      '1': 'writing',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactWritingEvent',
      '9': 0,
      '10': 'writing'
    },
    {
      '1': 'hold_changed',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactHoldChangedEvent',
      '9': 0,
      '10': 'holdChanged'
    },
    {
      '1': 'comment_changed',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CommentThreadChangedEvent',
      '9': 0,
      '10': 'commentChanged'
    },
  ],
  '8': [
    {'1': 'event'},
  ],
};

/// Descriptor for `WatchArtifactEventsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchArtifactEventsResponseDescriptor = $convert.base64Decode(
    'ChtXYXRjaEFydGlmYWN0RXZlbnRzUmVzcG9uc2USGwoJZXZlbnRfc2VxGAEgASgEUghldmVudF'
    'NlcRIqChF0aW1lc3RhbXBfdW5peF9tcxgCIAEoA1IPdGltZXN0YW1wVW5peE1zElYKD3ZlcnNp'
    'b25fY2hhbmdlZBgKIAEoCzIrLnZlcmRvci5jb3JlLnYxLkFydGlmYWN0VmVyc2lvbkNoYW5nZW'
    'RFdmVudEgAUg52ZXJzaW9uQ2hhbmdlZBJACgd3cml0aW5nGAsgASgLMiQudmVyZG9yLmNvcmUu'
    'djEuQXJ0aWZhY3RXcml0aW5nRXZlbnRIAFIHd3JpdGluZxJNCgxob2xkX2NoYW5nZWQYDCABKA'
    'syKC52ZXJkb3IuY29yZS52MS5BcnRpZmFjdEhvbGRDaGFuZ2VkRXZlbnRIAFILaG9sZENoYW5n'
    'ZWQSVAoPY29tbWVudF9jaGFuZ2VkGA0gASgLMikudmVyZG9yLmNvcmUudjEuQ29tbWVudFRocm'
    'VhZENoYW5nZWRFdmVudEgAUg5jb21tZW50Q2hhbmdlZEIHCgVldmVudA==');

@$core.Deprecated('Use commentAnchorDescriptor instead')
const CommentAnchor$json = {
  '1': 'CommentAnchor',
  '2': [
    {'1': 'artifact_id', '3': 1, '4': 1, '5': 9, '10': 'artifactId'},
    {'1': 'version', '3': 2, '4': 1, '5': 4, '10': 'version'},
    {'1': 'path', '3': 3, '4': 1, '5': 9, '10': 'path'},
    {'1': 'block_index', '3': 4, '4': 1, '5': 13, '10': 'blockIndex'},
    {'1': 'block_text_hash', '3': 5, '4': 1, '5': 9, '10': 'blockTextHash'},
    {'1': 'quote_text', '3': 6, '4': 1, '5': 9, '10': 'quoteText'},
    {'1': 'offset', '3': 7, '4': 1, '5': 13, '10': 'offset'},
    {'1': 'element_tag', '3': 8, '4': 1, '5': 9, '10': 'elementTag'},
    {'1': 'missing', '3': 9, '4': 1, '5': 8, '10': 'missing'},
    {'1': 'mount_id', '3': 10, '4': 1, '5': 9, '10': 'mountId'},
    {'1': 'relative_path', '3': 11, '4': 1, '5': 9, '10': 'relativePath'},
    {'1': 'content_sha256', '3': 12, '4': 1, '5': 9, '10': 'contentSha256'},
    {'1': 'anchor_kind', '3': 13, '4': 1, '5': 9, '10': 'anchorKind'},
    {'1': 'start_line', '3': 14, '4': 1, '5': 13, '10': 'startLine'},
    {'1': 'end_line', '3': 15, '4': 1, '5': 13, '10': 'endLine'},
    {'1': 'start_block', '3': 16, '4': 1, '5': 13, '10': 'startBlock'},
    {'1': 'end_block', '3': 17, '4': 1, '5': 13, '10': 'endBlock'},
  ],
};

/// Descriptor for `CommentAnchor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentAnchorDescriptor = $convert.base64Decode(
    'Cg1Db21tZW50QW5jaG9yEh8KC2FydGlmYWN0X2lkGAEgASgJUgphcnRpZmFjdElkEhgKB3Zlcn'
    'Npb24YAiABKARSB3ZlcnNpb24SEgoEcGF0aBgDIAEoCVIEcGF0aBIfCgtibG9ja19pbmRleBgE'
    'IAEoDVIKYmxvY2tJbmRleBImCg9ibG9ja190ZXh0X2hhc2gYBSABKAlSDWJsb2NrVGV4dEhhc2'
    'gSHQoKcXVvdGVfdGV4dBgGIAEoCVIJcXVvdGVUZXh0EhYKBm9mZnNldBgHIAEoDVIGb2Zmc2V0'
    'Eh8KC2VsZW1lbnRfdGFnGAggASgJUgplbGVtZW50VGFnEhgKB21pc3NpbmcYCSABKAhSB21pc3'
    'NpbmcSGQoIbW91bnRfaWQYCiABKAlSB21vdW50SWQSIwoNcmVsYXRpdmVfcGF0aBgLIAEoCVIM'
    'cmVsYXRpdmVQYXRoEiUKDmNvbnRlbnRfc2hhMjU2GAwgASgJUg1jb250ZW50U2hhMjU2Eh8KC2'
    'FuY2hvcl9raW5kGA0gASgJUgphbmNob3JLaW5kEh0KCnN0YXJ0X2xpbmUYDiABKA1SCXN0YXJ0'
    'TGluZRIZCghlbmRfbGluZRgPIAEoDVIHZW5kTGluZRIfCgtzdGFydF9ibG9jaxgQIAEoDVIKc3'
    'RhcnRCbG9jaxIbCgllbmRfYmxvY2sYESABKA1SCGVuZEJsb2Nr');

@$core.Deprecated('Use commentEntryDescriptor instead')
const CommentEntry$json = {
  '1': 'CommentEntry',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 9, '10': 'commentId'},
    {'1': 'thread_id', '3': 2, '4': 1, '5': 9, '10': 'threadId'},
    {'1': 'seq', '3': 3, '4': 1, '5': 13, '10': 'seq'},
    {
      '1': 'author_kind',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommentAuthorKind',
      '10': 'authorKind'
    },
    {'1': 'author_session_id', '3': 5, '4': 1, '5': 9, '10': 'authorSessionId'},
    {'1': 'body', '3': 6, '4': 1, '5': 9, '10': 'body'},
    {'1': 'sent_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'sentUnixMs'},
    {'1': 'created_unix_ms', '3': 8, '4': 1, '5': 3, '10': 'createdUnixMs'},
  ],
};

/// Descriptor for `CommentEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentEntryDescriptor = $convert.base64Decode(
    'CgxDb21tZW50RW50cnkSHQoKY29tbWVudF9pZBgBIAEoCVIJY29tbWVudElkEhsKCXRocmVhZF'
    '9pZBgCIAEoCVIIdGhyZWFkSWQSEAoDc2VxGAMgASgNUgNzZXESQgoLYXV0aG9yX2tpbmQYBCAB'
    'KA4yIS52ZXJkb3IuY29yZS52MS5Db21tZW50QXV0aG9yS2luZFIKYXV0aG9yS2luZBIqChFhdX'
    'Rob3Jfc2Vzc2lvbl9pZBgFIAEoCVIPYXV0aG9yU2Vzc2lvbklkEhIKBGJvZHkYBiABKAlSBGJv'
    'ZHkSIAoMc2VudF91bml4X21zGAcgASgDUgpzZW50VW5peE1zEiYKD2NyZWF0ZWRfdW5peF9tcx'
    'gIIAEoA1INY3JlYXRlZFVuaXhNcw==');

@$core.Deprecated('Use commentThreadDescriptor instead')
const CommentThread$json = {
  '1': 'CommentThread',
  '2': [
    {'1': 'thread_id', '3': 1, '4': 1, '5': 9, '10': 'threadId'},
    {
      '1': 'target_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommentTargetKind',
      '10': 'targetKind'
    },
    {'1': 'target_id', '3': 3, '4': 1, '5': 9, '10': 'targetId'},
    {
      '1': 'creator_session_id',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'creatorSessionId'
    },
    {
      '1': 'anchor',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CommentAnchor',
      '10': 'anchor'
    },
    {
      '1': 'status',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommentThreadStatus',
      '10': 'status'
    },
    {'1': 'sent_session_id', '3': 7, '4': 1, '5': 9, '10': 'sentSessionId'},
    {'1': 'sent_unix_ms', '3': 8, '4': 1, '5': 3, '10': 'sentUnixMs'},
    {'1': 'created_unix_ms', '3': 9, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 10, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {'1': 'resolved_unix_ms', '3': 11, '4': 1, '5': 3, '10': 'resolvedUnixMs'},
    {
      '1': 'entries',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.CommentEntry',
      '10': 'entries'
    },
  ],
};

/// Descriptor for `CommentThread`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentThreadDescriptor = $convert.base64Decode(
    'Cg1Db21tZW50VGhyZWFkEhsKCXRocmVhZF9pZBgBIAEoCVIIdGhyZWFkSWQSQgoLdGFyZ2V0X2'
    'tpbmQYAiABKA4yIS52ZXJkb3IuY29yZS52MS5Db21tZW50VGFyZ2V0S2luZFIKdGFyZ2V0S2lu'
    'ZBIbCgl0YXJnZXRfaWQYAyABKAlSCHRhcmdldElkEiwKEmNyZWF0b3Jfc2Vzc2lvbl9pZBgEIA'
    'EoCVIQY3JlYXRvclNlc3Npb25JZBI1CgZhbmNob3IYBSABKAsyHS52ZXJkb3IuY29yZS52MS5D'
    'b21tZW50QW5jaG9yUgZhbmNob3ISOwoGc3RhdHVzGAYgASgOMiMudmVyZG9yLmNvcmUudjEuQ2'
    '9tbWVudFRocmVhZFN0YXR1c1IGc3RhdHVzEiYKD3NlbnRfc2Vzc2lvbl9pZBgHIAEoCVINc2Vu'
    'dFNlc3Npb25JZBIgCgxzZW50X3VuaXhfbXMYCCABKANSCnNlbnRVbml4TXMSJgoPY3JlYXRlZF'
    '91bml4X21zGAkgASgDUg1jcmVhdGVkVW5peE1zEiYKD3VwZGF0ZWRfdW5peF9tcxgKIAEoA1IN'
    'dXBkYXRlZFVuaXhNcxIoChByZXNvbHZlZF91bml4X21zGAsgASgDUg5yZXNvbHZlZFVuaXhNcx'
    'I2CgdlbnRyaWVzGAwgAygLMhwudmVyZG9yLmNvcmUudjEuQ29tbWVudEVudHJ5UgdlbnRyaWVz');

@$core.Deprecated('Use listCommentThreadsRequestDescriptor instead')
const ListCommentThreadsRequest$json = {
  '1': 'ListCommentThreadsRequest',
  '2': [
    {
      '1': 'target_kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommentTargetKind',
      '10': 'targetKind'
    },
    {'1': 'target_id', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    {
      '1': 'creator_session_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'creatorSessionId'
    },
    {'1': 'include_resolved', '3': 4, '4': 1, '5': 8, '10': 'includeResolved'},
    {'1': 'only_unsent', '3': 5, '4': 1, '5': 8, '10': 'onlyUnsent'},
  ],
};

/// Descriptor for `ListCommentThreadsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommentThreadsRequestDescriptor = $convert.base64Decode(
    'ChlMaXN0Q29tbWVudFRocmVhZHNSZXF1ZXN0EkIKC3RhcmdldF9raW5kGAEgASgOMiEudmVyZG'
    '9yLmNvcmUudjEuQ29tbWVudFRhcmdldEtpbmRSCnRhcmdldEtpbmQSGwoJdGFyZ2V0X2lkGAIg'
    'ASgJUgh0YXJnZXRJZBIsChJjcmVhdG9yX3Nlc3Npb25faWQYAyABKAlSEGNyZWF0b3JTZXNzaW'
    '9uSWQSKQoQaW5jbHVkZV9yZXNvbHZlZBgEIAEoCFIPaW5jbHVkZVJlc29sdmVkEh8KC29ubHlf'
    'dW5zZW50GAUgASgIUgpvbmx5VW5zZW50');

@$core.Deprecated('Use listCommentThreadsResponseDescriptor instead')
const ListCommentThreadsResponse$json = {
  '1': 'ListCommentThreadsResponse',
  '2': [
    {
      '1': 'threads',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.CommentThread',
      '10': 'threads'
    },
  ],
};

/// Descriptor for `ListCommentThreadsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommentThreadsResponseDescriptor =
    $convert.base64Decode(
        'ChpMaXN0Q29tbWVudFRocmVhZHNSZXNwb25zZRI3Cgd0aHJlYWRzGAEgAygLMh0udmVyZG9yLm'
        'NvcmUudjEuQ29tbWVudFRocmVhZFIHdGhyZWFkcw==');

@$core.Deprecated('Use createCommentThreadRequestDescriptor instead')
const CreateCommentThreadRequest$json = {
  '1': 'CreateCommentThreadRequest',
  '2': [
    {
      '1': 'target_kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommentTargetKind',
      '10': 'targetKind'
    },
    {'1': 'target_id', '3': 2, '4': 1, '5': 9, '10': 'targetId'},
    {
      '1': 'creator_session_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'creatorSessionId'
    },
    {
      '1': 'anchor',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CommentAnchor',
      '10': 'anchor'
    },
    {'1': 'body', '3': 5, '4': 1, '5': 9, '10': 'body'},
  ],
};

/// Descriptor for `CreateCommentThreadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCommentThreadRequestDescriptor = $convert.base64Decode(
    'ChpDcmVhdGVDb21tZW50VGhyZWFkUmVxdWVzdBJCCgt0YXJnZXRfa2luZBgBIAEoDjIhLnZlcm'
    'Rvci5jb3JlLnYxLkNvbW1lbnRUYXJnZXRLaW5kUgp0YXJnZXRLaW5kEhsKCXRhcmdldF9pZBgC'
    'IAEoCVIIdGFyZ2V0SWQSLAoSY3JlYXRvcl9zZXNzaW9uX2lkGAMgASgJUhBjcmVhdG9yU2Vzc2'
    'lvbklkEjUKBmFuY2hvchgEIAEoCzIdLnZlcmRvci5jb3JlLnYxLkNvbW1lbnRBbmNob3JSBmFu'
    'Y2hvchISCgRib2R5GAUgASgJUgRib2R5');

@$core.Deprecated('Use createCommentThreadResponseDescriptor instead')
const CreateCommentThreadResponse$json = {
  '1': 'CreateCommentThreadResponse',
  '2': [
    {
      '1': 'thread',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CommentThread',
      '10': 'thread'
    },
  ],
};

/// Descriptor for `CreateCommentThreadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCommentThreadResponseDescriptor =
    $convert.base64Decode(
        'ChtDcmVhdGVDb21tZW50VGhyZWFkUmVzcG9uc2USNQoGdGhyZWFkGAEgASgLMh0udmVyZG9yLm'
        'NvcmUudjEuQ29tbWVudFRocmVhZFIGdGhyZWFk');

@$core.Deprecated('Use replyCommentThreadRequestDescriptor instead')
const ReplyCommentThreadRequest$json = {
  '1': 'ReplyCommentThreadRequest',
  '2': [
    {'1': 'thread_id', '3': 1, '4': 1, '5': 9, '10': 'threadId'},
    {
      '1': 'author_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommentAuthorKind',
      '10': 'authorKind'
    },
    {'1': 'author_session_id', '3': 3, '4': 1, '5': 9, '10': 'authorSessionId'},
    {'1': 'body', '3': 4, '4': 1, '5': 9, '10': 'body'},
  ],
};

/// Descriptor for `ReplyCommentThreadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List replyCommentThreadRequestDescriptor = $convert.base64Decode(
    'ChlSZXBseUNvbW1lbnRUaHJlYWRSZXF1ZXN0EhsKCXRocmVhZF9pZBgBIAEoCVIIdGhyZWFkSW'
    'QSQgoLYXV0aG9yX2tpbmQYAiABKA4yIS52ZXJkb3IuY29yZS52MS5Db21tZW50QXV0aG9yS2lu'
    'ZFIKYXV0aG9yS2luZBIqChFhdXRob3Jfc2Vzc2lvbl9pZBgDIAEoCVIPYXV0aG9yU2Vzc2lvbk'
    'lkEhIKBGJvZHkYBCABKAlSBGJvZHk=');

@$core.Deprecated('Use replyCommentThreadResponseDescriptor instead')
const ReplyCommentThreadResponse$json = {
  '1': 'ReplyCommentThreadResponse',
  '2': [
    {
      '1': 'thread',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CommentThread',
      '10': 'thread'
    },
    {
      '1': 'entry',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CommentEntry',
      '10': 'entry'
    },
  ],
};

/// Descriptor for `ReplyCommentThreadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List replyCommentThreadResponseDescriptor =
    $convert.base64Decode(
        'ChpSZXBseUNvbW1lbnRUaHJlYWRSZXNwb25zZRI1CgZ0aHJlYWQYASABKAsyHS52ZXJkb3IuY2'
        '9yZS52MS5Db21tZW50VGhyZWFkUgZ0aHJlYWQSMgoFZW50cnkYAiABKAsyHC52ZXJkb3IuY29y'
        'ZS52MS5Db21tZW50RW50cnlSBWVudHJ5');

@$core.Deprecated('Use setCommentThreadResolvedRequestDescriptor instead')
const SetCommentThreadResolvedRequest$json = {
  '1': 'SetCommentThreadResolvedRequest',
  '2': [
    {'1': 'thread_id', '3': 1, '4': 1, '5': 9, '10': 'threadId'},
    {'1': 'resolved', '3': 2, '4': 1, '5': 8, '10': 'resolved'},
  ],
};

/// Descriptor for `SetCommentThreadResolvedRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setCommentThreadResolvedRequestDescriptor =
    $convert.base64Decode(
        'Ch9TZXRDb21tZW50VGhyZWFkUmVzb2x2ZWRSZXF1ZXN0EhsKCXRocmVhZF9pZBgBIAEoCVIIdG'
        'hyZWFkSWQSGgoIcmVzb2x2ZWQYAiABKAhSCHJlc29sdmVk');

@$core.Deprecated('Use setCommentThreadResolvedResponseDescriptor instead')
const SetCommentThreadResolvedResponse$json = {
  '1': 'SetCommentThreadResolvedResponse',
  '2': [
    {
      '1': 'thread',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CommentThread',
      '10': 'thread'
    },
  ],
};

/// Descriptor for `SetCommentThreadResolvedResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setCommentThreadResolvedResponseDescriptor =
    $convert.base64Decode(
        'CiBTZXRDb21tZW50VGhyZWFkUmVzb2x2ZWRSZXNwb25zZRI1CgZ0aHJlYWQYASABKAsyHS52ZX'
        'Jkb3IuY29yZS52MS5Db21tZW50VGhyZWFkUgZ0aHJlYWQ=');

@$core.Deprecated('Use deleteCommentThreadRequestDescriptor instead')
const DeleteCommentThreadRequest$json = {
  '1': 'DeleteCommentThreadRequest',
  '2': [
    {'1': 'thread_id', '3': 1, '4': 1, '5': 9, '10': 'threadId'},
  ],
};

/// Descriptor for `DeleteCommentThreadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteCommentThreadRequestDescriptor =
    $convert.base64Decode(
        'ChpEZWxldGVDb21tZW50VGhyZWFkUmVxdWVzdBIbCgl0aHJlYWRfaWQYASABKAlSCHRocmVhZE'
        'lk');

@$core.Deprecated('Use deleteCommentThreadResponseDescriptor instead')
const DeleteCommentThreadResponse$json = {
  '1': 'DeleteCommentThreadResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
  ],
};

/// Descriptor for `DeleteCommentThreadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteCommentThreadResponseDescriptor =
    $convert.base64Decode(
        'ChtEZWxldGVDb21tZW50VGhyZWFkUmVzcG9uc2USGAoHZGVsZXRlZBgBIAEoCFIHZGVsZXRlZA'
        '==');

@$core.Deprecated('Use deleteUnsentCommentRequestDescriptor instead')
const DeleteUnsentCommentRequest$json = {
  '1': 'DeleteUnsentCommentRequest',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 9, '10': 'commentId'},
  ],
};

/// Descriptor for `DeleteUnsentCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteUnsentCommentRequestDescriptor =
    $convert.base64Decode(
        'ChpEZWxldGVVbnNlbnRDb21tZW50UmVxdWVzdBIdCgpjb21tZW50X2lkGAEgASgJUgljb21tZW'
        '50SWQ=');

@$core.Deprecated('Use deleteUnsentCommentResponseDescriptor instead')
const DeleteUnsentCommentResponse$json = {
  '1': 'DeleteUnsentCommentResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
    {'1': 'thread_deleted', '3': 2, '4': 1, '5': 8, '10': 'threadDeleted'},
  ],
};

/// Descriptor for `DeleteUnsentCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteUnsentCommentResponseDescriptor =
    $convert.base64Decode(
        'ChtEZWxldGVVbnNlbnRDb21tZW50UmVzcG9uc2USGAoHZGVsZXRlZBgBIAEoCFIHZGVsZXRlZB'
        'IlCg50aHJlYWRfZGVsZXRlZBgCIAEoCFINdGhyZWFkRGVsZXRlZA==');

@$core.Deprecated('Use markCommentsSentRequestDescriptor instead')
const MarkCommentsSentRequest$json = {
  '1': 'MarkCommentsSentRequest',
  '2': [
    {'1': 'thread_ids', '3': 1, '4': 3, '5': 9, '10': 'threadIds'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `MarkCommentsSentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markCommentsSentRequestDescriptor =
    $convert.base64Decode(
        'ChdNYXJrQ29tbWVudHNTZW50UmVxdWVzdBIdCgp0aHJlYWRfaWRzGAEgAygJUgl0aHJlYWRJZH'
        'MSHQoKc2Vzc2lvbl9pZBgCIAEoCVIJc2Vzc2lvbklk');

@$core.Deprecated('Use markCommentsSentResponseDescriptor instead')
const MarkCommentsSentResponse$json = {
  '1': 'MarkCommentsSentResponse',
  '2': [
    {'1': 'marked_threads', '3': 1, '4': 1, '5': 13, '10': 'markedThreads'},
    {'1': 'sent_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'sentUnixMs'},
  ],
};

/// Descriptor for `MarkCommentsSentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markCommentsSentResponseDescriptor =
    $convert.base64Decode(
        'ChhNYXJrQ29tbWVudHNTZW50UmVzcG9uc2USJQoObWFya2VkX3RocmVhZHMYASABKA1SDW1hcm'
        'tlZFRocmVhZHMSIAoMc2VudF91bml4X21zGAIgASgDUgpzZW50VW5peE1z');

@$core.Deprecated('Use artifactTypeReferenceSummaryDescriptor instead')
const ArtifactTypeReferenceSummary$json = {
  '1': 'ArtifactTypeReferenceSummary',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
  ],
};

/// Descriptor for `ArtifactTypeReferenceSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactTypeReferenceSummaryDescriptor =
    $convert.base64Decode(
        'ChxBcnRpZmFjdFR5cGVSZWZlcmVuY2VTdW1tYXJ5EhIKBG5hbWUYASABKAlSBG5hbWUSFAoFdG'
        'l0bGUYAiABKAlSBXRpdGxl');

@$core.Deprecated('Use artifactTypeDescriptorDescriptor instead')
const ArtifactTypeDescriptor$json = {
  '1': 'ArtifactTypeDescriptor',
  '2': [
    {'1': 'type_name', '3': 1, '4': 1, '5': 9, '10': 'typeName'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'format_version', '3': 3, '4': 1, '5': 13, '10': 'formatVersion'},
    {'1': 'entry_file', '3': 4, '4': 1, '5': 9, '10': 'entryFile'},
    {'1': 'builtin', '3': 5, '4': 1, '5': 8, '10': 'builtin'},
    {
      '1': 'provider_plugin_id',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'providerPluginId'
    },
    {'1': 'viewer_kind', '3': 7, '4': 1, '5': 9, '10': 'viewerKind'},
    {'1': 'available', '3': 8, '4': 1, '5': 8, '10': 'available'},
    {'1': 'description', '3': 9, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'references',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactTypeReferenceSummary',
      '10': 'references'
    },
  ],
};

/// Descriptor for `ArtifactTypeDescriptor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artifactTypeDescriptorDescriptor = $convert.base64Decode(
    'ChZBcnRpZmFjdFR5cGVEZXNjcmlwdG9yEhsKCXR5cGVfbmFtZRgBIAEoCVIIdHlwZU5hbWUSIQ'
    'oMZGlzcGxheV9uYW1lGAIgASgJUgtkaXNwbGF5TmFtZRIlCg5mb3JtYXRfdmVyc2lvbhgDIAEo'
    'DVINZm9ybWF0VmVyc2lvbhIdCgplbnRyeV9maWxlGAQgASgJUgllbnRyeUZpbGUSGAoHYnVpbH'
    'RpbhgFIAEoCFIHYnVpbHRpbhIsChJwcm92aWRlcl9wbHVnaW5faWQYBiABKAlSEHByb3ZpZGVy'
    'UGx1Z2luSWQSHwoLdmlld2VyX2tpbmQYByABKAlSCnZpZXdlcktpbmQSHAoJYXZhaWxhYmxlGA'
    'ggASgIUglhdmFpbGFibGUSIAoLZGVzY3JpcHRpb24YCSABKAlSC2Rlc2NyaXB0aW9uEkwKCnJl'
    'ZmVyZW5jZXMYCiADKAsyLC52ZXJkb3IuY29yZS52MS5BcnRpZmFjdFR5cGVSZWZlcmVuY2VTdW'
    '1tYXJ5UgpyZWZlcmVuY2Vz');

@$core.Deprecated('Use listArtifactTypesRequestDescriptor instead')
const ListArtifactTypesRequest$json = {
  '1': 'ListArtifactTypesRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
  ],
};

/// Descriptor for `ListArtifactTypesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listArtifactTypesRequestDescriptor =
    $convert.base64Decode(
        'ChhMaXN0QXJ0aWZhY3RUeXBlc1JlcXVlc3QSJQoOd29ya3NwYWNlX3Jvb3QYASABKAlSDXdvcm'
        'tzcGFjZVJvb3Q=');

@$core.Deprecated('Use listArtifactTypesResponseDescriptor instead')
const ListArtifactTypesResponse$json = {
  '1': 'ListArtifactTypesResponse',
  '2': [
    {
      '1': 'types',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactTypeDescriptor',
      '10': 'types'
    },
  ],
};

/// Descriptor for `ListArtifactTypesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listArtifactTypesResponseDescriptor =
    $convert.base64Decode(
        'ChlMaXN0QXJ0aWZhY3RUeXBlc1Jlc3BvbnNlEjwKBXR5cGVzGAEgAygLMiYudmVyZG9yLmNvcm'
        'UudjEuQXJ0aWZhY3RUeXBlRGVzY3JpcHRvclIFdHlwZXM=');

@$core.Deprecated('Use getArtifactTypeGuidanceRequestDescriptor instead')
const GetArtifactTypeGuidanceRequest$json = {
  '1': 'GetArtifactTypeGuidanceRequest',
  '2': [
    {'1': 'type_name', '3': 1, '4': 1, '5': 9, '10': 'typeName'},
    {'1': 'reference_name', '3': 2, '4': 1, '5': 9, '10': 'referenceName'},
    {'1': 'workspace_root', '3': 3, '4': 1, '5': 9, '10': 'workspaceRoot'},
  ],
};

/// Descriptor for `GetArtifactTypeGuidanceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getArtifactTypeGuidanceRequestDescriptor =
    $convert.base64Decode(
        'Ch5HZXRBcnRpZmFjdFR5cGVHdWlkYW5jZVJlcXVlc3QSGwoJdHlwZV9uYW1lGAEgASgJUgh0eX'
        'BlTmFtZRIlCg5yZWZlcmVuY2VfbmFtZRgCIAEoCVINcmVmZXJlbmNlTmFtZRIlCg53b3Jrc3Bh'
        'Y2Vfcm9vdBgDIAEoCVINd29ya3NwYWNlUm9vdA==');

@$core.Deprecated('Use getArtifactTypeGuidanceResponseDescriptor instead')
const GetArtifactTypeGuidanceResponse$json = {
  '1': 'GetArtifactTypeGuidanceResponse',
  '2': [
    {'1': 'type_name', '3': 1, '4': 1, '5': 9, '10': 'typeName'},
    {'1': 'format_version', '3': 2, '4': 1, '5': 13, '10': 'formatVersion'},
    {
      '1': 'guidance_markdown',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'guidanceMarkdown'
    },
    {'1': 'reference_name', '3': 4, '4': 1, '5': 9, '10': 'referenceName'},
    {
      '1': 'reference_markdown',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'referenceMarkdown'
    },
    {
      '1': 'references',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArtifactTypeReferenceSummary',
      '10': 'references'
    },
  ],
};

/// Descriptor for `GetArtifactTypeGuidanceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getArtifactTypeGuidanceResponseDescriptor = $convert.base64Decode(
    'Ch9HZXRBcnRpZmFjdFR5cGVHdWlkYW5jZVJlc3BvbnNlEhsKCXR5cGVfbmFtZRgBIAEoCVIIdH'
    'lwZU5hbWUSJQoOZm9ybWF0X3ZlcnNpb24YAiABKA1SDWZvcm1hdFZlcnNpb24SKwoRZ3VpZGFu'
    'Y2VfbWFya2Rvd24YAyABKAlSEGd1aWRhbmNlTWFya2Rvd24SJQoOcmVmZXJlbmNlX25hbWUYBC'
    'ABKAlSDXJlZmVyZW5jZU5hbWUSLQoScmVmZXJlbmNlX21hcmtkb3duGAUgASgJUhFyZWZlcmVu'
    'Y2VNYXJrZG93bhJMCgpyZWZlcmVuY2VzGAYgAygLMiwudmVyZG9yLmNvcmUudjEuQXJ0aWZhY3'
    'RUeXBlUmVmZXJlbmNlU3VtbWFyeVIKcmVmZXJlbmNlcw==');
