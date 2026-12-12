// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/session.proto.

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

@$core.Deprecated('Use messageRoleDescriptor instead')
const MessageRole$json = {
  '1': 'MessageRole',
  '2': [
    {'1': 'MESSAGE_ROLE_UNSPECIFIED', '2': 0},
    {'1': 'MESSAGE_ROLE_USER', '2': 1},
    {'1': 'MESSAGE_ROLE_ASSISTANT', '2': 2},
    {'1': 'MESSAGE_ROLE_TOOL', '2': 3},
    {'1': 'MESSAGE_ROLE_SYSTEM', '2': 4},
  ],
};

/// Descriptor for `MessageRole`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List messageRoleDescriptor = $convert.base64Decode(
    'CgtNZXNzYWdlUm9sZRIcChhNRVNTQUdFX1JPTEVfVU5TUEVDSUZJRUQQABIVChFNRVNTQUdFX1'
    'JPTEVfVVNFUhABEhoKFk1FU1NBR0VfUk9MRV9BU1NJU1RBTlQQAhIVChFNRVNTQUdFX1JPTEVf'
    'VE9PTBADEhcKE01FU1NBR0VfUk9MRV9TWVNURU0QBA==');

@$core.Deprecated('Use attachmentKindDescriptor instead')
const AttachmentKind$json = {
  '1': 'AttachmentKind',
  '2': [
    {'1': 'ATTACHMENT_KIND_UNSPECIFIED', '2': 0},
    {'1': 'ATTACHMENT_KIND_IMAGE', '2': 1},
    {'1': 'ATTACHMENT_KIND_FILE_LINK', '2': 2},
    {'1': 'ATTACHMENT_KIND_INLINE_FILE', '2': 3},
  ],
};

/// Descriptor for `AttachmentKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List attachmentKindDescriptor = $convert.base64Decode(
    'Cg5BdHRhY2htZW50S2luZBIfChtBVFRBQ0hNRU5UX0tJTkRfVU5TUEVDSUZJRUQQABIZChVBVF'
    'RBQ0hNRU5UX0tJTkRfSU1BR0UQARIdChlBVFRBQ0hNRU5UX0tJTkRfRklMRV9MSU5LEAISHwob'
    'QVRUQUNITUVOVF9LSU5EX0lOTElORV9GSUxFEAM=');

@$core.Deprecated('Use bootstrapStepStatusDescriptor instead')
const BootstrapStepStatus$json = {
  '1': 'BootstrapStepStatus',
  '2': [
    {'1': 'BOOTSTRAP_STEP_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'BOOTSTRAP_STEP_STATUS_RUNNING', '2': 1},
    {'1': 'BOOTSTRAP_STEP_STATUS_COMPLETED', '2': 2},
    {'1': 'BOOTSTRAP_STEP_STATUS_SKIPPED', '2': 3},
    {'1': 'BOOTSTRAP_STEP_STATUS_FAILED', '2': 4},
  ],
};

/// Descriptor for `BootstrapStepStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List bootstrapStepStatusDescriptor = $convert.base64Decode(
    'ChNCb290c3RyYXBTdGVwU3RhdHVzEiUKIUJPT1RTVFJBUF9TVEVQX1NUQVRVU19VTlNQRUNJRk'
    'lFRBAAEiEKHUJPT1RTVFJBUF9TVEVQX1NUQVRVU19SVU5OSU5HEAESIwofQk9PVFNUUkFQX1NU'
    'RVBfU1RBVFVTX0NPTVBMRVRFRBACEiEKHUJPT1RTVFJBUF9TVEVQX1NUQVRVU19TS0lQUEVEEA'
    'MSIAocQk9PVFNUUkFQX1NURVBfU1RBVFVTX0ZBSUxFRBAE');

@$core.Deprecated('Use tagOriginDescriptor instead')
const TagOrigin$json = {
  '1': 'TagOrigin',
  '2': [
    {'1': 'TAG_ORIGIN_UNSPECIFIED', '2': 0},
    {'1': 'TAG_ORIGIN_USER', '2': 1},
    {'1': 'TAG_ORIGIN_AI', '2': 2},
  ],
};

/// Descriptor for `TagOrigin`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List tagOriginDescriptor = $convert.base64Decode(
    'CglUYWdPcmlnaW4SGgoWVEFHX09SSUdJTl9VTlNQRUNJRklFRBAAEhMKD1RBR19PUklHSU5fVV'
    'NFUhABEhEKDVRBR19PUklHSU5fQUkQAg==');

@$core.Deprecated('Use rollbackModeDescriptor instead')
const RollbackMode$json = {
  '1': 'RollbackMode',
  '2': [
    {'1': 'ROLLBACK_MODE_UNSPECIFIED', '2': 0},
    {'1': 'ROLLBACK_MODE_CONVERSATION_ONLY', '2': 1},
    {'1': 'ROLLBACK_MODE_CONVERSATION_AND_FILES', '2': 2},
    {'1': 'ROLLBACK_MODE_FILES_ONLY', '2': 3},
  ],
};

/// Descriptor for `RollbackMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List rollbackModeDescriptor = $convert.base64Decode(
    'CgxSb2xsYmFja01vZGUSHQoZUk9MTEJBQ0tfTU9ERV9VTlNQRUNJRklFRBAAEiMKH1JPTExCQU'
    'NLX01PREVfQ09OVkVSU0FUSU9OX09OTFkQARIoCiRST0xMQkFDS19NT0RFX0NPTlZFUlNBVElP'
    'Tl9BTkRfRklMRVMQAhIcChhST0xMQkFDS19NT0RFX0ZJTEVTX09OTFkQAw==');

@$core.Deprecated('Use sessionArchiveFilterDescriptor instead')
const SessionArchiveFilter$json = {
  '1': 'SessionArchiveFilter',
  '2': [
    {'1': 'SESSION_ARCHIVE_FILTER_UNSPECIFIED', '2': 0},
    {'1': 'SESSION_ARCHIVE_FILTER_EXCLUDE', '2': 1},
    {'1': 'SESSION_ARCHIVE_FILTER_INCLUDE', '2': 2},
    {'1': 'SESSION_ARCHIVE_FILTER_ONLY', '2': 3},
  ],
};

/// Descriptor for `SessionArchiveFilter`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List sessionArchiveFilterDescriptor = $convert.base64Decode(
    'ChRTZXNzaW9uQXJjaGl2ZUZpbHRlchImCiJTRVNTSU9OX0FSQ0hJVkVfRklMVEVSX1VOU1BFQ0'
    'lGSUVEEAASIgoeU0VTU0lPTl9BUkNISVZFX0ZJTFRFUl9FWENMVURFEAESIgoeU0VTU0lPTl9B'
    'UkNISVZFX0ZJTFRFUl9JTkNMVURFEAISHwobU0VTU0lPTl9BUkNISVZFX0ZJTFRFUl9PTkxZEA'
    'M=');

@$core.Deprecated('Use archiveWorktreeStateDescriptor instead')
const ArchiveWorktreeState$json = {
  '1': 'ArchiveWorktreeState',
  '2': [
    {'1': 'ARCHIVE_WORKTREE_STATE_UNSPECIFIED', '2': 0},
    {'1': 'ARCHIVE_WORKTREE_STATE_PRESENT', '2': 1},
    {'1': 'ARCHIVE_WORKTREE_STATE_RECLAIMED', '2': 2},
  ],
};

/// Descriptor for `ArchiveWorktreeState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List archiveWorktreeStateDescriptor = $convert.base64Decode(
    'ChRBcmNoaXZlV29ya3RyZWVTdGF0ZRImCiJBUkNISVZFX1dPUktUUkVFX1NUQVRFX1VOU1BFQ0'
    'lGSUVEEAASIgoeQVJDSElWRV9XT1JLVFJFRV9TVEFURV9QUkVTRU5UEAESJAogQVJDSElWRV9X'
    'T1JLVFJFRV9TVEFURV9SRUNMQUlNRUQQAg==');

@$core.Deprecated('Use archiveRecoveryModeDescriptor instead')
const ArchiveRecoveryMode$json = {
  '1': 'ArchiveRecoveryMode',
  '2': [
    {'1': 'ARCHIVE_RECOVERY_MODE_UNSPECIFIED', '2': 0},
    {'1': 'ARCHIVE_RECOVERY_MODE_KEEP_EXISTING', '2': 1},
    {'1': 'ARCHIVE_RECOVERY_MODE_RECREATE_ON_MAIN_WITH_SNAPSHOT', '2': 2},
    {'1': 'ARCHIVE_RECOVERY_MODE_ATTACH_MAIN_BRANCH_DIRECTLY', '2': 3},
    {'1': 'ARCHIVE_RECOVERY_MODE_RESTORE_EXACT_SNAPSHOT_WORKTREE', '2': 4},
  ],
};

/// Descriptor for `ArchiveRecoveryMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List archiveRecoveryModeDescriptor = $convert.base64Decode(
    'ChNBcmNoaXZlUmVjb3ZlcnlNb2RlEiUKIUFSQ0hJVkVfUkVDT1ZFUllfTU9ERV9VTlNQRUNJRk'
    'lFRBAAEicKI0FSQ0hJVkVfUkVDT1ZFUllfTU9ERV9LRUVQX0VYSVNUSU5HEAESOAo0QVJDSElW'
    'RV9SRUNPVkVSWV9NT0RFX1JFQ1JFQVRFX09OX01BSU5fV0lUSF9TTkFQU0hPVBACEjUKMUFSQ0'
    'hJVkVfUkVDT1ZFUllfTU9ERV9BVFRBQ0hfTUFJTl9CUkFOQ0hfRElSRUNUTFkQAxI5CjVBUkNI'
    'SVZFX1JFQ09WRVJZX01PREVfUkVTVE9SRV9FWEFDVF9TTkFQU0hPVF9XT1JLVFJFRRAE');

@$core.Deprecated('Use externalPurgeStatusDescriptor instead')
const ExternalPurgeStatus$json = {
  '1': 'ExternalPurgeStatus',
  '2': [
    {'1': 'EXTERNAL_PURGE_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'EXTERNAL_PURGE_STATUS_NOT_APPLICABLE', '2': 1},
    {'1': 'EXTERNAL_PURGE_STATUS_COMPLETED', '2': 2},
    {'1': 'EXTERNAL_PURGE_STATUS_QUEUED_RETRY', '2': 3},
    {'1': 'EXTERNAL_PURGE_STATUS_UNSUPPORTED_BY_AGENT', '2': 4},
  ],
};

/// Descriptor for `ExternalPurgeStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List externalPurgeStatusDescriptor = $convert.base64Decode(
    'ChNFeHRlcm5hbFB1cmdlU3RhdHVzEiUKIUVYVEVSTkFMX1BVUkdFX1NUQVRVU19VTlNQRUNJRk'
    'lFRBAAEigKJEVYVEVSTkFMX1BVUkdFX1NUQVRVU19OT1RfQVBQTElDQUJMRRABEiMKH0VYVEVS'
    'TkFMX1BVUkdFX1NUQVRVU19DT01QTEVURUQQAhImCiJFWFRFUk5BTF9QVVJHRV9TVEFUVVNfUV'
    'VFVUVEX1JFVFJZEAMSLgoqRVhURVJOQUxfUFVSR0VfU1RBVFVTX1VOU1VQUE9SVEVEX0JZX0FH'
    'RU5UEAQ=');

@$core.Deprecated('Use textContentBlockDescriptor instead')
const TextContentBlock$json = {
  '1': 'TextContentBlock',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `TextContentBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textContentBlockDescriptor = $convert
    .base64Decode('ChBUZXh0Q29udGVudEJsb2NrEhIKBHRleHQYASABKAlSBHRleHQ=');

@$core.Deprecated('Use thinkingContentBlockDescriptor instead')
const ThinkingContentBlock$json = {
  '1': 'ThinkingContentBlock',
  '2': [
    {'1': 'thinking', '3': 1, '4': 1, '5': 9, '10': 'thinking'},
    {'1': 'signature', '3': 2, '4': 1, '5': 9, '10': 'signature'},
  ],
};

/// Descriptor for `ThinkingContentBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List thinkingContentBlockDescriptor = $convert.base64Decode(
    'ChRUaGlua2luZ0NvbnRlbnRCbG9jaxIaCgh0aGlua2luZxgBIAEoCVIIdGhpbmtpbmcSHAoJc2'
    'lnbmF0dXJlGAIgASgJUglzaWduYXR1cmU=');

@$core.Deprecated('Use toolUseContentBlockDescriptor instead')
const ToolUseContentBlock$json = {
  '1': 'ToolUseContentBlock',
  '2': [
    {'1': 'tool_call_id', '3': 1, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 2, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'input_json', '3': 3, '4': 1, '5': 9, '10': 'inputJson'},
  ],
};

/// Descriptor for `ToolUseContentBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolUseContentBlockDescriptor = $convert.base64Decode(
    'ChNUb29sVXNlQ29udGVudEJsb2NrEiAKDHRvb2xfY2FsbF9pZBgBIAEoCVIKdG9vbENhbGxJZB'
    'IbCgl0b29sX25hbWUYAiABKAlSCHRvb2xOYW1lEh0KCmlucHV0X2pzb24YAyABKAlSCWlucHV0'
    'SnNvbg==');

@$core.Deprecated('Use toolResultContentBlockDescriptor instead')
const ToolResultContentBlock$json = {
  '1': 'ToolResultContentBlock',
  '2': [
    {'1': 'tool_call_id', '3': 1, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 2, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'output', '3': 3, '4': 1, '5': 9, '10': 'output'},
    {'1': 'is_error', '3': 4, '4': 1, '5': 8, '10': 'isError'},
  ],
};

/// Descriptor for `ToolResultContentBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolResultContentBlockDescriptor = $convert.base64Decode(
    'ChZUb29sUmVzdWx0Q29udGVudEJsb2NrEiAKDHRvb2xfY2FsbF9pZBgBIAEoCVIKdG9vbENhbG'
    'xJZBIbCgl0b29sX25hbWUYAiABKAlSCHRvb2xOYW1lEhYKBm91dHB1dBgDIAEoCVIGb3V0cHV0'
    'EhkKCGlzX2Vycm9yGAQgASgIUgdpc0Vycm9y');

@$core.Deprecated('Use turnAttachmentDescriptor instead')
const TurnAttachment$json = {
  '1': 'TurnAttachment',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'mime_type', '3': 2, '4': 1, '5': 9, '10': 'mimeType'},
    {
      '1': 'kind',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AttachmentKind',
      '10': 'kind'
    },
    {'1': 'data', '3': 4, '4': 1, '5': 12, '10': 'data'},
    {'1': 'local_path', '3': 5, '4': 1, '5': 9, '10': 'localPath'},
    {'1': 'size_bytes', '3': 6, '4': 1, '5': 4, '10': 'sizeBytes'},
    {'1': 'thumbnail_data', '3': 7, '4': 1, '5': 12, '10': 'thumbnailData'},
  ],
};

/// Descriptor for `TurnAttachment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List turnAttachmentDescriptor = $convert.base64Decode(
    'Cg5UdXJuQXR0YWNobWVudBISCgRuYW1lGAEgASgJUgRuYW1lEhsKCW1pbWVfdHlwZRgCIAEoCV'
    'IIbWltZVR5cGUSMgoEa2luZBgDIAEoDjIeLnZlcmRvci5jb3JlLnYxLkF0dGFjaG1lbnRLaW5k'
    'UgRraW5kEhIKBGRhdGEYBCABKAxSBGRhdGESHQoKbG9jYWxfcGF0aBgFIAEoCVIJbG9jYWxQYX'
    'RoEh0KCnNpemVfYnl0ZXMYBiABKARSCXNpemVCeXRlcxIlCg50aHVtYm5haWxfZGF0YRgHIAEo'
    'DFINdGh1bWJuYWlsRGF0YQ==');

@$core.Deprecated('Use attachmentContentBlockDescriptor instead')
const AttachmentContentBlock$json = {
  '1': 'AttachmentContentBlock',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'mime_type', '3': 2, '4': 1, '5': 9, '10': 'mimeType'},
    {
      '1': 'kind',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AttachmentKind',
      '10': 'kind'
    },
    {'1': 'local_path', '3': 4, '4': 1, '5': 9, '10': 'localPath'},
    {'1': 'size_bytes', '3': 5, '4': 1, '5': 4, '10': 'sizeBytes'},
    {'1': 'thumbnail_data', '3': 6, '4': 1, '5': 12, '10': 'thumbnailData'},
  ],
};

/// Descriptor for `AttachmentContentBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attachmentContentBlockDescriptor = $convert.base64Decode(
    'ChZBdHRhY2htZW50Q29udGVudEJsb2NrEhIKBG5hbWUYASABKAlSBG5hbWUSGwoJbWltZV90eX'
    'BlGAIgASgJUghtaW1lVHlwZRIyCgRraW5kGAMgASgOMh4udmVyZG9yLmNvcmUudjEuQXR0YWNo'
    'bWVudEtpbmRSBGtpbmQSHQoKbG9jYWxfcGF0aBgEIAEoCVIJbG9jYWxQYXRoEh0KCnNpemVfYn'
    'l0ZXMYBSABKARSCXNpemVCeXRlcxIlCg50aHVtYm5haWxfZGF0YRgGIAEoDFINdGh1bWJuYWls'
    'RGF0YQ==');

@$core.Deprecated('Use contentBlockDescriptor instead')
const ContentBlock$json = {
  '1': 'ContentBlock',
  '2': [
    {
      '1': 'text',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TextContentBlock',
      '9': 0,
      '10': 'text'
    },
    {
      '1': 'thinking',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ThinkingContentBlock',
      '9': 0,
      '10': 'thinking'
    },
    {
      '1': 'tool_use',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolUseContentBlock',
      '9': 0,
      '10': 'toolUse'
    },
    {
      '1': 'tool_result',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolResultContentBlock',
      '9': 0,
      '10': 'toolResult'
    },
    {
      '1': 'attachment',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AttachmentContentBlock',
      '9': 0,
      '10': 'attachment'
    },
  ],
  '8': [
    {'1': 'block'},
  ],
};

/// Descriptor for `ContentBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contentBlockDescriptor = $convert.base64Decode(
    'CgxDb250ZW50QmxvY2sSNgoEdGV4dBgKIAEoCzIgLnZlcmRvci5jb3JlLnYxLlRleHRDb250ZW'
    '50QmxvY2tIAFIEdGV4dBJCCgh0aGlua2luZxgLIAEoCzIkLnZlcmRvci5jb3JlLnYxLlRoaW5r'
    'aW5nQ29udGVudEJsb2NrSABSCHRoaW5raW5nEkAKCHRvb2xfdXNlGAwgASgLMiMudmVyZG9yLm'
    'NvcmUudjEuVG9vbFVzZUNvbnRlbnRCbG9ja0gAUgd0b29sVXNlEkkKC3Rvb2xfcmVzdWx0GA0g'
    'ASgLMiYudmVyZG9yLmNvcmUudjEuVG9vbFJlc3VsdENvbnRlbnRCbG9ja0gAUgp0b29sUmVzdW'
    'x0EkgKCmF0dGFjaG1lbnQYDiABKAsyJi52ZXJkb3IuY29yZS52MS5BdHRhY2htZW50Q29udGVu'
    'dEJsb2NrSABSCmF0dGFjaG1lbnRCBwoFYmxvY2s=');

@$core.Deprecated('Use requestedModelDescriptor instead')
const RequestedModel$json = {
  '1': 'RequestedModel',
  '2': [
    {'1': 'model_provider', '3': 1, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 2, '4': 1, '5': 9, '10': 'modelId'},
  ],
};

/// Descriptor for `RequestedModel`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List requestedModelDescriptor = $convert.base64Decode(
    'Cg5SZXF1ZXN0ZWRNb2RlbBIlCg5tb2RlbF9wcm92aWRlchgBIAEoCVINbW9kZWxQcm92aWRlch'
    'IZCghtb2RlbF9pZBgCIAEoCVIHbW9kZWxJZA==');

@$core.Deprecated('Use storedMessageDescriptor instead')
const StoredMessage$json = {
  '1': 'StoredMessage',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 3, '4': 1, '5': 9, '10': 'turnId'},
    {
      '1': 'role',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.MessageRole',
      '10': 'role'
    },
    {
      '1': 'blocks',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ContentBlock',
      '10': 'blocks'
    },
    {'1': 'seq', '3': 6, '4': 1, '5': 4, '10': 'seq'},
    {'1': 'created_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {
      '1': 'requested_model',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RequestedModel',
      '10': 'requestedModel'
    },
  ],
};

/// Descriptor for `StoredMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List storedMessageDescriptor = $convert.base64Decode(
    'Cg1TdG9yZWRNZXNzYWdlEh0KCm1lc3NhZ2VfaWQYASABKAlSCW1lc3NhZ2VJZBIdCgpzZXNzaW'
    '9uX2lkGAIgASgJUglzZXNzaW9uSWQSFwoHdHVybl9pZBgDIAEoCVIGdHVybklkEi8KBHJvbGUY'
    'BCABKA4yGy52ZXJkb3IuY29yZS52MS5NZXNzYWdlUm9sZVIEcm9sZRI0CgZibG9ja3MYBSADKA'
    'syHC52ZXJkb3IuY29yZS52MS5Db250ZW50QmxvY2tSBmJsb2NrcxIQCgNzZXEYBiABKARSA3Nl'
    'cRImCg9jcmVhdGVkX3VuaXhfbXMYByABKANSDWNyZWF0ZWRVbml4TXMSRwoPcmVxdWVzdGVkX2'
    '1vZGVsGAggASgLMh4udmVyZG9yLmNvcmUudjEuUmVxdWVzdGVkTW9kZWxSDnJlcXVlc3RlZE1v'
    'ZGVs');

@$core.Deprecated('Use pendingApprovalDescriptor instead')
const PendingApproval$json = {
  '1': 'PendingApproval',
  '2': [
    {'1': 'approval_id', '3': 1, '4': 1, '5': 9, '10': 'approvalId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 3, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'tool_call_id', '3': 4, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 5, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'input_json', '3': 6, '4': 1, '5': 9, '10': 'inputJson'},
    {'1': 'reason', '3': 7, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'supports_rewrite', '3': 8, '4': 1, '5': 8, '10': 'supportsRewrite'},
    {'1': 'created_unix_ms', '3': 9, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {
      '1': 'origin_session_id',
      '3': 10,
      '4': 1,
      '5': 9,
      '10': 'originSessionId'
    },
    {'1': 'sync_project_ids', '3': 11, '4': 3, '5': 9, '10': 'syncProjectIds'},
    {
      '1': 'expands_parent_scope',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'expandsParentScope'
    },
    {'1': 'interaction_kind', '3': 13, '4': 1, '5': 9, '10': 'interactionKind'},
    {'1': 'options', '3': 14, '4': 3, '5': 9, '10': 'options'},
    {'1': 'placeholder', '3': 15, '4': 1, '5': 9, '10': 'placeholder'},
    {'1': 'prefill', '3': 16, '4': 1, '5': 9, '10': 'prefill'},
    {'1': 'subagent_id', '3': 17, '4': 1, '5': 9, '10': 'subagentId'},
    {'1': 'subagent_title', '3': 18, '4': 1, '5': 9, '10': 'subagentTitle'},
    {'1': 'elicitation_id', '3': 19, '4': 1, '5': 9, '10': 'elicitationId'},
    {'1': 'elicitation_url', '3': 20, '4': 1, '5': 9, '10': 'elicitationUrl'},
  ],
};

/// Descriptor for `PendingApproval`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pendingApprovalDescriptor = $convert.base64Decode(
    'Cg9QZW5kaW5nQXBwcm92YWwSHwoLYXBwcm92YWxfaWQYASABKAlSCmFwcHJvdmFsSWQSHQoKc2'
    'Vzc2lvbl9pZBgCIAEoCVIJc2Vzc2lvbklkEhcKB3R1cm5faWQYAyABKAlSBnR1cm5JZBIgCgx0'
    'b29sX2NhbGxfaWQYBCABKAlSCnRvb2xDYWxsSWQSGwoJdG9vbF9uYW1lGAUgASgJUgh0b29sTm'
    'FtZRIdCgppbnB1dF9qc29uGAYgASgJUglpbnB1dEpzb24SFgoGcmVhc29uGAcgASgJUgZyZWFz'
    'b24SKQoQc3VwcG9ydHNfcmV3cml0ZRgIIAEoCFIPc3VwcG9ydHNSZXdyaXRlEiYKD2NyZWF0ZW'
    'RfdW5peF9tcxgJIAEoA1INY3JlYXRlZFVuaXhNcxIqChFvcmlnaW5fc2Vzc2lvbl9pZBgKIAEo'
    'CVIPb3JpZ2luU2Vzc2lvbklkEigKEHN5bmNfcHJvamVjdF9pZHMYCyADKAlSDnN5bmNQcm9qZW'
    'N0SWRzEjAKFGV4cGFuZHNfcGFyZW50X3Njb3BlGAwgASgIUhJleHBhbmRzUGFyZW50U2NvcGUS'
    'KQoQaW50ZXJhY3Rpb25fa2luZBgNIAEoCVIPaW50ZXJhY3Rpb25LaW5kEhgKB29wdGlvbnMYDi'
    'ADKAlSB29wdGlvbnMSIAoLcGxhY2Vob2xkZXIYDyABKAlSC3BsYWNlaG9sZGVyEhgKB3ByZWZp'
    'bGwYECABKAlSB3ByZWZpbGwSHwoLc3ViYWdlbnRfaWQYESABKAlSCnN1YmFnZW50SWQSJQoOc3'
    'ViYWdlbnRfdGl0bGUYEiABKAlSDXN1YmFnZW50VGl0bGUSJQoOZWxpY2l0YXRpb25faWQYEyAB'
    'KAlSDWVsaWNpdGF0aW9uSWQSJwoPZWxpY2l0YXRpb25fdXJsGBQgASgJUg5lbGljaXRhdGlvbl'
    'VybA==');

@$core.Deprecated('Use sessionSummaryDescriptor instead')
const SessionSummary$json = {
  '1': 'SessionSummary',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'workspace_root', '3': 3, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'effective_cwd', '3': 4, '4': 1, '5': 9, '10': 'effectiveCwd'},
    {'1': 'worktree_path', '3': 5, '4': 1, '5': 9, '10': 'worktreePath'},
    {'1': 'worktree_branch', '3': 6, '4': 1, '5': 9, '10': 'worktreeBranch'},
    {
      '1': 'harness_kind',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {
      '1': 'harness_capabilities',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessCapabilities',
      '10': 'harnessCapabilities'
    },
    {
      '1': 'external_session_id',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'externalSessionId'
    },
    {
      '1': 'instruction_meta',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.InstructionSnapshotMeta',
      '10': 'instructionMeta'
    },
    {'1': 'latest_seq', '3': 11, '4': 1, '5': 4, '10': 'latestSeq'},
    {'1': 'active_turn_id', '3': 12, '4': 1, '5': 9, '10': 'activeTurnId'},
    {
      '1': 'turn_status',
      '3': 13,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TurnStatus',
      '10': 'turnStatus'
    },
    {'1': 'created_unix_ms', '3': 14, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 15, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {'1': 'model_provider', '3': 16, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 17, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'undo_count', '3': 18, '4': 1, '5': 13, '10': 'undoCount'},
    {'1': 'project_id', '3': 19, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'project_hash', '3': 20, '4': 1, '5': 9, '10': 'projectHash'},
    {
      '1': 'mounted_repos',
      '3': 21,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ProjectMount',
      '10': 'mountedRepos'
    },
    {
      '1': 'parent_session_id',
      '3': 22,
      '4': 1,
      '5': 9,
      '10': 'parentSessionId'
    },
    {
      '1': 'subsession_depth',
      '3': 23,
      '4': 1,
      '5': 13,
      '10': 'subsessionDepth'
    },
    {'1': 'subsession_state', '3': 24, '4': 1, '5': 9, '10': 'subsessionState'},
    {'1': 'spawn_purpose', '3': 25, '4': 1, '5': 9, '10': 'spawnPurpose'},
    {
      '1': 'config_options',
      '3': 26,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionConfigOption',
      '10': 'configOptions'
    },
    {
      '1': 'tags',
      '3': 27,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionTagBinding',
      '10': 'tags'
    },
    {'1': 'last_read_seq', '3': 28, '4': 1, '5': 4, '10': 'lastReadSeq'},
    {
      '1': 'pending_context_delta_count',
      '3': 29,
      '4': 1,
      '5': 13,
      '10': 'pendingContextDeltaCount'
    },
    {'1': 'pinned', '3': 30, '4': 1, '5': 8, '10': 'pinned'},
    {
      '1': 'forked_from_session_id',
      '3': 31,
      '4': 1,
      '5': 9,
      '10': 'forkedFromSessionId'
    },
    {'1': 'redo_count', '3': 32, '4': 1, '5': 13, '10': 'redoCount'},
    {'1': 'archived_unix_ms', '3': 33, '4': 1, '5': 3, '10': 'archivedUnixMs'},
    {
      '1': 'has_archive_snapshot',
      '3': 34,
      '4': 1,
      '5': 8,
      '10': 'hasArchiveSnapshot'
    },
    {
      '1': 'archive_worktree_state',
      '3': 35,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveWorktreeState',
      '10': 'archiveWorktreeState'
    },
    {'1': 'provider_id', '3': 36, '4': 1, '5': 9, '10': 'providerId'},
  ],
};

/// Descriptor for `SessionSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionSummaryDescriptor = $convert.base64Decode(
    'Cg5TZXNzaW9uU3VtbWFyeRIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW9uSWQSFAoFdGl0bG'
    'UYAiABKAlSBXRpdGxlEiUKDndvcmtzcGFjZV9yb290GAMgASgJUg13b3Jrc3BhY2VSb290EiMK'
    'DWVmZmVjdGl2ZV9jd2QYBCABKAlSDGVmZmVjdGl2ZUN3ZBIjCg13b3JrdHJlZV9wYXRoGAUgAS'
    'gJUgx3b3JrdHJlZVBhdGgSJwoPd29ya3RyZWVfYnJhbmNoGAYgASgJUg53b3JrdHJlZUJyYW5j'
    'aBI+CgxoYXJuZXNzX2tpbmQYByABKA4yGy52ZXJkb3IuY29yZS52MS5IYXJuZXNzS2luZFILaG'
    'FybmVzc0tpbmQSVgoUaGFybmVzc19jYXBhYmlsaXRpZXMYCCABKAsyIy52ZXJkb3IuY29yZS52'
    'MS5IYXJuZXNzQ2FwYWJpbGl0aWVzUhNoYXJuZXNzQ2FwYWJpbGl0aWVzEi4KE2V4dGVybmFsX3'
    'Nlc3Npb25faWQYCSABKAlSEWV4dGVybmFsU2Vzc2lvbklkElIKEGluc3RydWN0aW9uX21ldGEY'
    'CiABKAsyJy52ZXJkb3IuY29yZS52MS5JbnN0cnVjdGlvblNuYXBzaG90TWV0YVIPaW5zdHJ1Y3'
    'Rpb25NZXRhEh0KCmxhdGVzdF9zZXEYCyABKARSCWxhdGVzdFNlcRIkCg5hY3RpdmVfdHVybl9p'
    'ZBgMIAEoCVIMYWN0aXZlVHVybklkEjsKC3R1cm5fc3RhdHVzGA0gASgOMhoudmVyZG9yLmNvcm'
    'UudjEuVHVyblN0YXR1c1IKdHVyblN0YXR1cxImCg9jcmVhdGVkX3VuaXhfbXMYDiABKANSDWNy'
    'ZWF0ZWRVbml4TXMSJgoPdXBkYXRlZF91bml4X21zGA8gASgDUg11cGRhdGVkVW5peE1zEiUKDm'
    '1vZGVsX3Byb3ZpZGVyGBAgASgJUg1tb2RlbFByb3ZpZGVyEhkKCG1vZGVsX2lkGBEgASgJUgdt'
    'b2RlbElkEh0KCnVuZG9fY291bnQYEiABKA1SCXVuZG9Db3VudBIdCgpwcm9qZWN0X2lkGBMgAS'
    'gJUglwcm9qZWN0SWQSIQoMcHJvamVjdF9oYXNoGBQgASgJUgtwcm9qZWN0SGFzaBJBCg1tb3Vu'
    'dGVkX3JlcG9zGBUgAygLMhwudmVyZG9yLmNvcmUudjEuUHJvamVjdE1vdW50Ugxtb3VudGVkUm'
    'Vwb3MSKgoRcGFyZW50X3Nlc3Npb25faWQYFiABKAlSD3BhcmVudFNlc3Npb25JZBIpChBzdWJz'
    'ZXNzaW9uX2RlcHRoGBcgASgNUg9zdWJzZXNzaW9uRGVwdGgSKQoQc3Vic2Vzc2lvbl9zdGF0ZR'
    'gYIAEoCVIPc3Vic2Vzc2lvblN0YXRlEiMKDXNwYXduX3B1cnBvc2UYGSABKAlSDHNwYXduUHVy'
    'cG9zZRJKCg5jb25maWdfb3B0aW9ucxgaIAMoCzIjLnZlcmRvci5jb3JlLnYxLlNlc3Npb25Db2'
    '5maWdPcHRpb25SDWNvbmZpZ09wdGlvbnMSNQoEdGFncxgbIAMoCzIhLnZlcmRvci5jb3JlLnYx'
    'LlNlc3Npb25UYWdCaW5kaW5nUgR0YWdzEiIKDWxhc3RfcmVhZF9zZXEYHCABKARSC2xhc3RSZW'
    'FkU2VxEj0KG3BlbmRpbmdfY29udGV4dF9kZWx0YV9jb3VudBgdIAEoDVIYcGVuZGluZ0NvbnRl'
    'eHREZWx0YUNvdW50EhYKBnBpbm5lZBgeIAEoCFIGcGlubmVkEjMKFmZvcmtlZF9mcm9tX3Nlc3'
    'Npb25faWQYHyABKAlSE2ZvcmtlZEZyb21TZXNzaW9uSWQSHQoKcmVkb19jb3VudBggIAEoDVIJ'
    'cmVkb0NvdW50EigKEGFyY2hpdmVkX3VuaXhfbXMYISABKANSDmFyY2hpdmVkVW5peE1zEjAKFG'
    'hhc19hcmNoaXZlX3NuYXBzaG90GCIgASgIUhJoYXNBcmNoaXZlU25hcHNob3QSWgoWYXJjaGl2'
    'ZV93b3JrdHJlZV9zdGF0ZRgjIAEoDjIkLnZlcmRvci5jb3JlLnYxLkFyY2hpdmVXb3JrdHJlZV'
    'N0YXRlUhRhcmNoaXZlV29ya3RyZWVTdGF0ZRIfCgtwcm92aWRlcl9pZBgkIAEoCVIKcHJvdmlk'
    'ZXJJZA==');

@$core.Deprecated('Use createSessionRequestDescriptor instead')
const CreateSessionRequest$json = {
  '1': 'CreateSessionRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'harness_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {
      '1': 'worktree_mode',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.WorktreeMode',
      '10': 'worktreeMode'
    },
    {'1': 'worktree_branch', '3': 5, '4': 1, '5': 9, '10': 'worktreeBranch'},
    {'1': 'model_provider', '3': 6, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 7, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'harness_options',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.CreateSessionRequest.HarnessOptionsEntry',
      '10': 'harnessOptions'
    },
    {'1': 'project_id', '3': 9, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'repo_ids', '3': 10, '4': 3, '5': 9, '10': 'repoIds'},
    {
      '1': 'parent_session_id',
      '3': 11,
      '4': 1,
      '5': 9,
      '10': 'parentSessionId'
    },
    {'1': 'spawn_purpose', '3': 12, '4': 1, '5': 9, '10': 'spawnPurpose'},
    {'1': 'provider_id', '3': 16, '4': 1, '5': 9, '10': 'providerId'},
  ],
  '3': [CreateSessionRequest_HarnessOptionsEntry$json],
};

@$core.Deprecated('Use createSessionRequestDescriptor instead')
const CreateSessionRequest_HarnessOptionsEntry$json = {
  '1': 'HarnessOptionsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `CreateSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createSessionRequestDescriptor = $convert.base64Decode(
    'ChRDcmVhdGVTZXNzaW9uUmVxdWVzdBIlCg53b3Jrc3BhY2Vfcm9vdBgBIAEoCVINd29ya3NwYW'
    'NlUm9vdBI+CgxoYXJuZXNzX2tpbmQYAiABKA4yGy52ZXJkb3IuY29yZS52MS5IYXJuZXNzS2lu'
    'ZFILaGFybmVzc0tpbmQSFAoFdGl0bGUYAyABKAlSBXRpdGxlEkEKDXdvcmt0cmVlX21vZGUYBC'
    'ABKA4yHC52ZXJkb3IuY29yZS52MS5Xb3JrdHJlZU1vZGVSDHdvcmt0cmVlTW9kZRInCg93b3Jr'
    'dHJlZV9icmFuY2gYBSABKAlSDndvcmt0cmVlQnJhbmNoEiUKDm1vZGVsX3Byb3ZpZGVyGAYgAS'
    'gJUg1tb2RlbFByb3ZpZGVyEhkKCG1vZGVsX2lkGAcgASgJUgdtb2RlbElkEmEKD2hhcm5lc3Nf'
    'b3B0aW9ucxgIIAMoCzI4LnZlcmRvci5jb3JlLnYxLkNyZWF0ZVNlc3Npb25SZXF1ZXN0Lkhhcm'
    '5lc3NPcHRpb25zRW50cnlSDmhhcm5lc3NPcHRpb25zEh0KCnByb2plY3RfaWQYCSABKAlSCXBy'
    'b2plY3RJZBIZCghyZXBvX2lkcxgKIAMoCVIHcmVwb0lkcxIqChFwYXJlbnRfc2Vzc2lvbl9pZB'
    'gLIAEoCVIPcGFyZW50U2Vzc2lvbklkEiMKDXNwYXduX3B1cnBvc2UYDCABKAlSDHNwYXduUHVy'
    'cG9zZRIfCgtwcm92aWRlcl9pZBgQIAEoCVIKcHJvdmlkZXJJZBpBChNIYXJuZXNzT3B0aW9uc0'
    'VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use createSessionResponseDescriptor instead')
const CreateSessionResponse$json = {
  '1': 'CreateSessionResponse',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
  ],
};

/// Descriptor for `CreateSessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createSessionResponseDescriptor = $convert.base64Decode(
    'ChVDcmVhdGVTZXNzaW9uUmVzcG9uc2USOAoHc2Vzc2lvbhgBIAEoCzIeLnZlcmRvci5jb3JlLn'
    'YxLlNlc3Npb25TdW1tYXJ5UgdzZXNzaW9u');

@$core.Deprecated('Use bootstrapStepEventDescriptor instead')
const BootstrapStepEvent$json = {
  '1': 'BootstrapStepEvent',
  '2': [
    {'1': 'phase', '3': 1, '4': 1, '5': 9, '10': 'phase'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.BootstrapStepStatus',
      '10': 'status'
    },
    {'1': 'target', '3': 3, '4': 1, '5': 9, '10': 'target'},
    {'1': 'detail', '3': 4, '4': 1, '5': 9, '10': 'detail'},
    {'1': 'duration_ms', '3': 5, '4': 1, '5': 4, '10': 'durationMs'},
    {'1': 'error_message', '3': 6, '4': 1, '5': 9, '10': 'errorMessage'},
  ],
};

/// Descriptor for `BootstrapStepEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bootstrapStepEventDescriptor = $convert.base64Decode(
    'ChJCb290c3RyYXBTdGVwRXZlbnQSFAoFcGhhc2UYASABKAlSBXBoYXNlEjsKBnN0YXR1cxgCIA'
    'EoDjIjLnZlcmRvci5jb3JlLnYxLkJvb3RzdHJhcFN0ZXBTdGF0dXNSBnN0YXR1cxIWCgZ0YXJn'
    'ZXQYAyABKAlSBnRhcmdldBIWCgZkZXRhaWwYBCABKAlSBmRldGFpbBIfCgtkdXJhdGlvbl9tcx'
    'gFIAEoBFIKZHVyYXRpb25NcxIjCg1lcnJvcl9tZXNzYWdlGAYgASgJUgxlcnJvck1lc3NhZ2U=');

@$core.Deprecated('Use bootstrapAuthRequiredEventDescriptor instead')
const BootstrapAuthRequiredEvent$json = {
  '1': 'BootstrapAuthRequiredEvent',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'provider_name', '3': 2, '4': 1, '5': 9, '10': 'providerName'},
    {'1': 'reason', '3': 3, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'auth_url', '3': 4, '4': 1, '5': 9, '10': 'authUrl'},
    {'1': 'failed_phase', '3': 5, '4': 1, '5': 9, '10': 'failedPhase'},
    {
      '1': 'auth_methods',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessAuthMethod',
      '10': 'authMethods'
    },
  ],
};

/// Descriptor for `BootstrapAuthRequiredEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bootstrapAuthRequiredEventDescriptor = $convert.base64Decode(
    'ChpCb290c3RyYXBBdXRoUmVxdWlyZWRFdmVudBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdm'
    'lkZXJJZBIjCg1wcm92aWRlcl9uYW1lGAIgASgJUgxwcm92aWRlck5hbWUSFgoGcmVhc29uGAMg'
    'ASgJUgZyZWFzb24SGQoIYXV0aF91cmwYBCABKAlSB2F1dGhVcmwSIQoMZmFpbGVkX3BoYXNlGA'
    'UgASgJUgtmYWlsZWRQaGFzZRJECgxhdXRoX21ldGhvZHMYBiADKAsyIS52ZXJkb3IuY29yZS52'
    'MS5IYXJuZXNzQXV0aE1ldGhvZFILYXV0aE1ldGhvZHM=');

@$core.Deprecated('Use bootstrapReadyEventDescriptor instead')
const BootstrapReadyEvent$json = {
  '1': 'BootstrapReadyEvent',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
  ],
};

/// Descriptor for `BootstrapReadyEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bootstrapReadyEventDescriptor = $convert.base64Decode(
    'ChNCb290c3RyYXBSZWFkeUV2ZW50EjgKB3Nlc3Npb24YASABKAsyHi52ZXJkb3IuY29yZS52MS'
    '5TZXNzaW9uU3VtbWFyeVIHc2Vzc2lvbg==');

@$core.Deprecated('Use createSessionStreamFrameDescriptor instead')
const CreateSessionStreamFrame$json = {
  '1': 'CreateSessionStreamFrame',
  '2': [
    {
      '1': 'step',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BootstrapStepEvent',
      '9': 0,
      '10': 'step'
    },
    {
      '1': 'auth_required',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BootstrapAuthRequiredEvent',
      '9': 0,
      '10': 'authRequired'
    },
    {
      '1': 'ready',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BootstrapReadyEvent',
      '9': 0,
      '10': 'ready'
    },
  ],
  '8': [
    {'1': 'event'},
  ],
};

/// Descriptor for `CreateSessionStreamFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createSessionStreamFrameDescriptor = $convert.base64Decode(
    'ChhDcmVhdGVTZXNzaW9uU3RyZWFtRnJhbWUSOAoEc3RlcBgKIAEoCzIiLnZlcmRvci5jb3JlLn'
    'YxLkJvb3RzdHJhcFN0ZXBFdmVudEgAUgRzdGVwElEKDWF1dGhfcmVxdWlyZWQYCyABKAsyKi52'
    'ZXJkb3IuY29yZS52MS5Cb290c3RyYXBBdXRoUmVxdWlyZWRFdmVudEgAUgxhdXRoUmVxdWlyZW'
    'QSOwoFcmVhZHkYDCABKAsyIy52ZXJkb3IuY29yZS52MS5Cb290c3RyYXBSZWFkeUV2ZW50SABS'
    'BXJlYWR5QgcKBWV2ZW50');

@$core.Deprecated('Use listSessionsRequestDescriptor instead')
const ListSessionsRequest$json = {
  '1': 'ListSessionsRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'limit', '3': 2, '4': 1, '5': 13, '10': 'limit'},
    {'1': 'offset', '3': 3, '4': 1, '5': 13, '10': 'offset'},
    {'1': 'project_id', '3': 4, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'parent_session_id', '3': 5, '4': 1, '5': 9, '10': 'parentSessionId'},
    {
      '1': 'include_subsessions',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'includeSubsessions'
    },
    {
      '1': 'archive_filter',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionArchiveFilter',
      '10': 'archiveFilter'
    },
    {'1': 'query', '3': 8, '4': 1, '5': 9, '10': 'query'},
  ],
};

/// Descriptor for `ListSessionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSessionsRequestDescriptor = $convert.base64Decode(
    'ChNMaXN0U2Vzc2lvbnNSZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg13b3Jrc3BhY2'
    'VSb290EhQKBWxpbWl0GAIgASgNUgVsaW1pdBIWCgZvZmZzZXQYAyABKA1SBm9mZnNldBIdCgpw'
    'cm9qZWN0X2lkGAQgASgJUglwcm9qZWN0SWQSKgoRcGFyZW50X3Nlc3Npb25faWQYBSABKAlSD3'
    'BhcmVudFNlc3Npb25JZBIvChNpbmNsdWRlX3N1YnNlc3Npb25zGAYgASgIUhJpbmNsdWRlU3Vi'
    'c2Vzc2lvbnMSSwoOYXJjaGl2ZV9maWx0ZXIYByABKA4yJC52ZXJkb3IuY29yZS52MS5TZXNzaW'
    '9uQXJjaGl2ZUZpbHRlclINYXJjaGl2ZUZpbHRlchIUCgVxdWVyeRgIIAEoCVIFcXVlcnk=');

@$core.Deprecated('Use listSessionsResponseDescriptor instead')
const ListSessionsResponse$json = {
  '1': 'ListSessionsResponse',
  '2': [
    {
      '1': 'sessions',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'sessions'
    },
    {'1': 'total', '3': 2, '4': 1, '5': 13, '10': 'total'},
    {
      '1': 'archive_supported',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'archiveSupported'
    },
  ],
};

/// Descriptor for `ListSessionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSessionsResponseDescriptor = $convert.base64Decode(
    'ChRMaXN0U2Vzc2lvbnNSZXNwb25zZRI6CghzZXNzaW9ucxgBIAMoCzIeLnZlcmRvci5jb3JlLn'
    'YxLlNlc3Npb25TdW1tYXJ5UghzZXNzaW9ucxIUCgV0b3RhbBgCIAEoDVIFdG90YWwSKwoRYXJj'
    'aGl2ZV9zdXBwb3J0ZWQYAyABKAhSEGFyY2hpdmVTdXBwb3J0ZWQ=');

@$core.Deprecated('Use getSessionSnapshotRequestDescriptor instead')
const GetSessionSnapshotRequest$json = {
  '1': 'GetSessionSnapshotRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {
      '1': 'recent_event_limit',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'recentEventLimit'
    },
    {
      '1': 'recent_message_limit',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'recentMessageLimit'
    },
  ],
};

/// Descriptor for `GetSessionSnapshotRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionSnapshotRequestDescriptor = $convert.base64Decode(
    'ChlHZXRTZXNzaW9uU25hcHNob3RSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
    '5JZBIsChJyZWNlbnRfZXZlbnRfbGltaXQYAiABKA1SEHJlY2VudEV2ZW50TGltaXQSMAoUcmVj'
    'ZW50X21lc3NhZ2VfbGltaXQYAyABKA1SEnJlY2VudE1lc3NhZ2VMaW1pdA==');

@$core.Deprecated('Use getSessionSnapshotResponseDescriptor instead')
const GetSessionSnapshotResponse$json = {
  '1': 'GetSessionSnapshotResponse',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
    {'1': 'latest_seq', '3': 2, '4': 1, '5': 4, '10': 'latestSeq'},
    {
      '1': 'messages',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.StoredMessage',
      '10': 'messages'
    },
    {
      '1': 'pending_approvals',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PendingApproval',
      '10': 'pendingApprovals'
    },
    {
      '1': 'recent_events',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionServerFrame',
      '10': 'recentEvents'
    },
    {'1': 'has_more_messages', '3': 6, '4': 1, '5': 8, '10': 'hasMoreMessages'},
    {
      '1': 'oldest_message_seq',
      '3': 7,
      '4': 1,
      '5': 4,
      '10': 'oldestMessageSeq'
    },
    {
      '1': 'external_subagents',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ExternalSubagentSnapshot',
      '10': 'externalSubagents'
    },
    {
      '1': 'available_commands',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SlashCommandInfo',
      '10': 'availableCommands'
    },
    {
      '1': 'recap',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRecap',
      '10': 'recap'
    },
  ],
};

/// Descriptor for `GetSessionSnapshotResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionSnapshotResponseDescriptor = $convert.base64Decode(
    'ChpHZXRTZXNzaW9uU25hcHNob3RSZXNwb25zZRI4CgdzZXNzaW9uGAEgASgLMh4udmVyZG9yLm'
    'NvcmUudjEuU2Vzc2lvblN1bW1hcnlSB3Nlc3Npb24SHQoKbGF0ZXN0X3NlcRgCIAEoBFIJbGF0'
    'ZXN0U2VxEjkKCG1lc3NhZ2VzGAMgAygLMh0udmVyZG9yLmNvcmUudjEuU3RvcmVkTWVzc2FnZV'
    'IIbWVzc2FnZXMSTAoRcGVuZGluZ19hcHByb3ZhbHMYBCADKAsyHy52ZXJkb3IuY29yZS52MS5Q'
    'ZW5kaW5nQXBwcm92YWxSEHBlbmRpbmdBcHByb3ZhbHMSRwoNcmVjZW50X2V2ZW50cxgFIAMoCz'
    'IiLnZlcmRvci5jb3JlLnYxLlNlc3Npb25TZXJ2ZXJGcmFtZVIMcmVjZW50RXZlbnRzEioKEWhh'
    'c19tb3JlX21lc3NhZ2VzGAYgASgIUg9oYXNNb3JlTWVzc2FnZXMSLAoSb2xkZXN0X21lc3NhZ2'
    'Vfc2VxGAcgASgEUhBvbGRlc3RNZXNzYWdlU2VxElcKEmV4dGVybmFsX3N1YmFnZW50cxgIIAMo'
    'CzIoLnZlcmRvci5jb3JlLnYxLkV4dGVybmFsU3ViYWdlbnRTbmFwc2hvdFIRZXh0ZXJuYWxTdW'
    'JhZ2VudHMSTwoSYXZhaWxhYmxlX2NvbW1hbmRzGAkgAygLMiAudmVyZG9yLmNvcmUudjEuU2xh'
    'c2hDb21tYW5kSW5mb1IRYXZhaWxhYmxlQ29tbWFuZHMSMgoFcmVjYXAYCiABKAsyHC52ZXJkb3'
    'IuY29yZS52MS5TZXNzaW9uUmVjYXBSBXJlY2Fw');

@$core.Deprecated('Use sessionRecapDescriptor instead')
const SessionRecap$json = {
  '1': 'SessionRecap',
  '2': [
    {'1': 'through_turn_id', '3': 1, '4': 1, '5': 9, '10': 'throughTurnId'},
    {'1': 'through_seq', '3': 2, '4': 1, '5': 4, '10': 'throughSeq'},
    {'1': 'generated_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'generatedUnixMs'},
    {'1': 'partial', '3': 4, '4': 1, '5': 8, '10': 'partial'},
    {'1': 'done', '3': 5, '4': 3, '5': 9, '10': 'done'},
    {'1': 'next', '3': 6, '4': 3, '5': 9, '10': 'next'},
    {'1': 'blockers', '3': 7, '4': 3, '5': 9, '10': 'blockers'},
  ],
};

/// Descriptor for `SessionRecap`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRecapDescriptor = $convert.base64Decode(
    'CgxTZXNzaW9uUmVjYXASJgoPdGhyb3VnaF90dXJuX2lkGAEgASgJUg10aHJvdWdoVHVybklkEh'
    '8KC3Rocm91Z2hfc2VxGAIgASgEUgp0aHJvdWdoU2VxEioKEWdlbmVyYXRlZF91bml4X21zGAMg'
    'ASgDUg9nZW5lcmF0ZWRVbml4TXMSGAoHcGFydGlhbBgEIAEoCFIHcGFydGlhbBISCgRkb25lGA'
    'UgAygJUgRkb25lEhIKBG5leHQYBiADKAlSBG5leHQSGgoIYmxvY2tlcnMYByADKAlSCGJsb2Nr'
    'ZXJz');

@$core.Deprecated('Use clearSessionRecapRequestDescriptor instead')
const ClearSessionRecapRequest$json = {
  '1': 'ClearSessionRecapRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `ClearSessionRecapRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clearSessionRecapRequestDescriptor =
    $convert.base64Decode(
        'ChhDbGVhclNlc3Npb25SZWNhcFJlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbk'
        'lk');

@$core.Deprecated('Use clearSessionRecapResponseDescriptor instead')
const ClearSessionRecapResponse$json = {
  '1': 'ClearSessionRecapResponse',
};

/// Descriptor for `ClearSessionRecapResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clearSessionRecapResponseDescriptor =
    $convert.base64Decode('ChlDbGVhclNlc3Npb25SZWNhcFJlc3BvbnNl');

@$core.Deprecated('Use listSessionMessagesRequestDescriptor instead')
const ListSessionMessagesRequest$json = {
  '1': 'ListSessionMessagesRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'before_seq', '3': 2, '4': 1, '5': 4, '10': 'beforeSeq'},
    {'1': 'limit', '3': 3, '4': 1, '5': 13, '10': 'limit'},
  ],
};

/// Descriptor for `ListSessionMessagesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSessionMessagesRequestDescriptor =
    $convert.base64Decode(
        'ChpMaXN0U2Vzc2lvbk1lc3NhZ2VzUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW'
        '9uSWQSHQoKYmVmb3JlX3NlcRgCIAEoBFIJYmVmb3JlU2VxEhQKBWxpbWl0GAMgASgNUgVsaW1p'
        'dA==');

@$core.Deprecated('Use listSessionMessagesResponseDescriptor instead')
const ListSessionMessagesResponse$json = {
  '1': 'ListSessionMessagesResponse',
  '2': [
    {
      '1': 'messages',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.StoredMessage',
      '10': 'messages'
    },
    {'1': 'has_more', '3': 2, '4': 1, '5': 8, '10': 'hasMore'},
    {'1': 'oldest_seq', '3': 3, '4': 1, '5': 4, '10': 'oldestSeq'},
  ],
};

/// Descriptor for `ListSessionMessagesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSessionMessagesResponseDescriptor =
    $convert.base64Decode(
        'ChtMaXN0U2Vzc2lvbk1lc3NhZ2VzUmVzcG9uc2USOQoIbWVzc2FnZXMYASADKAsyHS52ZXJkb3'
        'IuY29yZS52MS5TdG9yZWRNZXNzYWdlUghtZXNzYWdlcxIZCghoYXNfbW9yZRgCIAEoCFIHaGFz'
        'TW9yZRIdCgpvbGRlc3Rfc2VxGAMgASgEUglvbGRlc3RTZXE=');

@$core.Deprecated('Use deleteSessionRequestDescriptor instead')
const DeleteSessionRequest$json = {
  '1': 'DeleteSessionRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'cleanup_worktree', '3': 2, '4': 1, '5': 8, '10': 'cleanupWorktree'},
    {
      '1': 'force_dirty_worktree',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'forceDirtyWorktree'
    },
  ],
};

/// Descriptor for `DeleteSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteSessionRequestDescriptor = $convert.base64Decode(
    'ChREZWxldGVTZXNzaW9uUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW9uSWQSKQ'
    'oQY2xlYW51cF93b3JrdHJlZRgCIAEoCFIPY2xlYW51cFdvcmt0cmVlEjAKFGZvcmNlX2RpcnR5'
    'X3dvcmt0cmVlGAMgASgIUhJmb3JjZURpcnR5V29ya3RyZWU=');

@$core.Deprecated('Use deleteSessionResponseDescriptor instead')
const DeleteSessionResponse$json = {
  '1': 'DeleteSessionResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
    {'1': 'worktree_removed', '3': 2, '4': 1, '5': 8, '10': 'worktreeRemoved'},
    {
      '1': 'killed_task_count',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'killedTaskCount'
    },
    {
      '1': 'external_purge_status',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ExternalPurgeStatus',
      '10': 'externalPurgeStatus'
    },
    {
      '1': 'purged_external_count',
      '3': 5,
      '4': 1,
      '5': 13,
      '10': 'purgedExternalCount'
    },
    {
      '1': 'queued_external_count',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'queuedExternalCount'
    },
  ],
};

/// Descriptor for `DeleteSessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteSessionResponseDescriptor = $convert.base64Decode(
    'ChVEZWxldGVTZXNzaW9uUmVzcG9uc2USGAoHZGVsZXRlZBgBIAEoCFIHZGVsZXRlZBIpChB3b3'
    'JrdHJlZV9yZW1vdmVkGAIgASgIUg93b3JrdHJlZVJlbW92ZWQSKgoRa2lsbGVkX3Rhc2tfY291'
    'bnQYAyABKA1SD2tpbGxlZFRhc2tDb3VudBJXChVleHRlcm5hbF9wdXJnZV9zdGF0dXMYBCABKA'
    '4yIy52ZXJkb3IuY29yZS52MS5FeHRlcm5hbFB1cmdlU3RhdHVzUhNleHRlcm5hbFB1cmdlU3Rh'
    'dHVzEjIKFXB1cmdlZF9leHRlcm5hbF9jb3VudBgFIAEoDVITcHVyZ2VkRXh0ZXJuYWxDb3VudB'
    'IyChVxdWV1ZWRfZXh0ZXJuYWxfY291bnQYBiABKA1SE3F1ZXVlZEV4dGVybmFsQ291bnQ=');

@$core.Deprecated('Use watchSessionRequestDescriptor instead')
const WatchSessionRequest$json = {
  '1': 'WatchSessionRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'after_seq', '3': 2, '4': 1, '5': 4, '10': 'afterSeq'},
  ],
};

/// Descriptor for `WatchSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchSessionRequestDescriptor = $convert.base64Decode(
    'ChNXYXRjaFNlc3Npb25SZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb25JZBIbCg'
    'lhZnRlcl9zZXEYAiABKARSCGFmdGVyU2Vx');

@$core.Deprecated('Use sessionServerFrameDescriptor instead')
const SessionServerFrame$json = {
  '1': 'SessionServerFrame',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'seq', '3': 2, '4': 1, '5': 4, '10': 'seq'},
    {'1': 'timestamp_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'timestampUnixMs'},
    {'1': 'turn_id', '3': 4, '4': 1, '5': 9, '10': 'turnId'},
    {
      '1': 'watch_attached',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.WatchAttachedEvent',
      '9': 0,
      '10': 'watchAttached'
    },
    {
      '1': 'heartbeat',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionHeartbeatEvent',
      '9': 0,
      '10': 'heartbeat'
    },
    {
      '1': 'stream_gap',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.StreamGapEvent',
      '9': 0,
      '10': 'streamGap'
    },
    {
      '1': 'user_turn_committed',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UserTurnCommittedEvent',
      '9': 0,
      '10': 'userTurnCommitted'
    },
    {
      '1': 'steer_committed',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SteerCommittedEvent',
      '9': 0,
      '10': 'steerCommitted'
    },
    {
      '1': 'follow_up_committed',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.FollowUpCommittedEvent',
      '9': 0,
      '10': 'followUpCommitted'
    },
    {
      '1': 'turn_aborted',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TurnAbortedEvent',
      '9': 0,
      '10': 'turnAborted'
    },
    {
      '1': 'text_delta',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TextDeltaEvent',
      '9': 0,
      '10': 'textDelta'
    },
    {
      '1': 'thinking_delta',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ThinkingDeltaEvent',
      '9': 0,
      '10': 'thinkingDelta'
    },
    {
      '1': 'tool_call_started',
      '3': 19,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolCallStartedEvent',
      '9': 0,
      '10': 'toolCallStarted'
    },
    {
      '1': 'tool_call_delta',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolCallDeltaEvent',
      '9': 0,
      '10': 'toolCallDelta'
    },
    {
      '1': 'tool_call_completed',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolCallCompletedEvent',
      '9': 0,
      '10': 'toolCallCompleted'
    },
    {
      '1': 'approval_requested',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalRequestedEvent',
      '9': 0,
      '10': 'approvalRequested'
    },
    {
      '1': 'approval_resolved',
      '3': 23,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalResolvedEvent',
      '9': 0,
      '10': 'approvalResolved'
    },
    {
      '1': 'usage_updated',
      '3': 24,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageUpdatedEvent',
      '9': 0,
      '10': 'usageUpdated'
    },
    {
      '1': 'turn_settled',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TurnSettledEvent',
      '9': 0,
      '10': 'turnSettled'
    },
    {
      '1': 'slash_command_output',
      '3': 26,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SlashCommandOutputEvent',
      '9': 0,
      '10': 'slashCommandOutput'
    },
    {
      '1': 'system_notice',
      '3': 27,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SystemNoticeEvent',
      '9': 0,
      '10': 'systemNotice'
    },
    {
      '1': 'config_options_updated',
      '3': 28,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ConfigOptionsUpdatedEvent',
      '9': 0,
      '10': 'configOptionsUpdated'
    },
    {
      '1': 'queue_updated',
      '3': 29,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.QueueUpdatedEvent',
      '9': 0,
      '10': 'queueUpdated'
    },
    {
      '1': 'subagent_updated',
      '3': 30,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SubagentUpdatedEvent',
      '9': 0,
      '10': 'subagentUpdated'
    },
    {
      '1': 'subagent_message',
      '3': 31,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SubagentMessageEvent',
      '9': 0,
      '10': 'subagentMessage'
    },
    {
      '1': 'compaction_updated',
      '3': 32,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CompactionUpdatedEvent',
      '9': 0,
      '10': 'compactionUpdated'
    },
    {
      '1': 'available_commands_updated',
      '3': 33,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AvailableCommandsUpdatedEvent',
      '9': 0,
      '10': 'availableCommandsUpdated'
    },
    {
      '1': 'session_rolled_back',
      '3': 34,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRolledBackEvent',
      '9': 0,
      '10': 'sessionRolledBack'
    },
    {
      '1': 'session_redone',
      '3': 35,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRedoneEvent',
      '9': 0,
      '10': 'sessionRedone'
    },
  ],
  '8': [
    {'1': 'event'},
  ],
};

/// Descriptor for `SessionServerFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionServerFrameDescriptor = $convert.base64Decode(
    'ChJTZXNzaW9uU2VydmVyRnJhbWUSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEhAKA3'
    'NlcRgCIAEoBFIDc2VxEioKEXRpbWVzdGFtcF91bml4X21zGAMgASgDUg90aW1lc3RhbXBVbml4'
    'TXMSFwoHdHVybl9pZBgEIAEoCVIGdHVybklkEksKDndhdGNoX2F0dGFjaGVkGAogASgLMiIudm'
    'VyZG9yLmNvcmUudjEuV2F0Y2hBdHRhY2hlZEV2ZW50SABSDXdhdGNoQXR0YWNoZWQSRQoJaGVh'
    'cnRiZWF0GAsgASgLMiUudmVyZG9yLmNvcmUudjEuU2Vzc2lvbkhlYXJ0YmVhdEV2ZW50SABSCW'
    'hlYXJ0YmVhdBI/CgpzdHJlYW1fZ2FwGAwgASgLMh4udmVyZG9yLmNvcmUudjEuU3RyZWFtR2Fw'
    'RXZlbnRIAFIJc3RyZWFtR2FwElgKE3VzZXJfdHVybl9jb21taXR0ZWQYDSABKAsyJi52ZXJkb3'
    'IuY29yZS52MS5Vc2VyVHVybkNvbW1pdHRlZEV2ZW50SABSEXVzZXJUdXJuQ29tbWl0dGVkEk4K'
    'D3N0ZWVyX2NvbW1pdHRlZBgOIAEoCzIjLnZlcmRvci5jb3JlLnYxLlN0ZWVyQ29tbWl0dGVkRX'
    'ZlbnRIAFIOc3RlZXJDb21taXR0ZWQSWAoTZm9sbG93X3VwX2NvbW1pdHRlZBgPIAEoCzImLnZl'
    'cmRvci5jb3JlLnYxLkZvbGxvd1VwQ29tbWl0dGVkRXZlbnRIAFIRZm9sbG93VXBDb21taXR0ZW'
    'QSRQoMdHVybl9hYm9ydGVkGBAgASgLMiAudmVyZG9yLmNvcmUudjEuVHVybkFib3J0ZWRFdmVu'
    'dEgAUgt0dXJuQWJvcnRlZBI/Cgp0ZXh0X2RlbHRhGBEgASgLMh4udmVyZG9yLmNvcmUudjEuVG'
    'V4dERlbHRhRXZlbnRIAFIJdGV4dERlbHRhEksKDnRoaW5raW5nX2RlbHRhGBIgASgLMiIudmVy'
    'ZG9yLmNvcmUudjEuVGhpbmtpbmdEZWx0YUV2ZW50SABSDXRoaW5raW5nRGVsdGESUgoRdG9vbF'
    '9jYWxsX3N0YXJ0ZWQYEyABKAsyJC52ZXJkb3IuY29yZS52MS5Ub29sQ2FsbFN0YXJ0ZWRFdmVu'
    'dEgAUg90b29sQ2FsbFN0YXJ0ZWQSTAoPdG9vbF9jYWxsX2RlbHRhGBQgASgLMiIudmVyZG9yLm'
    'NvcmUudjEuVG9vbENhbGxEZWx0YUV2ZW50SABSDXRvb2xDYWxsRGVsdGESWAoTdG9vbF9jYWxs'
    'X2NvbXBsZXRlZBgVIAEoCzImLnZlcmRvci5jb3JlLnYxLlRvb2xDYWxsQ29tcGxldGVkRXZlbn'
    'RIAFIRdG9vbENhbGxDb21wbGV0ZWQSVwoSYXBwcm92YWxfcmVxdWVzdGVkGBYgASgLMiYudmVy'
    'ZG9yLmNvcmUudjEuQXBwcm92YWxSZXF1ZXN0ZWRFdmVudEgAUhFhcHByb3ZhbFJlcXVlc3RlZB'
    'JUChFhcHByb3ZhbF9yZXNvbHZlZBgXIAEoCzIlLnZlcmRvci5jb3JlLnYxLkFwcHJvdmFsUmVz'
    'b2x2ZWRFdmVudEgAUhBhcHByb3ZhbFJlc29sdmVkEkgKDXVzYWdlX3VwZGF0ZWQYGCABKAsyIS'
    '52ZXJkb3IuY29yZS52MS5Vc2FnZVVwZGF0ZWRFdmVudEgAUgx1c2FnZVVwZGF0ZWQSRQoMdHVy'
    'bl9zZXR0bGVkGBkgASgLMiAudmVyZG9yLmNvcmUudjEuVHVyblNldHRsZWRFdmVudEgAUgt0dX'
    'JuU2V0dGxlZBJbChRzbGFzaF9jb21tYW5kX291dHB1dBgaIAEoCzInLnZlcmRvci5jb3JlLnYx'
    'LlNsYXNoQ29tbWFuZE91dHB1dEV2ZW50SABSEnNsYXNoQ29tbWFuZE91dHB1dBJICg1zeXN0ZW'
    '1fbm90aWNlGBsgASgLMiEudmVyZG9yLmNvcmUudjEuU3lzdGVtTm90aWNlRXZlbnRIAFIMc3lz'
    'dGVtTm90aWNlEmEKFmNvbmZpZ19vcHRpb25zX3VwZGF0ZWQYHCABKAsyKS52ZXJkb3IuY29yZS'
    '52MS5Db25maWdPcHRpb25zVXBkYXRlZEV2ZW50SABSFGNvbmZpZ09wdGlvbnNVcGRhdGVkEkgK'
    'DXF1ZXVlX3VwZGF0ZWQYHSABKAsyIS52ZXJkb3IuY29yZS52MS5RdWV1ZVVwZGF0ZWRFdmVudE'
    'gAUgxxdWV1ZVVwZGF0ZWQSUQoQc3ViYWdlbnRfdXBkYXRlZBgeIAEoCzIkLnZlcmRvci5jb3Jl'
    'LnYxLlN1YmFnZW50VXBkYXRlZEV2ZW50SABSD3N1YmFnZW50VXBkYXRlZBJRChBzdWJhZ2VudF'
    '9tZXNzYWdlGB8gASgLMiQudmVyZG9yLmNvcmUudjEuU3ViYWdlbnRNZXNzYWdlRXZlbnRIAFIP'
    'c3ViYWdlbnRNZXNzYWdlElcKEmNvbXBhY3Rpb25fdXBkYXRlZBggIAEoCzImLnZlcmRvci5jb3'
    'JlLnYxLkNvbXBhY3Rpb25VcGRhdGVkRXZlbnRIAFIRY29tcGFjdGlvblVwZGF0ZWQSbQoaYXZh'
    'aWxhYmxlX2NvbW1hbmRzX3VwZGF0ZWQYISABKAsyLS52ZXJkb3IuY29yZS52MS5BdmFpbGFibG'
    'VDb21tYW5kc1VwZGF0ZWRFdmVudEgAUhhhdmFpbGFibGVDb21tYW5kc1VwZGF0ZWQSWAoTc2Vz'
    'c2lvbl9yb2xsZWRfYmFjaxgiIAEoCzImLnZlcmRvci5jb3JlLnYxLlNlc3Npb25Sb2xsZWRCYW'
    'NrRXZlbnRIAFIRc2Vzc2lvblJvbGxlZEJhY2sSSwoOc2Vzc2lvbl9yZWRvbmUYIyABKAsyIi52'
    'ZXJkb3IuY29yZS52MS5TZXNzaW9uUmVkb25lRXZlbnRIAFINc2Vzc2lvblJlZG9uZUIHCgVldm'
    'VudA==');

@$core.Deprecated('Use watchAttachedEventDescriptor instead')
const WatchAttachedEvent$json = {
  '1': 'WatchAttachedEvent',
  '2': [
    {'1': 'daemon_epoch', '3': 1, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {'1': 'latest_seq', '3': 2, '4': 1, '5': 4, '10': 'latestSeq'},
    {'1': 'replay_from_seq', '3': 3, '4': 1, '5': 4, '10': 'replayFromSeq'},
    {
      '1': 'harness_kind',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {
      '1': 'harness_capabilities',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessCapabilities',
      '10': 'harnessCapabilities'
    },
    {'1': 'active_turn_id', '3': 6, '4': 1, '5': 9, '10': 'activeTurnId'},
    {
      '1': 'turn_status',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TurnStatus',
      '10': 'turnStatus'
    },
    {
      '1': 'pending_approvals',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.PendingApproval',
      '10': 'pendingApprovals'
    },
    {
      '1': 'config_options',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionConfigOption',
      '10': 'configOptions'
    },
    {
      '1': 'external_subagents',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ExternalSubagentSnapshot',
      '10': 'externalSubagents'
    },
    {
      '1': 'available_commands',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SlashCommandInfo',
      '10': 'availableCommands'
    },
    {'1': 'provider_id', '3': 13, '4': 1, '5': 9, '10': 'providerId'},
  ],
};

/// Descriptor for `WatchAttachedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchAttachedEventDescriptor = $convert.base64Decode(
    'ChJXYXRjaEF0dGFjaGVkRXZlbnQSIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb25FcG9jaB'
    'IdCgpsYXRlc3Rfc2VxGAIgASgEUglsYXRlc3RTZXESJgoPcmVwbGF5X2Zyb21fc2VxGAMgASgE'
    'Ug1yZXBsYXlGcm9tU2VxEj4KDGhhcm5lc3Nfa2luZBgEIAEoDjIbLnZlcmRvci5jb3JlLnYxLk'
    'hhcm5lc3NLaW5kUgtoYXJuZXNzS2luZBJWChRoYXJuZXNzX2NhcGFiaWxpdGllcxgFIAEoCzIj'
    'LnZlcmRvci5jb3JlLnYxLkhhcm5lc3NDYXBhYmlsaXRpZXNSE2hhcm5lc3NDYXBhYmlsaXRpZX'
    'MSJAoOYWN0aXZlX3R1cm5faWQYBiABKAlSDGFjdGl2ZVR1cm5JZBI7Cgt0dXJuX3N0YXR1cxgH'
    'IAEoDjIaLnZlcmRvci5jb3JlLnYxLlR1cm5TdGF0dXNSCnR1cm5TdGF0dXMSTAoRcGVuZGluZ1'
    '9hcHByb3ZhbHMYCCADKAsyHy52ZXJkb3IuY29yZS52MS5QZW5kaW5nQXBwcm92YWxSEHBlbmRp'
    'bmdBcHByb3ZhbHMSSgoOY29uZmlnX29wdGlvbnMYCSADKAsyIy52ZXJkb3IuY29yZS52MS5TZX'
    'NzaW9uQ29uZmlnT3B0aW9uUg1jb25maWdPcHRpb25zElcKEmV4dGVybmFsX3N1YmFnZW50cxgK'
    'IAMoCzIoLnZlcmRvci5jb3JlLnYxLkV4dGVybmFsU3ViYWdlbnRTbmFwc2hvdFIRZXh0ZXJuYW'
    'xTdWJhZ2VudHMSTwoSYXZhaWxhYmxlX2NvbW1hbmRzGAsgAygLMiAudmVyZG9yLmNvcmUudjEu'
    'U2xhc2hDb21tYW5kSW5mb1IRYXZhaWxhYmxlQ29tbWFuZHMSHwoLcHJvdmlkZXJfaWQYDSABKA'
    'lSCnByb3ZpZGVySWQ=');

@$core.Deprecated('Use sessionHeartbeatEventDescriptor instead')
const SessionHeartbeatEvent$json = {
  '1': 'SessionHeartbeatEvent',
  '2': [
    {'1': 'daemon_epoch', '3': 1, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {'1': 'latest_seq', '3': 2, '4': 1, '5': 4, '10': 'latestSeq'},
  ],
};

/// Descriptor for `SessionHeartbeatEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionHeartbeatEventDescriptor = $convert.base64Decode(
    'ChVTZXNzaW9uSGVhcnRiZWF0RXZlbnQSIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb25FcG'
    '9jaBIdCgpsYXRlc3Rfc2VxGAIgASgEUglsYXRlc3RTZXE=');

@$core.Deprecated('Use streamGapEventDescriptor instead')
const StreamGapEvent$json = {
  '1': 'StreamGapEvent',
  '2': [
    {
      '1': 'requested_after_seq',
      '3': 1,
      '4': 1,
      '5': 4,
      '10': 'requestedAfterSeq'
    },
    {
      '1': 'earliest_available_seq',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'earliestAvailableSeq'
    },
    {'1': 'latest_seq', '3': 3, '4': 1, '5': 4, '10': 'latestSeq'},
    {'1': 'reason', '3': 4, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `StreamGapEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamGapEventDescriptor = $convert.base64Decode(
    'Cg5TdHJlYW1HYXBFdmVudBIuChNyZXF1ZXN0ZWRfYWZ0ZXJfc2VxGAEgASgEUhFyZXF1ZXN0ZW'
    'RBZnRlclNlcRI0ChZlYXJsaWVzdF9hdmFpbGFibGVfc2VxGAIgASgEUhRlYXJsaWVzdEF2YWls'
    'YWJsZVNlcRIdCgpsYXRlc3Rfc2VxGAMgASgEUglsYXRlc3RTZXESFgoGcmVhc29uGAQgASgJUg'
    'ZyZWFzb24=');

@$core.Deprecated('Use userTurnCommittedEventDescriptor instead')
const UserTurnCommittedEvent$json = {
  '1': 'UserTurnCommittedEvent',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
    {'1': 'client_cmd_id', '3': 2, '4': 1, '5': 9, '10': 'clientCmdId'},
    {'1': 'client_id', '3': 3, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'prompt', '3': 4, '4': 1, '5': 9, '10': 'prompt'},
    {'1': 'mentions', '3': 5, '4': 3, '5': 9, '10': 'mentions'},
    {
      '1': 'attachments',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.AttachmentContentBlock',
      '10': 'attachments'
    },
    {
      '1': 'requested_model',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RequestedModel',
      '10': 'requestedModel'
    },
  ],
};

/// Descriptor for `UserTurnCommittedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userTurnCommittedEventDescriptor = $convert.base64Decode(
    'ChZVc2VyVHVybkNvbW1pdHRlZEV2ZW50Eh0KCm1lc3NhZ2VfaWQYASABKAlSCW1lc3NhZ2VJZB'
    'IiCg1jbGllbnRfY21kX2lkGAIgASgJUgtjbGllbnRDbWRJZBIbCgljbGllbnRfaWQYAyABKAlS'
    'CGNsaWVudElkEhYKBnByb21wdBgEIAEoCVIGcHJvbXB0EhoKCG1lbnRpb25zGAUgAygJUghtZW'
    '50aW9ucxJICgthdHRhY2htZW50cxgGIAMoCzImLnZlcmRvci5jb3JlLnYxLkF0dGFjaG1lbnRD'
    'b250ZW50QmxvY2tSC2F0dGFjaG1lbnRzEkcKD3JlcXVlc3RlZF9tb2RlbBgHIAEoCzIeLnZlcm'
    'Rvci5jb3JlLnYxLlJlcXVlc3RlZE1vZGVsUg5yZXF1ZXN0ZWRNb2RlbA==');

@$core.Deprecated('Use steerCommittedEventDescriptor instead')
const SteerCommittedEvent$json = {
  '1': 'SteerCommittedEvent',
  '2': [
    {'1': 'client_cmd_id', '3': 1, '4': 1, '5': 9, '10': 'clientCmdId'},
    {'1': 'client_id', '3': 2, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `SteerCommittedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List steerCommittedEventDescriptor = $convert.base64Decode(
    'ChNTdGVlckNvbW1pdHRlZEV2ZW50EiIKDWNsaWVudF9jbWRfaWQYASABKAlSC2NsaWVudENtZE'
    'lkEhsKCWNsaWVudF9pZBgCIAEoCVIIY2xpZW50SWQSEgoEdGV4dBgDIAEoCVIEdGV4dA==');

@$core.Deprecated('Use followUpCommittedEventDescriptor instead')
const FollowUpCommittedEvent$json = {
  '1': 'FollowUpCommittedEvent',
  '2': [
    {'1': 'client_cmd_id', '3': 1, '4': 1, '5': 9, '10': 'clientCmdId'},
    {'1': 'client_id', '3': 2, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `FollowUpCommittedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List followUpCommittedEventDescriptor = $convert.base64Decode(
    'ChZGb2xsb3dVcENvbW1pdHRlZEV2ZW50EiIKDWNsaWVudF9jbWRfaWQYASABKAlSC2NsaWVudE'
    'NtZElkEhsKCWNsaWVudF9pZBgCIAEoCVIIY2xpZW50SWQSEgoEdGV4dBgDIAEoCVIEdGV4dA==');

@$core.Deprecated('Use turnAbortedEventDescriptor instead')
const TurnAbortedEvent$json = {
  '1': 'TurnAbortedEvent',
  '2': [
    {'1': 'client_cmd_id', '3': 1, '4': 1, '5': 9, '10': 'clientCmdId'},
    {'1': 'client_id', '3': 2, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'reason', '3': 3, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `TurnAbortedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List turnAbortedEventDescriptor = $convert.base64Decode(
    'ChBUdXJuQWJvcnRlZEV2ZW50EiIKDWNsaWVudF9jbWRfaWQYASABKAlSC2NsaWVudENtZElkEh'
    'sKCWNsaWVudF9pZBgCIAEoCVIIY2xpZW50SWQSFgoGcmVhc29uGAMgASgJUgZyZWFzb24=');

@$core.Deprecated('Use textDeltaEventDescriptor instead')
const TextDeltaEvent$json = {
  '1': 'TextDeltaEvent',
  '2': [
    {'1': 'item_id', '3': 1, '4': 1, '5': 9, '10': 'itemId'},
    {'1': 'delta', '3': 2, '4': 1, '5': 9, '10': 'delta'},
    {'1': 'subagent_id', '3': 3, '4': 1, '5': 9, '10': 'subagentId'},
  ],
};

/// Descriptor for `TextDeltaEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textDeltaEventDescriptor = $convert.base64Decode(
    'Cg5UZXh0RGVsdGFFdmVudBIXCgdpdGVtX2lkGAEgASgJUgZpdGVtSWQSFAoFZGVsdGEYAiABKA'
    'lSBWRlbHRhEh8KC3N1YmFnZW50X2lkGAMgASgJUgpzdWJhZ2VudElk');

@$core.Deprecated('Use thinkingDeltaEventDescriptor instead')
const ThinkingDeltaEvent$json = {
  '1': 'ThinkingDeltaEvent',
  '2': [
    {'1': 'item_id', '3': 1, '4': 1, '5': 9, '10': 'itemId'},
    {'1': 'delta', '3': 2, '4': 1, '5': 9, '10': 'delta'},
    {'1': 'subagent_id', '3': 3, '4': 1, '5': 9, '10': 'subagentId'},
  ],
};

/// Descriptor for `ThinkingDeltaEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List thinkingDeltaEventDescriptor = $convert.base64Decode(
    'ChJUaGlua2luZ0RlbHRhRXZlbnQSFwoHaXRlbV9pZBgBIAEoCVIGaXRlbUlkEhQKBWRlbHRhGA'
    'IgASgJUgVkZWx0YRIfCgtzdWJhZ2VudF9pZBgDIAEoCVIKc3ViYWdlbnRJZA==');

@$core.Deprecated('Use toolCallStartedEventDescriptor instead')
const ToolCallStartedEvent$json = {
  '1': 'ToolCallStartedEvent',
  '2': [
    {'1': 'tool_call_id', '3': 1, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 2, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'input_json', '3': 3, '4': 1, '5': 9, '10': 'inputJson'},
    {'1': 'subagent_id', '3': 4, '4': 1, '5': 9, '10': 'subagentId'},
    {
      '1': 'parent_tool_call_id',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'parentToolCallId'
    },
    {
      '1': 'linked_subagent_id',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'linkedSubagentId'
    },
    {'1': 'recognition_tier', '3': 7, '4': 1, '5': 9, '10': 'recognitionTier'},
  ],
};

/// Descriptor for `ToolCallStartedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolCallStartedEventDescriptor = $convert.base64Decode(
    'ChRUb29sQ2FsbFN0YXJ0ZWRFdmVudBIgCgx0b29sX2NhbGxfaWQYASABKAlSCnRvb2xDYWxsSW'
    'QSGwoJdG9vbF9uYW1lGAIgASgJUgh0b29sTmFtZRIdCgppbnB1dF9qc29uGAMgASgJUglpbnB1'
    'dEpzb24SHwoLc3ViYWdlbnRfaWQYBCABKAlSCnN1YmFnZW50SWQSLQoTcGFyZW50X3Rvb2xfY2'
    'FsbF9pZBgFIAEoCVIQcGFyZW50VG9vbENhbGxJZBIsChJsaW5rZWRfc3ViYWdlbnRfaWQYBiAB'
    'KAlSEGxpbmtlZFN1YmFnZW50SWQSKQoQcmVjb2duaXRpb25fdGllchgHIAEoCVIPcmVjb2duaX'
    'Rpb25UaWVy');

@$core.Deprecated('Use toolCallDeltaEventDescriptor instead')
const ToolCallDeltaEvent$json = {
  '1': 'ToolCallDeltaEvent',
  '2': [
    {'1': 'tool_call_id', '3': 1, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 2, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'output_delta', '3': 3, '4': 1, '5': 9, '10': 'outputDelta'},
    {'1': 'is_stderr', '3': 4, '4': 1, '5': 8, '10': 'isStderr'},
    {'1': 'subagent_id', '3': 5, '4': 1, '5': 9, '10': 'subagentId'},
  ],
};

/// Descriptor for `ToolCallDeltaEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolCallDeltaEventDescriptor = $convert.base64Decode(
    'ChJUb29sQ2FsbERlbHRhRXZlbnQSIAoMdG9vbF9jYWxsX2lkGAEgASgJUgp0b29sQ2FsbElkEh'
    'sKCXRvb2xfbmFtZRgCIAEoCVIIdG9vbE5hbWUSIQoMb3V0cHV0X2RlbHRhGAMgASgJUgtvdXRw'
    'dXREZWx0YRIbCglpc19zdGRlcnIYBCABKAhSCGlzU3RkZXJyEh8KC3N1YmFnZW50X2lkGAUgAS'
    'gJUgpzdWJhZ2VudElk');

@$core.Deprecated('Use toolCallCompletedEventDescriptor instead')
const ToolCallCompletedEvent$json = {
  '1': 'ToolCallCompletedEvent',
  '2': [
    {'1': 'tool_call_id', '3': 1, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 2, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'output', '3': 3, '4': 1, '5': 9, '10': 'output'},
    {'1': 'is_error', '3': 4, '4': 1, '5': 8, '10': 'isError'},
    {'1': 'duration_ms', '3': 5, '4': 1, '5': 3, '10': 'durationMs'},
    {'1': 'subagent_id', '3': 6, '4': 1, '5': 9, '10': 'subagentId'},
    {
      '1': 'linked_subagent_id',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'linkedSubagentId'
    },
  ],
};

/// Descriptor for `ToolCallCompletedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolCallCompletedEventDescriptor = $convert.base64Decode(
    'ChZUb29sQ2FsbENvbXBsZXRlZEV2ZW50EiAKDHRvb2xfY2FsbF9pZBgBIAEoCVIKdG9vbENhbG'
    'xJZBIbCgl0b29sX25hbWUYAiABKAlSCHRvb2xOYW1lEhYKBm91dHB1dBgDIAEoCVIGb3V0cHV0'
    'EhkKCGlzX2Vycm9yGAQgASgIUgdpc0Vycm9yEh8KC2R1cmF0aW9uX21zGAUgASgDUgpkdXJhdG'
    'lvbk1zEh8KC3N1YmFnZW50X2lkGAYgASgJUgpzdWJhZ2VudElkEiwKEmxpbmtlZF9zdWJhZ2Vu'
    'dF9pZBgHIAEoCVIQbGlua2VkU3ViYWdlbnRJZA==');

@$core.Deprecated('Use approvalRequestedEventDescriptor instead')
const ApprovalRequestedEvent$json = {
  '1': 'ApprovalRequestedEvent',
  '2': [
    {
      '1': 'approval',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PendingApproval',
      '10': 'approval'
    },
  ],
};

/// Descriptor for `ApprovalRequestedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approvalRequestedEventDescriptor =
    $convert.base64Decode(
        'ChZBcHByb3ZhbFJlcXVlc3RlZEV2ZW50EjsKCGFwcHJvdmFsGAEgASgLMh8udmVyZG9yLmNvcm'
        'UudjEuUGVuZGluZ0FwcHJvdmFsUghhcHByb3ZhbA==');

@$core.Deprecated('Use approvalResolvedEventDescriptor instead')
const ApprovalResolvedEvent$json = {
  '1': 'ApprovalResolvedEvent',
  '2': [
    {'1': 'approval_id', '3': 1, '4': 1, '5': 9, '10': 'approvalId'},
    {'1': 'tool_call_id', '3': 2, '4': 1, '5': 9, '10': 'toolCallId'},
    {
      '1': 'decision',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ApprovalDecisionKind',
      '10': 'decision'
    },
    {
      '1': 'updated_input_json',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'updatedInputJson'
    },
    {'1': 'reason', '3': 5, '4': 1, '5': 9, '10': 'reason'},
    {
      '1': 'resolved_by_client_id',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'resolvedByClientId'
    },
  ],
};

/// Descriptor for `ApprovalResolvedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approvalResolvedEventDescriptor = $convert.base64Decode(
    'ChVBcHByb3ZhbFJlc29sdmVkRXZlbnQSHwoLYXBwcm92YWxfaWQYASABKAlSCmFwcHJvdmFsSW'
    'QSIAoMdG9vbF9jYWxsX2lkGAIgASgJUgp0b29sQ2FsbElkEkAKCGRlY2lzaW9uGAMgASgOMiQu'
    'dmVyZG9yLmNvcmUudjEuQXBwcm92YWxEZWNpc2lvbktpbmRSCGRlY2lzaW9uEiwKEnVwZGF0ZW'
    'RfaW5wdXRfanNvbhgEIAEoCVIQdXBkYXRlZElucHV0SnNvbhIWCgZyZWFzb24YBSABKAlSBnJl'
    'YXNvbhIxChVyZXNvbHZlZF9ieV9jbGllbnRfaWQYBiABKAlSEnJlc29sdmVkQnlDbGllbnRJZA'
    '==');

@$core.Deprecated('Use contextWindowMetricsDescriptor instead')
const ContextWindowMetrics$json = {
  '1': 'ContextWindowMetrics',
  '2': [
    {'1': 'used_tokens', '3': 1, '4': 1, '5': 4, '10': 'usedTokens'},
    {'1': 'max_tokens', '3': 2, '4': 1, '5': 4, '10': 'maxTokens'},
    {'1': 'input_tokens', '3': 3, '4': 1, '5': 4, '10': 'inputTokens'},
    {'1': 'output_tokens', '3': 4, '4': 1, '5': 4, '10': 'outputTokens'},
    {'1': 'thought_tokens', '3': 5, '4': 1, '5': 4, '10': 'thoughtTokens'},
    {'1': 'cache_read_tokens', '3': 6, '4': 1, '5': 4, '10': 'cacheReadTokens'},
    {
      '1': 'cache_write_tokens',
      '3': 7,
      '4': 1,
      '5': 4,
      '10': 'cacheWriteTokens'
    },
    {'1': 'compacted', '3': 8, '4': 1, '5': 8, '10': 'compacted'},
  ],
};

/// Descriptor for `ContextWindowMetrics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contextWindowMetricsDescriptor = $convert.base64Decode(
    'ChRDb250ZXh0V2luZG93TWV0cmljcxIfCgt1c2VkX3Rva2VucxgBIAEoBFIKdXNlZFRva2Vucx'
    'IdCgptYXhfdG9rZW5zGAIgASgEUgltYXhUb2tlbnMSIQoMaW5wdXRfdG9rZW5zGAMgASgEUgtp'
    'bnB1dFRva2VucxIjCg1vdXRwdXRfdG9rZW5zGAQgASgEUgxvdXRwdXRUb2tlbnMSJQoOdGhvdW'
    'dodF90b2tlbnMYBSABKARSDXRob3VnaHRUb2tlbnMSKgoRY2FjaGVfcmVhZF90b2tlbnMYBiAB'
    'KARSD2NhY2hlUmVhZFRva2VucxIsChJjYWNoZV93cml0ZV90b2tlbnMYByABKARSEGNhY2hlV3'
    'JpdGVUb2tlbnMSHAoJY29tcGFjdGVkGAggASgIUgljb21wYWN0ZWQ=');

@$core.Deprecated('Use usageUpdatedEventDescriptor instead')
const UsageUpdatedEvent$json = {
  '1': 'UsageUpdatedEvent',
  '2': [
    {
      '1': 'turn_usage',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'turnUsage'
    },
    {
      '1': 'session_total',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'sessionTotal'
    },
    {
      '1': 'context_window',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContextWindowMetrics',
      '10': 'contextWindow'
    },
  ],
};

/// Descriptor for `UsageUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List usageUpdatedEventDescriptor = $convert.base64Decode(
    'ChFVc2FnZVVwZGF0ZWRFdmVudBI7Cgp0dXJuX3VzYWdlGAEgASgLMhwudmVyZG9yLmNvcmUudj'
    'EuVXNhZ2VNZXRyaWNzUgl0dXJuVXNhZ2USQQoNc2Vzc2lvbl90b3RhbBgCIAEoCzIcLnZlcmRv'
    'ci5jb3JlLnYxLlVzYWdlTWV0cmljc1IMc2Vzc2lvblRvdGFsEksKDmNvbnRleHRfd2luZG93GA'
    'MgASgLMiQudmVyZG9yLmNvcmUudjEuQ29udGV4dFdpbmRvd01ldHJpY3NSDWNvbnRleHRXaW5k'
    'b3c=');

@$core.Deprecated('Use turnSettledEventDescriptor instead')
const TurnSettledEvent$json = {
  '1': 'TurnSettledEvent',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TurnStatus',
      '10': 'status'
    },
    {'1': 'error_message', '3': 2, '4': 1, '5': 9, '10': 'errorMessage'},
    {
      '1': 'turn_usage',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.UsageMetrics',
      '10': 'turnUsage'
    },
    {'1': 'undo_count', '3': 4, '4': 1, '5': 13, '10': 'undoCount'},
    {
      '1': 'context_window',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContextWindowMetrics',
      '10': 'contextWindow'
    },
  ],
};

/// Descriptor for `TurnSettledEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List turnSettledEventDescriptor = $convert.base64Decode(
    'ChBUdXJuU2V0dGxlZEV2ZW50EjIKBnN0YXR1cxgBIAEoDjIaLnZlcmRvci5jb3JlLnYxLlR1cm'
    '5TdGF0dXNSBnN0YXR1cxIjCg1lcnJvcl9tZXNzYWdlGAIgASgJUgxlcnJvck1lc3NhZ2USOwoK'
    'dHVybl91c2FnZRgDIAEoCzIcLnZlcmRvci5jb3JlLnYxLlVzYWdlTWV0cmljc1IJdHVyblVzYW'
    'dlEh0KCnVuZG9fY291bnQYBCABKA1SCXVuZG9Db3VudBJLCg5jb250ZXh0X3dpbmRvdxgFIAEo'
    'CzIkLnZlcmRvci5jb3JlLnYxLkNvbnRleHRXaW5kb3dNZXRyaWNzUg1jb250ZXh0V2luZG93');

@$core.Deprecated('Use slashCommandOutputEventDescriptor instead')
const SlashCommandOutputEvent$json = {
  '1': 'SlashCommandOutputEvent',
  '2': [
    {'1': 'command', '3': 1, '4': 1, '5': 9, '10': 'command'},
    {'1': 'output', '3': 2, '4': 1, '5': 9, '10': 'output'},
    {'1': 'is_error', '3': 3, '4': 1, '5': 8, '10': 'isError'},
    {'1': 'undo_count', '3': 4, '4': 1, '5': 13, '10': 'undoCount'},
  ],
};

/// Descriptor for `SlashCommandOutputEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List slashCommandOutputEventDescriptor = $convert.base64Decode(
    'ChdTbGFzaENvbW1hbmRPdXRwdXRFdmVudBIYCgdjb21tYW5kGAEgASgJUgdjb21tYW5kEhYKBm'
    '91dHB1dBgCIAEoCVIGb3V0cHV0EhkKCGlzX2Vycm9yGAMgASgIUgdpc0Vycm9yEh0KCnVuZG9f'
    'Y291bnQYBCABKA1SCXVuZG9Db3VudA==');

@$core.Deprecated('Use systemNoticeEventDescriptor instead')
const SystemNoticeEvent$json = {
  '1': 'SystemNoticeEvent',
  '2': [
    {'1': 'level', '3': 1, '4': 1, '5': 9, '10': 'level'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `SystemNoticeEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List systemNoticeEventDescriptor = $convert.base64Decode(
    'ChFTeXN0ZW1Ob3RpY2VFdmVudBIUCgVsZXZlbBgBIAEoCVIFbGV2ZWwSEgoEY29kZRgCIAEoCV'
    'IEY29kZRIYCgdtZXNzYWdlGAMgASgJUgdtZXNzYWdl');

@$core.Deprecated('Use configOptionsUpdatedEventDescriptor instead')
const ConfigOptionsUpdatedEvent$json = {
  '1': 'ConfigOptionsUpdatedEvent',
  '2': [
    {
      '1': 'config_options',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionConfigOption',
      '10': 'configOptions'
    },
  ],
};

/// Descriptor for `ConfigOptionsUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List configOptionsUpdatedEventDescriptor =
    $convert.base64Decode(
        'ChlDb25maWdPcHRpb25zVXBkYXRlZEV2ZW50EkoKDmNvbmZpZ19vcHRpb25zGAEgAygLMiMudm'
        'VyZG9yLmNvcmUudjEuU2Vzc2lvbkNvbmZpZ09wdGlvblINY29uZmlnT3B0aW9ucw==');

@$core.Deprecated('Use queueUpdatedEventDescriptor instead')
const QueueUpdatedEvent$json = {
  '1': 'QueueUpdatedEvent',
  '2': [
    {'1': 'steering', '3': 1, '4': 3, '5': 9, '10': 'steering'},
    {'1': 'follow_up', '3': 2, '4': 3, '5': 9, '10': 'followUp'},
  ],
};

/// Descriptor for `QueueUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queueUpdatedEventDescriptor = $convert.base64Decode(
    'ChFRdWV1ZVVwZGF0ZWRFdmVudBIaCghzdGVlcmluZxgBIAMoCVIIc3RlZXJpbmcSGwoJZm9sbG'
    '93X3VwGAIgAygJUghmb2xsb3dVcA==');

@$core.Deprecated('Use externalSubagentSnapshotDescriptor instead')
const ExternalSubagentSnapshot$json = {
  '1': 'ExternalSubagentSnapshot',
  '2': [
    {'1': 'subagent_id', '3': 1, '4': 1, '5': 9, '10': 'subagentId'},
    {
      '1': 'parent_subagent_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'parentSubagentId'
    },
    {
      '1': 'parent_tool_call_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'parentToolCallId'
    },
    {'1': 'recognition_tier', '3': 4, '4': 1, '5': 9, '10': 'recognitionTier'},
    {'1': 'title', '3': 5, '4': 1, '5': 9, '10': 'title'},
    {'1': 'description', '3': 6, '4': 1, '5': 9, '10': 'description'},
    {'1': 'state', '3': 7, '4': 1, '5': 9, '10': 'state'},
    {'1': 'can_cancel', '3': 8, '4': 1, '5': 8, '10': 'canCancel'},
    {'1': 'cwd', '3': 9, '4': 1, '5': 9, '10': 'cwd'},
    {'1': 'updated_unix_ms', '3': 10, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `ExternalSubagentSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List externalSubagentSnapshotDescriptor = $convert.base64Decode(
    'ChhFeHRlcm5hbFN1YmFnZW50U25hcHNob3QSHwoLc3ViYWdlbnRfaWQYASABKAlSCnN1YmFnZW'
    '50SWQSLAoScGFyZW50X3N1YmFnZW50X2lkGAIgASgJUhBwYXJlbnRTdWJhZ2VudElkEi0KE3Bh'
    'cmVudF90b29sX2NhbGxfaWQYAyABKAlSEHBhcmVudFRvb2xDYWxsSWQSKQoQcmVjb2duaXRpb2'
    '5fdGllchgEIAEoCVIPcmVjb2duaXRpb25UaWVyEhQKBXRpdGxlGAUgASgJUgV0aXRsZRIgCgtk'
    'ZXNjcmlwdGlvbhgGIAEoCVILZGVzY3JpcHRpb24SFAoFc3RhdGUYByABKAlSBXN0YXRlEh0KCm'
    'Nhbl9jYW5jZWwYCCABKAhSCWNhbkNhbmNlbBIQCgNjd2QYCSABKAlSA2N3ZBImCg91cGRhdGVk'
    'X3VuaXhfbXMYCiABKANSDXVwZGF0ZWRVbml4TXM=');

@$core.Deprecated('Use subagentUpdatedEventDescriptor instead')
const SubagentUpdatedEvent$json = {
  '1': 'SubagentUpdatedEvent',
  '2': [
    {
      '1': 'subagent',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ExternalSubagentSnapshot',
      '10': 'subagent'
    },
  ],
};

/// Descriptor for `SubagentUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subagentUpdatedEventDescriptor = $convert.base64Decode(
    'ChRTdWJhZ2VudFVwZGF0ZWRFdmVudBJECghzdWJhZ2VudBgBIAEoCzIoLnZlcmRvci5jb3JlLn'
    'YxLkV4dGVybmFsU3ViYWdlbnRTbmFwc2hvdFIIc3ViYWdlbnQ=');

@$core.Deprecated('Use subagentMessageEventDescriptor instead')
const SubagentMessageEvent$json = {
  '1': 'SubagentMessageEvent',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
    {
      '1': 'sender_subagent_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'senderSubagentId'
    },
    {
      '1': 'recipient_subagent_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'recipientSubagentId'
    },
    {'1': 'content', '3': 4, '4': 1, '5': 9, '10': 'content'},
    {'1': 'is_chunk', '3': 5, '4': 1, '5': 8, '10': 'isChunk'},
  ],
};

/// Descriptor for `SubagentMessageEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subagentMessageEventDescriptor = $convert.base64Decode(
    'ChRTdWJhZ2VudE1lc3NhZ2VFdmVudBIdCgptZXNzYWdlX2lkGAEgASgJUgltZXNzYWdlSWQSLA'
    'oSc2VuZGVyX3N1YmFnZW50X2lkGAIgASgJUhBzZW5kZXJTdWJhZ2VudElkEjIKFXJlY2lwaWVu'
    'dF9zdWJhZ2VudF9pZBgDIAEoCVITcmVjaXBpZW50U3ViYWdlbnRJZBIYCgdjb250ZW50GAQgAS'
    'gJUgdjb250ZW50EhkKCGlzX2NodW5rGAUgASgIUgdpc0NodW5r');

@$core.Deprecated('Use compactionUpdatedEventDescriptor instead')
const CompactionUpdatedEvent$json = {
  '1': 'CompactionUpdatedEvent',
  '2': [
    {'1': 'compaction_id', '3': 1, '4': 1, '5': 9, '10': 'compactionId'},
    {'1': 'status', '3': 2, '4': 1, '5': 9, '10': 'status'},
    {'1': 'summary', '3': 3, '4': 1, '5': 9, '10': 'summary'},
    {'1': 'error_message', '3': 4, '4': 1, '5': 9, '10': 'errorMessage'},
  ],
};

/// Descriptor for `CompactionUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List compactionUpdatedEventDescriptor = $convert.base64Decode(
    'ChZDb21wYWN0aW9uVXBkYXRlZEV2ZW50EiMKDWNvbXBhY3Rpb25faWQYASABKAlSDGNvbXBhY3'
    'Rpb25JZBIWCgZzdGF0dXMYAiABKAlSBnN0YXR1cxIYCgdzdW1tYXJ5GAMgASgJUgdzdW1tYXJ5'
    'EiMKDWVycm9yX21lc3NhZ2UYBCABKAlSDGVycm9yTWVzc2FnZQ==');

@$core.Deprecated('Use availableCommandsUpdatedEventDescriptor instead')
const AvailableCommandsUpdatedEvent$json = {
  '1': 'AvailableCommandsUpdatedEvent',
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

/// Descriptor for `AvailableCommandsUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List availableCommandsUpdatedEventDescriptor =
    $convert.base64Decode(
        'Ch1BdmFpbGFibGVDb21tYW5kc1VwZGF0ZWRFdmVudBI8Cghjb21tYW5kcxgBIAMoCzIgLnZlcm'
        'Rvci5jb3JlLnYxLlNsYXNoQ29tbWFuZEluZm9SCGNvbW1hbmRz');

@$core.Deprecated('Use sendSessionCommandRequestDescriptor instead')
const SendSessionCommandRequest$json = {
  '1': 'SendSessionCommandRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'client_cmd_id', '3': 2, '4': 1, '5': 9, '10': 'clientCmdId'},
    {
      '1': 'submit_turn',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SubmitTurnCommand',
      '9': 0,
      '10': 'submitTurn'
    },
    {
      '1': 'steer',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SteerCommand',
      '9': 0,
      '10': 'steer'
    },
    {
      '1': 'follow_up',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.FollowUpCommand',
      '9': 0,
      '10': 'followUp'
    },
    {
      '1': 'interrupt',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.InterruptCommand',
      '9': 0,
      '10': 'interrupt'
    },
    {
      '1': 'resolve_approval',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ResolveApprovalCommand',
      '9': 0,
      '10': 'resolveApproval'
    },
    {
      '1': 'slash_command',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SlashCommand',
      '9': 0,
      '10': 'slashCommand'
    },
    {
      '1': 'set_config_option',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SetSessionConfigOptionCommand',
      '9': 0,
      '10': 'setConfigOption'
    },
    {
      '1': 'clear_queue',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ClearQueueCommand',
      '9': 0,
      '10': 'clearQueue'
    },
    {
      '1': 'cancel_subagent',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CancelSubagentCommand',
      '9': 0,
      '10': 'cancelSubagent'
    },
  ],
  '8': [
    {'1': 'command'},
  ],
};

/// Descriptor for `SendSessionCommandRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendSessionCommandRequestDescriptor = $convert.base64Decode(
    'ChlTZW5kU2Vzc2lvbkNvbW1hbmRSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
    '5JZBIiCg1jbGllbnRfY21kX2lkGAIgASgJUgtjbGllbnRDbWRJZBJECgtzdWJtaXRfdHVybhgK'
    'IAEoCzIhLnZlcmRvci5jb3JlLnYxLlN1Ym1pdFR1cm5Db21tYW5kSABSCnN1Ym1pdFR1cm4SNA'
    'oFc3RlZXIYCyABKAsyHC52ZXJkb3IuY29yZS52MS5TdGVlckNvbW1hbmRIAFIFc3RlZXISPgoJ'
    'Zm9sbG93X3VwGAwgASgLMh8udmVyZG9yLmNvcmUudjEuRm9sbG93VXBDb21tYW5kSABSCGZvbG'
    'xvd1VwEkAKCWludGVycnVwdBgNIAEoCzIgLnZlcmRvci5jb3JlLnYxLkludGVycnVwdENvbW1h'
    'bmRIAFIJaW50ZXJydXB0ElMKEHJlc29sdmVfYXBwcm92YWwYDiABKAsyJi52ZXJkb3IuY29yZS'
    '52MS5SZXNvbHZlQXBwcm92YWxDb21tYW5kSABSD3Jlc29sdmVBcHByb3ZhbBJDCg1zbGFzaF9j'
    'b21tYW5kGA8gASgLMhwudmVyZG9yLmNvcmUudjEuU2xhc2hDb21tYW5kSABSDHNsYXNoQ29tbW'
    'FuZBJbChFzZXRfY29uZmlnX29wdGlvbhgQIAEoCzItLnZlcmRvci5jb3JlLnYxLlNldFNlc3Np'
    'b25Db25maWdPcHRpb25Db21tYW5kSABSD3NldENvbmZpZ09wdGlvbhJECgtjbGVhcl9xdWV1ZR'
    'gRIAEoCzIhLnZlcmRvci5jb3JlLnYxLkNsZWFyUXVldWVDb21tYW5kSABSCmNsZWFyUXVldWUS'
    'UAoPY2FuY2VsX3N1YmFnZW50GBIgASgLMiUudmVyZG9yLmNvcmUudjEuQ2FuY2VsU3ViYWdlbn'
    'RDb21tYW5kSABSDmNhbmNlbFN1YmFnZW50QgkKB2NvbW1hbmQ=');

@$core.Deprecated('Use submitTurnCommandDescriptor instead')
const SubmitTurnCommand$json = {
  '1': 'SubmitTurnCommand',
  '2': [
    {'1': 'prompt', '3': 1, '4': 1, '5': 9, '10': 'prompt'},
    {'1': 'mentions', '3': 2, '4': 3, '5': 9, '10': 'mentions'},
    {'1': 'model_provider', '3': 3, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 4, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'attachments',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TurnAttachment',
      '10': 'attachments'
    },
  ],
};

/// Descriptor for `SubmitTurnCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List submitTurnCommandDescriptor = $convert.base64Decode(
    'ChFTdWJtaXRUdXJuQ29tbWFuZBIWCgZwcm9tcHQYASABKAlSBnByb21wdBIaCghtZW50aW9ucx'
    'gCIAMoCVIIbWVudGlvbnMSJQoObW9kZWxfcHJvdmlkZXIYAyABKAlSDW1vZGVsUHJvdmlkZXIS'
    'GQoIbW9kZWxfaWQYBCABKAlSB21vZGVsSWQSQAoLYXR0YWNobWVudHMYBSADKAsyHi52ZXJkb3'
    'IuY29yZS52MS5UdXJuQXR0YWNobWVudFILYXR0YWNobWVudHM=');

@$core.Deprecated('Use steerCommandDescriptor instead')
const SteerCommand$json = {
  '1': 'SteerCommand',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `SteerCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List steerCommandDescriptor =
    $convert.base64Decode('CgxTdGVlckNvbW1hbmQSEgoEdGV4dBgBIAEoCVIEdGV4dA==');

@$core.Deprecated('Use followUpCommandDescriptor instead')
const FollowUpCommand$json = {
  '1': 'FollowUpCommand',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `FollowUpCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List followUpCommandDescriptor = $convert
    .base64Decode('Cg9Gb2xsb3dVcENvbW1hbmQSEgoEdGV4dBgBIAEoCVIEdGV4dA==');

@$core.Deprecated('Use interruptCommandDescriptor instead')
const InterruptCommand$json = {
  '1': 'InterruptCommand',
  '2': [
    {'1': 'turn_id', '3': 1, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'reason', '3': 2, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `InterruptCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List interruptCommandDescriptor = $convert.base64Decode(
    'ChBJbnRlcnJ1cHRDb21tYW5kEhcKB3R1cm5faWQYASABKAlSBnR1cm5JZBIWCgZyZWFzb24YAi'
    'ABKAlSBnJlYXNvbg==');

@$core.Deprecated('Use resolveApprovalCommandDescriptor instead')
const ResolveApprovalCommand$json = {
  '1': 'ResolveApprovalCommand',
  '2': [
    {'1': 'approval_id', '3': 1, '4': 1, '5': 9, '10': 'approvalId'},
    {
      '1': 'decision',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ApprovalDecisionKind',
      '10': 'decision'
    },
    {
      '1': 'updated_input_json',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'updatedInputJson'
    },
    {'1': 'reason', '3': 4, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'selected_value', '3': 5, '4': 1, '5': 9, '10': 'selectedValue'},
  ],
};

/// Descriptor for `ResolveApprovalCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolveApprovalCommandDescriptor = $convert.base64Decode(
    'ChZSZXNvbHZlQXBwcm92YWxDb21tYW5kEh8KC2FwcHJvdmFsX2lkGAEgASgJUgphcHByb3ZhbE'
    'lkEkAKCGRlY2lzaW9uGAIgASgOMiQudmVyZG9yLmNvcmUudjEuQXBwcm92YWxEZWNpc2lvbktp'
    'bmRSCGRlY2lzaW9uEiwKEnVwZGF0ZWRfaW5wdXRfanNvbhgDIAEoCVIQdXBkYXRlZElucHV0Sn'
    'NvbhIWCgZyZWFzb24YBCABKAlSBnJlYXNvbhIlCg5zZWxlY3RlZF92YWx1ZRgFIAEoCVINc2Vs'
    'ZWN0ZWRWYWx1ZQ==');

@$core.Deprecated('Use clearQueueCommandDescriptor instead')
const ClearQueueCommand$json = {
  '1': 'ClearQueueCommand',
};

/// Descriptor for `ClearQueueCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clearQueueCommandDescriptor =
    $convert.base64Decode('ChFDbGVhclF1ZXVlQ29tbWFuZA==');

@$core.Deprecated('Use cancelSubagentCommandDescriptor instead')
const CancelSubagentCommand$json = {
  '1': 'CancelSubagentCommand',
  '2': [
    {'1': 'subagent_id', '3': 1, '4': 1, '5': 9, '10': 'subagentId'},
  ],
};

/// Descriptor for `CancelSubagentCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cancelSubagentCommandDescriptor = $convert.base64Decode(
    'ChVDYW5jZWxTdWJhZ2VudENvbW1hbmQSHwoLc3ViYWdlbnRfaWQYASABKAlSCnN1YmFnZW50SW'
    'Q=');

@$core.Deprecated('Use slashCommandDescriptor instead')
const SlashCommand$json = {
  '1': 'SlashCommand',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'args', '3': 2, '4': 3, '5': 9, '10': 'args'},
    {'1': 'raw_input', '3': 3, '4': 1, '5': 9, '10': 'rawInput'},
  ],
};

/// Descriptor for `SlashCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List slashCommandDescriptor = $convert.base64Decode(
    'CgxTbGFzaENvbW1hbmQSEgoEbmFtZRgBIAEoCVIEbmFtZRISCgRhcmdzGAIgAygJUgRhcmdzEh'
    'sKCXJhd19pbnB1dBgDIAEoCVIIcmF3SW5wdXQ=');

@$core.Deprecated('Use setSessionConfigOptionCommandDescriptor instead')
const SetSessionConfigOptionCommand$json = {
  '1': 'SetSessionConfigOptionCommand',
  '2': [
    {'1': 'option_id', '3': 1, '4': 1, '5': 9, '10': 'optionId'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
    {'1': 'bool_value', '3': 3, '4': 1, '5': 8, '10': 'boolValue'},
    {'1': 'is_bool', '3': 4, '4': 1, '5': 8, '10': 'isBool'},
  ],
};

/// Descriptor for `SetSessionConfigOptionCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setSessionConfigOptionCommandDescriptor =
    $convert.base64Decode(
        'Ch1TZXRTZXNzaW9uQ29uZmlnT3B0aW9uQ29tbWFuZBIbCglvcHRpb25faWQYASABKAlSCG9wdG'
        'lvbklkEhQKBXZhbHVlGAIgASgJUgV2YWx1ZRIdCgpib29sX3ZhbHVlGAMgASgIUglib29sVmFs'
        'dWUSFwoHaXNfYm9vbBgEIAEoCFIGaXNCb29s');

@$core.Deprecated('Use sendSessionCommandResponseDescriptor instead')
const SendSessionCommandResponse$json = {
  '1': 'SendSessionCommandResponse',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommandAckStatus',
      '10': 'status'
    },
    {'1': 'seq', '3': 2, '4': 1, '5': 4, '10': 'seq'},
    {'1': 'turn_id', '3': 3, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'message', '3': 4, '4': 1, '5': 9, '10': 'message'},
    {
      '1': 'resolved_by_client_id',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'resolvedByClientId'
    },
    {'1': 'cleared_steering', '3': 6, '4': 3, '5': 9, '10': 'clearedSteering'},
    {'1': 'cleared_follow_up', '3': 7, '4': 3, '5': 9, '10': 'clearedFollowUp'},
  ],
};

/// Descriptor for `SendSessionCommandResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendSessionCommandResponseDescriptor = $convert.base64Decode(
    'ChpTZW5kU2Vzc2lvbkNvbW1hbmRSZXNwb25zZRI4CgZzdGF0dXMYASABKA4yIC52ZXJkb3IuY2'
    '9yZS52MS5Db21tYW5kQWNrU3RhdHVzUgZzdGF0dXMSEAoDc2VxGAIgASgEUgNzZXESFwoHdHVy'
    'bl9pZBgDIAEoCVIGdHVybklkEhgKB21lc3NhZ2UYBCABKAlSB21lc3NhZ2USMQoVcmVzb2x2ZW'
    'RfYnlfY2xpZW50X2lkGAUgASgJUhJyZXNvbHZlZEJ5Q2xpZW50SWQSKQoQY2xlYXJlZF9zdGVl'
    'cmluZxgGIAMoCVIPY2xlYXJlZFN0ZWVyaW5nEioKEWNsZWFyZWRfZm9sbG93X3VwGAcgAygJUg'
    '9jbGVhcmVkRm9sbG93VXA=');

@$core.Deprecated('Use sessionTagDefinitionDescriptor instead')
const SessionTagDefinition$json = {
  '1': 'SessionTagDefinition',
  '2': [
    {'1': 'tag_id', '3': 1, '4': 1, '5': 9, '10': 'tagId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'color_token', '3': 4, '4': 1, '5': 9, '10': 'colorToken'},
    {'1': 'created_unix_ms', '3': 5, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `SessionTagDefinition`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionTagDefinitionDescriptor = $convert.base64Decode(
    'ChRTZXNzaW9uVGFnRGVmaW5pdGlvbhIVCgZ0YWdfaWQYASABKAlSBXRhZ0lkEhIKBG5hbWUYAi'
    'ABKAlSBG5hbWUSEgoEaWNvbhgDIAEoCVIEaWNvbhIfCgtjb2xvcl90b2tlbhgEIAEoCVIKY29s'
    'b3JUb2tlbhImCg9jcmVhdGVkX3VuaXhfbXMYBSABKANSDWNyZWF0ZWRVbml4TXMSJgoPdXBkYX'
    'RlZF91bml4X21zGAYgASgDUg11cGRhdGVkVW5peE1z');

@$core.Deprecated('Use sessionTagBindingDescriptor instead')
const SessionTagBinding$json = {
  '1': 'SessionTagBinding',
  '2': [
    {'1': 'tag_id', '3': 1, '4': 1, '5': 9, '10': 'tagId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'color_token', '3': 4, '4': 1, '5': 9, '10': 'colorToken'},
    {
      '1': 'origin',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TagOrigin',
      '10': 'origin'
    },
    {'1': 'tagged_by_model', '3': 6, '4': 1, '5': 9, '10': 'taggedByModel'},
    {'1': 'reason', '3': 7, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'created_unix_ms', '3': 8, '4': 1, '5': 3, '10': 'createdUnixMs'},
  ],
};

/// Descriptor for `SessionTagBinding`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionTagBindingDescriptor = $convert.base64Decode(
    'ChFTZXNzaW9uVGFnQmluZGluZxIVCgZ0YWdfaWQYASABKAlSBXRhZ0lkEhIKBG5hbWUYAiABKA'
    'lSBG5hbWUSEgoEaWNvbhgDIAEoCVIEaWNvbhIfCgtjb2xvcl90b2tlbhgEIAEoCVIKY29sb3JU'
    'b2tlbhIxCgZvcmlnaW4YBSABKA4yGS52ZXJkb3IuY29yZS52MS5UYWdPcmlnaW5SBm9yaWdpbh'
    'ImCg90YWdnZWRfYnlfbW9kZWwYBiABKAlSDXRhZ2dlZEJ5TW9kZWwSFgoGcmVhc29uGAcgASgJ'
    'UgZyZWFzb24SJgoPY3JlYXRlZF91bml4X21zGAggASgDUg1jcmVhdGVkVW5peE1z');

@$core.Deprecated('Use updateSessionMetadataRequestDescriptor instead')
const UpdateSessionMetadataRequest$json = {
  '1': 'UpdateSessionMetadataRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'title', '17': true},
    {
      '1': 'update_mounted_repos',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'updateMountedRepos'
    },
    {'1': 'repo_ids', '3': 4, '4': 3, '5': 9, '10': 'repoIds'},
    {'1': 'update_tags', '3': 5, '4': 1, '5': 8, '10': 'updateTags'},
    {'1': 'tag_ids', '3': 6, '4': 3, '5': 9, '10': 'tagIds'},
    {'1': 'pinned', '3': 7, '4': 1, '5': 8, '9': 1, '10': 'pinned', '17': true},
    {
      '1': 'last_read_seq',
      '3': 8,
      '4': 1,
      '5': 4,
      '9': 2,
      '10': 'lastReadSeq',
      '17': true
    },
  ],
  '8': [
    {'1': '_title'},
    {'1': '_pinned'},
    {'1': '_last_read_seq'},
  ],
};

/// Descriptor for `UpdateSessionMetadataRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateSessionMetadataRequestDescriptor = $convert.base64Decode(
    'ChxVcGRhdGVTZXNzaW9uTWV0YWRhdGFSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3'
    'Npb25JZBIZCgV0aXRsZRgCIAEoCUgAUgV0aXRsZYgBARIwChR1cGRhdGVfbW91bnRlZF9yZXBv'
    'cxgDIAEoCFISdXBkYXRlTW91bnRlZFJlcG9zEhkKCHJlcG9faWRzGAQgAygJUgdyZXBvSWRzEh'
    '8KC3VwZGF0ZV90YWdzGAUgASgIUgp1cGRhdGVUYWdzEhcKB3RhZ19pZHMYBiADKAlSBnRhZ0lk'
    'cxIbCgZwaW5uZWQYByABKAhIAVIGcGlubmVkiAEBEicKDWxhc3RfcmVhZF9zZXEYCCABKARIAl'
    'ILbGFzdFJlYWRTZXGIAQFCCAoGX3RpdGxlQgkKB19waW5uZWRCEAoOX2xhc3RfcmVhZF9zZXE=');

@$core.Deprecated('Use updateSessionMetadataResponseDescriptor instead')
const UpdateSessionMetadataResponse$json = {
  '1': 'UpdateSessionMetadataResponse',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
  ],
};

/// Descriptor for `UpdateSessionMetadataResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateSessionMetadataResponseDescriptor =
    $convert.base64Decode(
        'Ch1VcGRhdGVTZXNzaW9uTWV0YWRhdGFSZXNwb25zZRI4CgdzZXNzaW9uGAEgASgLMh4udmVyZG'
        '9yLmNvcmUudjEuU2Vzc2lvblN1bW1hcnlSB3Nlc3Npb24=');

@$core.Deprecated('Use listTagDefinitionsRequestDescriptor instead')
const ListTagDefinitionsRequest$json = {
  '1': 'ListTagDefinitionsRequest',
};

/// Descriptor for `ListTagDefinitionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTagDefinitionsRequestDescriptor =
    $convert.base64Decode('ChlMaXN0VGFnRGVmaW5pdGlvbnNSZXF1ZXN0');

@$core.Deprecated('Use listTagDefinitionsResponseDescriptor instead')
const ListTagDefinitionsResponse$json = {
  '1': 'ListTagDefinitionsResponse',
  '2': [
    {
      '1': 'tags',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionTagDefinition',
      '10': 'tags'
    },
  ],
};

/// Descriptor for `ListTagDefinitionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTagDefinitionsResponseDescriptor =
    $convert.base64Decode(
        'ChpMaXN0VGFnRGVmaW5pdGlvbnNSZXNwb25zZRI4CgR0YWdzGAEgAygLMiQudmVyZG9yLmNvcm'
        'UudjEuU2Vzc2lvblRhZ0RlZmluaXRpb25SBHRhZ3M=');

@$core.Deprecated('Use upsertTagDefinitionRequestDescriptor instead')
const UpsertTagDefinitionRequest$json = {
  '1': 'UpsertTagDefinitionRequest',
  '2': [
    {'1': 'tag_id', '3': 1, '4': 1, '5': 9, '10': 'tagId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'color_token', '3': 4, '4': 1, '5': 9, '10': 'colorToken'},
  ],
};

/// Descriptor for `UpsertTagDefinitionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertTagDefinitionRequestDescriptor =
    $convert.base64Decode(
        'ChpVcHNlcnRUYWdEZWZpbml0aW9uUmVxdWVzdBIVCgZ0YWdfaWQYASABKAlSBXRhZ0lkEhIKBG'
        '5hbWUYAiABKAlSBG5hbWUSEgoEaWNvbhgDIAEoCVIEaWNvbhIfCgtjb2xvcl90b2tlbhgEIAEo'
        'CVIKY29sb3JUb2tlbg==');

@$core.Deprecated('Use upsertTagDefinitionResponseDescriptor instead')
const UpsertTagDefinitionResponse$json = {
  '1': 'UpsertTagDefinitionResponse',
  '2': [
    {
      '1': 'tag',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionTagDefinition',
      '10': 'tag'
    },
  ],
};

/// Descriptor for `UpsertTagDefinitionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertTagDefinitionResponseDescriptor =
    $convert.base64Decode(
        'ChtVcHNlcnRUYWdEZWZpbml0aW9uUmVzcG9uc2USNgoDdGFnGAEgASgLMiQudmVyZG9yLmNvcm'
        'UudjEuU2Vzc2lvblRhZ0RlZmluaXRpb25SA3RhZw==');

@$core.Deprecated('Use deleteTagDefinitionRequestDescriptor instead')
const DeleteTagDefinitionRequest$json = {
  '1': 'DeleteTagDefinitionRequest',
  '2': [
    {'1': 'tag_id', '3': 1, '4': 1, '5': 9, '10': 'tagId'},
  ],
};

/// Descriptor for `DeleteTagDefinitionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTagDefinitionRequestDescriptor =
    $convert.base64Decode(
        'ChpEZWxldGVUYWdEZWZpbml0aW9uUmVxdWVzdBIVCgZ0YWdfaWQYASABKAlSBXRhZ0lk');

@$core.Deprecated('Use deleteTagDefinitionResponseDescriptor instead')
const DeleteTagDefinitionResponse$json = {
  '1': 'DeleteTagDefinitionResponse',
};

/// Descriptor for `DeleteTagDefinitionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTagDefinitionResponseDescriptor =
    $convert.base64Decode('ChtEZWxldGVUYWdEZWZpbml0aW9uUmVzcG9uc2U=');

@$core.Deprecated('Use sessionForkPointDescriptor instead')
const SessionForkPoint$json = {
  '1': 'SessionForkPoint',
  '2': [
    {'1': 'entry_id', '3': 1, '4': 1, '5': 9, '10': 'entryId'},
    {'1': 'parent_id', '3': 2, '4': 1, '5': 9, '10': 'parentId'},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
    {'1': 'timestamp_unix_ms', '3': 4, '4': 1, '5': 3, '10': 'timestampUnixMs'},
    {'1': 'is_active_leaf', '3': 5, '4': 1, '5': 8, '10': 'isActiveLeaf'},
  ],
};

/// Descriptor for `SessionForkPoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionForkPointDescriptor = $convert.base64Decode(
    'ChBTZXNzaW9uRm9ya1BvaW50EhkKCGVudHJ5X2lkGAEgASgJUgdlbnRyeUlkEhsKCXBhcmVudF'
    '9pZBgCIAEoCVIIcGFyZW50SWQSEgoEdGV4dBgDIAEoCVIEdGV4dBIqChF0aW1lc3RhbXBfdW5p'
    'eF9tcxgEIAEoA1IPdGltZXN0YW1wVW5peE1zEiQKDmlzX2FjdGl2ZV9sZWFmGAUgASgIUgxpc0'
    'FjdGl2ZUxlYWY=');

@$core.Deprecated('Use listSessionForkPointsRequestDescriptor instead')
const ListSessionForkPointsRequest$json = {
  '1': 'ListSessionForkPointsRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `ListSessionForkPointsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSessionForkPointsRequestDescriptor =
    $convert.base64Decode(
        'ChxMaXN0U2Vzc2lvbkZvcmtQb2ludHNSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3'
        'Npb25JZA==');

@$core.Deprecated('Use listSessionForkPointsResponseDescriptor instead')
const ListSessionForkPointsResponse$json = {
  '1': 'ListSessionForkPointsResponse',
  '2': [
    {
      '1': 'points',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionForkPoint',
      '10': 'points'
    },
    {'1': 'active_leaf_id', '3': 2, '4': 1, '5': 9, '10': 'activeLeafId'},
  ],
};

/// Descriptor for `ListSessionForkPointsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSessionForkPointsResponseDescriptor =
    $convert.base64Decode(
        'Ch1MaXN0U2Vzc2lvbkZvcmtQb2ludHNSZXNwb25zZRI4CgZwb2ludHMYASADKAsyIC52ZXJkb3'
        'IuY29yZS52MS5TZXNzaW9uRm9ya1BvaW50UgZwb2ludHMSJAoOYWN0aXZlX2xlYWZfaWQYAiAB'
        'KAlSDGFjdGl2ZUxlYWZJZA==');

@$core.Deprecated('Use forkSessionRequestDescriptor instead')
const ForkSessionRequest$json = {
  '1': 'ForkSessionRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'entry_id', '3': 2, '4': 1, '5': 9, '10': 'entryId'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
  ],
};

/// Descriptor for `ForkSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List forkSessionRequestDescriptor = $convert.base64Decode(
    'ChJGb3JrU2Vzc2lvblJlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEhkKCG'
    'VudHJ5X2lkGAIgASgJUgdlbnRyeUlkEhQKBXRpdGxlGAMgASgJUgV0aXRsZQ==');

@$core.Deprecated('Use forkSessionResponseDescriptor instead')
const ForkSessionResponse$json = {
  '1': 'ForkSessionResponse',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
    {
      '1': 'forked_prompt_text',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'forkedPromptText'
    },
  ],
};

/// Descriptor for `ForkSessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List forkSessionResponseDescriptor = $convert.base64Decode(
    'ChNGb3JrU2Vzc2lvblJlc3BvbnNlEjgKB3Nlc3Npb24YASABKAsyHi52ZXJkb3IuY29yZS52MS'
    '5TZXNzaW9uU3VtbWFyeVIHc2Vzc2lvbhIsChJmb3JrZWRfcHJvbXB0X3RleHQYAiABKAlSEGZv'
    'cmtlZFByb21wdFRleHQ=');

@$core.Deprecated('Use rollbackSessionRequestDescriptor instead')
const RollbackSessionRequest$json = {
  '1': 'RollbackSessionRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'target_turn_id', '3': 2, '4': 1, '5': 9, '10': 'targetTurnId'},
    {'1': 'steps', '3': 3, '4': 1, '5': 13, '10': 'steps'},
    {
      '1': 'mode',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.RollbackMode',
      '10': 'mode'
    },
    {'1': 'force', '3': 5, '4': 1, '5': 8, '10': 'force'},
  ],
};

/// Descriptor for `RollbackSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rollbackSessionRequestDescriptor = $convert.base64Decode(
    'ChZSb2xsYmFja1Nlc3Npb25SZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb25JZB'
    'IkCg50YXJnZXRfdHVybl9pZBgCIAEoCVIMdGFyZ2V0VHVybklkEhQKBXN0ZXBzGAMgASgNUgVz'
    'dGVwcxIwCgRtb2RlGAQgASgOMhwudmVyZG9yLmNvcmUudjEuUm9sbGJhY2tNb2RlUgRtb2RlEh'
    'QKBWZvcmNlGAUgASgIUgVmb3JjZQ==');

@$core.Deprecated('Use rollbackSessionResponseDescriptor instead')
const RollbackSessionResponse$json = {
  '1': 'RollbackSessionResponse',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
    {'1': 'seq', '3': 2, '4': 1, '5': 4, '10': 'seq'},
    {
      '1': 'rolled_back_turns',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'rolledBackTurns'
    },
    {'1': 'restored_prompt', '3': 4, '4': 1, '5': 9, '10': 'restoredPrompt'},
    {
      '1': 'restored_mentions',
      '3': 5,
      '4': 3,
      '5': 9,
      '10': 'restoredMentions'
    },
    {
      '1': 'restored_attachments',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.AttachmentContentBlock',
      '10': 'restoredAttachments'
    },
    {
      '1': 'restored_files_count',
      '3': 7,
      '4': 1,
      '5': 13,
      '10': 'restoredFilesCount'
    },
    {
      '1': 'skipped_large_files',
      '3': 8,
      '4': 3,
      '5': 9,
      '10': 'skippedLargeFiles'
    },
  ],
};

/// Descriptor for `RollbackSessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rollbackSessionResponseDescriptor = $convert.base64Decode(
    'ChdSb2xsYmFja1Nlc3Npb25SZXNwb25zZRI4CgdzZXNzaW9uGAEgASgLMh4udmVyZG9yLmNvcm'
    'UudjEuU2Vzc2lvblN1bW1hcnlSB3Nlc3Npb24SEAoDc2VxGAIgASgEUgNzZXESKgoRcm9sbGVk'
    'X2JhY2tfdHVybnMYAyABKA1SD3JvbGxlZEJhY2tUdXJucxInCg9yZXN0b3JlZF9wcm9tcHQYBC'
    'ABKAlSDnJlc3RvcmVkUHJvbXB0EisKEXJlc3RvcmVkX21lbnRpb25zGAUgAygJUhByZXN0b3Jl'
    'ZE1lbnRpb25zElkKFHJlc3RvcmVkX2F0dGFjaG1lbnRzGAYgAygLMiYudmVyZG9yLmNvcmUudj'
    'EuQXR0YWNobWVudENvbnRlbnRCbG9ja1ITcmVzdG9yZWRBdHRhY2htZW50cxIwChRyZXN0b3Jl'
    'ZF9maWxlc19jb3VudBgHIAEoDVIScmVzdG9yZWRGaWxlc0NvdW50Ei4KE3NraXBwZWRfbGFyZ2'
    'VfZmlsZXMYCCADKAlSEXNraXBwZWRMYXJnZUZpbGVz');

@$core.Deprecated('Use redoSessionRequestDescriptor instead')
const RedoSessionRequest$json = {
  '1': 'RedoSessionRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'steps', '3': 2, '4': 1, '5': 13, '10': 'steps'},
  ],
};

/// Descriptor for `RedoSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List redoSessionRequestDescriptor = $convert.base64Decode(
    'ChJSZWRvU2Vzc2lvblJlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEhQKBX'
    'N0ZXBzGAIgASgNUgVzdGVwcw==');

@$core.Deprecated('Use redoSessionResponseDescriptor instead')
const RedoSessionResponse$json = {
  '1': 'RedoSessionResponse',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
    {'1': 'seq', '3': 2, '4': 1, '5': 4, '10': 'seq'},
    {'1': 'redone_turns', '3': 3, '4': 1, '5': 13, '10': 'redoneTurns'},
    {
      '1': 'restored_files_count',
      '3': 4,
      '4': 1,
      '5': 13,
      '10': 'restoredFilesCount'
    },
    {
      '1': 'redone_mode',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.RollbackMode',
      '10': 'redoneMode'
    },
  ],
};

/// Descriptor for `RedoSessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List redoSessionResponseDescriptor = $convert.base64Decode(
    'ChNSZWRvU2Vzc2lvblJlc3BvbnNlEjgKB3Nlc3Npb24YASABKAsyHi52ZXJkb3IuY29yZS52MS'
    '5TZXNzaW9uU3VtbWFyeVIHc2Vzc2lvbhIQCgNzZXEYAiABKARSA3NlcRIhCgxyZWRvbmVfdHVy'
    'bnMYAyABKA1SC3JlZG9uZVR1cm5zEjAKFHJlc3RvcmVkX2ZpbGVzX2NvdW50GAQgASgNUhJyZX'
    'N0b3JlZEZpbGVzQ291bnQSPQoLcmVkb25lX21vZGUYBSABKA4yHC52ZXJkb3IuY29yZS52MS5S'
    'b2xsYmFja01vZGVSCnJlZG9uZU1vZGU=');

@$core.Deprecated('Use sessionRolledBackEventDescriptor instead')
const SessionRolledBackEvent$json = {
  '1': 'SessionRolledBackEvent',
  '2': [
    {
      '1': 'mode',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.RollbackMode',
      '10': 'mode'
    },
    {'1': 'target_turn_id', '3': 2, '4': 1, '5': 9, '10': 'targetTurnId'},
    {
      '1': 'rolled_back_turn_ids',
      '3': 3,
      '4': 3,
      '5': 9,
      '10': 'rolledBackTurnIds'
    },
    {'1': 'undo_count', '3': 4, '4': 1, '5': 13, '10': 'undoCount'},
    {'1': 'redo_count', '3': 5, '4': 1, '5': 13, '10': 'redoCount'},
    {'1': 'restored_prompt', '3': 6, '4': 1, '5': 9, '10': 'restoredPrompt'},
    {
      '1': 'restored_mentions',
      '3': 7,
      '4': 3,
      '5': 9,
      '10': 'restoredMentions'
    },
    {
      '1': 'restored_attachments',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.AttachmentContentBlock',
      '10': 'restoredAttachments'
    },
    {
      '1': 'restored_files_count',
      '3': 9,
      '4': 1,
      '5': 13,
      '10': 'restoredFilesCount'
    },
    {
      '1': 'skipped_large_files',
      '3': 10,
      '4': 3,
      '5': 9,
      '10': 'skippedLargeFiles'
    },
  ],
};

/// Descriptor for `SessionRolledBackEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRolledBackEventDescriptor = $convert.base64Decode(
    'ChZTZXNzaW9uUm9sbGVkQmFja0V2ZW50EjAKBG1vZGUYASABKA4yHC52ZXJkb3IuY29yZS52MS'
    '5Sb2xsYmFja01vZGVSBG1vZGUSJAoOdGFyZ2V0X3R1cm5faWQYAiABKAlSDHRhcmdldFR1cm5J'
    'ZBIvChRyb2xsZWRfYmFja190dXJuX2lkcxgDIAMoCVIRcm9sbGVkQmFja1R1cm5JZHMSHQoKdW'
    '5kb19jb3VudBgEIAEoDVIJdW5kb0NvdW50Eh0KCnJlZG9fY291bnQYBSABKA1SCXJlZG9Db3Vu'
    'dBInCg9yZXN0b3JlZF9wcm9tcHQYBiABKAlSDnJlc3RvcmVkUHJvbXB0EisKEXJlc3RvcmVkX2'
    '1lbnRpb25zGAcgAygJUhByZXN0b3JlZE1lbnRpb25zElkKFHJlc3RvcmVkX2F0dGFjaG1lbnRz'
    'GAggAygLMiYudmVyZG9yLmNvcmUudjEuQXR0YWNobWVudENvbnRlbnRCbG9ja1ITcmVzdG9yZW'
    'RBdHRhY2htZW50cxIwChRyZXN0b3JlZF9maWxlc19jb3VudBgJIAEoDVIScmVzdG9yZWRGaWxl'
    'c0NvdW50Ei4KE3NraXBwZWRfbGFyZ2VfZmlsZXMYCiADKAlSEXNraXBwZWRMYXJnZUZpbGVz');

@$core.Deprecated('Use sessionRedoneEventDescriptor instead')
const SessionRedoneEvent$json = {
  '1': 'SessionRedoneEvent',
  '2': [
    {
      '1': 'restored_messages',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.StoredMessage',
      '10': 'restoredMessages'
    },
    {'1': 'undo_count', '3': 2, '4': 1, '5': 13, '10': 'undoCount'},
    {'1': 'redo_count', '3': 3, '4': 1, '5': 13, '10': 'redoCount'},
    {
      '1': 'mode',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.RollbackMode',
      '10': 'mode'
    },
    {
      '1': 'restored_files_count',
      '3': 5,
      '4': 1,
      '5': 13,
      '10': 'restoredFilesCount'
    },
  ],
};

/// Descriptor for `SessionRedoneEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRedoneEventDescriptor = $convert.base64Decode(
    'ChJTZXNzaW9uUmVkb25lRXZlbnQSSgoRcmVzdG9yZWRfbWVzc2FnZXMYASADKAsyHS52ZXJkb3'
    'IuY29yZS52MS5TdG9yZWRNZXNzYWdlUhByZXN0b3JlZE1lc3NhZ2VzEh0KCnVuZG9fY291bnQY'
    'AiABKA1SCXVuZG9Db3VudBIdCgpyZWRvX2NvdW50GAMgASgNUglyZWRvQ291bnQSMAoEbW9kZR'
    'gEIAEoDjIcLnZlcmRvci5jb3JlLnYxLlJvbGxiYWNrTW9kZVIEbW9kZRIwChRyZXN0b3JlZF9m'
    'aWxlc19jb3VudBgFIAEoDVIScmVzdG9yZWRGaWxlc0NvdW50');

@$core.Deprecated('Use checkpointFileChangeDescriptor instead')
const CheckpointFileChange$json = {
  '1': 'CheckpointFileChange',
  '2': [
    {'1': 'mount_key', '3': 1, '4': 1, '5': 9, '10': 'mountKey'},
    {'1': 'mount_alias', '3': 2, '4': 1, '5': 9, '10': 'mountAlias'},
    {'1': 'path', '3': 3, '4': 1, '5': 9, '10': 'path'},
    {'1': 'old_path', '3': 4, '4': 1, '5': 9, '10': 'oldPath'},
    {'1': 'status', '3': 5, '4': 1, '5': 9, '10': 'status'},
    {'1': 'additions', '3': 6, '4': 1, '5': 13, '10': 'additions'},
    {'1': 'deletions', '3': 7, '4': 1, '5': 13, '10': 'deletions'},
    {'1': 'is_binary', '3': 8, '4': 1, '5': 8, '10': 'isBinary'},
  ],
};

/// Descriptor for `CheckpointFileChange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkpointFileChangeDescriptor = $convert.base64Decode(
    'ChRDaGVja3BvaW50RmlsZUNoYW5nZRIbCgltb3VudF9rZXkYASABKAlSCG1vdW50S2V5Eh8KC2'
    '1vdW50X2FsaWFzGAIgASgJUgptb3VudEFsaWFzEhIKBHBhdGgYAyABKAlSBHBhdGgSGQoIb2xk'
    'X3BhdGgYBCABKAlSB29sZFBhdGgSFgoGc3RhdHVzGAUgASgJUgZzdGF0dXMSHAoJYWRkaXRpb2'
    '5zGAYgASgNUglhZGRpdGlvbnMSHAoJZGVsZXRpb25zGAcgASgNUglkZWxldGlvbnMSGwoJaXNf'
    'YmluYXJ5GAggASgIUghpc0JpbmFyeQ==');

@$core.Deprecated('Use turnCheckpointSummaryDescriptor instead')
const TurnCheckpointSummary$json = {
  '1': 'TurnCheckpointSummary',
  '2': [
    {'1': 'turn_id', '3': 1, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'turn_seq', '3': 2, '4': 1, '5': 4, '10': 'turnSeq'},
    {'1': 'created_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {
      '1': 'can_rollback_conversation',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'canRollbackConversation'
    },
    {
      '1': 'can_rollback_files',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'canRollbackFiles'
    },
    {
      '1': 'cumulative_files_changed',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'cumulativeFilesChanged'
    },
    {
      '1': 'cumulative_additions',
      '3': 7,
      '4': 1,
      '5': 13,
      '10': 'cumulativeAdditions'
    },
    {
      '1': 'cumulative_deletions',
      '3': 8,
      '4': 1,
      '5': 13,
      '10': 'cumulativeDeletions'
    },
    {
      '1': 'files',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.CheckpointFileChange',
      '10': 'files'
    },
    {
      '1': 'skipped_large_files',
      '3': 10,
      '4': 3,
      '5': 9,
      '10': 'skippedLargeFiles'
    },
  ],
};

/// Descriptor for `TurnCheckpointSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List turnCheckpointSummaryDescriptor = $convert.base64Decode(
    'ChVUdXJuQ2hlY2twb2ludFN1bW1hcnkSFwoHdHVybl9pZBgBIAEoCVIGdHVybklkEhkKCHR1cm'
    '5fc2VxGAIgASgEUgd0dXJuU2VxEiYKD2NyZWF0ZWRfdW5peF9tcxgDIAEoA1INY3JlYXRlZFVu'
    'aXhNcxI6ChljYW5fcm9sbGJhY2tfY29udmVyc2F0aW9uGAQgASgIUhdjYW5Sb2xsYmFja0Nvbn'
    'ZlcnNhdGlvbhIsChJjYW5fcm9sbGJhY2tfZmlsZXMYBSABKAhSEGNhblJvbGxiYWNrRmlsZXMS'
    'OAoYY3VtdWxhdGl2ZV9maWxlc19jaGFuZ2VkGAYgASgNUhZjdW11bGF0aXZlRmlsZXNDaGFuZ2'
    'VkEjEKFGN1bXVsYXRpdmVfYWRkaXRpb25zGAcgASgNUhNjdW11bGF0aXZlQWRkaXRpb25zEjEK'
    'FGN1bXVsYXRpdmVfZGVsZXRpb25zGAggASgNUhNjdW11bGF0aXZlRGVsZXRpb25zEjoKBWZpbG'
    'VzGAkgAygLMiQudmVyZG9yLmNvcmUudjEuQ2hlY2twb2ludEZpbGVDaGFuZ2VSBWZpbGVzEi4K'
    'E3NraXBwZWRfbGFyZ2VfZmlsZXMYCiADKAlSEXNraXBwZWRMYXJnZUZpbGVz');

@$core.Deprecated('Use listTurnCheckpointsRequestDescriptor instead')
const ListTurnCheckpointsRequest$json = {
  '1': 'ListTurnCheckpointsRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'include_file_list', '3': 2, '4': 1, '5': 8, '10': 'includeFileList'},
  ],
};

/// Descriptor for `ListTurnCheckpointsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTurnCheckpointsRequestDescriptor =
    $convert.base64Decode(
        'ChpMaXN0VHVybkNoZWNrcG9pbnRzUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW'
        '9uSWQSKgoRaW5jbHVkZV9maWxlX2xpc3QYAiABKAhSD2luY2x1ZGVGaWxlTGlzdA==');

@$core.Deprecated('Use listTurnCheckpointsResponseDescriptor instead')
const ListTurnCheckpointsResponse$json = {
  '1': 'ListTurnCheckpointsResponse',
  '2': [
    {
      '1': 'checkpoints',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TurnCheckpointSummary',
      '10': 'checkpoints'
    },
    {
      '1': 'has_external_uncommitted_drift',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'hasExternalUncommittedDrift'
    },
    {
      '1': 'external_drift_files',
      '3': 3,
      '4': 3,
      '5': 9,
      '10': 'externalDriftFiles'
    },
  ],
};

/// Descriptor for `ListTurnCheckpointsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTurnCheckpointsResponseDescriptor = $convert.base64Decode(
    'ChtMaXN0VHVybkNoZWNrcG9pbnRzUmVzcG9uc2USRwoLY2hlY2twb2ludHMYASADKAsyJS52ZX'
    'Jkb3IuY29yZS52MS5UdXJuQ2hlY2twb2ludFN1bW1hcnlSC2NoZWNrcG9pbnRzEkMKHmhhc19l'
    'eHRlcm5hbF91bmNvbW1pdHRlZF9kcmlmdBgCIAEoCFIbaGFzRXh0ZXJuYWxVbmNvbW1pdHRlZE'
    'RyaWZ0EjAKFGV4dGVybmFsX2RyaWZ0X2ZpbGVzGAMgAygJUhJleHRlcm5hbERyaWZ0RmlsZXM=');

@$core.Deprecated('Use getTurnCheckpointDiffRequestDescriptor instead')
const GetTurnCheckpointDiffRequest$json = {
  '1': 'GetTurnCheckpointDiffRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 2, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'mount_key', '3': 3, '4': 1, '5': 9, '10': 'mountKey'},
    {'1': 'relative_path', '3': 4, '4': 1, '5': 9, '10': 'relativePath'},
    {'1': 'context_lines', '3': 5, '4': 1, '5': 13, '10': 'contextLines'},
    {'1': 'max_bytes', '3': 6, '4': 1, '5': 13, '10': 'maxBytes'},
  ],
};

/// Descriptor for `GetTurnCheckpointDiffRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTurnCheckpointDiffRequestDescriptor = $convert.base64Decode(
    'ChxHZXRUdXJuQ2hlY2twb2ludERpZmZSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3'
    'Npb25JZBIXCgd0dXJuX2lkGAIgASgJUgZ0dXJuSWQSGwoJbW91bnRfa2V5GAMgASgJUghtb3Vu'
    'dEtleRIjCg1yZWxhdGl2ZV9wYXRoGAQgASgJUgxyZWxhdGl2ZVBhdGgSIwoNY29udGV4dF9saW'
    '5lcxgFIAEoDVIMY29udGV4dExpbmVzEhsKCW1heF9ieXRlcxgGIAEoDVIIbWF4Qnl0ZXM=');

@$core.Deprecated('Use getTurnCheckpointDiffResponseDescriptor instead')
const GetTurnCheckpointDiffResponse$json = {
  '1': 'GetTurnCheckpointDiffResponse',
  '2': [
    {'1': 'unified_diff', '3': 1, '4': 1, '5': 9, '10': 'unifiedDiff'},
    {'1': 'truncated', '3': 2, '4': 1, '5': 8, '10': 'truncated'},
    {'1': 'is_binary', '3': 3, '4': 1, '5': 8, '10': 'isBinary'},
    {'1': 'old_content', '3': 4, '4': 1, '5': 9, '10': 'oldContent'},
    {'1': 'new_content', '3': 5, '4': 1, '5': 9, '10': 'newContent'},
  ],
};

/// Descriptor for `GetTurnCheckpointDiffResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTurnCheckpointDiffResponseDescriptor = $convert.base64Decode(
    'Ch1HZXRUdXJuQ2hlY2twb2ludERpZmZSZXNwb25zZRIhCgx1bmlmaWVkX2RpZmYYASABKAlSC3'
    'VuaWZpZWREaWZmEhwKCXRydW5jYXRlZBgCIAEoCFIJdHJ1bmNhdGVkEhsKCWlzX2JpbmFyeRgD'
    'IAEoCFIIaXNCaW5hcnkSHwoLb2xkX2NvbnRlbnQYBCABKAlSCm9sZENvbnRlbnQSHwoLbmV3X2'
    'NvbnRlbnQYBSABKAlSCm5ld0NvbnRlbnQ=');

@$core.Deprecated('Use archiveGitFileStatDescriptor instead')
const ArchiveGitFileStat$json = {
  '1': 'ArchiveGitFileStat',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'old_path', '3': 2, '4': 1, '5': 9, '10': 'oldPath'},
    {'1': 'status', '3': 3, '4': 1, '5': 9, '10': 'status'},
    {'1': 'staged', '3': 4, '4': 1, '5': 8, '10': 'staged'},
    {'1': 'additions', '3': 5, '4': 1, '5': 13, '10': 'additions'},
    {'1': 'deletions', '3': 6, '4': 1, '5': 13, '10': 'deletions'},
    {'1': 'is_binary', '3': 7, '4': 1, '5': 8, '10': 'isBinary'},
  ],
};

/// Descriptor for `ArchiveGitFileStat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List archiveGitFileStatDescriptor = $convert.base64Decode(
    'ChJBcmNoaXZlR2l0RmlsZVN0YXQSEgoEcGF0aBgBIAEoCVIEcGF0aBIZCghvbGRfcGF0aBgCIA'
    'EoCVIHb2xkUGF0aBIWCgZzdGF0dXMYAyABKAlSBnN0YXR1cxIWCgZzdGFnZWQYBCABKAhSBnN0'
    'YWdlZBIcCglhZGRpdGlvbnMYBSABKA1SCWFkZGl0aW9ucxIcCglkZWxldGlvbnMYBiABKA1SCW'
    'RlbGV0aW9ucxIbCglpc19iaW5hcnkYByABKAhSCGlzQmluYXJ5');

@$core.Deprecated('Use archiveGitMountSnapshotDescriptor instead')
const ArchiveGitMountSnapshot$json = {
  '1': 'ArchiveGitMountSnapshot',
  '2': [
    {'1': 'mount_key', '3': 1, '4': 1, '5': 9, '10': 'mountKey'},
    {'1': 'repo_id', '3': 2, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'mount_alias', '3': 3, '4': 1, '5': 9, '10': 'mountAlias'},
    {'1': 'origin_root_path', '3': 4, '4': 1, '5': 9, '10': 'originRootPath'},
    {
      '1': 'captured_target_path',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'capturedTargetPath'
    },
    {'1': 'is_worktree', '3': 6, '4': 1, '5': 8, '10': 'isWorktree'},
    {'1': 'main_branch', '3': 7, '4': 1, '5': 9, '10': 'mainBranch'},
    {'1': 'main_head_commit', '3': 8, '4': 1, '5': 9, '10': 'mainHeadCommit'},
    {'1': 'merge_base_commit', '3': 9, '4': 1, '5': 9, '10': 'mergeBaseCommit'},
    {'1': 'worktree_branch', '3': 10, '4': 1, '5': 9, '10': 'worktreeBranch'},
    {'1': 'head_commit', '3': 11, '4': 1, '5': 9, '10': 'headCommit'},
    {
      '1': 'head_commit_subject',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'headCommitSubject'
    },
    {'1': 'ahead_count', '3': 13, '4': 1, '5': 5, '10': 'aheadCount'},
    {'1': 'behind_count', '3': 14, '4': 1, '5': 5, '10': 'behindCount'},
    {'1': 'was_dirty', '3': 15, '4': 1, '5': 8, '10': 'wasDirty'},
    {'1': 'pinned_head_ref', '3': 16, '4': 1, '5': 9, '10': 'pinnedHeadRef'},
    {
      '1': 'pinned_worktree_ref',
      '3': 17,
      '4': 1,
      '5': 9,
      '10': 'pinnedWorktreeRef'
    },
    {
      '1': 'has_committed_patch',
      '3': 18,
      '4': 1,
      '5': 8,
      '10': 'hasCommittedPatch'
    },
    {
      '1': 'has_uncommitted_patch',
      '3': 19,
      '4': 1,
      '5': 8,
      '10': 'hasUncommittedPatch'
    },
    {
      '1': 'patch_bundle_bytes',
      '3': 20,
      '4': 1,
      '5': 4,
      '10': 'patchBundleBytes'
    },
    {
      '1': 'changed_files',
      '3': 21,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArchiveGitFileStat',
      '10': 'changedFiles'
    },
    {
      '1': 'skipped_large_files',
      '3': 22,
      '4': 3,
      '5': 9,
      '10': 'skippedLargeFiles'
    },
    {
      '1': 'current_worktree_state',
      '3': 23,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveWorktreeState',
      '10': 'currentWorktreeState'
    },
  ],
};

/// Descriptor for `ArchiveGitMountSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List archiveGitMountSnapshotDescriptor = $convert.base64Decode(
    'ChdBcmNoaXZlR2l0TW91bnRTbmFwc2hvdBIbCgltb3VudF9rZXkYASABKAlSCG1vdW50S2V5Eh'
    'cKB3JlcG9faWQYAiABKAlSBnJlcG9JZBIfCgttb3VudF9hbGlhcxgDIAEoCVIKbW91bnRBbGlh'
    'cxIoChBvcmlnaW5fcm9vdF9wYXRoGAQgASgJUg5vcmlnaW5Sb290UGF0aBIwChRjYXB0dXJlZF'
    '90YXJnZXRfcGF0aBgFIAEoCVISY2FwdHVyZWRUYXJnZXRQYXRoEh8KC2lzX3dvcmt0cmVlGAYg'
    'ASgIUgppc1dvcmt0cmVlEh8KC21haW5fYnJhbmNoGAcgASgJUgptYWluQnJhbmNoEigKEG1haW'
    '5faGVhZF9jb21taXQYCCABKAlSDm1haW5IZWFkQ29tbWl0EioKEW1lcmdlX2Jhc2VfY29tbWl0'
    'GAkgASgJUg9tZXJnZUJhc2VDb21taXQSJwoPd29ya3RyZWVfYnJhbmNoGAogASgJUg53b3JrdH'
    'JlZUJyYW5jaBIfCgtoZWFkX2NvbW1pdBgLIAEoCVIKaGVhZENvbW1pdBIuChNoZWFkX2NvbW1p'
    'dF9zdWJqZWN0GAwgASgJUhFoZWFkQ29tbWl0U3ViamVjdBIfCgthaGVhZF9jb3VudBgNIAEoBV'
    'IKYWhlYWRDb3VudBIhCgxiZWhpbmRfY291bnQYDiABKAVSC2JlaGluZENvdW50EhsKCXdhc19k'
    'aXJ0eRgPIAEoCFIId2FzRGlydHkSJgoPcGlubmVkX2hlYWRfcmVmGBAgASgJUg1waW5uZWRIZW'
    'FkUmVmEi4KE3Bpbm5lZF93b3JrdHJlZV9yZWYYESABKAlSEXBpbm5lZFdvcmt0cmVlUmVmEi4K'
    'E2hhc19jb21taXR0ZWRfcGF0Y2gYEiABKAhSEWhhc0NvbW1pdHRlZFBhdGNoEjIKFWhhc191bm'
    'NvbW1pdHRlZF9wYXRjaBgTIAEoCFITaGFzVW5jb21taXR0ZWRQYXRjaBIsChJwYXRjaF9idW5k'
    'bGVfYnl0ZXMYFCABKARSEHBhdGNoQnVuZGxlQnl0ZXMSRwoNY2hhbmdlZF9maWxlcxgVIAMoCz'
    'IiLnZlcmRvci5jb3JlLnYxLkFyY2hpdmVHaXRGaWxlU3RhdFIMY2hhbmdlZEZpbGVzEi4KE3Nr'
    'aXBwZWRfbGFyZ2VfZmlsZXMYFiADKAlSEXNraXBwZWRMYXJnZUZpbGVzEloKFmN1cnJlbnRfd2'
    '9ya3RyZWVfc3RhdGUYFyABKA4yJC52ZXJkb3IuY29yZS52MS5BcmNoaXZlV29ya3RyZWVTdGF0'
    'ZVIUY3VycmVudFdvcmt0cmVlU3RhdGU=');

@$core.Deprecated('Use sessionArchiveSnapshotDescriptor instead')
const SessionArchiveSnapshot$json = {
  '1': 'SessionArchiveSnapshot',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'archived_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'archivedUnixMs'},
    {'1': 'archive_reason', '3': 3, '4': 1, '5': 9, '10': 'archiveReason'},
    {'1': 'frozen_title', '3': 4, '4': 1, '5': 9, '10': 'frozenTitle'},
    {'1': 'turn_count', '3': 5, '4': 1, '5': 13, '10': 'turnCount'},
    {'1': 'message_count', '3': 6, '4': 1, '5': 13, '10': 'messageCount'},
    {'1': 'frozen_latest_seq', '3': 7, '4': 1, '5': 4, '10': 'frozenLatestSeq'},
    {
      '1': 'last_assistant_excerpt',
      '3': 8,
      '4': 1,
      '5': 9,
      '10': 'lastAssistantExcerpt'
    },
    {
      '1': 'frozen_tags',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionTagBinding',
      '10': 'frozenTags'
    },
    {
      '1': 'git_mounts',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArchiveGitMountSnapshot',
      '10': 'gitMounts'
    },
    {
      '1': 'archived_subsession_count',
      '3': 11,
      '4': 1,
      '5': 13,
      '10': 'archivedSubsessionCount'
    },
  ],
};

/// Descriptor for `SessionArchiveSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionArchiveSnapshotDescriptor = $convert.base64Decode(
    'ChZTZXNzaW9uQXJjaGl2ZVNuYXBzaG90Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb25JZB'
    'IoChBhcmNoaXZlZF91bml4X21zGAIgASgDUg5hcmNoaXZlZFVuaXhNcxIlCg5hcmNoaXZlX3Jl'
    'YXNvbhgDIAEoCVINYXJjaGl2ZVJlYXNvbhIhCgxmcm96ZW5fdGl0bGUYBCABKAlSC2Zyb3plbl'
    'RpdGxlEh0KCnR1cm5fY291bnQYBSABKA1SCXR1cm5Db3VudBIjCg1tZXNzYWdlX2NvdW50GAYg'
    'ASgNUgxtZXNzYWdlQ291bnQSKgoRZnJvemVuX2xhdGVzdF9zZXEYByABKARSD2Zyb3plbkxhdG'
    'VzdFNlcRI0ChZsYXN0X2Fzc2lzdGFudF9leGNlcnB0GAggASgJUhRsYXN0QXNzaXN0YW50RXhj'
    'ZXJwdBJCCgtmcm96ZW5fdGFncxgJIAMoCzIhLnZlcmRvci5jb3JlLnYxLlNlc3Npb25UYWdCaW'
    '5kaW5nUgpmcm96ZW5UYWdzEkYKCmdpdF9tb3VudHMYCiADKAsyJy52ZXJkb3IuY29yZS52MS5B'
    'cmNoaXZlR2l0TW91bnRTbmFwc2hvdFIJZ2l0TW91bnRzEjoKGWFyY2hpdmVkX3N1YnNlc3Npb2'
    '5fY291bnQYCyABKA1SF2FyY2hpdmVkU3Vic2Vzc2lvbkNvdW50');

@$core.Deprecated('Use archiveSessionRequestDescriptor instead')
const ArchiveSessionRequest$json = {
  '1': 'ArchiveSessionRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'force', '3': 2, '4': 1, '5': 8, '10': 'force'},
    {'1': 'reclaim_worktree', '3': 3, '4': 1, '5': 8, '10': 'reclaimWorktree'},
  ],
};

/// Descriptor for `ArchiveSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List archiveSessionRequestDescriptor = $convert.base64Decode(
    'ChVBcmNoaXZlU2Vzc2lvblJlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEh'
    'QKBWZvcmNlGAIgASgIUgVmb3JjZRIpChByZWNsYWltX3dvcmt0cmVlGAMgASgIUg9yZWNsYWlt'
    'V29ya3RyZWU=');

@$core.Deprecated('Use archiveSessionResponseDescriptor instead')
const ArchiveSessionResponse$json = {
  '1': 'ArchiveSessionResponse',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
    {
      '1': 'snapshot',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionArchiveSnapshot',
      '10': 'snapshot'
    },
    {
      '1': 'worktree_reclaimed',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'worktreeReclaimed'
    },
    {
      '1': 'archived_subsession_count',
      '3': 4,
      '4': 1,
      '5': 13,
      '10': 'archivedSubsessionCount'
    },
  ],
};

/// Descriptor for `ArchiveSessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List archiveSessionResponseDescriptor = $convert.base64Decode(
    'ChZBcmNoaXZlU2Vzc2lvblJlc3BvbnNlEjgKB3Nlc3Npb24YASABKAsyHi52ZXJkb3IuY29yZS'
    '52MS5TZXNzaW9uU3VtbWFyeVIHc2Vzc2lvbhJCCghzbmFwc2hvdBgCIAEoCzImLnZlcmRvci5j'
    'b3JlLnYxLlNlc3Npb25BcmNoaXZlU25hcHNob3RSCHNuYXBzaG90Ei0KEndvcmt0cmVlX3JlY2'
    'xhaW1lZBgDIAEoCFIRd29ya3RyZWVSZWNsYWltZWQSOgoZYXJjaGl2ZWRfc3Vic2Vzc2lvbl9j'
    'b3VudBgEIAEoDVIXYXJjaGl2ZWRTdWJzZXNzaW9uQ291bnQ=');

@$core.Deprecated('Use unarchiveSessionRequestDescriptor instead')
const UnarchiveSessionRequest$json = {
  '1': 'UnarchiveSessionRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {
      '1': 'recovery_mode',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveRecoveryMode',
      '10': 'recoveryMode'
    },
    {'1': 'target_branch', '3': 3, '4': 1, '5': 9, '10': 'targetBranch'},
  ],
};

/// Descriptor for `UnarchiveSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unarchiveSessionRequestDescriptor = $convert.base64Decode(
    'ChdVbmFyY2hpdmVTZXNzaW9uUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW9uSW'
    'QSSAoNcmVjb3ZlcnlfbW9kZRgCIAEoDjIjLnZlcmRvci5jb3JlLnYxLkFyY2hpdmVSZWNvdmVy'
    'eU1vZGVSDHJlY292ZXJ5TW9kZRIjCg10YXJnZXRfYnJhbmNoGAMgASgJUgx0YXJnZXRCcmFuY2'
    'g=');

@$core.Deprecated('Use unarchiveSessionResponseDescriptor instead')
const UnarchiveSessionResponse$json = {
  '1': 'UnarchiveSessionResponse',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
    {
      '1': 'applied_recovery_mode',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveRecoveryMode',
      '10': 'appliedRecoveryMode'
    },
    {
      '1': 'recovered_worktree_path',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'recoveredWorktreePath'
    },
    {'1': 'conflict_files', '3': 4, '4': 3, '5': 9, '10': 'conflictFiles'},
  ],
};

/// Descriptor for `UnarchiveSessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unarchiveSessionResponseDescriptor = $convert.base64Decode(
    'ChhVbmFyY2hpdmVTZXNzaW9uUmVzcG9uc2USOAoHc2Vzc2lvbhgBIAEoCzIeLnZlcmRvci5jb3'
    'JlLnYxLlNlc3Npb25TdW1tYXJ5UgdzZXNzaW9uElcKFWFwcGxpZWRfcmVjb3ZlcnlfbW9kZRgC'
    'IAEoDjIjLnZlcmRvci5jb3JlLnYxLkFyY2hpdmVSZWNvdmVyeU1vZGVSE2FwcGxpZWRSZWNvdm'
    'VyeU1vZGUSNgoXcmVjb3ZlcmVkX3dvcmt0cmVlX3BhdGgYAyABKAlSFXJlY292ZXJlZFdvcmt0'
    'cmVlUGF0aBIlCg5jb25mbGljdF9maWxlcxgEIAMoCVINY29uZmxpY3RGaWxlcw==');

@$core.Deprecated('Use getSessionArchiveSnapshotRequestDescriptor instead')
const GetSessionArchiveSnapshotRequest$json = {
  '1': 'GetSessionArchiveSnapshotRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'include_patches', '3': 2, '4': 1, '5': 8, '10': 'includePatches'},
    {'1': 'mount_key', '3': 3, '4': 1, '5': 9, '10': 'mountKey'},
  ],
};

/// Descriptor for `GetSessionArchiveSnapshotRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionArchiveSnapshotRequestDescriptor =
    $convert.base64Decode(
        'CiBHZXRTZXNzaW9uQXJjaGl2ZVNuYXBzaG90UmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUg'
        'lzZXNzaW9uSWQSJwoPaW5jbHVkZV9wYXRjaGVzGAIgASgIUg5pbmNsdWRlUGF0Y2hlcxIbCglt'
        'b3VudF9rZXkYAyABKAlSCG1vdW50S2V5');

@$core.Deprecated('Use getSessionArchiveSnapshotResponseDescriptor instead')
const GetSessionArchiveSnapshotResponse$json = {
  '1': 'GetSessionArchiveSnapshotResponse',
  '2': [
    {
      '1': 'snapshot',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionArchiveSnapshot',
      '10': 'snapshot'
    },
    {
      '1': 'committed_patches',
      '3': 2,
      '4': 3,
      '5': 11,
      '6':
          '.verdor.core.v1.GetSessionArchiveSnapshotResponse.CommittedPatchesEntry',
      '10': 'committedPatches'
    },
    {
      '1': 'uncommitted_patches',
      '3': 3,
      '4': 3,
      '5': 11,
      '6':
          '.verdor.core.v1.GetSessionArchiveSnapshotResponse.UncommittedPatchesEntry',
      '10': 'uncommittedPatches'
    },
    {
      '1': 'reclaim_supported',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'reclaimSupported'
    },
  ],
  '3': [
    GetSessionArchiveSnapshotResponse_CommittedPatchesEntry$json,
    GetSessionArchiveSnapshotResponse_UncommittedPatchesEntry$json
  ],
};

@$core.Deprecated('Use getSessionArchiveSnapshotResponseDescriptor instead')
const GetSessionArchiveSnapshotResponse_CommittedPatchesEntry$json = {
  '1': 'CommittedPatchesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

@$core.Deprecated('Use getSessionArchiveSnapshotResponseDescriptor instead')
const GetSessionArchiveSnapshotResponse_UncommittedPatchesEntry$json = {
  '1': 'UncommittedPatchesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `GetSessionArchiveSnapshotResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionArchiveSnapshotResponseDescriptor = $convert.base64Decode(
    'CiFHZXRTZXNzaW9uQXJjaGl2ZVNuYXBzaG90UmVzcG9uc2USQgoIc25hcHNob3QYASABKAsyJi'
    '52ZXJkb3IuY29yZS52MS5TZXNzaW9uQXJjaGl2ZVNuYXBzaG90UghzbmFwc2hvdBJ0ChFjb21t'
    'aXR0ZWRfcGF0Y2hlcxgCIAMoCzJHLnZlcmRvci5jb3JlLnYxLkdldFNlc3Npb25BcmNoaXZlU2'
    '5hcHNob3RSZXNwb25zZS5Db21taXR0ZWRQYXRjaGVzRW50cnlSEGNvbW1pdHRlZFBhdGNoZXMS'
    'egoTdW5jb21taXR0ZWRfcGF0Y2hlcxgDIAMoCzJJLnZlcmRvci5jb3JlLnYxLkdldFNlc3Npb2'
    '5BcmNoaXZlU25hcHNob3RSZXNwb25zZS5VbmNvbW1pdHRlZFBhdGNoZXNFbnRyeVISdW5jb21t'
    'aXR0ZWRQYXRjaGVzEisKEXJlY2xhaW1fc3VwcG9ydGVkGAQgASgIUhByZWNsYWltU3VwcG9ydG'
    'VkGkMKFUNvbW1pdHRlZFBhdGNoZXNFbnRyeRIQCgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgC'
    'IAEoCVIFdmFsdWU6AjgBGkUKF1VuY29tbWl0dGVkUGF0Y2hlc0VudHJ5EhAKA2tleRgBIAEoCV'
    'IDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use reclaimArchivedWorktreeRequestDescriptor instead')
const ReclaimArchivedWorktreeRequest$json = {
  '1': 'ReclaimArchivedWorktreeRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {
      '1': 'force_discard_skipped_large_files',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'forceDiscardSkippedLargeFiles'
    },
  ],
};

/// Descriptor for `ReclaimArchivedWorktreeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reclaimArchivedWorktreeRequestDescriptor =
    $convert.base64Decode(
        'Ch5SZWNsYWltQXJjaGl2ZWRXb3JrdHJlZVJlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2'
        'Vzc2lvbklkEkgKIWZvcmNlX2Rpc2NhcmRfc2tpcHBlZF9sYXJnZV9maWxlcxgCIAEoCFIdZm9y'
        'Y2VEaXNjYXJkU2tpcHBlZExhcmdlRmlsZXM=');

@$core.Deprecated('Use reclaimArchivedWorktreeResponseDescriptor instead')
const ReclaimArchivedWorktreeResponse$json = {
  '1': 'ReclaimArchivedWorktreeResponse',
  '2': [
    {'1': 'reclaimed', '3': 1, '4': 1, '5': 8, '10': 'reclaimed'},
    {
      '1': 'freed_worktree_count',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'freedWorktreeCount'
    },
    {
      '1': 'session',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'session'
    },
  ],
};

/// Descriptor for `ReclaimArchivedWorktreeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reclaimArchivedWorktreeResponseDescriptor =
    $convert.base64Decode(
        'Ch9SZWNsYWltQXJjaGl2ZWRXb3JrdHJlZVJlc3BvbnNlEhwKCXJlY2xhaW1lZBgBIAEoCFIJcm'
        'VjbGFpbWVkEjAKFGZyZWVkX3dvcmt0cmVlX2NvdW50GAIgASgEUhJmcmVlZFdvcmt0cmVlQ291'
        'bnQSOAoHc2Vzc2lvbhgDIAEoCzIeLnZlcmRvci5jb3JlLnYxLlNlc3Npb25TdW1tYXJ5UgdzZX'
        'NzaW9u');
