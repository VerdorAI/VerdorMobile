// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/callback.proto.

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

@$core.Deprecated('Use callbackTopicDescriptor instead')
const CallbackTopic$json = {
  '1': 'CallbackTopic',
  '2': [
    {'1': 'CALLBACK_TOPIC_UNSPECIFIED', '2': 0},
    {'1': 'CALLBACK_TOPIC_TOOL_EDIT_PROGRESS', '2': 1},
    {'1': 'CALLBACK_TOPIC_WORKSPACE_DIFF_CHANGED', '2': 2},
    {'1': 'CALLBACK_TOPIC_PLUGIN_TOOL_PROGRESS', '2': 3},
  ],
};

/// Descriptor for `CallbackTopic`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List callbackTopicDescriptor = $convert.base64Decode(
    'Cg1DYWxsYmFja1RvcGljEh4KGkNBTExCQUNLX1RPUElDX1VOU1BFQ0lGSUVEEAASJQohQ0FMTE'
    'JBQ0tfVE9QSUNfVE9PTF9FRElUX1BST0dSRVNTEAESKQolQ0FMTEJBQ0tfVE9QSUNfV09SS1NQ'
    'QUNFX0RJRkZfQ0hBTkdFRBACEicKI0NBTExCQUNLX1RPUElDX1BMVUdJTl9UT09MX1BST0dSRV'
    'NTEAM=');

@$core.Deprecated('Use pluginToolStepStatusDescriptor instead')
const PluginToolStepStatus$json = {
  '1': 'PluginToolStepStatus',
  '2': [
    {'1': 'PLUGIN_TOOL_STEP_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'PLUGIN_TOOL_STEP_STATUS_PENDING', '2': 1},
    {'1': 'PLUGIN_TOOL_STEP_STATUS_RUNNING', '2': 2},
    {'1': 'PLUGIN_TOOL_STEP_STATUS_DONE', '2': 3},
    {'1': 'PLUGIN_TOOL_STEP_STATUS_FAILED', '2': 4},
  ],
};

/// Descriptor for `PluginToolStepStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pluginToolStepStatusDescriptor = $convert.base64Decode(
    'ChRQbHVnaW5Ub29sU3RlcFN0YXR1cxInCiNQTFVHSU5fVE9PTF9TVEVQX1NUQVRVU19VTlNQRU'
    'NJRklFRBAAEiMKH1BMVUdJTl9UT09MX1NURVBfU1RBVFVTX1BFTkRJTkcQARIjCh9QTFVHSU5f'
    'VE9PTF9TVEVQX1NUQVRVU19SVU5OSU5HEAISIAocUExVR0lOX1RPT0xfU1RFUF9TVEFUVVNfRE'
    '9ORRADEiIKHlBMVUdJTl9UT09MX1NURVBfU1RBVFVTX0ZBSUxFRBAE');

@$core.Deprecated('Use subscribeCallbacksRequestDescriptor instead')
const SubscribeCallbacksRequest$json = {
  '1': 'SubscribeCallbacksRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {
      '1': 'topics',
      '3': 2,
      '4': 3,
      '5': 14,
      '6': '.verdor.core.v1.CallbackTopic',
      '10': 'topics'
    },
    {'1': 'client_id', '3': 3, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'workspace_roots', '3': 4, '4': 3, '5': 9, '10': 'workspaceRoots'},
    {'1': 'plugin_ids', '3': 5, '4': 3, '5': 9, '10': 'pluginIds'},
  ],
};

/// Descriptor for `SubscribeCallbacksRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscribeCallbacksRequestDescriptor = $convert.base64Decode(
    'ChlTdWJzY3JpYmVDYWxsYmFja3NSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
    '5JZBI1CgZ0b3BpY3MYAiADKA4yHS52ZXJkb3IuY29yZS52MS5DYWxsYmFja1RvcGljUgZ0b3Bp'
    'Y3MSGwoJY2xpZW50X2lkGAMgASgJUghjbGllbnRJZBInCg93b3Jrc3BhY2Vfcm9vdHMYBCADKA'
    'lSDndvcmtzcGFjZVJvb3RzEh0KCnBsdWdpbl9pZHMYBSADKAlSCXBsdWdpbklkcw==');

@$core.Deprecated('Use callbackFrameDescriptor instead')
const CallbackFrame$json = {
  '1': 'CallbackFrame',
  '2': [
    {'1': 'callback_id', '3': 1, '4': 1, '5': 4, '10': 'callbackId'},
    {'1': 'timestamp_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'timestampUnixMs'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 4, '4': 1, '5': 9, '10': 'turnId'},
    {
      '1': 'topic',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CallbackTopic',
      '10': 'topic'
    },
    {
      '1': 'heartbeat',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CallbackHeartbeat',
      '9': 0,
      '10': 'heartbeat'
    },
    {
      '1': 'tool_edit_progress',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolEditProgressCallback',
      '9': 0,
      '10': 'toolEditProgress'
    },
    {
      '1': 'workspace_diff_changed',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.WorkspaceDiffChangedCallback',
      '9': 0,
      '10': 'workspaceDiffChanged'
    },
    {
      '1': 'plugin_tool_progress',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PluginToolProgressCallback',
      '9': 0,
      '10': 'pluginToolProgress'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `CallbackFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List callbackFrameDescriptor = $convert.base64Decode(
    'Cg1DYWxsYmFja0ZyYW1lEh8KC2NhbGxiYWNrX2lkGAEgASgEUgpjYWxsYmFja0lkEioKEXRpbW'
    'VzdGFtcF91bml4X21zGAIgASgDUg90aW1lc3RhbXBVbml4TXMSHQoKc2Vzc2lvbl9pZBgDIAEo'
    'CVIJc2Vzc2lvbklkEhcKB3R1cm5faWQYBCABKAlSBnR1cm5JZBIzCgV0b3BpYxgFIAEoDjIdLn'
    'ZlcmRvci5jb3JlLnYxLkNhbGxiYWNrVG9waWNSBXRvcGljEkEKCWhlYXJ0YmVhdBgKIAEoCzIh'
    'LnZlcmRvci5jb3JlLnYxLkNhbGxiYWNrSGVhcnRiZWF0SABSCWhlYXJ0YmVhdBJYChJ0b29sX2'
    'VkaXRfcHJvZ3Jlc3MYCyABKAsyKC52ZXJkb3IuY29yZS52MS5Ub29sRWRpdFByb2dyZXNzQ2Fs'
    'bGJhY2tIAFIQdG9vbEVkaXRQcm9ncmVzcxJkChZ3b3Jrc3BhY2VfZGlmZl9jaGFuZ2VkGAwgAS'
    'gLMiwudmVyZG9yLmNvcmUudjEuV29ya3NwYWNlRGlmZkNoYW5nZWRDYWxsYmFja0gAUhR3b3Jr'
    'c3BhY2VEaWZmQ2hhbmdlZBJeChRwbHVnaW5fdG9vbF9wcm9ncmVzcxgNIAEoCzIqLnZlcmRvci'
    '5jb3JlLnYxLlBsdWdpblRvb2xQcm9ncmVzc0NhbGxiYWNrSABSEnBsdWdpblRvb2xQcm9ncmVz'
    'c0IJCgdwYXlsb2Fk');

@$core.Deprecated('Use callbackHeartbeatDescriptor instead')
const CallbackHeartbeat$json = {
  '1': 'CallbackHeartbeat',
  '2': [
    {'1': 'daemon_epoch', '3': 1, '4': 1, '5': 9, '10': 'daemonEpoch'},
  ],
};

/// Descriptor for `CallbackHeartbeat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List callbackHeartbeatDescriptor = $convert.base64Decode(
    'ChFDYWxsYmFja0hlYXJ0YmVhdBIhCgxkYWVtb25fZXBvY2gYASABKAlSC2RhZW1vbkVwb2No');

@$core.Deprecated('Use toolEditProgressCallbackDescriptor instead')
const ToolEditProgressCallback$json = {
  '1': 'ToolEditProgressCallback',
  '2': [
    {'1': 'tool_call_id', '3': 1, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 2, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'subagent_id', '3': 3, '4': 1, '5': 9, '10': 'subagentId'},
    {'1': 'target_path', '3': 4, '4': 1, '5': 9, '10': 'targetPath'},
    {'1': 'added_lines', '3': 5, '4': 1, '5': 13, '10': 'addedLines'},
    {'1': 'removed_lines', '3': 6, '4': 1, '5': 13, '10': 'removedLines'},
    {'1': 'streamed_bytes', '3': 7, '4': 1, '5': 4, '10': 'streamedBytes'},
    {'1': 'elapsed_ms', '3': 8, '4': 1, '5': 3, '10': 'elapsedMs'},
    {'1': 'preview_snippet', '3': 9, '4': 1, '5': 9, '10': 'previewSnippet'},
    {
      '1': 'preview_truncated',
      '3': 10,
      '4': 1,
      '5': 8,
      '10': 'previewTruncated'
    },
  ],
};

/// Descriptor for `ToolEditProgressCallback`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolEditProgressCallbackDescriptor = $convert.base64Decode(
    'ChhUb29sRWRpdFByb2dyZXNzQ2FsbGJhY2sSIAoMdG9vbF9jYWxsX2lkGAEgASgJUgp0b29sQ2'
    'FsbElkEhsKCXRvb2xfbmFtZRgCIAEoCVIIdG9vbE5hbWUSHwoLc3ViYWdlbnRfaWQYAyABKAlS'
    'CnN1YmFnZW50SWQSHwoLdGFyZ2V0X3BhdGgYBCABKAlSCnRhcmdldFBhdGgSHwoLYWRkZWRfbG'
    'luZXMYBSABKA1SCmFkZGVkTGluZXMSIwoNcmVtb3ZlZF9saW5lcxgGIAEoDVIMcmVtb3ZlZExp'
    'bmVzEiUKDnN0cmVhbWVkX2J5dGVzGAcgASgEUg1zdHJlYW1lZEJ5dGVzEh0KCmVsYXBzZWRfbX'
    'MYCCABKANSCWVsYXBzZWRNcxInCg9wcmV2aWV3X3NuaXBwZXQYCSABKAlSDnByZXZpZXdTbmlw'
    'cGV0EisKEXByZXZpZXdfdHJ1bmNhdGVkGAogASgIUhBwcmV2aWV3VHJ1bmNhdGVk');

@$core.Deprecated('Use workspaceDiffFileUpdateDescriptor instead')
const WorkspaceDiffFileUpdate$json = {
  '1': 'WorkspaceDiffFileUpdate',
  '2': [
    {'1': 'relative_path', '3': 1, '4': 1, '5': 9, '10': 'relativePath'},
    {'1': 'staged', '3': 2, '4': 1, '5': 8, '10': 'staged'},
    {'1': 'removed', '3': 3, '4': 1, '5': 8, '10': 'removed'},
    {
      '1': 'change',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.GitFileChange',
      '10': 'change'
    },
    {
      '1': 'diff',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.GetFileDiffResponse',
      '10': 'diff'
    },
    {'1': 'diff_omitted', '3': 6, '4': 1, '5': 8, '10': 'diffOmitted'},
  ],
};

/// Descriptor for `WorkspaceDiffFileUpdate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workspaceDiffFileUpdateDescriptor = $convert.base64Decode(
    'ChdXb3Jrc3BhY2VEaWZmRmlsZVVwZGF0ZRIjCg1yZWxhdGl2ZV9wYXRoGAEgASgJUgxyZWxhdG'
    'l2ZVBhdGgSFgoGc3RhZ2VkGAIgASgIUgZzdGFnZWQSGAoHcmVtb3ZlZBgDIAEoCFIHcmVtb3Zl'
    'ZBI1CgZjaGFuZ2UYBCABKAsyHS52ZXJkb3IuY29yZS52MS5HaXRGaWxlQ2hhbmdlUgZjaGFuZ2'
    'USNwoEZGlmZhgFIAEoCzIjLnZlcmRvci5jb3JlLnYxLkdldEZpbGVEaWZmUmVzcG9uc2VSBGRp'
    'ZmYSIQoMZGlmZl9vbWl0dGVkGAYgASgIUgtkaWZmT21pdHRlZA==');

@$core.Deprecated('Use workspaceDiffChangedCallbackDescriptor instead')
const WorkspaceDiffChangedCallback$json = {
  '1': 'WorkspaceDiffChangedCallback',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'revision', '3': 2, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'git_meta_changed', '3': 3, '4': 1, '5': 8, '10': 'gitMetaChanged'},
    {'1': 'changed_paths', '3': 4, '4': 3, '5': 9, '10': 'changedPaths'},
    {
      '1': 'file_updates',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.WorkspaceDiffFileUpdate',
      '10': 'fileUpdates'
    },
    {'1': 'overflow', '3': 6, '4': 1, '5': 8, '10': 'overflow'},
    {'1': 'branch', '3': 7, '4': 1, '5': 9, '10': 'branch'},
    {'1': 'head_commit', '3': 8, '4': 1, '5': 9, '10': 'headCommit'},
    {'1': 'ahead', '3': 9, '4': 1, '5': 5, '10': 'ahead'},
    {'1': 'behind', '3': 10, '4': 1, '5': 5, '10': 'behind'},
    {'1': 'has_git_summary', '3': 11, '4': 1, '5': 8, '10': 'hasGitSummary'},
  ],
};

/// Descriptor for `WorkspaceDiffChangedCallback`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workspaceDiffChangedCallbackDescriptor = $convert.base64Decode(
    'ChxXb3Jrc3BhY2VEaWZmQ2hhbmdlZENhbGxiYWNrEiUKDndvcmtzcGFjZV9yb290GAEgASgJUg'
    '13b3Jrc3BhY2VSb290EhoKCHJldmlzaW9uGAIgASgEUghyZXZpc2lvbhIoChBnaXRfbWV0YV9j'
    'aGFuZ2VkGAMgASgIUg5naXRNZXRhQ2hhbmdlZBIjCg1jaGFuZ2VkX3BhdGhzGAQgAygJUgxjaG'
    'FuZ2VkUGF0aHMSSgoMZmlsZV91cGRhdGVzGAUgAygLMicudmVyZG9yLmNvcmUudjEuV29ya3Nw'
    'YWNlRGlmZkZpbGVVcGRhdGVSC2ZpbGVVcGRhdGVzEhoKCG92ZXJmbG93GAYgASgIUghvdmVyZm'
    'xvdxIWCgZicmFuY2gYByABKAlSBmJyYW5jaBIfCgtoZWFkX2NvbW1pdBgIIAEoCVIKaGVhZENv'
    'bW1pdBIUCgVhaGVhZBgJIAEoBVIFYWhlYWQSFgoGYmVoaW5kGAogASgFUgZiZWhpbmQSJgoPaG'
    'FzX2dpdF9zdW1tYXJ5GAsgASgIUg1oYXNHaXRTdW1tYXJ5');

@$core.Deprecated('Use pluginToolProgressStepDescriptor instead')
const PluginToolProgressStep$json = {
  '1': 'PluginToolProgressStep',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {
      '1': 'status',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PluginToolStepStatus',
      '10': 'status'
    },
    {'1': 'detail', '3': 4, '4': 1, '5': 9, '10': 'detail'},
  ],
};

/// Descriptor for `PluginToolProgressStep`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginToolProgressStepDescriptor = $convert.base64Decode(
    'ChZQbHVnaW5Ub29sUHJvZ3Jlc3NTdGVwEg4KAmlkGAEgASgJUgJpZBIUCgVsYWJlbBgCIAEoCV'
    'IFbGFiZWwSPAoGc3RhdHVzGAMgASgOMiQudmVyZG9yLmNvcmUudjEuUGx1Z2luVG9vbFN0ZXBT'
    'dGF0dXNSBnN0YXR1cxIWCgZkZXRhaWwYBCABKAlSBmRldGFpbA==');

@$core.Deprecated('Use pluginToolProgressCallbackDescriptor instead')
const PluginToolProgressCallback$json = {
  '1': 'PluginToolProgressCallback',
  '2': [
    {'1': 'execution_id', '3': 1, '4': 1, '5': 9, '10': 'executionId'},
    {'1': 'tool_call_id', '3': 2, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'plugin_id', '3': 3, '4': 1, '5': 9, '10': 'pluginId'},
    {
      '1': 'plugin_display_name',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'pluginDisplayName'
    },
    {'1': 'tool_name', '3': 5, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'seq', '3': 6, '4': 1, '5': 4, '10': 'seq'},
    {
      '1': 'phase',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.NativeToolPhase',
      '10': 'phase'
    },
    {'1': 'headline', '3': 8, '4': 1, '5': 9, '10': 'headline'},
    {'1': 'detail_text', '3': 9, '4': 1, '5': 9, '10': 'detailText'},
    {'1': 'icon', '3': 10, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'tone', '3': 11, '4': 1, '5': 9, '10': 'tone'},
    {
      '1': 'percent',
      '3': 12,
      '4': 1,
      '5': 5,
      '9': 0,
      '10': 'percent',
      '17': true
    },
    {'1': 'current_step', '3': 13, '4': 1, '5': 13, '10': 'currentStep'},
    {'1': 'total_steps', '3': 14, '4': 1, '5': 13, '10': 'totalSteps'},
    {
      '1': 'badges',
      '3': 15,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginToolBadge',
      '10': 'badges'
    },
    {
      '1': 'steps',
      '3': 16,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PluginToolProgressStep',
      '10': 'steps'
    },
    {'1': 'ttl_ms', '3': 17, '4': 1, '5': 13, '10': 'ttlMs'},
    {
      '1': 'spinning',
      '3': 18,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'spinning',
      '17': true
    },
  ],
  '8': [
    {'1': '_percent'},
    {'1': '_spinning'},
  ],
};

/// Descriptor for `PluginToolProgressCallback`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pluginToolProgressCallbackDescriptor = $convert.base64Decode(
    'ChpQbHVnaW5Ub29sUHJvZ3Jlc3NDYWxsYmFjaxIhCgxleGVjdXRpb25faWQYASABKAlSC2V4ZW'
    'N1dGlvbklkEiAKDHRvb2xfY2FsbF9pZBgCIAEoCVIKdG9vbENhbGxJZBIbCglwbHVnaW5faWQY'
    'AyABKAlSCHBsdWdpbklkEi4KE3BsdWdpbl9kaXNwbGF5X25hbWUYBCABKAlSEXBsdWdpbkRpc3'
    'BsYXlOYW1lEhsKCXRvb2xfbmFtZRgFIAEoCVIIdG9vbE5hbWUSEAoDc2VxGAYgASgEUgNzZXES'
    'NQoFcGhhc2UYByABKA4yHy52ZXJkb3IuY29yZS52MS5OYXRpdmVUb29sUGhhc2VSBXBoYXNlEh'
    'oKCGhlYWRsaW5lGAggASgJUghoZWFkbGluZRIfCgtkZXRhaWxfdGV4dBgJIAEoCVIKZGV0YWls'
    'VGV4dBISCgRpY29uGAogASgJUgRpY29uEhIKBHRvbmUYCyABKAlSBHRvbmUSHQoHcGVyY2VudB'
    'gMIAEoBUgAUgdwZXJjZW50iAEBEiEKDGN1cnJlbnRfc3RlcBgNIAEoDVILY3VycmVudFN0ZXAS'
    'HwoLdG90YWxfc3RlcHMYDiABKA1SCnRvdGFsU3RlcHMSNwoGYmFkZ2VzGA8gAygLMh8udmVyZG'
    '9yLmNvcmUudjEuUGx1Z2luVG9vbEJhZGdlUgZiYWRnZXMSPAoFc3RlcHMYECADKAsyJi52ZXJk'
    'b3IuY29yZS52MS5QbHVnaW5Ub29sUHJvZ3Jlc3NTdGVwUgVzdGVwcxIVCgZ0dGxfbXMYESABKA'
    '1SBXR0bE1zEh8KCHNwaW5uaW5nGBIgASgISAFSCHNwaW5uaW5niAEBQgoKCF9wZXJjZW50QgsK'
    'CV9zcGlubmluZw==');
