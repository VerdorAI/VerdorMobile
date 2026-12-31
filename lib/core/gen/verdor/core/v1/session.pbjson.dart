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

@$core.Deprecated('Use quickShellContinuationStateDescriptor instead')
const QuickShellContinuationState$json = {
  '1': 'QuickShellContinuationState',
  '2': [
    {'1': 'QUICK_SHELL_CONTINUATION_STATE_UNSPECIFIED', '2': 0},
    {'1': 'QUICK_SHELL_CONTINUATION_STATE_NONE', '2': 1},
    {'1': 'QUICK_SHELL_CONTINUATION_STATE_PENDING_EXIT', '2': 2},
    {'1': 'QUICK_SHELL_CONTINUATION_STATE_QUEUED', '2': 3},
    {'1': 'QUICK_SHELL_CONTINUATION_STATE_CONTINUED', '2': 4},
    {'1': 'QUICK_SHELL_CONTINUATION_STATE_CANCELLED', '2': 5},
  ],
};

/// Descriptor for `QuickShellContinuationState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List quickShellContinuationStateDescriptor = $convert.base64Decode(
    'ChtRdWlja1NoZWxsQ29udGludWF0aW9uU3RhdGUSLgoqUVVJQ0tfU0hFTExfQ09OVElOVUFUSU'
    '9OX1NUQVRFX1VOU1BFQ0lGSUVEEAASJwojUVVJQ0tfU0hFTExfQ09OVElOVUFUSU9OX1NUQVRF'
    'X05PTkUQARIvCitRVUlDS19TSEVMTF9DT05USU5VQVRJT05fU1RBVEVfUEVORElOR19FWElUEA'
    'ISKQolUVVJQ0tfU0hFTExfQ09OVElOVUFUSU9OX1NUQVRFX1FVRVVFRBADEiwKKFFVSUNLX1NI'
    'RUxMX0NPTlRJTlVBVElPTl9TVEFURV9DT05USU5VRUQQBBIsCihRVUlDS19TSEVMTF9DT05USU'
    '5VQVRJT05fU1RBVEVfQ0FOQ0VMTEVEEAU=');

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

@$core.Deprecated('Use sessionRecapStateDescriptor instead')
const SessionRecapState$json = {
  '1': 'SessionRecapState',
  '2': [
    {'1': 'SESSION_RECAP_STATE_UNSPECIFIED', '2': 0},
    {'1': 'SESSION_RECAP_STATE_IDLE', '2': 1},
    {'1': 'SESSION_RECAP_STATE_SCHEDULED', '2': 2},
    {'1': 'SESSION_RECAP_STATE_GENERATING', '2': 3},
    {'1': 'SESSION_RECAP_STATE_READY', '2': 4},
    {'1': 'SESSION_RECAP_STATE_FAILED', '2': 5},
  ],
};

/// Descriptor for `SessionRecapState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List sessionRecapStateDescriptor = $convert.base64Decode(
    'ChFTZXNzaW9uUmVjYXBTdGF0ZRIjCh9TRVNTSU9OX1JFQ0FQX1NUQVRFX1VOU1BFQ0lGSUVEEA'
    'ASHAoYU0VTU0lPTl9SRUNBUF9TVEFURV9JRExFEAESIQodU0VTU0lPTl9SRUNBUF9TVEFURV9T'
    'Q0hFRFVMRUQQAhIiCh5TRVNTSU9OX1JFQ0FQX1NUQVRFX0dFTkVSQVRJTkcQAxIdChlTRVNTSU'
    '9OX1JFQ0FQX1NUQVRFX1JFQURZEAQSHgoaU0VTU0lPTl9SRUNBUF9TVEFURV9GQUlMRUQQBQ==');

@$core.Deprecated('Use harnessRuntimeStateDescriptor instead')
const HarnessRuntimeState$json = {
  '1': 'HarnessRuntimeState',
  '2': [
    {'1': 'HARNESS_RUNTIME_STATE_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_RUNTIME_STATE_DORMANT', '2': 1},
    {'1': 'HARNESS_RUNTIME_STATE_WAKING', '2': 2},
    {'1': 'HARNESS_RUNTIME_STATE_ACTIVE', '2': 3},
    {'1': 'HARNESS_RUNTIME_STATE_REOPENING', '2': 4},
  ],
};

/// Descriptor for `HarnessRuntimeState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessRuntimeStateDescriptor = $convert.base64Decode(
    'ChNIYXJuZXNzUnVudGltZVN0YXRlEiUKIUhBUk5FU1NfUlVOVElNRV9TVEFURV9VTlNQRUNJRk'
    'lFRBAAEiEKHUhBUk5FU1NfUlVOVElNRV9TVEFURV9ET1JNQU5UEAESIAocSEFSTkVTU19SVU5U'
    'SU1FX1NUQVRFX1dBS0lORxACEiAKHEhBUk5FU1NfUlVOVElNRV9TVEFURV9BQ1RJVkUQAxIjCh'
    '9IQVJORVNTX1JVTlRJTUVfU1RBVEVfUkVPUEVOSU5HEAQ=');

@$core.Deprecated('Use planKindDescriptor instead')
const PlanKind$json = {
  '1': 'PlanKind',
  '2': [
    {'1': 'PLAN_KIND_UNSPECIFIED', '2': 0},
    {'1': 'PLAN_KIND_CHECKLIST', '2': 1},
    {'1': 'PLAN_KIND_MARKDOWN', '2': 2},
  ],
};

/// Descriptor for `PlanKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List planKindDescriptor = $convert.base64Decode(
    'CghQbGFuS2luZBIZChVQTEFOX0tJTkRfVU5TUEVDSUZJRUQQABIXChNQTEFOX0tJTkRfQ0hFQ0'
    'tMSVNUEAESFgoSUExBTl9LSU5EX01BUktET1dOEAI=');

@$core.Deprecated('Use planEntryStatusDescriptor instead')
const PlanEntryStatus$json = {
  '1': 'PlanEntryStatus',
  '2': [
    {'1': 'PLAN_ENTRY_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'PLAN_ENTRY_STATUS_PENDING', '2': 1},
    {'1': 'PLAN_ENTRY_STATUS_IN_PROGRESS', '2': 2},
    {'1': 'PLAN_ENTRY_STATUS_COMPLETED', '2': 3},
    {'1': 'PLAN_ENTRY_STATUS_SKIPPED', '2': 4},
    {'1': 'PLAN_ENTRY_STATUS_FAILED', '2': 5},
  ],
};

/// Descriptor for `PlanEntryStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List planEntryStatusDescriptor = $convert.base64Decode(
    'Cg9QbGFuRW50cnlTdGF0dXMSIQodUExBTl9FTlRSWV9TVEFUVVNfVU5TUEVDSUZJRUQQABIdCh'
    'lQTEFOX0VOVFJZX1NUQVRVU19QRU5ESU5HEAESIQodUExBTl9FTlRSWV9TVEFUVVNfSU5fUFJP'
    'R1JFU1MQAhIfChtQTEFOX0VOVFJZX1NUQVRVU19DT01QTEVURUQQAxIdChlQTEFOX0VOVFJZX1'
    'NUQVRVU19TS0lQUEVEEAQSHAoYUExBTl9FTlRSWV9TVEFUVVNfRkFJTEVEEAU=');

@$core.Deprecated('Use approvalExecutionStateDescriptor instead')
const ApprovalExecutionState$json = {
  '1': 'ApprovalExecutionState',
  '2': [
    {'1': 'APPROVAL_EXECUTION_STATE_UNSPECIFIED', '2': 0},
    {'1': 'APPROVAL_EXECUTION_STATE_NOT_REQUIRED', '2': 1},
    {'1': 'APPROVAL_EXECUTION_STATE_PENDING', '2': 2},
    {'1': 'APPROVAL_EXECUTION_STATE_RUNNING', '2': 3},
    {'1': 'APPROVAL_EXECUTION_STATE_SUCCEEDED', '2': 4},
    {'1': 'APPROVAL_EXECUTION_STATE_FAILED', '2': 5},
  ],
};

/// Descriptor for `ApprovalExecutionState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List approvalExecutionStateDescriptor = $convert.base64Decode(
    'ChZBcHByb3ZhbEV4ZWN1dGlvblN0YXRlEigKJEFQUFJPVkFMX0VYRUNVVElPTl9TVEFURV9VTl'
    'NQRUNJRklFRBAAEikKJUFQUFJPVkFMX0VYRUNVVElPTl9TVEFURV9OT1RfUkVRVUlSRUQQARIk'
    'CiBBUFBST1ZBTF9FWEVDVVRJT05fU1RBVEVfUEVORElORxACEiQKIEFQUFJPVkFMX0VYRUNVVE'
    'lPTl9TVEFURV9SVU5OSU5HEAMSJgoiQVBQUk9WQUxfRVhFQ1VUSU9OX1NUQVRFX1NVQ0NFRURF'
    'RBAEEiMKH0FQUFJPVkFMX0VYRUNVVElPTl9TVEFURV9GQUlMRUQQBQ==');

@$core.Deprecated('Use contextCategoryDescriptor instead')
const ContextCategory$json = {
  '1': 'ContextCategory',
  '2': [
    {'1': 'CONTEXT_CATEGORY_UNSPECIFIED', '2': 0},
    {'1': 'CONTEXT_CATEGORY_SYSTEM_INSTRUCTIONS', '2': 1},
    {'1': 'CONTEXT_CATEGORY_SKILLS', '2': 2},
    {'1': 'CONTEXT_CATEGORY_TOOLS_AND_MCP', '2': 3},
    {'1': 'CONTEXT_CATEGORY_CONVERSATION', '2': 4},
    {'1': 'CONTEXT_CATEGORY_TOOL_ACTIVITY', '2': 5},
    {'1': 'CONTEXT_CATEGORY_HOST_AND_OTHER', '2': 6},
  ],
};

/// Descriptor for `ContextCategory`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List contextCategoryDescriptor = $convert.base64Decode(
    'Cg9Db250ZXh0Q2F0ZWdvcnkSIAocQ09OVEVYVF9DQVRFR09SWV9VTlNQRUNJRklFRBAAEigKJE'
    'NPTlRFWFRfQ0FURUdPUllfU1lTVEVNX0lOU1RSVUNUSU9OUxABEhsKF0NPTlRFWFRfQ0FURUdP'
    'UllfU0tJTExTEAISIgoeQ09OVEVYVF9DQVRFR09SWV9UT09MU19BTkRfTUNQEAMSIQodQ09OVE'
    'VYVF9DQVRFR09SWV9DT05WRVJTQVRJT04QBBIiCh5DT05URVhUX0NBVEVHT1JZX1RPT0xfQUNU'
    'SVZJVFkQBRIjCh9DT05URVhUX0NBVEVHT1JZX0hPU1RfQU5EX09USEVSEAY=');

@$core.Deprecated('Use contextBreakdownModeDescriptor instead')
const ContextBreakdownMode$json = {
  '1': 'ContextBreakdownMode',
  '2': [
    {'1': 'CONTEXT_BREAKDOWN_MODE_UNSPECIFIED', '2': 0},
    {'1': 'CONTEXT_BREAKDOWN_MODE_HYBRID_ANCHORED', '2': 1},
    {'1': 'CONTEXT_BREAKDOWN_MODE_TRANSPARENT_CALIBRATED', '2': 2},
    {'1': 'CONTEXT_BREAKDOWN_MODE_ESTIMATED_ONLY', '2': 3},
    {'1': 'CONTEXT_BREAKDOWN_MODE_SCALED_TO_TOTAL', '2': 4},
  ],
};

/// Descriptor for `ContextBreakdownMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List contextBreakdownModeDescriptor = $convert.base64Decode(
    'ChRDb250ZXh0QnJlYWtkb3duTW9kZRImCiJDT05URVhUX0JSRUFLRE9XTl9NT0RFX1VOU1BFQ0'
    'lGSUVEEAASKgomQ09OVEVYVF9CUkVBS0RPV05fTU9ERV9IWUJSSURfQU5DSE9SRUQQARIxCi1D'
    'T05URVhUX0JSRUFLRE9XTl9NT0RFX1RSQU5TUEFSRU5UX0NBTElCUkFURUQQAhIpCiVDT05URV'
    'hUX0JSRUFLRE9XTl9NT0RFX0VTVElNQVRFRF9PTkxZEAMSKgomQ09OVEVYVF9CUkVBS0RPV05f'
    'TU9ERV9TQ0FMRURfVE9fVE9UQUwQBA==');

@$core.Deprecated('Use toolSchemaLoadModeDescriptor instead')
const ToolSchemaLoadMode$json = {
  '1': 'ToolSchemaLoadMode',
  '2': [
    {'1': 'TOOL_SCHEMA_LOAD_MODE_UNSPECIFIED', '2': 0},
    {'1': 'TOOL_SCHEMA_LOAD_MODE_EAGER', '2': 1},
    {'1': 'TOOL_SCHEMA_LOAD_MODE_LAZY', '2': 2},
  ],
};

/// Descriptor for `ToolSchemaLoadMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List toolSchemaLoadModeDescriptor = $convert.base64Decode(
    'ChJUb29sU2NoZW1hTG9hZE1vZGUSJQohVE9PTF9TQ0hFTUFfTE9BRF9NT0RFX1VOU1BFQ0lGSU'
    'VEEAASHwobVE9PTF9TQ0hFTUFfTE9BRF9NT0RFX0VBR0VSEAESHgoaVE9PTF9TQ0hFTUFfTE9B'
    'RF9NT0RFX0xBWlkQAg==');

@$core.Deprecated('Use deliveryIntentDescriptor instead')
const DeliveryIntent$json = {
  '1': 'DeliveryIntent',
  '2': [
    {'1': 'DELIVERY_INTENT_UNSPECIFIED', '2': 0},
    {'1': 'DELIVERY_INTENT_AUTO', '2': 1},
    {'1': 'DELIVERY_INTENT_ENQUEUE', '2': 2},
    {'1': 'DELIVERY_INTENT_INSERT', '2': 3},
    {'1': 'DELIVERY_INTENT_SEND_NOW', '2': 4},
    {'1': 'DELIVERY_INTENT_REPLY', '2': 5},
  ],
};

/// Descriptor for `DeliveryIntent`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List deliveryIntentDescriptor = $convert.base64Decode(
    'Cg5EZWxpdmVyeUludGVudBIfChtERUxJVkVSWV9JTlRFTlRfVU5TUEVDSUZJRUQQABIYChRERU'
    'xJVkVSWV9JTlRFTlRfQVVUTxABEhsKF0RFTElWRVJZX0lOVEVOVF9FTlFVRVVFEAISGgoWREVM'
    'SVZFUllfSU5URU5UX0lOU0VSVBADEhwKGERFTElWRVJZX0lOVEVOVF9TRU5EX05PVxAEEhkKFU'
    'RFTElWRVJZX0lOVEVOVF9SRVBMWRAF');

@$core.Deprecated('Use deliveryDispositionDescriptor instead')
const DeliveryDisposition$json = {
  '1': 'DeliveryDisposition',
  '2': [
    {'1': 'DELIVERY_DISPOSITION_UNSPECIFIED', '2': 0},
    {'1': 'DELIVERY_DISPOSITION_STARTED', '2': 1},
    {'1': 'DELIVERY_DISPOSITION_QUEUED', '2': 2},
    {'1': 'DELIVERY_DISPOSITION_STEERING', '2': 3},
    {'1': 'DELIVERY_DISPOSITION_WAITING_BOUNDARY', '2': 4},
    {'1': 'DELIVERY_DISPOSITION_INTERRUPTING', '2': 5},
    {'1': 'DELIVERY_DISPOSITION_WAITING_APPROVAL', '2': 6},
  ],
};

/// Descriptor for `DeliveryDisposition`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List deliveryDispositionDescriptor = $convert.base64Decode(
    'ChNEZWxpdmVyeURpc3Bvc2l0aW9uEiQKIERFTElWRVJZX0RJU1BPU0lUSU9OX1VOU1BFQ0lGSU'
    'VEEAASIAocREVMSVZFUllfRElTUE9TSVRJT05fU1RBUlRFRBABEh8KG0RFTElWRVJZX0RJU1BP'
    'U0lUSU9OX1FVRVVFRBACEiEKHURFTElWRVJZX0RJU1BPU0lUSU9OX1NURUVSSU5HEAMSKQolRE'
    'VMSVZFUllfRElTUE9TSVRJT05fV0FJVElOR19CT1VOREFSWRAEEiUKIURFTElWRVJZX0RJU1BP'
    'U0lUSU9OX0lOVEVSUlVQVElORxAFEikKJURFTElWRVJZX0RJU1BPU0lUSU9OX1dBSVRJTkdfQV'
    'BQUk9WQUwQBg==');

@$core.Deprecated('Use commandOperationStateDescriptor instead')
const CommandOperationState$json = {
  '1': 'CommandOperationState',
  '2': [
    {'1': 'COMMAND_OPERATION_STATE_UNSPECIFIED', '2': 0},
    {'1': 'COMMAND_OPERATION_STATE_PENDING', '2': 1},
    {'1': 'COMMAND_OPERATION_STATE_RUNNING', '2': 2},
    {'1': 'COMMAND_OPERATION_STATE_COMPLETED', '2': 3},
    {'1': 'COMMAND_OPERATION_STATE_FAILED', '2': 4},
    {'1': 'COMMAND_OPERATION_STATE_REJECTED', '2': 5},
    {'1': 'COMMAND_OPERATION_STATE_UNKNOWN', '2': 6},
  ],
};

/// Descriptor for `CommandOperationState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commandOperationStateDescriptor = $convert.base64Decode(
    'ChVDb21tYW5kT3BlcmF0aW9uU3RhdGUSJwojQ09NTUFORF9PUEVSQVRJT05fU1RBVEVfVU5TUE'
    'VDSUZJRUQQABIjCh9DT01NQU5EX09QRVJBVElPTl9TVEFURV9QRU5ESU5HEAESIwofQ09NTUFO'
    'RF9PUEVSQVRJT05fU1RBVEVfUlVOTklORxACEiUKIUNPTU1BTkRfT1BFUkFUSU9OX1NUQVRFX0'
    'NPTVBMRVRFRBADEiIKHkNPTU1BTkRfT1BFUkFUSU9OX1NUQVRFX0ZBSUxFRBAEEiQKIENPTU1B'
    'TkRfT1BFUkFUSU9OX1NUQVRFX1JFSkVDVEVEEAUSIwofQ09NTUFORF9PUEVSQVRJT05fU1RBVE'
    'VfVU5LTk9XThAG');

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

@$core.Deprecated('Use archiveRiskLevelDescriptor instead')
const ArchiveRiskLevel$json = {
  '1': 'ArchiveRiskLevel',
  '2': [
    {'1': 'ARCHIVE_RISK_LEVEL_UNSPECIFIED', '2': 0},
    {'1': 'ARCHIVE_RISK_LEVEL_SAFE', '2': 1},
    {'1': 'ARCHIVE_RISK_LEVEL_NOTICE', '2': 2},
    {'1': 'ARCHIVE_RISK_LEVEL_WARNING', '2': 3},
    {'1': 'ARCHIVE_RISK_LEVEL_DANGER', '2': 4},
  ],
};

/// Descriptor for `ArchiveRiskLevel`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List archiveRiskLevelDescriptor = $convert.base64Decode(
    'ChBBcmNoaXZlUmlza0xldmVsEiIKHkFSQ0hJVkVfUklTS19MRVZFTF9VTlNQRUNJRklFRBAAEh'
    'sKF0FSQ0hJVkVfUklTS19MRVZFTF9TQUZFEAESHQoZQVJDSElWRV9SSVNLX0xFVkVMX05PVElD'
    'RRACEh4KGkFSQ0hJVkVfUklTS19MRVZFTF9XQVJOSU5HEAMSHQoZQVJDSElWRV9SSVNLX0xFVk'
    'VMX0RBTkdFUhAE');

@$core.Deprecated('Use archiveWorktreeActionDescriptor instead')
const ArchiveWorktreeAction$json = {
  '1': 'ArchiveWorktreeAction',
  '2': [
    {'1': 'ARCHIVE_WORKTREE_ACTION_UNSPECIFIED', '2': 0},
    {'1': 'ARCHIVE_WORKTREE_ACTION_SNAPSHOT_AND_REMOVE', '2': 1},
    {'1': 'ARCHIVE_WORKTREE_ACTION_KEEP_WORKTREE', '2': 2},
    {'1': 'ARCHIVE_WORKTREE_ACTION_FORCE_REMOVE_WITHOUT_SNAPSHOT', '2': 3},
  ],
};

/// Descriptor for `ArchiveWorktreeAction`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List archiveWorktreeActionDescriptor = $convert.base64Decode(
    'ChVBcmNoaXZlV29ya3RyZWVBY3Rpb24SJwojQVJDSElWRV9XT1JLVFJFRV9BQ1RJT05fVU5TUE'
    'VDSUZJRUQQABIvCitBUkNISVZFX1dPUktUUkVFX0FDVElPTl9TTkFQU0hPVF9BTkRfUkVNT1ZF'
    'EAESKQolQVJDSElWRV9XT1JLVFJFRV9BQ1RJT05fS0VFUF9XT1JLVFJFRRACEjkKNUFSQ0hJVk'
    'VfV09SS1RSRUVfQUNUSU9OX0ZPUkNFX1JFTU9WRV9XSVRIT1VUX1NOQVBTSE9UEAM=');

@$core.Deprecated('Use archiveWorktreeStateDescriptor instead')
const ArchiveWorktreeState$json = {
  '1': 'ArchiveWorktreeState',
  '2': [
    {'1': 'ARCHIVE_WORKTREE_STATE_UNSPECIFIED', '2': 0},
    {'1': 'ARCHIVE_WORKTREE_STATE_PRESENT', '2': 1},
    {'1': 'ARCHIVE_WORKTREE_STATE_RECLAIMED', '2': 2},
    {'1': 'ARCHIVE_WORKTREE_STATE_REMOVED_WITHOUT_SNAPSHOT', '2': 3},
    {'1': 'ARCHIVE_WORKTREE_STATE_SNAPSHOT_EXPIRED', '2': 4},
  ],
};

/// Descriptor for `ArchiveWorktreeState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List archiveWorktreeStateDescriptor = $convert.base64Decode(
    'ChRBcmNoaXZlV29ya3RyZWVTdGF0ZRImCiJBUkNISVZFX1dPUktUUkVFX1NUQVRFX1VOU1BFQ0'
    'lGSUVEEAASIgoeQVJDSElWRV9XT1JLVFJFRV9TVEFURV9QUkVTRU5UEAESJAogQVJDSElWRV9X'
    'T1JLVFJFRV9TVEFURV9SRUNMQUlNRUQQAhIzCi9BUkNISVZFX1dPUktUUkVFX1NUQVRFX1JFTU'
    '9WRURfV0lUSE9VVF9TTkFQU0hPVBADEisKJ0FSQ0hJVkVfV09SS1RSRUVfU1RBVEVfU05BUFNI'
    'T1RfRVhQSVJFRBAE');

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

@$core.Deprecated('Use continuationModeDescriptor instead')
const ContinuationMode$json = {
  '1': 'ContinuationMode',
  '2': [
    {'1': 'CONTINUATION_MODE_UNSPECIFIED', '2': 0},
    {'1': 'CONTINUATION_MODE_FULL_TRANSCRIPT', '2': 1},
    {'1': 'CONTINUATION_MODE_SUMMARY', '2': 2},
  ],
};

/// Descriptor for `ContinuationMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List continuationModeDescriptor = $convert.base64Decode(
    'ChBDb250aW51YXRpb25Nb2RlEiEKHUNPTlRJTlVBVElPTl9NT0RFX1VOU1BFQ0lGSUVEEAASJQ'
    'ohQ09OVElOVUFUSU9OX01PREVfRlVMTF9UUkFOU0NSSVBUEAESHQoZQ09OVElOVUFUSU9OX01P'
    'REVfU1VNTUFSWRAC');

@$core.Deprecated('Use continuationReasonDescriptor instead')
const ContinuationReason$json = {
  '1': 'ContinuationReason',
  '2': [
    {'1': 'CONTINUATION_REASON_UNSPECIFIED', '2': 0},
    {'1': 'CONTINUATION_REASON_CROSS_PROVIDER', '2': 1},
    {'1': 'CONTINUATION_REASON_RECIPIENT_CHANGED', '2': 2},
    {'1': 'CONTINUATION_REASON_CONTEXT_RESET_REQUIRED', '2': 3},
  ],
};

/// Descriptor for `ContinuationReason`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List continuationReasonDescriptor = $convert.base64Decode(
    'ChJDb250aW51YXRpb25SZWFzb24SIwofQ09OVElOVUFUSU9OX1JFQVNPTl9VTlNQRUNJRklFRB'
    'AAEiYKIkNPTlRJTlVBVElPTl9SRUFTT05fQ1JPU1NfUFJPVklERVIQARIpCiVDT05USU5VQVRJ'
    'T05fUkVBU09OX1JFQ0lQSUVOVF9DSEFOR0VEEAISLgoqQ09OVElOVUFUSU9OX1JFQVNPTl9DT0'
    '5URVhUX1JFU0VUX1JFUVVJUkVEEAM=');

@$core.Deprecated('Use continuationPhaseDescriptor instead')
const ContinuationPhase$json = {
  '1': 'ContinuationPhase',
  '2': [
    {'1': 'CONTINUATION_PHASE_UNSPECIFIED', '2': 0},
    {'1': 'CONTINUATION_PHASE_PREPARING', '2': 1},
    {'1': 'CONTINUATION_PHASE_OPENING_TARGET', '2': 2},
    {'1': 'CONTINUATION_PHASE_DISPATCHING', '2': 3},
    {'1': 'CONTINUATION_PHASE_COMMITTED', '2': 4},
    {'1': 'CONTINUATION_PHASE_FAILED', '2': 5},
    {'1': 'CONTINUATION_PHASE_CANCELLED', '2': 6},
    {'1': 'CONTINUATION_PHASE_RECONCILE_REQUIRED', '2': 7},
  ],
};

/// Descriptor for `ContinuationPhase`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List continuationPhaseDescriptor = $convert.base64Decode(
    'ChFDb250aW51YXRpb25QaGFzZRIiCh5DT05USU5VQVRJT05fUEhBU0VfVU5TUEVDSUZJRUQQAB'
    'IgChxDT05USU5VQVRJT05fUEhBU0VfUFJFUEFSSU5HEAESJQohQ09OVElOVUFUSU9OX1BIQVNF'
    'X09QRU5JTkdfVEFSR0VUEAISIgoeQ09OVElOVUFUSU9OX1BIQVNFX0RJU1BBVENISU5HEAMSIA'
    'ocQ09OVElOVUFUSU9OX1BIQVNFX0NPTU1JVFRFRBAEEh0KGUNPTlRJTlVBVElPTl9QSEFTRV9G'
    'QUlMRUQQBRIgChxDT05USU5VQVRJT05fUEhBU0VfQ0FOQ0VMTEVEEAYSKQolQ09OVElOVUFUSU'
    '9OX1BIQVNFX1JFQ09OQ0lMRV9SRVFVSVJFRBAH');

@$core.Deprecated('Use continuationErrorCodeDescriptor instead')
const ContinuationErrorCode$json = {
  '1': 'ContinuationErrorCode',
  '2': [
    {'1': 'CONTINUATION_ERROR_CODE_UNSPECIFIED', '2': 0},
    {'1': 'CONTINUATION_ERROR_CODE_SESSION_BUSY', '2': 1},
    {'1': 'CONTINUATION_ERROR_CODE_QUEUE_NON_EMPTY', '2': 2},
    {'1': 'CONTINUATION_ERROR_CODE_CONTROL_MODE_BLOCKED', '2': 3},
    {'1': 'CONTINUATION_ERROR_CODE_UNSUPPORTED_DRIVER', '2': 4},
    {'1': 'CONTINUATION_ERROR_CODE_AUTH_REQUIRED', '2': 5},
    {'1': 'CONTINUATION_ERROR_CODE_MODEL_UNAVAILABLE', '2': 6},
    {'1': 'CONTINUATION_ERROR_CODE_BUDGET_EXCEEDED', '2': 7},
    {'1': 'CONTINUATION_ERROR_CODE_HISTORY_DRIFT', '2': 8},
    {'1': 'CONTINUATION_ERROR_CODE_PREVIEW_EXPIRED', '2': 9},
    {'1': 'CONTINUATION_ERROR_CODE_SUMMARY_UNCONFIGURED', '2': 10},
    {'1': 'CONTINUATION_ERROR_CODE_SUMMARY_DRIFT', '2': 11},
    {'1': 'CONTINUATION_ERROR_CODE_SUMMARY_FAILED', '2': 12},
    {'1': 'CONTINUATION_ERROR_CODE_RECONCILE_PENDING', '2': 13},
    {'1': 'CONTINUATION_ERROR_CODE_IDEMPOTENCY_CONFLICT', '2': 14},
  ],
};

/// Descriptor for `ContinuationErrorCode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List continuationErrorCodeDescriptor = $convert.base64Decode(
    'ChVDb250aW51YXRpb25FcnJvckNvZGUSJwojQ09OVElOVUFUSU9OX0VSUk9SX0NPREVfVU5TUE'
    'VDSUZJRUQQABIoCiRDT05USU5VQVRJT05fRVJST1JfQ09ERV9TRVNTSU9OX0JVU1kQARIrCidD'
    'T05USU5VQVRJT05fRVJST1JfQ09ERV9RVUVVRV9OT05fRU1QVFkQAhIwCixDT05USU5VQVRJT0'
    '5fRVJST1JfQ09ERV9DT05UUk9MX01PREVfQkxPQ0tFRBADEi4KKkNPTlRJTlVBVElPTl9FUlJP'
    'Ul9DT0RFX1VOU1VQUE9SVEVEX0RSSVZFUhAEEikKJUNPTlRJTlVBVElPTl9FUlJPUl9DT0RFX0'
    'FVVEhfUkVRVUlSRUQQBRItCilDT05USU5VQVRJT05fRVJST1JfQ09ERV9NT0RFTF9VTkFWQUlM'
    'QUJMRRAGEisKJ0NPTlRJTlVBVElPTl9FUlJPUl9DT0RFX0JVREdFVF9FWENFRURFRBAHEikKJU'
    'NPTlRJTlVBVElPTl9FUlJPUl9DT0RFX0hJU1RPUllfRFJJRlQQCBIrCidDT05USU5VQVRJT05f'
    'RVJST1JfQ09ERV9QUkVWSUVXX0VYUElSRUQQCRIwCixDT05USU5VQVRJT05fRVJST1JfQ09ERV'
    '9TVU1NQVJZX1VOQ09ORklHVVJFRBAKEikKJUNPTlRJTlVBVElPTl9FUlJPUl9DT0RFX1NVTU1B'
    'UllfRFJJRlQQCxIqCiZDT05USU5VQVRJT05fRVJST1JfQ09ERV9TVU1NQVJZX0ZBSUxFRBAMEi'
    '0KKUNPTlRJTlVBVElPTl9FUlJPUl9DT0RFX1JFQ09OQ0lMRV9QRU5ESU5HEA0SMAosQ09OVElO'
    'VUFUSU9OX0VSUk9SX0NPREVfSURFTVBPVEVOQ1lfQ09ORkxJQ1QQDg==');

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
    {
      '1': 'tool_meta',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolInvocationMeta',
      '10': 'toolMeta'
    },
  ],
};

/// Descriptor for `ToolUseContentBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolUseContentBlockDescriptor = $convert.base64Decode(
    'ChNUb29sVXNlQ29udGVudEJsb2NrEiAKDHRvb2xfY2FsbF9pZBgBIAEoCVIKdG9vbENhbGxJZB'
    'IbCgl0b29sX25hbWUYAiABKAlSCHRvb2xOYW1lEh0KCmlucHV0X2pzb24YAyABKAlSCWlucHV0'
    'SnNvbhI/Cgl0b29sX21ldGEYBCABKAsyIi52ZXJkb3IuY29yZS52MS5Ub29sSW52b2NhdGlvbk'
    '1ldGFSCHRvb2xNZXRh');

@$core.Deprecated('Use toolResultContentBlockDescriptor instead')
const ToolResultContentBlock$json = {
  '1': 'ToolResultContentBlock',
  '2': [
    {'1': 'tool_call_id', '3': 1, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 2, '4': 1, '5': 9, '10': 'toolName'},
    {'1': 'output', '3': 3, '4': 1, '5': 9, '10': 'output'},
    {'1': 'is_error', '3': 4, '4': 1, '5': 8, '10': 'isError'},
    {
      '1': 'tool_meta',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolInvocationMeta',
      '10': 'toolMeta'
    },
  ],
};

/// Descriptor for `ToolResultContentBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolResultContentBlockDescriptor = $convert.base64Decode(
    'ChZUb29sUmVzdWx0Q29udGVudEJsb2NrEiAKDHRvb2xfY2FsbF9pZBgBIAEoCVIKdG9vbENhbG'
    'xJZBIbCgl0b29sX25hbWUYAiABKAlSCHRvb2xOYW1lEhYKBm91dHB1dBgDIAEoCVIGb3V0cHV0'
    'EhkKCGlzX2Vycm9yGAQgASgIUgdpc0Vycm9yEj8KCXRvb2xfbWV0YRgFIAEoCzIiLnZlcmRvci'
    '5jb3JlLnYxLlRvb2xJbnZvY2F0aW9uTWV0YVIIdG9vbE1ldGE=');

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

@$core.Deprecated('Use quickShellContentBlockDescriptor instead')
const QuickShellContentBlock$json = {
  '1': 'QuickShellContentBlock',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'command', '3': 2, '4': 1, '5': 9, '10': 'command'},
    {'1': 'working_dir', '3': 3, '4': 1, '5': 9, '10': 'workingDir'},
    {'1': 'shell_hint', '3': 4, '4': 1, '5': 9, '10': 'shellHint'},
    {
      '1': 'source',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.QuickShellSource',
      '10': 'source'
    },
    {
      '1': 'status',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskStatus',
      '10': 'status'
    },
    {'1': 'exit_code', '3': 7, '4': 1, '5': 5, '10': 'exitCode'},
    {'1': 'has_exit_code', '3': 8, '4': 1, '5': 8, '10': 'hasExitCode'},
    {'1': 'duration_ms', '3': 9, '4': 1, '5': 3, '10': 'durationMs'},
    {'1': 'output_preview', '3': 10, '4': 1, '5': 9, '10': 'outputPreview'},
    {'1': 'output_truncated', '3': 11, '4': 1, '5': 8, '10': 'outputTruncated'},
    {'1': 'total_lines', '3': 12, '4': 1, '5': 13, '10': 'totalLines'},
    {'1': 'total_bytes', '3': 13, '4': 1, '5': 4, '10': 'totalBytes'},
    {'1': 'raw_log_rolled', '3': 14, '4': 1, '5': 8, '10': 'rawLogRolled'},
    {'1': 'binary_omitted', '3': 15, '4': 1, '5': 8, '10': 'binaryOmitted'},
    {
      '1': 'transcript_available',
      '3': 16,
      '4': 1,
      '5': 8,
      '10': 'transcriptAvailable'
    },
    {
      '1': 'detected_local_url',
      '3': 17,
      '4': 1,
      '5': 9,
      '10': 'detectedLocalUrl'
    },
    {
      '1': 'detached_to_background',
      '3': 18,
      '4': 1,
      '5': 8,
      '10': 'detachedToBackground'
    },
    {
      '1': 'continuation_state',
      '3': 19,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.QuickShellContinuationState',
      '10': 'continuationState'
    },
    {
      '1': 'continuation_turn_id',
      '3': 20,
      '4': 1,
      '5': 9,
      '10': 'continuationTurnId'
    },
    {'1': 'user_note', '3': 21, '4': 1, '5': 9, '10': 'userNote'},
  ],
};

/// Descriptor for `QuickShellContentBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List quickShellContentBlockDescriptor = $convert.base64Decode(
    'ChZRdWlja1NoZWxsQ29udGVudEJsb2NrEhcKB3Rhc2tfaWQYASABKAlSBnRhc2tJZBIYCgdjb2'
    '1tYW5kGAIgASgJUgdjb21tYW5kEh8KC3dvcmtpbmdfZGlyGAMgASgJUgp3b3JraW5nRGlyEh0K'
    'CnNoZWxsX2hpbnQYBCABKAlSCXNoZWxsSGludBI4CgZzb3VyY2UYBSABKA4yIC52ZXJkb3IuY2'
    '9yZS52MS5RdWlja1NoZWxsU291cmNlUgZzb3VyY2USMgoGc3RhdHVzGAYgASgOMhoudmVyZG9y'
    'LmNvcmUudjEuVGFza1N0YXR1c1IGc3RhdHVzEhsKCWV4aXRfY29kZRgHIAEoBVIIZXhpdENvZG'
    'USIgoNaGFzX2V4aXRfY29kZRgIIAEoCFILaGFzRXhpdENvZGUSHwoLZHVyYXRpb25fbXMYCSAB'
    'KANSCmR1cmF0aW9uTXMSJQoOb3V0cHV0X3ByZXZpZXcYCiABKAlSDW91dHB1dFByZXZpZXcSKQ'
    'oQb3V0cHV0X3RydW5jYXRlZBgLIAEoCFIPb3V0cHV0VHJ1bmNhdGVkEh8KC3RvdGFsX2xpbmVz'
    'GAwgASgNUgp0b3RhbExpbmVzEh8KC3RvdGFsX2J5dGVzGA0gASgEUgp0b3RhbEJ5dGVzEiQKDn'
    'Jhd19sb2dfcm9sbGVkGA4gASgIUgxyYXdMb2dSb2xsZWQSJQoOYmluYXJ5X29taXR0ZWQYDyAB'
    'KAhSDWJpbmFyeU9taXR0ZWQSMQoUdHJhbnNjcmlwdF9hdmFpbGFibGUYECABKAhSE3RyYW5zY3'
    'JpcHRBdmFpbGFibGUSLAoSZGV0ZWN0ZWRfbG9jYWxfdXJsGBEgASgJUhBkZXRlY3RlZExvY2Fs'
    'VXJsEjQKFmRldGFjaGVkX3RvX2JhY2tncm91bmQYEiABKAhSFGRldGFjaGVkVG9CYWNrZ3JvdW'
    '5kEloKEmNvbnRpbnVhdGlvbl9zdGF0ZRgTIAEoDjIrLnZlcmRvci5jb3JlLnYxLlF1aWNrU2hl'
    'bGxDb250aW51YXRpb25TdGF0ZVIRY29udGludWF0aW9uU3RhdGUSMAoUY29udGludWF0aW9uX3'
    'R1cm5faWQYFCABKAlSEmNvbnRpbnVhdGlvblR1cm5JZBIbCgl1c2VyX25vdGUYFSABKAlSCHVz'
    'ZXJOb3Rl');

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
    {
      '1': 'quick_shell',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.QuickShellContentBlock',
      '9': 0,
      '10': 'quickShell'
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
    'dEJsb2NrSABSCmF0dGFjaG1lbnQSSQoLcXVpY2tfc2hlbGwYDyABKAsyJi52ZXJkb3IuY29yZS'
    '52MS5RdWlja1NoZWxsQ29udGVudEJsb2NrSABSCnF1aWNrU2hlbGxCBwoFYmxvY2s=');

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
    {'1': 'segment_id', '3': 9, '4': 1, '5': 4, '10': 'segmentId'},
    {
      '1': 'segment_provider_id',
      '3': 10,
      '4': 1,
      '5': 9,
      '10': 'segmentProviderId'
    },
    {
      '1': 'segment_harness_kind',
      '3': 11,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'segmentHarnessKind'
    },
    {
      '1': 'segment_account_id',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'segmentAccountId'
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
    'ZGVsEh0KCnNlZ21lbnRfaWQYCSABKARSCXNlZ21lbnRJZBIuChNzZWdtZW50X3Byb3ZpZGVyX2'
    'lkGAogASgJUhFzZWdtZW50UHJvdmlkZXJJZBJNChRzZWdtZW50X2hhcm5lc3Nfa2luZBgLIAEo'
    'DjIbLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NLaW5kUhJzZWdtZW50SGFybmVzc0tpbmQSLAoSc2'
    'VnbWVudF9hY2NvdW50X2lkGAwgASgJUhBzZWdtZW50QWNjb3VudElk');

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
    {
      '1': 'origin_harness_kind',
      '3': 21,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'originHarnessKind'
    },
    {'1': 'origin_model_id', '3': 22, '4': 1, '5': 9, '10': 'originModelId'},
    {'1': 'origin_title', '3': 23, '4': 1, '5': 9, '10': 'originTitle'},
    {'1': 'decision_context', '3': 24, '4': 1, '5': 9, '10': 'decisionContext'},
    {
      '1': 'tool_meta',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolInvocationMeta',
      '10': 'toolMeta'
    },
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
    'VybBJLChNvcmlnaW5faGFybmVzc19raW5kGBUgASgOMhsudmVyZG9yLmNvcmUudjEuSGFybmVz'
    'c0tpbmRSEW9yaWdpbkhhcm5lc3NLaW5kEiYKD29yaWdpbl9tb2RlbF9pZBgWIAEoCVINb3JpZ2'
    'luTW9kZWxJZBIhCgxvcmlnaW5fdGl0bGUYFyABKAlSC29yaWdpblRpdGxlEikKEGRlY2lzaW9u'
    'X2NvbnRleHQYGCABKAlSD2RlY2lzaW9uQ29udGV4dBI/Cgl0b29sX21ldGEYGSABKAsyIi52ZX'
    'Jkb3IuY29yZS52MS5Ub29sSW52b2NhdGlvbk1ldGFSCHRvb2xNZXRh');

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
    {
      '1': 'control_mode',
      '3': 37,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionControlMode',
      '10': 'controlMode'
    },
    {
      '1': 'spawned_by_session_id',
      '3': 38,
      '4': 1,
      '5': 9,
      '10': 'spawnedBySessionId'
    },
    {
      '1': 'control_updated_unix_ms',
      '3': 39,
      '4': 1,
      '5': 3,
      '10': 'controlUpdatedUnixMs'
    },
    {
      '1': 'active_segment_id',
      '3': 40,
      '4': 1,
      '5': 4,
      '10': 'activeSegmentId'
    },
    {'1': 'segment_count', '3': 41, '4': 1, '5': 13, '10': 'segmentCount'},
    {
      '1': 'pending_continuation_id',
      '3': 42,
      '4': 1,
      '5': 9,
      '10': 'pendingContinuationId'
    },
    {
      '1': 'continuation_state',
      '3': 43,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationPhase',
      '10': 'continuationState'
    },
    {'1': 'account_id', '3': 44, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'account_label', '3': 45, '4': 1, '5': 9, '10': 'accountLabel'},
    {'1': 'workspace_id', '3': 46, '4': 1, '5': 9, '10': 'workspaceId'},
    {
      '1': 'waiting_for_decision',
      '3': 47,
      '4': 1,
      '5': 8,
      '10': 'waitingForDecision'
    },
    {
      '1': 'foreground_phase',
      '3': 48,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionForegroundPhase',
      '10': 'foregroundPhase'
    },
    {
      '1': 'edit_diff',
      '3': 49,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionEditDiffSummary',
      '10': 'editDiff'
    },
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
    'ZXJJZBJFCgxjb250cm9sX21vZGUYJSABKA4yIi52ZXJkb3IuY29yZS52MS5TZXNzaW9uQ29udH'
    'JvbE1vZGVSC2NvbnRyb2xNb2RlEjEKFXNwYXduZWRfYnlfc2Vzc2lvbl9pZBgmIAEoCVISc3Bh'
    'd25lZEJ5U2Vzc2lvbklkEjUKF2NvbnRyb2xfdXBkYXRlZF91bml4X21zGCcgASgDUhRjb250cm'
    '9sVXBkYXRlZFVuaXhNcxIqChFhY3RpdmVfc2VnbWVudF9pZBgoIAEoBFIPYWN0aXZlU2VnbWVu'
    'dElkEiMKDXNlZ21lbnRfY291bnQYKSABKA1SDHNlZ21lbnRDb3VudBI2ChdwZW5kaW5nX2Nvbn'
    'RpbnVhdGlvbl9pZBgqIAEoCVIVcGVuZGluZ0NvbnRpbnVhdGlvbklkElAKEmNvbnRpbnVhdGlv'
    'bl9zdGF0ZRgrIAEoDjIhLnZlcmRvci5jb3JlLnYxLkNvbnRpbnVhdGlvblBoYXNlUhFjb250aW'
    '51YXRpb25TdGF0ZRIdCgphY2NvdW50X2lkGCwgASgJUglhY2NvdW50SWQSIwoNYWNjb3VudF9s'
    'YWJlbBgtIAEoCVIMYWNjb3VudExhYmVsEiEKDHdvcmtzcGFjZV9pZBguIAEoCVILd29ya3NwYW'
    'NlSWQSMAoUd2FpdGluZ19mb3JfZGVjaXNpb24YLyABKAhSEndhaXRpbmdGb3JEZWNpc2lvbhJR'
    'ChBmb3JlZ3JvdW5kX3BoYXNlGDAgASgOMiYudmVyZG9yLmNvcmUudjEuU2Vzc2lvbkZvcmVncm'
    '91bmRQaGFzZVIPZm9yZWdyb3VuZFBoYXNlEkMKCWVkaXRfZGlmZhgxIAEoCzImLnZlcmRvci5j'
    'b3JlLnYxLlNlc3Npb25FZGl0RGlmZlN1bW1hcnlSCGVkaXREaWZm');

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
    {
      '1': 'initial_control_mode',
      '3': 13,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionControlMode',
      '10': 'initialControlMode'
    },
    {
      '1': 'spawned_by_session_id',
      '3': 14,
      '4': 1,
      '5': 9,
      '10': 'spawnedBySessionId'
    },
    {
      '1': 'handover_to_user_after_first_turn',
      '3': 15,
      '4': 1,
      '5': 8,
      '10': 'handoverToUserAfterFirstTurn'
    },
    {'1': 'provider_id', '3': 16, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'title_is_preview', '3': 17, '4': 1, '5': 8, '10': 'titleIsPreview'},
    {'1': 'account_id', '3': 18, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'workspace_id', '3': 19, '4': 1, '5': 9, '10': 'workspaceId'},
    {
      '1': 'defer_harness_open',
      '3': 20,
      '4': 1,
      '5': 8,
      '10': 'deferHarnessOpen'
    },
    {'1': 'initial_tag_ids', '3': 21, '4': 3, '5': 9, '10': 'initialTagIds'},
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
    'cG9zZRJUChRpbml0aWFsX2NvbnRyb2xfbW9kZRgNIAEoDjIiLnZlcmRvci5jb3JlLnYxLlNlc3'
    'Npb25Db250cm9sTW9kZVISaW5pdGlhbENvbnRyb2xNb2RlEjEKFXNwYXduZWRfYnlfc2Vzc2lv'
    'bl9pZBgOIAEoCVISc3Bhd25lZEJ5U2Vzc2lvbklkEkcKIWhhbmRvdmVyX3RvX3VzZXJfYWZ0ZX'
    'JfZmlyc3RfdHVybhgPIAEoCFIcaGFuZG92ZXJUb1VzZXJBZnRlckZpcnN0VHVybhIfCgtwcm92'
    'aWRlcl9pZBgQIAEoCVIKcHJvdmlkZXJJZBIoChB0aXRsZV9pc19wcmV2aWV3GBEgASgIUg50aX'
    'RsZUlzUHJldmlldxIdCgphY2NvdW50X2lkGBIgASgJUglhY2NvdW50SWQSIQoMd29ya3NwYWNl'
    'X2lkGBMgASgJUgt3b3Jrc3BhY2VJZBIsChJkZWZlcl9oYXJuZXNzX29wZW4YFCABKAhSEGRlZm'
    'VySGFybmVzc09wZW4SJgoPaW5pdGlhbF90YWdfaWRzGBUgAygJUg1pbml0aWFsVGFnSWRzGkEK'
    'E0hhcm5lc3NPcHRpb25zRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBX'
    'ZhbHVlOgI4AQ==');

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
    {'1': 'error_reason', '3': 7, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BootstrapStepEvent.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [BootstrapStepEvent_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use bootstrapStepEventDescriptor instead')
const BootstrapStepEvent_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `BootstrapStepEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bootstrapStepEventDescriptor = $convert.base64Decode(
    'ChJCb290c3RyYXBTdGVwRXZlbnQSFAoFcGhhc2UYASABKAlSBXBoYXNlEjsKBnN0YXR1cxgCIA'
    'EoDjIjLnZlcmRvci5jb3JlLnYxLkJvb3RzdHJhcFN0ZXBTdGF0dXNSBnN0YXR1cxIWCgZ0YXJn'
    'ZXQYAyABKAlSBnRhcmdldBIWCgZkZXRhaWwYBCABKAlSBmRldGFpbBIfCgtkdXJhdGlvbl9tcx'
    'gFIAEoBFIKZHVyYXRpb25NcxIjCg1lcnJvcl9tZXNzYWdlGAYgASgJUgxlcnJvck1lc3NhZ2US'
    'IQoMZXJyb3JfcmVhc29uGAcgASgJUgtlcnJvclJlYXNvbhJcCg5lcnJvcl9tZXRhZGF0YRgIIA'
    'MoCzI1LnZlcmRvci5jb3JlLnYxLkJvb3RzdHJhcFN0ZXBFdmVudC5FcnJvck1ldGFkYXRhRW50'
    'cnlSDWVycm9yTWV0YWRhdGEaQAoSRXJyb3JNZXRhZGF0YUVudHJ5EhAKA2tleRgBIAEoCVIDa2'
    'V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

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
    {'1': 'account_id', '3': 7, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'account_label', '3': 8, '4': 1, '5': 9, '10': 'accountLabel'},
  ],
};

/// Descriptor for `BootstrapAuthRequiredEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bootstrapAuthRequiredEventDescriptor = $convert.base64Decode(
    'ChpCb290c3RyYXBBdXRoUmVxdWlyZWRFdmVudBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdm'
    'lkZXJJZBIjCg1wcm92aWRlcl9uYW1lGAIgASgJUgxwcm92aWRlck5hbWUSFgoGcmVhc29uGAMg'
    'ASgJUgZyZWFzb24SGQoIYXV0aF91cmwYBCABKAlSB2F1dGhVcmwSIQoMZmFpbGVkX3BoYXNlGA'
    'UgASgJUgtmYWlsZWRQaGFzZRJECgxhdXRoX21ldGhvZHMYBiADKAsyIS52ZXJkb3IuY29yZS52'
    'MS5IYXJuZXNzQXV0aE1ldGhvZFILYXV0aE1ldGhvZHMSHQoKYWNjb3VudF9pZBgHIAEoCVIJYW'
    'Njb3VudElkEiMKDWFjY291bnRfbGFiZWwYCCABKAlSDGFjY291bnRMYWJlbA==');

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
    {
      '1': 'delivery_queue',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.QueueUpdatedEvent',
      '10': 'deliveryQueue'
    },
    {
      '1': 'continuation_markers',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationMarker',
      '10': 'continuationMarkers'
    },
    {
      '1': 'active_continuation',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationOperation',
      '10': 'activeContinuation'
    },
    {
      '1': 'approval_executions',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalExecution',
      '10': 'approvalExecutions'
    },
    {
      '1': 'runtime_state',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRuntimeState',
      '10': 'runtimeState'
    },
    {
      '1': 'composer_draft',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComposerDraft',
      '10': 'composerDraft'
    },
    {
      '1': 'right_side_state',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRightSideState',
      '10': 'rightSideState'
    },
    {
      '1': 'recap_status',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRecapStatus',
      '10': 'recapStatus'
    },
    {
      '1': 'plans',
      '3': 19,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionPlanSnapshot',
      '10': 'plans'
    },
    {
      '1': 'session_tasks',
      '3': 20,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'sessionTasks'
    },
    {
      '1': 'latest_context_window',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContextWindowMetrics',
      '10': 'latestContextWindow'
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
    'IuY29yZS52MS5TZXNzaW9uUmVjYXBSBXJlY2FwEkgKDmRlbGl2ZXJ5X3F1ZXVlGAsgASgLMiEu'
    'dmVyZG9yLmNvcmUudjEuUXVldWVVcGRhdGVkRXZlbnRSDWRlbGl2ZXJ5UXVldWUSVQoUY29udG'
    'ludWF0aW9uX21hcmtlcnMYDCADKAsyIi52ZXJkb3IuY29yZS52MS5Db250aW51YXRpb25NYXJr'
    'ZXJSE2NvbnRpbnVhdGlvbk1hcmtlcnMSVgoTYWN0aXZlX2NvbnRpbnVhdGlvbhgNIAEoCzIlLn'
    'ZlcmRvci5jb3JlLnYxLkNvbnRpbnVhdGlvbk9wZXJhdGlvblISYWN0aXZlQ29udGludWF0aW9u'
    'ElIKE2FwcHJvdmFsX2V4ZWN1dGlvbnMYDiADKAsyIS52ZXJkb3IuY29yZS52MS5BcHByb3ZhbE'
    'V4ZWN1dGlvblISYXBwcm92YWxFeGVjdXRpb25zEkgKDXJ1bnRpbWVfc3RhdGUYDyABKAsyIy52'
    'ZXJkb3IuY29yZS52MS5TZXNzaW9uUnVudGltZVN0YXRlUgxydW50aW1lU3RhdGUSRAoOY29tcG'
    '9zZXJfZHJhZnQYECABKAsyHS52ZXJkb3IuY29yZS52MS5Db21wb3NlckRyYWZ0Ug1jb21wb3Nl'
    'ckRyYWZ0Ek8KEHJpZ2h0X3NpZGVfc3RhdGUYESABKAsyJS52ZXJkb3IuY29yZS52MS5TZXNzaW'
    '9uUmlnaHRTaWRlU3RhdGVSDnJpZ2h0U2lkZVN0YXRlEkUKDHJlY2FwX3N0YXR1cxgSIAEoCzIi'
    'LnZlcmRvci5jb3JlLnYxLlNlc3Npb25SZWNhcFN0YXR1c1ILcmVjYXBTdGF0dXMSOQoFcGxhbn'
    'MYEyADKAsyIy52ZXJkb3IuY29yZS52MS5TZXNzaW9uUGxhblNuYXBzaG90UgVwbGFucxJKCg1z'
    'ZXNzaW9uX3Rhc2tzGBQgAygLMiUudmVyZG9yLmNvcmUudjEuQmFja2dyb3VuZFRhc2tTdW1tYX'
    'J5UgxzZXNzaW9uVGFza3MSWAoVbGF0ZXN0X2NvbnRleHRfd2luZG93GBUgASgLMiQudmVyZG9y'
    'LmNvcmUudjEuQ29udGV4dFdpbmRvd01ldHJpY3NSE2xhdGVzdENvbnRleHRXaW5kb3c=');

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
    {'1': 'next_actions', '3': 8, '4': 3, '5': 9, '10': 'nextActions'},
    {
      '1': 'applied_tag_changes',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionRecapTagChange',
      '10': 'appliedTagChanges'
    },
  ],
};

/// Descriptor for `SessionRecap`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRecapDescriptor = $convert.base64Decode(
    'CgxTZXNzaW9uUmVjYXASJgoPdGhyb3VnaF90dXJuX2lkGAEgASgJUg10aHJvdWdoVHVybklkEh'
    '8KC3Rocm91Z2hfc2VxGAIgASgEUgp0aHJvdWdoU2VxEioKEWdlbmVyYXRlZF91bml4X21zGAMg'
    'ASgDUg9nZW5lcmF0ZWRVbml4TXMSGAoHcGFydGlhbBgEIAEoCFIHcGFydGlhbBISCgRkb25lGA'
    'UgAygJUgRkb25lEhIKBG5leHQYBiADKAlSBG5leHQSGgoIYmxvY2tlcnMYByADKAlSCGJsb2Nr'
    'ZXJzEiEKDG5leHRfYWN0aW9ucxgIIAMoCVILbmV4dEFjdGlvbnMSVQoTYXBwbGllZF90YWdfY2'
    'hhbmdlcxgJIAMoCzIlLnZlcmRvci5jb3JlLnYxLlNlc3Npb25SZWNhcFRhZ0NoYW5nZVIRYXBw'
    'bGllZFRhZ0NoYW5nZXM=');

@$core.Deprecated('Use sessionRecapTagChangeDescriptor instead')
const SessionRecapTagChange$json = {
  '1': 'SessionRecapTagChange',
  '2': [
    {'1': 'tag_id', '3': 1, '4': 1, '5': 9, '10': 'tagId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'color_token', '3': 4, '4': 1, '5': 9, '10': 'colorToken'},
    {'1': 'action', '3': 5, '4': 1, '5': 9, '10': 'action'},
    {'1': 'reason', '3': 6, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `SessionRecapTagChange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRecapTagChangeDescriptor = $convert.base64Decode(
    'ChVTZXNzaW9uUmVjYXBUYWdDaGFuZ2USFQoGdGFnX2lkGAEgASgJUgV0YWdJZBISCgRuYW1lGA'
    'IgASgJUgRuYW1lEhIKBGljb24YAyABKAlSBGljb24SHwoLY29sb3JfdG9rZW4YBCABKAlSCmNv'
    'bG9yVG9rZW4SFgoGYWN0aW9uGAUgASgJUgZhY3Rpb24SFgoGcmVhc29uGAYgASgJUgZyZWFzb2'
    '4=');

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

@$core.Deprecated('Use sessionRecapStatusDescriptor instead')
const SessionRecapStatus$json = {
  '1': 'SessionRecapStatus',
  '2': [
    {
      '1': 'state',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionRecapState',
      '10': 'state'
    },
    {'1': 'updated_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {'1': 'error_code', '3': 3, '4': 1, '5': 9, '10': 'errorCode'},
    {'1': 'error_message', '3': 4, '4': 1, '5': 9, '10': 'errorMessage'},
  ],
};

/// Descriptor for `SessionRecapStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRecapStatusDescriptor = $convert.base64Decode(
    'ChJTZXNzaW9uUmVjYXBTdGF0dXMSNwoFc3RhdGUYASABKA4yIS52ZXJkb3IuY29yZS52MS5TZX'
    'NzaW9uUmVjYXBTdGF0ZVIFc3RhdGUSJgoPdXBkYXRlZF91bml4X21zGAIgASgDUg11cGRhdGVk'
    'VW5peE1zEh0KCmVycm9yX2NvZGUYAyABKAlSCWVycm9yQ29kZRIjCg1lcnJvcl9tZXNzYWdlGA'
    'QgASgJUgxlcnJvck1lc3NhZ2U=');

@$core.Deprecated('Use refreshSessionRecapRequestDescriptor instead')
const RefreshSessionRecapRequest$json = {
  '1': 'RefreshSessionRecapRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `RefreshSessionRecapRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshSessionRecapRequestDescriptor =
    $convert.base64Decode(
        'ChpSZWZyZXNoU2Vzc2lvblJlY2FwUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW'
        '9uSWQ=');

@$core.Deprecated('Use refreshSessionRecapResponseDescriptor instead')
const RefreshSessionRecapResponse$json = {
  '1': 'RefreshSessionRecapResponse',
  '2': [
    {
      '1': 'recap',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRecap',
      '10': 'recap'
    },
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRecapStatus',
      '10': 'status'
    },
  ],
};

/// Descriptor for `RefreshSessionRecapResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshSessionRecapResponseDescriptor =
    $convert.base64Decode(
        'ChtSZWZyZXNoU2Vzc2lvblJlY2FwUmVzcG9uc2USMgoFcmVjYXAYASABKAsyHC52ZXJkb3IuY2'
        '9yZS52MS5TZXNzaW9uUmVjYXBSBXJlY2FwEjoKBnN0YXR1cxgCIAEoCzIiLnZlcmRvci5jb3Jl'
        'LnYxLlNlc3Npb25SZWNhcFN0YXR1c1IGc3RhdHVz');

@$core.Deprecated('Use regenerateSessionTitleRequestDescriptor instead')
const RegenerateSessionTitleRequest$json = {
  '1': 'RegenerateSessionTitleRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `RegenerateSessionTitleRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List regenerateSessionTitleRequestDescriptor =
    $convert.base64Decode(
        'Ch1SZWdlbmVyYXRlU2Vzc2lvblRpdGxlUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZX'
        'NzaW9uSWQ=');

@$core.Deprecated('Use regenerateSessionTitleResponseDescriptor instead')
const RegenerateSessionTitleResponse$json = {
  '1': 'RegenerateSessionTitleResponse',
  '2': [
    {'1': 'suggested_title', '3': 1, '4': 1, '5': 9, '10': 'suggestedTitle'},
  ],
};

/// Descriptor for `RegenerateSessionTitleResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List regenerateSessionTitleResponseDescriptor =
    $convert.base64Decode(
        'Ch5SZWdlbmVyYXRlU2Vzc2lvblRpdGxlUmVzcG9uc2USJwoPc3VnZ2VzdGVkX3RpdGxlGAEgAS'
        'gJUg5zdWdnZXN0ZWRUaXRsZQ==');

@$core.Deprecated('Use sessionTagSuggestionDescriptor instead')
const SessionTagSuggestion$json = {
  '1': 'SessionTagSuggestion',
  '2': [
    {'1': 'existing_tag_id', '3': 1, '4': 1, '5': 9, '10': 'existingTagId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'icon', '3': 3, '4': 1, '5': 9, '10': 'icon'},
    {'1': 'color_token', '3': 4, '4': 1, '5': 9, '10': 'colorToken'},
    {'1': 'reason', '3': 5, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'action', '3': 6, '4': 1, '5': 9, '10': 'action'},
  ],
};

/// Descriptor for `SessionTagSuggestion`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionTagSuggestionDescriptor = $convert.base64Decode(
    'ChRTZXNzaW9uVGFnU3VnZ2VzdGlvbhImCg9leGlzdGluZ190YWdfaWQYASABKAlSDWV4aXN0aW'
    '5nVGFnSWQSEgoEbmFtZRgCIAEoCVIEbmFtZRISCgRpY29uGAMgASgJUgRpY29uEh8KC2NvbG9y'
    'X3Rva2VuGAQgASgJUgpjb2xvclRva2VuEhYKBnJlYXNvbhgFIAEoCVIGcmVhc29uEhYKBmFjdG'
    'lvbhgGIAEoCVIGYWN0aW9u');

@$core.Deprecated('Use suggestSessionTagsRequestDescriptor instead')
const SuggestSessionTagsRequest$json = {
  '1': 'SuggestSessionTagsRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `SuggestSessionTagsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List suggestSessionTagsRequestDescriptor =
    $convert.base64Decode(
        'ChlTdWdnZXN0U2Vzc2lvblRhZ3NSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
        '5JZA==');

@$core.Deprecated('Use suggestSessionTagsResponseDescriptor instead')
const SuggestSessionTagsResponse$json = {
  '1': 'SuggestSessionTagsResponse',
  '2': [
    {
      '1': 'suggestions',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionTagSuggestion',
      '10': 'suggestions'
    },
  ],
};

/// Descriptor for `SuggestSessionTagsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List suggestSessionTagsResponseDescriptor =
    $convert.base64Decode(
        'ChpTdWdnZXN0U2Vzc2lvblRhZ3NSZXNwb25zZRJGCgtzdWdnZXN0aW9ucxgBIAMoCzIkLnZlcm'
        'Rvci5jb3JlLnYxLlNlc3Npb25UYWdTdWdnZXN0aW9uUgtzdWdnZXN0aW9ucw==');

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
    {
      '1': 'continuation_markers',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationMarker',
      '10': 'continuationMarkers'
    },
  ],
};

/// Descriptor for `ListSessionMessagesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSessionMessagesResponseDescriptor = $convert.base64Decode(
    'ChtMaXN0U2Vzc2lvbk1lc3NhZ2VzUmVzcG9uc2USOQoIbWVzc2FnZXMYASADKAsyHS52ZXJkb3'
    'IuY29yZS52MS5TdG9yZWRNZXNzYWdlUghtZXNzYWdlcxIZCghoYXNfbW9yZRgCIAEoCFIHaGFz'
    'TW9yZRIdCgpvbGRlc3Rfc2VxGAMgASgEUglvbGRlc3RTZXESVQoUY29udGludWF0aW9uX21hcm'
    'tlcnMYBCADKAsyIi52ZXJkb3IuY29yZS52MS5Db250aW51YXRpb25NYXJrZXJSE2NvbnRpbnVh'
    'dGlvbk1hcmtlcnM=');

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
    {
      '1': 'control_changed',
      '3': 36,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionControlChangedEvent',
      '9': 0,
      '10': 'controlChanged'
    },
    {
      '1': 'continuation_updated',
      '3': 37,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationUpdatedEvent',
      '9': 0,
      '10': 'continuationUpdated'
    },
    {
      '1': 'continuation_committed',
      '3': 38,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationCommittedEvent',
      '9': 0,
      '10': 'continuationCommitted'
    },
    {
      '1': 'approval_execution_changed',
      '3': 39,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalExecutionChangedEvent',
      '9': 0,
      '10': 'approvalExecutionChanged'
    },
    {
      '1': 'runtime_state_changed',
      '3': 40,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RuntimeStateChangedEvent',
      '9': 0,
      '10': 'runtimeStateChanged'
    },
    {
      '1': 'plan_updated',
      '3': 41,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PlanUpdatedEvent',
      '9': 0,
      '10': 'planUpdated'
    },
    {
      '1': 'background_task_updated',
      '3': 42,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '9': 0,
      '10': 'backgroundTaskUpdated'
    },
    {
      '1': 'native_tool_updated',
      '3': 43,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.NativeToolUpdatedEvent',
      '9': 0,
      '10': 'nativeToolUpdated'
    },
    {
      '1': 'quick_shell_updated',
      '3': 44,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.QuickShellUpdatedEvent',
      '9': 0,
      '10': 'quickShellUpdated'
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
    'ZXJkb3IuY29yZS52MS5TZXNzaW9uUmVkb25lRXZlbnRIAFINc2Vzc2lvblJlZG9uZRJVCg9jb2'
    '50cm9sX2NoYW5nZWQYJCABKAsyKi52ZXJkb3IuY29yZS52MS5TZXNzaW9uQ29udHJvbENoYW5n'
    'ZWRFdmVudEgAUg5jb250cm9sQ2hhbmdlZBJdChRjb250aW51YXRpb25fdXBkYXRlZBglIAEoCz'
    'IoLnZlcmRvci5jb3JlLnYxLkNvbnRpbnVhdGlvblVwZGF0ZWRFdmVudEgAUhNjb250aW51YXRp'
    'b25VcGRhdGVkEmMKFmNvbnRpbnVhdGlvbl9jb21taXR0ZWQYJiABKAsyKi52ZXJkb3IuY29yZS'
    '52MS5Db250aW51YXRpb25Db21taXR0ZWRFdmVudEgAUhVjb250aW51YXRpb25Db21taXR0ZWQS'
    'bQoaYXBwcm92YWxfZXhlY3V0aW9uX2NoYW5nZWQYJyABKAsyLS52ZXJkb3IuY29yZS52MS5BcH'
    'Byb3ZhbEV4ZWN1dGlvbkNoYW5nZWRFdmVudEgAUhhhcHByb3ZhbEV4ZWN1dGlvbkNoYW5nZWQS'
    'XgoVcnVudGltZV9zdGF0ZV9jaGFuZ2VkGCggASgLMigudmVyZG9yLmNvcmUudjEuUnVudGltZV'
    'N0YXRlQ2hhbmdlZEV2ZW50SABSE3J1bnRpbWVTdGF0ZUNoYW5nZWQSRQoMcGxhbl91cGRhdGVk'
    'GCkgASgLMiAudmVyZG9yLmNvcmUudjEuUGxhblVwZGF0ZWRFdmVudEgAUgtwbGFuVXBkYXRlZB'
    'JfChdiYWNrZ3JvdW5kX3Rhc2tfdXBkYXRlZBgqIAEoCzIlLnZlcmRvci5jb3JlLnYxLkJhY2tn'
    'cm91bmRUYXNrU3VtbWFyeUgAUhViYWNrZ3JvdW5kVGFza1VwZGF0ZWQSWAoTbmF0aXZlX3Rvb2'
    'xfdXBkYXRlZBgrIAEoCzImLnZlcmRvci5jb3JlLnYxLk5hdGl2ZVRvb2xVcGRhdGVkRXZlbnRI'
    'AFIRbmF0aXZlVG9vbFVwZGF0ZWQSWAoTcXVpY2tfc2hlbGxfdXBkYXRlZBgsIAEoCzImLnZlcm'
    'Rvci5jb3JlLnYxLlF1aWNrU2hlbGxVcGRhdGVkRXZlbnRIAFIRcXVpY2tTaGVsbFVwZGF0ZWRC'
    'BwoFZXZlbnQ=');

@$core.Deprecated('Use quickShellUpdatedEventDescriptor instead')
const QuickShellUpdatedEvent$json = {
  '1': 'QuickShellUpdatedEvent',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
    {
      '1': 'block',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.QuickShellContentBlock',
      '10': 'block'
    },
  ],
};

/// Descriptor for `QuickShellUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List quickShellUpdatedEventDescriptor = $convert.base64Decode(
    'ChZRdWlja1NoZWxsVXBkYXRlZEV2ZW50Eh0KCm1lc3NhZ2VfaWQYASABKAlSCW1lc3NhZ2VJZB'
    'I8CgVibG9jaxgCIAEoCzImLnZlcmRvci5jb3JlLnYxLlF1aWNrU2hlbGxDb250ZW50QmxvY2tS'
    'BWJsb2Nr');

@$core.Deprecated('Use sessionRuntimeStateDescriptor instead')
const SessionRuntimeState$json = {
  '1': 'SessionRuntimeState',
  '2': [
    {'1': 'revision', '3': 1, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'active_turn_id', '3': 2, '4': 1, '5': 9, '10': 'activeTurnId'},
    {
      '1': 'turn_status',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TurnStatus',
      '10': 'turnStatus'
    },
    {
      '1': 'waiting_for_decision',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'waitingForDecision'
    },
    {
      '1': 'waiting_decision_turn_id',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'waitingDecisionTurnId'
    },
    {
      '1': 'harness_state',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessRuntimeState',
      '10': 'harnessState'
    },
    {
      '1': 'mode_switch_pending',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'modeSwitchPending'
    },
    {
      '1': 'workspace_sync_pending',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'workspaceSyncPending'
    },
    {
      '1': 'interrupt_pending',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'interruptPending'
    },
    {
      '1': 'queue',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.QueueUpdatedEvent',
      '10': 'queue'
    },
    {
      '1': 'approval_executions',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalExecution',
      '10': 'approvalExecutions'
    },
    {
      '1': 'turn_end_archive_pending',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'turnEndArchivePending'
    },
    {
      '1': 'turn_end_archive_action',
      '3': 13,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveWorktreeAction',
      '10': 'turnEndArchiveAction'
    },
    {
      '1': 'prompt_suggestion',
      '3': 14,
      '4': 1,
      '5': 9,
      '10': 'promptSuggestion'
    },
    {
      '1': 'prompt_suggestion_turn_id',
      '3': 15,
      '4': 1,
      '5': 9,
      '10': 'promptSuggestionTurnId'
    },
    {
      '1': 'foreground_phase',
      '3': 16,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionForegroundPhase',
      '10': 'foregroundPhase'
    },
    {
      '1': 'async_wait',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionAsyncWaitSummary',
      '10': 'asyncWait'
    },
    {
      '1': 'last_main_activity_unix_ms',
      '3': 18,
      '4': 1,
      '5': 3,
      '10': 'lastMainActivityUnixMs'
    },
  ],
};

/// Descriptor for `SessionRuntimeState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRuntimeStateDescriptor = $convert.base64Decode(
    'ChNTZXNzaW9uUnVudGltZVN0YXRlEhoKCHJldmlzaW9uGAEgASgEUghyZXZpc2lvbhIkCg5hY3'
    'RpdmVfdHVybl9pZBgCIAEoCVIMYWN0aXZlVHVybklkEjsKC3R1cm5fc3RhdHVzGAMgASgOMhou'
    'dmVyZG9yLmNvcmUudjEuVHVyblN0YXR1c1IKdHVyblN0YXR1cxIwChR3YWl0aW5nX2Zvcl9kZW'
    'Npc2lvbhgEIAEoCFISd2FpdGluZ0ZvckRlY2lzaW9uEjcKGHdhaXRpbmdfZGVjaXNpb25fdHVy'
    'bl9pZBgFIAEoCVIVd2FpdGluZ0RlY2lzaW9uVHVybklkEkgKDWhhcm5lc3Nfc3RhdGUYBiABKA'
    '4yIy52ZXJkb3IuY29yZS52MS5IYXJuZXNzUnVudGltZVN0YXRlUgxoYXJuZXNzU3RhdGUSLgoT'
    'bW9kZV9zd2l0Y2hfcGVuZGluZxgHIAEoCFIRbW9kZVN3aXRjaFBlbmRpbmcSNAoWd29ya3NwYW'
    'NlX3N5bmNfcGVuZGluZxgIIAEoCFIUd29ya3NwYWNlU3luY1BlbmRpbmcSKwoRaW50ZXJydXB0'
    'X3BlbmRpbmcYCSABKAhSEGludGVycnVwdFBlbmRpbmcSNwoFcXVldWUYCiABKAsyIS52ZXJkb3'
    'IuY29yZS52MS5RdWV1ZVVwZGF0ZWRFdmVudFIFcXVldWUSUgoTYXBwcm92YWxfZXhlY3V0aW9u'
    'cxgLIAMoCzIhLnZlcmRvci5jb3JlLnYxLkFwcHJvdmFsRXhlY3V0aW9uUhJhcHByb3ZhbEV4ZW'
    'N1dGlvbnMSNwoYdHVybl9lbmRfYXJjaGl2ZV9wZW5kaW5nGAwgASgIUhV0dXJuRW5kQXJjaGl2'
    'ZVBlbmRpbmcSXAoXdHVybl9lbmRfYXJjaGl2ZV9hY3Rpb24YDSABKA4yJS52ZXJkb3IuY29yZS'
    '52MS5BcmNoaXZlV29ya3RyZWVBY3Rpb25SFHR1cm5FbmRBcmNoaXZlQWN0aW9uEisKEXByb21w'
    'dF9zdWdnZXN0aW9uGA4gASgJUhBwcm9tcHRTdWdnZXN0aW9uEjkKGXByb21wdF9zdWdnZXN0aW'
    '9uX3R1cm5faWQYDyABKAlSFnByb21wdFN1Z2dlc3Rpb25UdXJuSWQSUQoQZm9yZWdyb3VuZF9w'
    'aGFzZRgQIAEoDjImLnZlcmRvci5jb3JlLnYxLlNlc3Npb25Gb3JlZ3JvdW5kUGhhc2VSD2Zvcm'
    'Vncm91bmRQaGFzZRJGCgphc3luY193YWl0GBEgASgLMicudmVyZG9yLmNvcmUudjEuU2Vzc2lv'
    'bkFzeW5jV2FpdFN1bW1hcnlSCWFzeW5jV2FpdBI6ChpsYXN0X21haW5fYWN0aXZpdHlfdW5peF'
    '9tcxgSIAEoA1IWbGFzdE1haW5BY3Rpdml0eVVuaXhNcw==');

@$core.Deprecated('Use runtimeStateChangedEventDescriptor instead')
const RuntimeStateChangedEvent$json = {
  '1': 'RuntimeStateChangedEvent',
  '2': [
    {
      '1': 'runtime_state',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRuntimeState',
      '10': 'runtimeState'
    },
  ],
};

/// Descriptor for `RuntimeStateChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List runtimeStateChangedEventDescriptor =
    $convert.base64Decode(
        'ChhSdW50aW1lU3RhdGVDaGFuZ2VkRXZlbnQSSAoNcnVudGltZV9zdGF0ZRgBIAEoCzIjLnZlcm'
        'Rvci5jb3JlLnYxLlNlc3Npb25SdW50aW1lU3RhdGVSDHJ1bnRpbWVTdGF0ZQ==');

@$core.Deprecated('Use sessionControlChangedEventDescriptor instead')
const SessionControlChangedEvent$json = {
  '1': 'SessionControlChangedEvent',
  '2': [
    {
      '1': 'previous_mode',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionControlMode',
      '10': 'previousMode'
    },
    {
      '1': 'current_mode',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionControlMode',
      '10': 'currentMode'
    },
    {
      '1': 'changed_by_client_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'changedByClientId'
    },
    {'1': 'handback_summary', '3': 4, '4': 1, '5': 9, '10': 'handbackSummary'},
  ],
};

/// Descriptor for `SessionControlChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionControlChangedEventDescriptor = $convert.base64Decode(
    'ChpTZXNzaW9uQ29udHJvbENoYW5nZWRFdmVudBJHCg1wcmV2aW91c19tb2RlGAEgASgOMiIudm'
    'VyZG9yLmNvcmUudjEuU2Vzc2lvbkNvbnRyb2xNb2RlUgxwcmV2aW91c01vZGUSRQoMY3VycmVu'
    'dF9tb2RlGAIgASgOMiIudmVyZG9yLmNvcmUudjEuU2Vzc2lvbkNvbnRyb2xNb2RlUgtjdXJyZW'
    '50TW9kZRIvChRjaGFuZ2VkX2J5X2NsaWVudF9pZBgDIAEoCVIRY2hhbmdlZEJ5Q2xpZW50SWQS'
    'KQoQaGFuZGJhY2tfc3VtbWFyeRgEIAEoCVIPaGFuZGJhY2tTdW1tYXJ5');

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
    {
      '1': 'control_mode',
      '3': 12,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.SessionControlMode',
      '10': 'controlMode'
    },
    {'1': 'provider_id', '3': 13, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'delivery_queue',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.QueueUpdatedEvent',
      '10': 'deliveryQueue'
    },
    {
      '1': 'recovery',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.StreamRecoveryInfo',
      '10': 'recovery'
    },
    {
      '1': 'runtime_state',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRuntimeState',
      '10': 'runtimeState'
    },
    {'1': 'account_id', '3': 17, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'account_label', '3': 18, '4': 1, '5': 9, '10': 'accountLabel'},
    {
      '1': 'plans',
      '3': 19,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionPlanSnapshot',
      '10': 'plans'
    },
    {
      '1': 'session_tasks',
      '3': 20,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'sessionTasks'
    },
    {
      '1': 'latest_context_window',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContextWindowMetrics',
      '10': 'latestContextWindow'
    },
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
    'U2xhc2hDb21tYW5kSW5mb1IRYXZhaWxhYmxlQ29tbWFuZHMSRQoMY29udHJvbF9tb2RlGAwgAS'
    'gOMiIudmVyZG9yLmNvcmUudjEuU2Vzc2lvbkNvbnRyb2xNb2RlUgtjb250cm9sTW9kZRIfCgtw'
    'cm92aWRlcl9pZBgNIAEoCVIKcHJvdmlkZXJJZBJICg5kZWxpdmVyeV9xdWV1ZRgOIAEoCzIhLn'
    'ZlcmRvci5jb3JlLnYxLlF1ZXVlVXBkYXRlZEV2ZW50Ug1kZWxpdmVyeVF1ZXVlEj4KCHJlY292'
    'ZXJ5GA8gASgLMiIudmVyZG9yLmNvcmUudjEuU3RyZWFtUmVjb3ZlcnlJbmZvUghyZWNvdmVyeR'
    'JICg1ydW50aW1lX3N0YXRlGBAgASgLMiMudmVyZG9yLmNvcmUudjEuU2Vzc2lvblJ1bnRpbWVT'
    'dGF0ZVIMcnVudGltZVN0YXRlEh0KCmFjY291bnRfaWQYESABKAlSCWFjY291bnRJZBIjCg1hY2'
    'NvdW50X2xhYmVsGBIgASgJUgxhY2NvdW50TGFiZWwSOQoFcGxhbnMYEyADKAsyIy52ZXJkb3Iu'
    'Y29yZS52MS5TZXNzaW9uUGxhblNuYXBzaG90UgVwbGFucxJKCg1zZXNzaW9uX3Rhc2tzGBQgAy'
    'gLMiUudmVyZG9yLmNvcmUudjEuQmFja2dyb3VuZFRhc2tTdW1tYXJ5UgxzZXNzaW9uVGFza3MS'
    'WAoVbGF0ZXN0X2NvbnRleHRfd2luZG93GBUgASgLMiQudmVyZG9yLmNvcmUudjEuQ29udGV4dF'
    'dpbmRvd01ldHJpY3NSE2xhdGVzdENvbnRleHRXaW5kb3c=');

@$core.Deprecated('Use sessionPlanEntryDescriptor instead')
const SessionPlanEntry$json = {
  '1': 'SessionPlanEntry',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'content', '3': 2, '4': 1, '5': 9, '10': 'content'},
    {'1': 'active_label', '3': 3, '4': 1, '5': 9, '10': 'activeLabel'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'status',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PlanEntryStatus',
      '10': 'status'
    },
    {'1': 'priority', '3': 6, '4': 1, '5': 9, '10': 'priority'},
    {'1': 'blocked_by', '3': 7, '4': 3, '5': 9, '10': 'blockedBy'},
    {'1': 'owner', '3': 8, '4': 1, '5': 9, '10': 'owner'},
  ],
};

/// Descriptor for `SessionPlanEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionPlanEntryDescriptor = $convert.base64Decode(
    'ChBTZXNzaW9uUGxhbkVudHJ5Eg4KAmlkGAEgASgJUgJpZBIYCgdjb250ZW50GAIgASgJUgdjb2'
    '50ZW50EiEKDGFjdGl2ZV9sYWJlbBgDIAEoCVILYWN0aXZlTGFiZWwSIAoLZGVzY3JpcHRpb24Y'
    'BCABKAlSC2Rlc2NyaXB0aW9uEjcKBnN0YXR1cxgFIAEoDjIfLnZlcmRvci5jb3JlLnYxLlBsYW'
    '5FbnRyeVN0YXR1c1IGc3RhdHVzEhoKCHByaW9yaXR5GAYgASgJUghwcmlvcml0eRIdCgpibG9j'
    'a2VkX2J5GAcgAygJUglibG9ja2VkQnkSFAoFb3duZXIYCCABKAlSBW93bmVy');

@$core.Deprecated('Use sessionPlanSnapshotDescriptor instead')
const SessionPlanSnapshot$json = {
  '1': 'SessionPlanSnapshot',
  '2': [
    {'1': 'plan_id', '3': 1, '4': 1, '5': 9, '10': 'planId'},
    {'1': 'subagent_id', '3': 2, '4': 1, '5': 9, '10': 'subagentId'},
    {
      '1': 'kind',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.PlanKind',
      '10': 'kind'
    },
    {'1': 'title', '3': 4, '4': 1, '5': 9, '10': 'title'},
    {'1': 'explanation', '3': 5, '4': 1, '5': 9, '10': 'explanation'},
    {
      '1': 'entries',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionPlanEntry',
      '10': 'entries'
    },
    {'1': 'markdown_content', '3': 7, '4': 1, '5': 9, '10': 'markdownContent'},
    {'1': 'file_path', '3': 8, '4': 1, '5': 9, '10': 'filePath'},
    {'1': 'turn_id', '3': 9, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'revision', '3': 10, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'updated_unix_ms', '3': 11, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `SessionPlanSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionPlanSnapshotDescriptor = $convert.base64Decode(
    'ChNTZXNzaW9uUGxhblNuYXBzaG90EhcKB3BsYW5faWQYASABKAlSBnBsYW5JZBIfCgtzdWJhZ2'
    'VudF9pZBgCIAEoCVIKc3ViYWdlbnRJZBIsCgRraW5kGAMgASgOMhgudmVyZG9yLmNvcmUudjEu'
    'UGxhbktpbmRSBGtpbmQSFAoFdGl0bGUYBCABKAlSBXRpdGxlEiAKC2V4cGxhbmF0aW9uGAUgAS'
    'gJUgtleHBsYW5hdGlvbhI6CgdlbnRyaWVzGAYgAygLMiAudmVyZG9yLmNvcmUudjEuU2Vzc2lv'
    'blBsYW5FbnRyeVIHZW50cmllcxIpChBtYXJrZG93bl9jb250ZW50GAcgASgJUg9tYXJrZG93bk'
    'NvbnRlbnQSGwoJZmlsZV9wYXRoGAggASgJUghmaWxlUGF0aBIXCgd0dXJuX2lkGAkgASgJUgZ0'
    'dXJuSWQSGgoIcmV2aXNpb24YCiABKARSCHJldmlzaW9uEiYKD3VwZGF0ZWRfdW5peF9tcxgLIA'
    'EoA1INdXBkYXRlZFVuaXhNcw==');

@$core.Deprecated('Use planUpdatedEventDescriptor instead')
const PlanUpdatedEvent$json = {
  '1': 'PlanUpdatedEvent',
  '2': [
    {
      '1': 'plan',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionPlanSnapshot',
      '10': 'plan'
    },
    {'1': 'removed', '3': 2, '4': 1, '5': 8, '10': 'removed'},
  ],
};

/// Descriptor for `PlanUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List planUpdatedEventDescriptor = $convert.base64Decode(
    'ChBQbGFuVXBkYXRlZEV2ZW50EjcKBHBsYW4YASABKAsyIy52ZXJkb3IuY29yZS52MS5TZXNzaW'
    '9uUGxhblNuYXBzaG90UgRwbGFuEhgKB3JlbW92ZWQYAiABKAhSB3JlbW92ZWQ=');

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
    {
      '1': 'recovery',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.StreamRecoveryInfo',
      '10': 'recovery'
    },
  ],
};

/// Descriptor for `StreamGapEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamGapEventDescriptor = $convert.base64Decode(
    'Cg5TdHJlYW1HYXBFdmVudBIuChNyZXF1ZXN0ZWRfYWZ0ZXJfc2VxGAEgASgEUhFyZXF1ZXN0ZW'
    'RBZnRlclNlcRI0ChZlYXJsaWVzdF9hdmFpbGFibGVfc2VxGAIgASgEUhRlYXJsaWVzdEF2YWls'
    'YWJsZVNlcRIdCgpsYXRlc3Rfc2VxGAMgASgEUglsYXRlc3RTZXESFgoGcmVhc29uGAQgASgJUg'
    'ZyZWFzb24SPgoIcmVjb3ZlcnkYBSABKAsyIi52ZXJkb3IuY29yZS52MS5TdHJlYW1SZWNvdmVy'
    'eUluZm9SCHJlY292ZXJ5');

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
    {
      '1': 'source_delivery_ids',
      '3': 8,
      '4': 3,
      '5': 9,
      '10': 'sourceDeliveryIds'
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
    'Rvci5jb3JlLnYxLlJlcXVlc3RlZE1vZGVsUg5yZXF1ZXN0ZWRNb2RlbBIuChNzb3VyY2VfZGVs'
    'aXZlcnlfaWRzGAggAygJUhFzb3VyY2VEZWxpdmVyeUlkcw==');

@$core.Deprecated('Use steerCommittedEventDescriptor instead')
const SteerCommittedEvent$json = {
  '1': 'SteerCommittedEvent',
  '2': [
    {'1': 'client_cmd_id', '3': 1, '4': 1, '5': 9, '10': 'clientCmdId'},
    {'1': 'client_id', '3': 2, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
    {'1': 'message_id', '3': 4, '4': 1, '5': 9, '10': 'messageId'},
    {'1': 'mentions', '3': 5, '4': 3, '5': 9, '10': 'mentions'},
    {
      '1': 'attachments',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.AttachmentContentBlock',
      '10': 'attachments'
    },
  ],
};

/// Descriptor for `SteerCommittedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List steerCommittedEventDescriptor = $convert.base64Decode(
    'ChNTdGVlckNvbW1pdHRlZEV2ZW50EiIKDWNsaWVudF9jbWRfaWQYASABKAlSC2NsaWVudENtZE'
    'lkEhsKCWNsaWVudF9pZBgCIAEoCVIIY2xpZW50SWQSEgoEdGV4dBgDIAEoCVIEdGV4dBIdCgpt'
    'ZXNzYWdlX2lkGAQgASgJUgltZXNzYWdlSWQSGgoIbWVudGlvbnMYBSADKAlSCG1lbnRpb25zEk'
    'gKC2F0dGFjaG1lbnRzGAYgAygLMiYudmVyZG9yLmNvcmUudjEuQXR0YWNobWVudENvbnRlbnRC'
    'bG9ja1ILYXR0YWNobWVudHM=');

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
    {
      '1': 'tool_meta',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolInvocationMeta',
      '10': 'toolMeta'
    },
  ],
};

/// Descriptor for `ToolCallStartedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolCallStartedEventDescriptor = $convert.base64Decode(
    'ChRUb29sQ2FsbFN0YXJ0ZWRFdmVudBIgCgx0b29sX2NhbGxfaWQYASABKAlSCnRvb2xDYWxsSW'
    'QSGwoJdG9vbF9uYW1lGAIgASgJUgh0b29sTmFtZRIdCgppbnB1dF9qc29uGAMgASgJUglpbnB1'
    'dEpzb24SHwoLc3ViYWdlbnRfaWQYBCABKAlSCnN1YmFnZW50SWQSLQoTcGFyZW50X3Rvb2xfY2'
    'FsbF9pZBgFIAEoCVIQcGFyZW50VG9vbENhbGxJZBIsChJsaW5rZWRfc3ViYWdlbnRfaWQYBiAB'
    'KAlSEGxpbmtlZFN1YmFnZW50SWQSKQoQcmVjb2duaXRpb25fdGllchgHIAEoCVIPcmVjb2duaX'
    'Rpb25UaWVyEj8KCXRvb2xfbWV0YRgIIAEoCzIiLnZlcmRvci5jb3JlLnYxLlRvb2xJbnZvY2F0'
    'aW9uTWV0YVIIdG9vbE1ldGE=');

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
    {
      '1': 'tool_meta',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ToolInvocationMeta',
      '10': 'toolMeta'
    },
  ],
};

/// Descriptor for `ToolCallCompletedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toolCallCompletedEventDescriptor = $convert.base64Decode(
    'ChZUb29sQ2FsbENvbXBsZXRlZEV2ZW50EiAKDHRvb2xfY2FsbF9pZBgBIAEoCVIKdG9vbENhbG'
    'xJZBIbCgl0b29sX25hbWUYAiABKAlSCHRvb2xOYW1lEhYKBm91dHB1dBgDIAEoCVIGb3V0cHV0'
    'EhkKCGlzX2Vycm9yGAQgASgIUgdpc0Vycm9yEh8KC2R1cmF0aW9uX21zGAUgASgDUgpkdXJhdG'
    'lvbk1zEh8KC3N1YmFnZW50X2lkGAYgASgJUgpzdWJhZ2VudElkEiwKEmxpbmtlZF9zdWJhZ2Vu'
    'dF9pZBgHIAEoCVIQbGlua2VkU3ViYWdlbnRJZBI/Cgl0b29sX21ldGEYCCABKAsyIi52ZXJkb3'
    'IuY29yZS52MS5Ub29sSW52b2NhdGlvbk1ldGFSCHRvb2xNZXRh');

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
    {'1': 'tool_name', '3': 7, '4': 1, '5': 9, '10': 'toolName'},
  ],
};

/// Descriptor for `ApprovalResolvedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approvalResolvedEventDescriptor = $convert.base64Decode(
    'ChVBcHByb3ZhbFJlc29sdmVkRXZlbnQSHwoLYXBwcm92YWxfaWQYASABKAlSCmFwcHJvdmFsSW'
    'QSIAoMdG9vbF9jYWxsX2lkGAIgASgJUgp0b29sQ2FsbElkEkAKCGRlY2lzaW9uGAMgASgOMiQu'
    'dmVyZG9yLmNvcmUudjEuQXBwcm92YWxEZWNpc2lvbktpbmRSCGRlY2lzaW9uEiwKEnVwZGF0ZW'
    'RfaW5wdXRfanNvbhgEIAEoCVIQdXBkYXRlZElucHV0SnNvbhIWCgZyZWFzb24YBSABKAlSBnJl'
    'YXNvbhIxChVyZXNvbHZlZF9ieV9jbGllbnRfaWQYBiABKAlSEnJlc29sdmVkQnlDbGllbnRJZB'
    'IbCgl0b29sX25hbWUYByABKAlSCHRvb2xOYW1l');

@$core.Deprecated('Use approvalExecutionDescriptor instead')
const ApprovalExecution$json = {
  '1': 'ApprovalExecution',
  '2': [
    {'1': 'approval_id', '3': 1, '4': 1, '5': 9, '10': 'approvalId'},
    {'1': 'operation_id', '3': 2, '4': 1, '5': 9, '10': 'operationId'},
    {
      '1': 'state',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ApprovalExecutionState',
      '10': 'state'
    },
    {'1': 'failure_reason', '3': 4, '4': 1, '5': 9, '10': 'failureReason'},
    {'1': 'revision', '3': 5, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'updated_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {'1': 'tool_call_id', '3': 7, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'tool_name', '3': 8, '4': 1, '5': 9, '10': 'toolName'},
  ],
};

/// Descriptor for `ApprovalExecution`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approvalExecutionDescriptor = $convert.base64Decode(
    'ChFBcHByb3ZhbEV4ZWN1dGlvbhIfCgthcHByb3ZhbF9pZBgBIAEoCVIKYXBwcm92YWxJZBIhCg'
    'xvcGVyYXRpb25faWQYAiABKAlSC29wZXJhdGlvbklkEjwKBXN0YXRlGAMgASgOMiYudmVyZG9y'
    'LmNvcmUudjEuQXBwcm92YWxFeGVjdXRpb25TdGF0ZVIFc3RhdGUSJQoOZmFpbHVyZV9yZWFzb2'
    '4YBCABKAlSDWZhaWx1cmVSZWFzb24SGgoIcmV2aXNpb24YBSABKARSCHJldmlzaW9uEiYKD3Vw'
    'ZGF0ZWRfdW5peF9tcxgGIAEoA1INdXBkYXRlZFVuaXhNcxIgCgx0b29sX2NhbGxfaWQYByABKA'
    'lSCnRvb2xDYWxsSWQSGwoJdG9vbF9uYW1lGAggASgJUgh0b29sTmFtZQ==');

@$core.Deprecated('Use approvalExecutionChangedEventDescriptor instead')
const ApprovalExecutionChangedEvent$json = {
  '1': 'ApprovalExecutionChangedEvent',
  '2': [
    {
      '1': 'execution',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalExecution',
      '10': 'execution'
    },
  ],
};

/// Descriptor for `ApprovalExecutionChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approvalExecutionChangedEventDescriptor =
    $convert.base64Decode(
        'Ch1BcHByb3ZhbEV4ZWN1dGlvbkNoYW5nZWRFdmVudBI/CglleGVjdXRpb24YASABKAsyIS52ZX'
        'Jkb3IuY29yZS52MS5BcHByb3ZhbEV4ZWN1dGlvblIJZXhlY3V0aW9u');

@$core.Deprecated('Use contextBreakdownSubItemDescriptor instead')
const ContextBreakdownSubItem$json = {
  '1': 'ContextBreakdownSubItem',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'kind', '3': 3, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'tokens', '3': 4, '4': 1, '5': 4, '10': 'tokens'},
    {'1': 'item_count', '3': 5, '4': 1, '5': 13, '10': 'itemCount'},
    {'1': 'active_count', '3': 6, '4': 1, '5': 13, '10': 'activeCount'},
  ],
};

/// Descriptor for `ContextBreakdownSubItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contextBreakdownSubItemDescriptor = $convert.base64Decode(
    'ChdDb250ZXh0QnJlYWtkb3duU3ViSXRlbRIQCgNrZXkYASABKAlSA2tleRIUCgVsYWJlbBgCIA'
    'EoCVIFbGFiZWwSEgoEa2luZBgDIAEoCVIEa2luZBIWCgZ0b2tlbnMYBCABKARSBnRva2VucxId'
    'CgppdGVtX2NvdW50GAUgASgNUglpdGVtQ291bnQSIQoMYWN0aXZlX2NvdW50GAYgASgNUgthY3'
    'RpdmVDb3VudA==');

@$core.Deprecated('Use contextCategoryBreakdownDescriptor instead')
const ContextCategoryBreakdown$json = {
  '1': 'ContextCategoryBreakdown',
  '2': [
    {
      '1': 'category',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContextCategory',
      '10': 'category'
    },
    {'1': 'tokens', '3': 2, '4': 1, '5': 4, '10': 'tokens'},
    {'1': 'estimated', '3': 3, '4': 1, '5': 8, '10': 'estimated'},
    {
      '1': 'tool_load_mode',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ToolSchemaLoadMode',
      '10': 'toolLoadMode'
    },
    {'1': 'item_count', '3': 5, '4': 1, '5': 13, '10': 'itemCount'},
    {'1': 'active_count', '3': 6, '4': 1, '5': 13, '10': 'activeCount'},
    {
      '1': 'sub_items',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ContextBreakdownSubItem',
      '10': 'subItems'
    },
  ],
};

/// Descriptor for `ContextCategoryBreakdown`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contextCategoryBreakdownDescriptor = $convert.base64Decode(
    'ChhDb250ZXh0Q2F0ZWdvcnlCcmVha2Rvd24SOwoIY2F0ZWdvcnkYASABKA4yHy52ZXJkb3IuY2'
    '9yZS52MS5Db250ZXh0Q2F0ZWdvcnlSCGNhdGVnb3J5EhYKBnRva2VucxgCIAEoBFIGdG9rZW5z'
    'EhwKCWVzdGltYXRlZBgDIAEoCFIJZXN0aW1hdGVkEkgKDnRvb2xfbG9hZF9tb2RlGAQgASgOMi'
    'IudmVyZG9yLmNvcmUudjEuVG9vbFNjaGVtYUxvYWRNb2RlUgx0b29sTG9hZE1vZGUSHQoKaXRl'
    'bV9jb3VudBgFIAEoDVIJaXRlbUNvdW50EiEKDGFjdGl2ZV9jb3VudBgGIAEoDVILYWN0aXZlQ2'
    '91bnQSRAoJc3ViX2l0ZW1zGAcgAygLMicudmVyZG9yLmNvcmUudjEuQ29udGV4dEJyZWFrZG93'
    'blN1Ykl0ZW1SCHN1Ykl0ZW1z');

@$core.Deprecated('Use contextCompositionBreakdownDescriptor instead')
const ContextCompositionBreakdown$json = {
  '1': 'ContextCompositionBreakdown',
  '2': [
    {
      '1': 'mode',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContextBreakdownMode',
      '10': 'mode'
    },
    {
      '1': 'anchored_total_tokens',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'anchoredTotalTokens'
    },
    {
      '1': 'raw_estimated_tokens',
      '3': 3,
      '4': 1,
      '5': 4,
      '10': 'rawEstimatedTokens'
    },
    {
      '1': 'categories',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ContextCategoryBreakdown',
      '10': 'categories'
    },
  ],
};

/// Descriptor for `ContextCompositionBreakdown`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contextCompositionBreakdownDescriptor = $convert.base64Decode(
    'ChtDb250ZXh0Q29tcG9zaXRpb25CcmVha2Rvd24SOAoEbW9kZRgBIAEoDjIkLnZlcmRvci5jb3'
    'JlLnYxLkNvbnRleHRCcmVha2Rvd25Nb2RlUgRtb2RlEjIKFWFuY2hvcmVkX3RvdGFsX3Rva2Vu'
    'cxgCIAEoBFITYW5jaG9yZWRUb3RhbFRva2VucxIwChRyYXdfZXN0aW1hdGVkX3Rva2VucxgDIA'
    'EoBFIScmF3RXN0aW1hdGVkVG9rZW5zEkgKCmNhdGVnb3JpZXMYBCADKAsyKC52ZXJkb3IuY29y'
    'ZS52MS5Db250ZXh0Q2F0ZWdvcnlCcmVha2Rvd25SCmNhdGVnb3JpZXM=');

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
    {
      '1': 'composition',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContextCompositionBreakdown',
      '10': 'composition'
    },
  ],
};

/// Descriptor for `ContextWindowMetrics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contextWindowMetricsDescriptor = $convert.base64Decode(
    'ChRDb250ZXh0V2luZG93TWV0cmljcxIfCgt1c2VkX3Rva2VucxgBIAEoBFIKdXNlZFRva2Vucx'
    'IdCgptYXhfdG9rZW5zGAIgASgEUgltYXhUb2tlbnMSIQoMaW5wdXRfdG9rZW5zGAMgASgEUgtp'
    'bnB1dFRva2VucxIjCg1vdXRwdXRfdG9rZW5zGAQgASgEUgxvdXRwdXRUb2tlbnMSJQoOdGhvdW'
    'dodF90b2tlbnMYBSABKARSDXRob3VnaHRUb2tlbnMSKgoRY2FjaGVfcmVhZF90b2tlbnMYBiAB'
    'KARSD2NhY2hlUmVhZFRva2VucxIsChJjYWNoZV93cml0ZV90b2tlbnMYByABKARSEGNhY2hlV3'
    'JpdGVUb2tlbnMSHAoJY29tcGFjdGVkGAggASgIUgljb21wYWN0ZWQSTQoLY29tcG9zaXRpb24Y'
    'CSABKAsyKy52ZXJkb3IuY29yZS52MS5Db250ZXh0Q29tcG9zaXRpb25CcmVha2Rvd25SC2NvbX'
    'Bvc2l0aW9u');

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
    {'1': 'error_reason', '3': 6, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TurnSettledEvent.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [TurnSettledEvent_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use turnSettledEventDescriptor instead')
const TurnSettledEvent_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `TurnSettledEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List turnSettledEventDescriptor = $convert.base64Decode(
    'ChBUdXJuU2V0dGxlZEV2ZW50EjIKBnN0YXR1cxgBIAEoDjIaLnZlcmRvci5jb3JlLnYxLlR1cm'
    '5TdGF0dXNSBnN0YXR1cxIjCg1lcnJvcl9tZXNzYWdlGAIgASgJUgxlcnJvck1lc3NhZ2USOwoK'
    'dHVybl91c2FnZRgDIAEoCzIcLnZlcmRvci5jb3JlLnYxLlVzYWdlTWV0cmljc1IJdHVyblVzYW'
    'dlEh0KCnVuZG9fY291bnQYBCABKA1SCXVuZG9Db3VudBJLCg5jb250ZXh0X3dpbmRvdxgFIAEo'
    'CzIkLnZlcmRvci5jb3JlLnYxLkNvbnRleHRXaW5kb3dNZXRyaWNzUg1jb250ZXh0V2luZG93Ei'
    'EKDGVycm9yX3JlYXNvbhgGIAEoCVILZXJyb3JSZWFzb24SWgoOZXJyb3JfbWV0YWRhdGEYByAD'
    'KAsyMy52ZXJkb3IuY29yZS52MS5UdXJuU2V0dGxlZEV2ZW50LkVycm9yTWV0YWRhdGFFbnRyeV'
    'INZXJyb3JNZXRhZGF0YRpAChJFcnJvck1ldGFkYXRhRW50cnkSEAoDa2V5GAEgASgJUgNrZXkS'
    'FAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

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
    {
      '1': 'params',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SystemNoticeEvent.ParamsEntry',
      '10': 'params'
    },
  ],
  '3': [SystemNoticeEvent_ParamsEntry$json],
};

@$core.Deprecated('Use systemNoticeEventDescriptor instead')
const SystemNoticeEvent_ParamsEntry$json = {
  '1': 'ParamsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `SystemNoticeEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List systemNoticeEventDescriptor = $convert.base64Decode(
    'ChFTeXN0ZW1Ob3RpY2VFdmVudBIUCgVsZXZlbBgBIAEoCVIFbGV2ZWwSEgoEY29kZRgCIAEoCV'
    'IEY29kZRIYCgdtZXNzYWdlGAMgASgJUgdtZXNzYWdlEkUKBnBhcmFtcxgEIAMoCzItLnZlcmRv'
    'ci5jb3JlLnYxLlN5c3RlbU5vdGljZUV2ZW50LlBhcmFtc0VudHJ5UgZwYXJhbXMaOQoLUGFyYW'
    '1zRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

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

@$core.Deprecated('Use deliveryIssueDescriptor instead')
const DeliveryIssue$json = {
  '1': 'DeliveryIssue',
  '2': [
    {'1': 'delivery_id', '3': 1, '4': 1, '5': 9, '10': 'deliveryId'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'state', '3': 3, '4': 1, '5': 9, '10': 'state'},
  ],
};

/// Descriptor for `DeliveryIssue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deliveryIssueDescriptor = $convert.base64Decode(
    'Cg1EZWxpdmVyeUlzc3VlEh8KC2RlbGl2ZXJ5X2lkGAEgASgJUgpkZWxpdmVyeUlkEhIKBHRleH'
    'QYAiABKAlSBHRleHQSFAoFc3RhdGUYAyABKAlSBXN0YXRl');

@$core.Deprecated('Use queueUpdatedEventDescriptor instead')
const QueueUpdatedEvent$json = {
  '1': 'QueueUpdatedEvent',
  '2': [
    {'1': 'steering', '3': 1, '4': 3, '5': 9, '10': 'steering'},
    {'1': 'follow_up', '3': 2, '4': 3, '5': 9, '10': 'followUp'},
    {'1': 'paused', '3': 3, '4': 1, '5': 8, '10': 'paused'},
    {'1': 'delivery_id', '3': 4, '4': 1, '5': 9, '10': 'deliveryId'},
    {'1': 'delivery_state', '3': 5, '4': 1, '5': 9, '10': 'deliveryState'},
    {'1': 'reason', '3': 6, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'follow_up_ids', '3': 7, '4': 3, '5': 9, '10': 'followUpIds'},
    {
      '1': 'issues',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.DeliveryIssue',
      '10': 'issues'
    },
    {'1': 'issues_complete', '3': 9, '4': 1, '5': 8, '10': 'issuesComplete'},
    {'1': 'steering_ids', '3': 10, '4': 3, '5': 9, '10': 'steeringIds'},
    {'1': 'queue_revision', '3': 11, '4': 1, '5': 4, '10': 'queueRevision'},
  ],
};

/// Descriptor for `QueueUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queueUpdatedEventDescriptor = $convert.base64Decode(
    'ChFRdWV1ZVVwZGF0ZWRFdmVudBIaCghzdGVlcmluZxgBIAMoCVIIc3RlZXJpbmcSGwoJZm9sbG'
    '93X3VwGAIgAygJUghmb2xsb3dVcBIWCgZwYXVzZWQYAyABKAhSBnBhdXNlZBIfCgtkZWxpdmVy'
    'eV9pZBgEIAEoCVIKZGVsaXZlcnlJZBIlCg5kZWxpdmVyeV9zdGF0ZRgFIAEoCVINZGVsaXZlcn'
    'lTdGF0ZRIWCgZyZWFzb24YBiABKAlSBnJlYXNvbhIiCg1mb2xsb3dfdXBfaWRzGAcgAygJUgtm'
    'b2xsb3dVcElkcxI1CgZpc3N1ZXMYCCADKAsyHS52ZXJkb3IuY29yZS52MS5EZWxpdmVyeUlzc3'
    'VlUgZpc3N1ZXMSJwoPaXNzdWVzX2NvbXBsZXRlGAkgASgIUg5pc3N1ZXNDb21wbGV0ZRIhCgxz'
    'dGVlcmluZ19pZHMYCiADKAlSC3N0ZWVyaW5nSWRzEiUKDnF1ZXVlX3JldmlzaW9uGAsgASgEUg'
    '1xdWV1ZVJldmlzaW9u');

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
    {'1': 'model_id', '3': 11, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'model_provider', '3': 12, '4': 1, '5': 9, '10': 'modelProvider'},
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
    'X3VuaXhfbXMYCiABKANSDXVwZGF0ZWRVbml4TXMSGQoIbW9kZWxfaWQYCyABKAlSB21vZGVsSW'
    'QSJQoObW9kZWxfcHJvdmlkZXIYDCABKAlSDW1vZGVsUHJvdmlkZXI=');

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
    {'1': 'error_reason', '3': 5, '4': 1, '5': 9, '10': 'errorReason'},
    {
      '1': 'error_metadata',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.CompactionUpdatedEvent.ErrorMetadataEntry',
      '10': 'errorMetadata'
    },
  ],
  '3': [CompactionUpdatedEvent_ErrorMetadataEntry$json],
};

@$core.Deprecated('Use compactionUpdatedEventDescriptor instead')
const CompactionUpdatedEvent_ErrorMetadataEntry$json = {
  '1': 'ErrorMetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `CompactionUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List compactionUpdatedEventDescriptor = $convert.base64Decode(
    'ChZDb21wYWN0aW9uVXBkYXRlZEV2ZW50EiMKDWNvbXBhY3Rpb25faWQYASABKAlSDGNvbXBhY3'
    'Rpb25JZBIWCgZzdGF0dXMYAiABKAlSBnN0YXR1cxIYCgdzdW1tYXJ5GAMgASgJUgdzdW1tYXJ5'
    'EiMKDWVycm9yX21lc3NhZ2UYBCABKAlSDGVycm9yTWVzc2FnZRIhCgxlcnJvcl9yZWFzb24YBS'
    'ABKAlSC2Vycm9yUmVhc29uEmAKDmVycm9yX21ldGFkYXRhGAYgAygLMjkudmVyZG9yLmNvcmUu'
    'djEuQ29tcGFjdGlvblVwZGF0ZWRFdmVudC5FcnJvck1ldGFkYXRhRW50cnlSDWVycm9yTWV0YW'
    'RhdGEaQAoSRXJyb3JNZXRhZGF0YUVudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIg'
    'ASgJUgV2YWx1ZToCOAE=');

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
      '1': 'expected_segment_id',
      '3': 3,
      '4': 1,
      '5': 4,
      '10': 'expectedSegmentId'
    },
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
    {
      '1': 'manage_delivery',
      '3': 19,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ManageDeliveryCommand',
      '9': 0,
      '10': 'manageDelivery'
    },
    {
      '1': 'takeover_session',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TakeoverSessionCommand',
      '9': 0,
      '10': 'takeoverSession'
    },
    {
      '1': 'release_session_control',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ReleaseSessionControlCommand',
      '9': 0,
      '10': 'releaseSessionControl'
    },
    {
      '1': 'deliver_turn',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.DeliverTurnCommand',
      '9': 0,
      '10': 'deliverTurn'
    },
    {
      '1': 'cancel_pending_archive',
      '3': 23,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.CancelPendingArchiveCommand',
      '9': 0,
      '10': 'cancelPendingArchive'
    },
    {
      '1': 'run_quick_shell',
      '3': 24,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RunQuickShellCommand',
      '9': 0,
      '10': 'runQuickShell'
    },
    {
      '1': 'continue_quick_shell',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinueQuickShellCommand',
      '9': 0,
      '10': 'continueQuickShell'
    },
  ],
  '8': [
    {'1': 'command'},
  ],
};

/// Descriptor for `SendSessionCommandRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendSessionCommandRequestDescriptor = $convert.base64Decode(
    'ChlTZW5kU2Vzc2lvbkNvbW1hbmRSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
    '5JZBIiCg1jbGllbnRfY21kX2lkGAIgASgJUgtjbGllbnRDbWRJZBIuChNleHBlY3RlZF9zZWdt'
    'ZW50X2lkGAMgASgEUhFleHBlY3RlZFNlZ21lbnRJZBJECgtzdWJtaXRfdHVybhgKIAEoCzIhLn'
    'ZlcmRvci5jb3JlLnYxLlN1Ym1pdFR1cm5Db21tYW5kSABSCnN1Ym1pdFR1cm4SNAoFc3RlZXIY'
    'CyABKAsyHC52ZXJkb3IuY29yZS52MS5TdGVlckNvbW1hbmRIAFIFc3RlZXISPgoJZm9sbG93X3'
    'VwGAwgASgLMh8udmVyZG9yLmNvcmUudjEuRm9sbG93VXBDb21tYW5kSABSCGZvbGxvd1VwEkAK'
    'CWludGVycnVwdBgNIAEoCzIgLnZlcmRvci5jb3JlLnYxLkludGVycnVwdENvbW1hbmRIAFIJaW'
    '50ZXJydXB0ElMKEHJlc29sdmVfYXBwcm92YWwYDiABKAsyJi52ZXJkb3IuY29yZS52MS5SZXNv'
    'bHZlQXBwcm92YWxDb21tYW5kSABSD3Jlc29sdmVBcHByb3ZhbBJDCg1zbGFzaF9jb21tYW5kGA'
    '8gASgLMhwudmVyZG9yLmNvcmUudjEuU2xhc2hDb21tYW5kSABSDHNsYXNoQ29tbWFuZBJbChFz'
    'ZXRfY29uZmlnX29wdGlvbhgQIAEoCzItLnZlcmRvci5jb3JlLnYxLlNldFNlc3Npb25Db25maW'
    'dPcHRpb25Db21tYW5kSABSD3NldENvbmZpZ09wdGlvbhJECgtjbGVhcl9xdWV1ZRgRIAEoCzIh'
    'LnZlcmRvci5jb3JlLnYxLkNsZWFyUXVldWVDb21tYW5kSABSCmNsZWFyUXVldWUSUAoPY2FuY2'
    'VsX3N1YmFnZW50GBIgASgLMiUudmVyZG9yLmNvcmUudjEuQ2FuY2VsU3ViYWdlbnRDb21tYW5k'
    'SABSDmNhbmNlbFN1YmFnZW50ElAKD21hbmFnZV9kZWxpdmVyeRgTIAEoCzIlLnZlcmRvci5jb3'
    'JlLnYxLk1hbmFnZURlbGl2ZXJ5Q29tbWFuZEgAUg5tYW5hZ2VEZWxpdmVyeRJTChB0YWtlb3Zl'
    'cl9zZXNzaW9uGBQgASgLMiYudmVyZG9yLmNvcmUudjEuVGFrZW92ZXJTZXNzaW9uQ29tbWFuZE'
    'gAUg90YWtlb3ZlclNlc3Npb24SZgoXcmVsZWFzZV9zZXNzaW9uX2NvbnRyb2wYFSABKAsyLC52'
    'ZXJkb3IuY29yZS52MS5SZWxlYXNlU2Vzc2lvbkNvbnRyb2xDb21tYW5kSABSFXJlbGVhc2VTZX'
    'NzaW9uQ29udHJvbBJHCgxkZWxpdmVyX3R1cm4YFiABKAsyIi52ZXJkb3IuY29yZS52MS5EZWxp'
    'dmVyVHVybkNvbW1hbmRIAFILZGVsaXZlclR1cm4SYwoWY2FuY2VsX3BlbmRpbmdfYXJjaGl2ZR'
    'gXIAEoCzIrLnZlcmRvci5jb3JlLnYxLkNhbmNlbFBlbmRpbmdBcmNoaXZlQ29tbWFuZEgAUhRj'
    'YW5jZWxQZW5kaW5nQXJjaGl2ZRJOCg9ydW5fcXVpY2tfc2hlbGwYGCABKAsyJC52ZXJkb3IuY2'
    '9yZS52MS5SdW5RdWlja1NoZWxsQ29tbWFuZEgAUg1ydW5RdWlja1NoZWxsEl0KFGNvbnRpbnVl'
    'X3F1aWNrX3NoZWxsGBkgASgLMikudmVyZG9yLmNvcmUudjEuQ29udGludWVRdWlja1NoZWxsQ2'
    '9tbWFuZEgAUhJjb250aW51ZVF1aWNrU2hlbGxCCQoHY29tbWFuZA==');

@$core.Deprecated('Use runQuickShellCommandDescriptor instead')
const RunQuickShellCommand$json = {
  '1': 'RunQuickShellCommand',
  '2': [
    {'1': 'command', '3': 1, '4': 1, '5': 9, '10': 'command'},
    {'1': 'working_dir', '3': 2, '4': 1, '5': 9, '10': 'workingDir'},
    {'1': 'shell_hint', '3': 3, '4': 1, '5': 9, '10': 'shellHint'},
    {
      '1': 'source',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.QuickShellSource',
      '10': 'source'
    },
    {'1': 'auto_continue_ai', '3': 5, '4': 1, '5': 8, '10': 'autoContinueAi'},
    {'1': 'cols', '3': 6, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 7, '4': 1, '5': 13, '10': 'rows'},
    {'1': 'model_provider', '3': 8, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 9, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'workspace_root', '3': 10, '4': 1, '5': 9, '10': 'workspaceRoot'},
  ],
};

/// Descriptor for `RunQuickShellCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List runQuickShellCommandDescriptor = $convert.base64Decode(
    'ChRSdW5RdWlja1NoZWxsQ29tbWFuZBIYCgdjb21tYW5kGAEgASgJUgdjb21tYW5kEh8KC3dvcm'
    'tpbmdfZGlyGAIgASgJUgp3b3JraW5nRGlyEh0KCnNoZWxsX2hpbnQYAyABKAlSCXNoZWxsSGlu'
    'dBI4CgZzb3VyY2UYBCABKA4yIC52ZXJkb3IuY29yZS52MS5RdWlja1NoZWxsU291cmNlUgZzb3'
    'VyY2USKAoQYXV0b19jb250aW51ZV9haRgFIAEoCFIOYXV0b0NvbnRpbnVlQWkSEgoEY29scxgG'
    'IAEoDVIEY29scxISCgRyb3dzGAcgASgNUgRyb3dzEiUKDm1vZGVsX3Byb3ZpZGVyGAggASgJUg'
    '1tb2RlbFByb3ZpZGVyEhkKCG1vZGVsX2lkGAkgASgJUgdtb2RlbElkEiUKDndvcmtzcGFjZV9y'
    'b290GAogASgJUg13b3Jrc3BhY2VSb290');

@$core.Deprecated('Use continueQuickShellCommandDescriptor instead')
const ContinueQuickShellCommand$json = {
  '1': 'ContinueQuickShellCommand',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'user_note', '3': 2, '4': 1, '5': 9, '10': 'userNote'},
    {'1': 'detach_if_running', '3': 3, '4': 1, '5': 8, '10': 'detachIfRunning'},
    {'1': 'model_provider', '3': 4, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 5, '4': 1, '5': 9, '10': 'modelId'},
  ],
};

/// Descriptor for `ContinueQuickShellCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continueQuickShellCommandDescriptor = $convert.base64Decode(
    'ChlDb250aW51ZVF1aWNrU2hlbGxDb21tYW5kEhcKB3Rhc2tfaWQYASABKAlSBnRhc2tJZBIbCg'
    'l1c2VyX25vdGUYAiABKAlSCHVzZXJOb3RlEioKEWRldGFjaF9pZl9ydW5uaW5nGAMgASgIUg9k'
    'ZXRhY2hJZlJ1bm5pbmcSJQoObW9kZWxfcHJvdmlkZXIYBCABKAlSDW1vZGVsUHJvdmlkZXISGQ'
    'oIbW9kZWxfaWQYBSABKAlSB21vZGVsSWQ=');

@$core.Deprecated('Use cancelPendingArchiveCommandDescriptor instead')
const CancelPendingArchiveCommand$json = {
  '1': 'CancelPendingArchiveCommand',
};

/// Descriptor for `CancelPendingArchiveCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cancelPendingArchiveCommandDescriptor =
    $convert.base64Decode('ChtDYW5jZWxQZW5kaW5nQXJjaGl2ZUNvbW1hbmQ=');

@$core.Deprecated('Use deliverTurnCommandDescriptor instead')
const DeliverTurnCommand$json = {
  '1': 'DeliverTurnCommand',
  '2': [
    {
      '1': 'content',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SubmitTurnCommand',
      '10': 'content'
    },
    {
      '1': 'intent',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.DeliveryIntent',
      '10': 'intent'
    },
    {
      '1': 'reply_to_question_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'replyToQuestionId'
    },
    {
      '1': 'expected_turn_id',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'expectedTurnId',
      '17': true
    },
  ],
  '8': [
    {'1': '_expected_turn_id'},
  ],
};

/// Descriptor for `DeliverTurnCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deliverTurnCommandDescriptor = $convert.base64Decode(
    'ChJEZWxpdmVyVHVybkNvbW1hbmQSOwoHY29udGVudBgBIAEoCzIhLnZlcmRvci5jb3JlLnYxLl'
    'N1Ym1pdFR1cm5Db21tYW5kUgdjb250ZW50EjYKBmludGVudBgCIAEoDjIeLnZlcmRvci5jb3Jl'
    'LnYxLkRlbGl2ZXJ5SW50ZW50UgZpbnRlbnQSLwoUcmVwbHlfdG9fcXVlc3Rpb25faWQYAyABKA'
    'lSEXJlcGx5VG9RdWVzdGlvbklkEi0KEGV4cGVjdGVkX3R1cm5faWQYBCABKAlIAFIOZXhwZWN0'
    'ZWRUdXJuSWSIAQFCEwoRX2V4cGVjdGVkX3R1cm5faWQ=');

@$core.Deprecated('Use takeoverSessionCommandDescriptor instead')
const TakeoverSessionCommand$json = {
  '1': 'TakeoverSessionCommand',
  '2': [
    {
      '1': 'interrupt_active_turn',
      '3': 1,
      '4': 1,
      '5': 8,
      '10': 'interruptActiveTurn'
    },
    {'1': 'reason', '3': 2, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `TakeoverSessionCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List takeoverSessionCommandDescriptor =
    $convert.base64Decode(
        'ChZUYWtlb3ZlclNlc3Npb25Db21tYW5kEjIKFWludGVycnVwdF9hY3RpdmVfdHVybhgBIAEoCF'
        'ITaW50ZXJydXB0QWN0aXZlVHVybhIWCgZyZWFzb24YAiABKAlSBnJlYXNvbg==');

@$core.Deprecated('Use releaseSessionControlCommandDescriptor instead')
const ReleaseSessionControlCommand$json = {
  '1': 'ReleaseSessionControlCommand',
  '2': [
    {
      '1': 'interrupt_if_running',
      '3': 1,
      '4': 1,
      '5': 8,
      '10': 'interruptIfRunning'
    },
    {'1': 'handback_note', '3': 2, '4': 1, '5': 9, '10': 'handbackNote'},
  ],
};

/// Descriptor for `ReleaseSessionControlCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List releaseSessionControlCommandDescriptor =
    $convert.base64Decode(
        'ChxSZWxlYXNlU2Vzc2lvbkNvbnRyb2xDb21tYW5kEjAKFGludGVycnVwdF9pZl9ydW5uaW5nGA'
        'EgASgIUhJpbnRlcnJ1cHRJZlJ1bm5pbmcSIwoNaGFuZGJhY2tfbm90ZRgCIAEoCVIMaGFuZGJh'
        'Y2tOb3Rl');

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
    {'1': 'is_decision_reply', '3': 6, '4': 1, '5': 8, '10': 'isDecisionReply'},
  ],
};

/// Descriptor for `SubmitTurnCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List submitTurnCommandDescriptor = $convert.base64Decode(
    'ChFTdWJtaXRUdXJuQ29tbWFuZBIWCgZwcm9tcHQYASABKAlSBnByb21wdBIaCghtZW50aW9ucx'
    'gCIAMoCVIIbWVudGlvbnMSJQoObW9kZWxfcHJvdmlkZXIYAyABKAlSDW1vZGVsUHJvdmlkZXIS'
    'GQoIbW9kZWxfaWQYBCABKAlSB21vZGVsSWQSQAoLYXR0YWNobWVudHMYBSADKAsyHi52ZXJkb3'
    'IuY29yZS52MS5UdXJuQXR0YWNobWVudFILYXR0YWNobWVudHMSKgoRaXNfZGVjaXNpb25fcmVw'
    'bHkYBiABKAhSD2lzRGVjaXNpb25SZXBseQ==');

@$core.Deprecated('Use steerCommandDescriptor instead')
const SteerCommand$json = {
  '1': 'SteerCommand',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
    {'1': 'expected_turn_id', '3': 2, '4': 1, '5': 9, '10': 'expectedTurnId'},
    {'1': 'mentions', '3': 3, '4': 3, '5': 9, '10': 'mentions'},
    {'1': 'model_provider', '3': 4, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 5, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'attachments',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TurnAttachment',
      '10': 'attachments'
    },
  ],
};

/// Descriptor for `SteerCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List steerCommandDescriptor = $convert.base64Decode(
    'CgxTdGVlckNvbW1hbmQSEgoEdGV4dBgBIAEoCVIEdGV4dBIoChBleHBlY3RlZF90dXJuX2lkGA'
    'IgASgJUg5leHBlY3RlZFR1cm5JZBIaCghtZW50aW9ucxgDIAMoCVIIbWVudGlvbnMSJQoObW9k'
    'ZWxfcHJvdmlkZXIYBCABKAlSDW1vZGVsUHJvdmlkZXISGQoIbW9kZWxfaWQYBSABKAlSB21vZG'
    'VsSWQSQAoLYXR0YWNobWVudHMYBiADKAsyHi52ZXJkb3IuY29yZS52MS5UdXJuQXR0YWNobWVu'
    'dFILYXR0YWNobWVudHM=');

@$core.Deprecated('Use followUpCommandDescriptor instead')
const FollowUpCommand$json = {
  '1': 'FollowUpCommand',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
    {'1': 'expected_turn_id', '3': 2, '4': 1, '5': 9, '10': 'expectedTurnId'},
    {'1': 'mentions', '3': 3, '4': 3, '5': 9, '10': 'mentions'},
    {'1': 'model_provider', '3': 4, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 5, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'attachments',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TurnAttachment',
      '10': 'attachments'
    },
    {'1': 'is_decision_reply', '3': 7, '4': 1, '5': 8, '10': 'isDecisionReply'},
  ],
};

/// Descriptor for `FollowUpCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List followUpCommandDescriptor = $convert.base64Decode(
    'Cg9Gb2xsb3dVcENvbW1hbmQSEgoEdGV4dBgBIAEoCVIEdGV4dBIoChBleHBlY3RlZF90dXJuX2'
    'lkGAIgASgJUg5leHBlY3RlZFR1cm5JZBIaCghtZW50aW9ucxgDIAMoCVIIbWVudGlvbnMSJQoO'
    'bW9kZWxfcHJvdmlkZXIYBCABKAlSDW1vZGVsUHJvdmlkZXISGQoIbW9kZWxfaWQYBSABKAlSB2'
    '1vZGVsSWQSQAoLYXR0YWNobWVudHMYBiADKAsyHi52ZXJkb3IuY29yZS52MS5UdXJuQXR0YWNo'
    'bWVudFILYXR0YWNobWVudHMSKgoRaXNfZGVjaXNpb25fcmVwbHkYByABKAhSD2lzRGVjaXNpb2'
    '5SZXBseQ==');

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

@$core.Deprecated('Use manageDeliveryCommandDescriptor instead')
const ManageDeliveryCommand$json = {
  '1': 'ManageDeliveryCommand',
  '2': [
    {
      '1': 'acknowledge_delivery_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '10': 'acknowledgeDeliveryId'
    },
    {
      '1': 'withdraw_delivery_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'withdrawDeliveryId'
    },
    {'1': 'resume_queue', '3': 3, '4': 1, '5': 8, '10': 'resumeQueue'},
    {
      '1': 'promote_delivery_id',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'promoteDeliveryId'
    },
    {
      '1': 'dispatch_now_delivery_id',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'dispatchNowDeliveryId'
    },
    {'1': 'pause_queue', '3': 6, '4': 1, '5': 8, '10': 'pauseQueue'},
    {
      '1': 'reorder_delivery_ids',
      '3': 7,
      '4': 3,
      '5': 9,
      '10': 'reorderDeliveryIds'
    },
    {
      '1': 'expected_queue_revision',
      '3': 8,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'expectedQueueRevision',
      '17': true
    },
    {
      '1': 'insert_now_delivery_id',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'insertNowDeliveryId'
    },
  ],
  '8': [
    {'1': '_expected_queue_revision'},
  ],
};

/// Descriptor for `ManageDeliveryCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List manageDeliveryCommandDescriptor = $convert.base64Decode(
    'ChVNYW5hZ2VEZWxpdmVyeUNvbW1hbmQSNgoXYWNrbm93bGVkZ2VfZGVsaXZlcnlfaWQYASABKA'
    'lSFWFja25vd2xlZGdlRGVsaXZlcnlJZBIwChR3aXRoZHJhd19kZWxpdmVyeV9pZBgCIAEoCVIS'
    'd2l0aGRyYXdEZWxpdmVyeUlkEiEKDHJlc3VtZV9xdWV1ZRgDIAEoCFILcmVzdW1lUXVldWUSLg'
    'oTcHJvbW90ZV9kZWxpdmVyeV9pZBgEIAEoCVIRcHJvbW90ZURlbGl2ZXJ5SWQSNwoYZGlzcGF0'
    'Y2hfbm93X2RlbGl2ZXJ5X2lkGAUgASgJUhVkaXNwYXRjaE5vd0RlbGl2ZXJ5SWQSHwoLcGF1c2'
    'VfcXVldWUYBiABKAhSCnBhdXNlUXVldWUSMAoUcmVvcmRlcl9kZWxpdmVyeV9pZHMYByADKAlS'
    'EnJlb3JkZXJEZWxpdmVyeUlkcxI7ChdleHBlY3RlZF9xdWV1ZV9yZXZpc2lvbhgIIAEoBEgAUh'
    'VleHBlY3RlZFF1ZXVlUmV2aXNpb26IAQESMwoWaW5zZXJ0X25vd19kZWxpdmVyeV9pZBgJIAEo'
    'CVITaW5zZXJ0Tm93RGVsaXZlcnlJZEIaChhfZXhwZWN0ZWRfcXVldWVfcmV2aXNpb24=');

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
    {'1': 'operation_id', '3': 8, '4': 1, '5': 9, '10': 'operationId'},
    {'1': 'delivery_id', '3': 9, '4': 1, '5': 9, '10': 'deliveryId'},
    {
      '1': 'disposition',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.DeliveryDisposition',
      '10': 'disposition'
    },
    {
      '1': 'operation_state',
      '3': 11,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommandOperationState',
      '10': 'operationState'
    },
    {'1': 'state_revision', '3': 12, '4': 1, '5': 4, '10': 'stateRevision'},
    {'1': 'client_cmd_id', '3': 13, '4': 1, '5': 9, '10': 'clientCmdId'},
    {
      '1': 'approval_execution',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalExecution',
      '10': 'approvalExecution'
    },
    {
      '1': 'restored_attachments',
      '3': 15,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TurnAttachment',
      '10': 'restoredAttachments'
    },
  ],
};

/// Descriptor for `SendSessionCommandResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendSessionCommandResponseDescriptor = $convert.base64Decode(
    'ChpTZW5kU2Vzc2lvbkNvbW1hbmRSZXNwb25zZRI4CgZzdGF0dXMYASABKA4yIC52ZXJkb3IuY2'
    '9yZS52MS5Db21tYW5kQWNrU3RhdHVzUgZzdGF0dXMSEAoDc2VxGAIgASgEUgNzZXESFwoHdHVy'
    'bl9pZBgDIAEoCVIGdHVybklkEhgKB21lc3NhZ2UYBCABKAlSB21lc3NhZ2USMQoVcmVzb2x2ZW'
    'RfYnlfY2xpZW50X2lkGAUgASgJUhJyZXNvbHZlZEJ5Q2xpZW50SWQSKQoQY2xlYXJlZF9zdGVl'
    'cmluZxgGIAMoCVIPY2xlYXJlZFN0ZWVyaW5nEioKEWNsZWFyZWRfZm9sbG93X3VwGAcgAygJUg'
    '9jbGVhcmVkRm9sbG93VXASIQoMb3BlcmF0aW9uX2lkGAggASgJUgtvcGVyYXRpb25JZBIfCgtk'
    'ZWxpdmVyeV9pZBgJIAEoCVIKZGVsaXZlcnlJZBJFCgtkaXNwb3NpdGlvbhgKIAEoDjIjLnZlcm'
    'Rvci5jb3JlLnYxLkRlbGl2ZXJ5RGlzcG9zaXRpb25SC2Rpc3Bvc2l0aW9uEk4KD29wZXJhdGlv'
    'bl9zdGF0ZRgLIAEoDjIlLnZlcmRvci5jb3JlLnYxLkNvbW1hbmRPcGVyYXRpb25TdGF0ZVIOb3'
    'BlcmF0aW9uU3RhdGUSJQoOc3RhdGVfcmV2aXNpb24YDCABKARSDXN0YXRlUmV2aXNpb24SIgoN'
    'Y2xpZW50X2NtZF9pZBgNIAEoCVILY2xpZW50Q21kSWQSUAoSYXBwcm92YWxfZXhlY3V0aW9uGA'
    '4gASgLMiEudmVyZG9yLmNvcmUudjEuQXBwcm92YWxFeGVjdXRpb25SEWFwcHJvdmFsRXhlY3V0'
    'aW9uElEKFHJlc3RvcmVkX2F0dGFjaG1lbnRzGA8gAygLMh4udmVyZG9yLmNvcmUudjEuVHVybk'
    'F0dGFjaG1lbnRSE3Jlc3RvcmVkQXR0YWNobWVudHM=');

@$core.Deprecated('Use getSessionCommandResultRequestDescriptor instead')
const GetSessionCommandResultRequest$json = {
  '1': 'GetSessionCommandResultRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'client_cmd_id', '3': 2, '4': 1, '5': 9, '10': 'clientCmdId'},
  ],
};

/// Descriptor for `GetSessionCommandResultRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionCommandResultRequestDescriptor =
    $convert.base64Decode(
        'Ch5HZXRTZXNzaW9uQ29tbWFuZFJlc3VsdFJlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2'
        'Vzc2lvbklkEiIKDWNsaWVudF9jbWRfaWQYAiABKAlSC2NsaWVudENtZElk');

@$core.Deprecated('Use getSessionCommandResultResponseDescriptor instead')
const GetSessionCommandResultResponse$json = {
  '1': 'GetSessionCommandResultResponse',
  '2': [
    {'1': 'found', '3': 1, '4': 1, '5': 8, '10': 'found'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommandAckStatus',
      '10': 'status'
    },
    {'1': 'seq', '3': 3, '4': 1, '5': 4, '10': 'seq'},
    {'1': 'turn_id', '3': 4, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'message', '3': 5, '4': 1, '5': 9, '10': 'message'},
    {'1': 'operation_id', '3': 6, '4': 1, '5': 9, '10': 'operationId'},
    {'1': 'delivery_id', '3': 7, '4': 1, '5': 9, '10': 'deliveryId'},
    {
      '1': 'disposition',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.DeliveryDisposition',
      '10': 'disposition'
    },
    {
      '1': 'operation_state',
      '3': 9,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.CommandOperationState',
      '10': 'operationState'
    },
    {'1': 'state_revision', '3': 10, '4': 1, '5': 4, '10': 'stateRevision'},
    {'1': 'client_cmd_id', '3': 11, '4': 1, '5': 9, '10': 'clientCmdId'},
    {
      '1': 'approval_execution',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ApprovalExecution',
      '10': 'approvalExecution'
    },
  ],
};

/// Descriptor for `GetSessionCommandResultResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionCommandResultResponseDescriptor = $convert.base64Decode(
    'Ch9HZXRTZXNzaW9uQ29tbWFuZFJlc3VsdFJlc3BvbnNlEhQKBWZvdW5kGAEgASgIUgVmb3VuZB'
    'I4CgZzdGF0dXMYAiABKA4yIC52ZXJkb3IuY29yZS52MS5Db21tYW5kQWNrU3RhdHVzUgZzdGF0'
    'dXMSEAoDc2VxGAMgASgEUgNzZXESFwoHdHVybl9pZBgEIAEoCVIGdHVybklkEhgKB21lc3NhZ2'
    'UYBSABKAlSB21lc3NhZ2USIQoMb3BlcmF0aW9uX2lkGAYgASgJUgtvcGVyYXRpb25JZBIfCgtk'
    'ZWxpdmVyeV9pZBgHIAEoCVIKZGVsaXZlcnlJZBJFCgtkaXNwb3NpdGlvbhgIIAEoDjIjLnZlcm'
    'Rvci5jb3JlLnYxLkRlbGl2ZXJ5RGlzcG9zaXRpb25SC2Rpc3Bvc2l0aW9uEk4KD29wZXJhdGlv'
    'bl9zdGF0ZRgJIAEoDjIlLnZlcmRvci5jb3JlLnYxLkNvbW1hbmRPcGVyYXRpb25TdGF0ZVIOb3'
    'BlcmF0aW9uU3RhdGUSJQoOc3RhdGVfcmV2aXNpb24YCiABKARSDXN0YXRlUmV2aXNpb24SIgoN'
    'Y2xpZW50X2NtZF9pZBgLIAEoCVILY2xpZW50Q21kSWQSUAoSYXBwcm92YWxfZXhlY3V0aW9uGA'
    'wgASgLMiEudmVyZG9yLmNvcmUudjEuQXBwcm92YWxFeGVjdXRpb25SEWFwcHJvdmFsRXhlY3V0'
    'aW9u');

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
    {'1': 'session_count', '3': 7, '4': 1, '5': 13, '10': 'sessionCount'},
    {'1': 'repo_count', '3': 8, '4': 1, '5': 13, '10': 'repoCount'},
  ],
};

/// Descriptor for `SessionTagDefinition`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionTagDefinitionDescriptor = $convert.base64Decode(
    'ChRTZXNzaW9uVGFnRGVmaW5pdGlvbhIVCgZ0YWdfaWQYASABKAlSBXRhZ0lkEhIKBG5hbWUYAi'
    'ABKAlSBG5hbWUSEgoEaWNvbhgDIAEoCVIEaWNvbhIfCgtjb2xvcl90b2tlbhgEIAEoCVIKY29s'
    'b3JUb2tlbhImCg9jcmVhdGVkX3VuaXhfbXMYBSABKANSDWNyZWF0ZWRVbml4TXMSJgoPdXBkYX'
    'RlZF91bml4X21zGAYgASgDUg11cGRhdGVkVW5peE1zEiMKDXNlc3Npb25fY291bnQYByABKA1S'
    'DHNlc3Npb25Db3VudBIdCgpyZXBvX2NvdW50GAggASgNUglyZXBvQ291bnQ=');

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

@$core.Deprecated('Use batchDeleteTagDefinitionsRequestDescriptor instead')
const BatchDeleteTagDefinitionsRequest$json = {
  '1': 'BatchDeleteTagDefinitionsRequest',
  '2': [
    {'1': 'tag_ids', '3': 1, '4': 3, '5': 9, '10': 'tagIds'},
  ],
};

/// Descriptor for `BatchDeleteTagDefinitionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchDeleteTagDefinitionsRequestDescriptor =
    $convert.base64Decode(
        'CiBCYXRjaERlbGV0ZVRhZ0RlZmluaXRpb25zUmVxdWVzdBIXCgd0YWdfaWRzGAEgAygJUgZ0YW'
        'dJZHM=');

@$core.Deprecated('Use batchDeleteTagDefinitionsResponseDescriptor instead')
const BatchDeleteTagDefinitionsResponse$json = {
  '1': 'BatchDeleteTagDefinitionsResponse',
  '2': [
    {'1': 'deleted_count', '3': 1, '4': 1, '5': 13, '10': 'deletedCount'},
    {
      '1': 'affected_session_count',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'affectedSessionCount'
    },
    {
      '1': 'affected_repo_count',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'affectedRepoCount'
    },
  ],
};

/// Descriptor for `BatchDeleteTagDefinitionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchDeleteTagDefinitionsResponseDescriptor =
    $convert.base64Decode(
        'CiFCYXRjaERlbGV0ZVRhZ0RlZmluaXRpb25zUmVzcG9uc2USIwoNZGVsZXRlZF9jb3VudBgBIA'
        'EoDVIMZGVsZXRlZENvdW50EjQKFmFmZmVjdGVkX3Nlc3Npb25fY291bnQYAiABKA1SFGFmZmVj'
        'dGVkU2Vzc2lvbkNvdW50Ei4KE2FmZmVjdGVkX3JlcG9fY291bnQYAyABKA1SEWFmZmVjdGVkUm'
        'Vwb0NvdW50');

@$core.Deprecated('Use mergeTagDefinitionsRequestDescriptor instead')
const MergeTagDefinitionsRequest$json = {
  '1': 'MergeTagDefinitionsRequest',
  '2': [
    {'1': 'source_tag_ids', '3': 1, '4': 3, '5': 9, '10': 'sourceTagIds'},
    {'1': 'target_tag_id', '3': 2, '4': 1, '5': 9, '10': 'targetTagId'},
  ],
};

/// Descriptor for `MergeTagDefinitionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mergeTagDefinitionsRequestDescriptor =
    $convert.base64Decode(
        'ChpNZXJnZVRhZ0RlZmluaXRpb25zUmVxdWVzdBIkCg5zb3VyY2VfdGFnX2lkcxgBIAMoCVIMc2'
        '91cmNlVGFnSWRzEiIKDXRhcmdldF90YWdfaWQYAiABKAlSC3RhcmdldFRhZ0lk');

@$core.Deprecated('Use mergeTagDefinitionsResponseDescriptor instead')
const MergeTagDefinitionsResponse$json = {
  '1': 'MergeTagDefinitionsResponse',
  '2': [
    {
      '1': 'target_tag',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionTagDefinition',
      '10': 'targetTag'
    },
    {'1': 'merged_tag_count', '3': 2, '4': 1, '5': 13, '10': 'mergedTagCount'},
    {
      '1': 'affected_session_count',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'affectedSessionCount'
    },
    {
      '1': 'affected_repo_count',
      '3': 4,
      '4': 1,
      '5': 13,
      '10': 'affectedRepoCount'
    },
  ],
};

/// Descriptor for `MergeTagDefinitionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mergeTagDefinitionsResponseDescriptor = $convert.base64Decode(
    'ChtNZXJnZVRhZ0RlZmluaXRpb25zUmVzcG9uc2USQwoKdGFyZ2V0X3RhZxgBIAEoCzIkLnZlcm'
    'Rvci5jb3JlLnYxLlNlc3Npb25UYWdEZWZpbml0aW9uUgl0YXJnZXRUYWcSKAoQbWVyZ2VkX3Rh'
    'Z19jb3VudBgCIAEoDVIObWVyZ2VkVGFnQ291bnQSNAoWYWZmZWN0ZWRfc2Vzc2lvbl9jb3VudB'
    'gDIAEoDVIUYWZmZWN0ZWRTZXNzaW9uQ291bnQSLgoTYWZmZWN0ZWRfcmVwb19jb3VudBgEIAEo'
    'DVIRYWZmZWN0ZWRSZXBvQ291bnQ=');

@$core.Deprecated('Use batchUpdateSessionTagsRequestDescriptor instead')
const BatchUpdateSessionTagsRequest$json = {
  '1': 'BatchUpdateSessionTagsRequest',
  '2': [
    {'1': 'session_ids', '3': 1, '4': 3, '5': 9, '10': 'sessionIds'},
    {'1': 'add_tag_ids', '3': 2, '4': 3, '5': 9, '10': 'addTagIds'},
    {'1': 'remove_tag_ids', '3': 3, '4': 3, '5': 9, '10': 'removeTagIds'},
  ],
};

/// Descriptor for `BatchUpdateSessionTagsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchUpdateSessionTagsRequestDescriptor =
    $convert.base64Decode(
        'Ch1CYXRjaFVwZGF0ZVNlc3Npb25UYWdzUmVxdWVzdBIfCgtzZXNzaW9uX2lkcxgBIAMoCVIKc2'
        'Vzc2lvbklkcxIeCgthZGRfdGFnX2lkcxgCIAMoCVIJYWRkVGFnSWRzEiQKDnJlbW92ZV90YWdf'
        'aWRzGAMgAygJUgxyZW1vdmVUYWdJZHM=');

@$core.Deprecated('Use batchUpdateSessionTagsResponseDescriptor instead')
const BatchUpdateSessionTagsResponse$json = {
  '1': 'BatchUpdateSessionTagsResponse',
  '2': [
    {'1': 'updated_count', '3': 1, '4': 1, '5': 13, '10': 'updatedCount'},
    {
      '1': 'skipped_archived_count',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'skippedArchivedCount'
    },
    {
      '1': 'skipped_limit_count',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'skippedLimitCount'
    },
  ],
};

/// Descriptor for `BatchUpdateSessionTagsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchUpdateSessionTagsResponseDescriptor =
    $convert.base64Decode(
        'Ch5CYXRjaFVwZGF0ZVNlc3Npb25UYWdzUmVzcG9uc2USIwoNdXBkYXRlZF9jb3VudBgBIAEoDV'
        'IMdXBkYXRlZENvdW50EjQKFnNraXBwZWRfYXJjaGl2ZWRfY291bnQYAiABKA1SFHNraXBwZWRB'
        'cmNoaXZlZENvdW50Ei4KE3NraXBwZWRfbGltaXRfY291bnQYAyABKA1SEXNraXBwZWRMaW1pdE'
        'NvdW50');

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
    {
      '1': 'snapshot_expires_unix_ms',
      '3': 24,
      '4': 1,
      '5': 3,
      '10': 'snapshotExpiresUnixMs'
    },
    {
      '1': 'snapshot_purged_unix_ms',
      '3': 25,
      '4': 1,
      '5': 3,
      '10': 'snapshotPurgedUnixMs'
    },
    {
      '1': 'snapshot_skip_reason',
      '3': 26,
      '4': 1,
      '5': 9,
      '10': 'snapshotSkipReason'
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
    'ZVIUY3VycmVudFdvcmt0cmVlU3RhdGUSNwoYc25hcHNob3RfZXhwaXJlc191bml4X21zGBggAS'
    'gDUhVzbmFwc2hvdEV4cGlyZXNVbml4TXMSNQoXc25hcHNob3RfcHVyZ2VkX3VuaXhfbXMYGSAB'
    'KANSFHNuYXBzaG90UHVyZ2VkVW5peE1zEjAKFHNuYXBzaG90X3NraXBfcmVhc29uGBogASgJUh'
    'JzbmFwc2hvdFNraXBSZWFzb24=');

@$core.Deprecated('Use previewArchiveSessionRequestDescriptor instead')
const PreviewArchiveSessionRequest$json = {
  '1': 'PreviewArchiveSessionRequest',
  '2': [
    {'1': 'session_ids', '3': 1, '4': 3, '5': 9, '10': 'sessionIds'},
  ],
};

/// Descriptor for `PreviewArchiveSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previewArchiveSessionRequestDescriptor =
    $convert.base64Decode(
        'ChxQcmV2aWV3QXJjaGl2ZVNlc3Npb25SZXF1ZXN0Eh8KC3Nlc3Npb25faWRzGAEgAygJUgpzZX'
        'NzaW9uSWRz');

@$core.Deprecated('Use archiveMainRepoNoticeDescriptor instead')
const ArchiveMainRepoNotice$json = {
  '1': 'ArchiveMainRepoNotice',
  '2': [
    {'1': 'mount_key', '3': 1, '4': 1, '5': 9, '10': 'mountKey'},
    {'1': 'repo_id', '3': 2, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'mount_alias', '3': 3, '4': 1, '5': 9, '10': 'mountAlias'},
    {'1': 'origin_root_path', '3': 4, '4': 1, '5': 9, '10': 'originRootPath'},
    {'1': 'current_branch', '3': 5, '4': 1, '5': 9, '10': 'currentBranch'},
    {'1': 'is_dirty', '3': 6, '4': 1, '5': 8, '10': 'isDirty'},
    {
      '1': 'changed_file_count',
      '3': 7,
      '4': 1,
      '5': 13,
      '10': 'changedFileCount'
    },
    {
      '1': 'untracked_file_count',
      '3': 8,
      '4': 1,
      '5': 13,
      '10': 'untrackedFileCount'
    },
    {
      '1': 'status_unavailable',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'statusUnavailable'
    },
  ],
};

/// Descriptor for `ArchiveMainRepoNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List archiveMainRepoNoticeDescriptor = $convert.base64Decode(
    'ChVBcmNoaXZlTWFpblJlcG9Ob3RpY2USGwoJbW91bnRfa2V5GAEgASgJUghtb3VudEtleRIXCg'
    'dyZXBvX2lkGAIgASgJUgZyZXBvSWQSHwoLbW91bnRfYWxpYXMYAyABKAlSCm1vdW50QWxpYXMS'
    'KAoQb3JpZ2luX3Jvb3RfcGF0aBgEIAEoCVIOb3JpZ2luUm9vdFBhdGgSJQoOY3VycmVudF9icm'
    'FuY2gYBSABKAlSDWN1cnJlbnRCcmFuY2gSGQoIaXNfZGlydHkYBiABKAhSB2lzRGlydHkSLAoS'
    'Y2hhbmdlZF9maWxlX2NvdW50GAcgASgNUhBjaGFuZ2VkRmlsZUNvdW50EjAKFHVudHJhY2tlZF'
    '9maWxlX2NvdW50GAggASgNUhJ1bnRyYWNrZWRGaWxlQ291bnQSLQoSc3RhdHVzX3VuYXZhaWxh'
    'YmxlGAkgASgIUhFzdGF0dXNVbmF2YWlsYWJsZQ==');

@$core.Deprecated('Use archiveWorktreePreviewDescriptor instead')
const ArchiveWorktreePreview$json = {
  '1': 'ArchiveWorktreePreview',
  '2': [
    {'1': 'mount_key', '3': 1, '4': 1, '5': 9, '10': 'mountKey'},
    {'1': 'repo_id', '3': 2, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'mount_alias', '3': 3, '4': 1, '5': 9, '10': 'mountAlias'},
    {'1': 'origin_root_path', '3': 4, '4': 1, '5': 9, '10': 'originRootPath'},
    {'1': 'worktree_path', '3': 5, '4': 1, '5': 9, '10': 'worktreePath'},
    {'1': 'worktree_branch', '3': 6, '4': 1, '5': 9, '10': 'worktreeBranch'},
    {'1': 'main_branch', '3': 7, '4': 1, '5': 9, '10': 'mainBranch'},
    {'1': 'ahead_count', '3': 8, '4': 1, '5': 5, '10': 'aheadCount'},
    {'1': 'behind_count', '3': 9, '4': 1, '5': 5, '10': 'behindCount'},
    {'1': 'is_dirty', '3': 10, '4': 1, '5': 8, '10': 'isDirty'},
    {
      '1': 'changed_file_count',
      '3': 11,
      '4': 1,
      '5': 13,
      '10': 'changedFileCount'
    },
    {
      '1': 'untracked_file_count',
      '3': 12,
      '4': 1,
      '5': 13,
      '10': 'untrackedFileCount'
    },
    {'1': 'is_shared', '3': 13, '4': 1, '5': 8, '10': 'isShared'},
    {'1': 'dir_missing', '3': 14, '4': 1, '5': 8, '10': 'dirMissing'},
    {'1': 'can_snapshot', '3': 15, '4': 1, '5': 8, '10': 'canSnapshot'},
    {'1': 'can_force_remove', '3': 16, '4': 1, '5': 8, '10': 'canForceRemove'},
    {
      '1': 'risk_level',
      '3': 17,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveRiskLevel',
      '10': 'riskLevel'
    },
    {'1': 'risk_reason_code', '3': 18, '4': 1, '5': 9, '10': 'riskReasonCode'},
    {'1': 'risk_detail', '3': 19, '4': 1, '5': 9, '10': 'riskDetail'},
    {'1': 'skipped_entries', '3': 20, '4': 3, '5': 9, '10': 'skippedEntries'},
    {
      '1': 'recommended_action',
      '3': 21,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveWorktreeAction',
      '10': 'recommendedAction'
    },
  ],
};

/// Descriptor for `ArchiveWorktreePreview`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List archiveWorktreePreviewDescriptor = $convert.base64Decode(
    'ChZBcmNoaXZlV29ya3RyZWVQcmV2aWV3EhsKCW1vdW50X2tleRgBIAEoCVIIbW91bnRLZXkSFw'
    'oHcmVwb19pZBgCIAEoCVIGcmVwb0lkEh8KC21vdW50X2FsaWFzGAMgASgJUgptb3VudEFsaWFz'
    'EigKEG9yaWdpbl9yb290X3BhdGgYBCABKAlSDm9yaWdpblJvb3RQYXRoEiMKDXdvcmt0cmVlX3'
    'BhdGgYBSABKAlSDHdvcmt0cmVlUGF0aBInCg93b3JrdHJlZV9icmFuY2gYBiABKAlSDndvcmt0'
    'cmVlQnJhbmNoEh8KC21haW5fYnJhbmNoGAcgASgJUgptYWluQnJhbmNoEh8KC2FoZWFkX2NvdW'
    '50GAggASgFUgphaGVhZENvdW50EiEKDGJlaGluZF9jb3VudBgJIAEoBVILYmVoaW5kQ291bnQS'
    'GQoIaXNfZGlydHkYCiABKAhSB2lzRGlydHkSLAoSY2hhbmdlZF9maWxlX2NvdW50GAsgASgNUh'
    'BjaGFuZ2VkRmlsZUNvdW50EjAKFHVudHJhY2tlZF9maWxlX2NvdW50GAwgASgNUhJ1bnRyYWNr'
    'ZWRGaWxlQ291bnQSGwoJaXNfc2hhcmVkGA0gASgIUghpc1NoYXJlZBIfCgtkaXJfbWlzc2luZx'
    'gOIAEoCFIKZGlyTWlzc2luZxIhCgxjYW5fc25hcHNob3QYDyABKAhSC2NhblNuYXBzaG90EigK'
    'EGNhbl9mb3JjZV9yZW1vdmUYECABKAhSDmNhbkZvcmNlUmVtb3ZlEj8KCnJpc2tfbGV2ZWwYES'
    'ABKA4yIC52ZXJkb3IuY29yZS52MS5BcmNoaXZlUmlza0xldmVsUglyaXNrTGV2ZWwSKAoQcmlz'
    'a19yZWFzb25fY29kZRgSIAEoCVIOcmlza1JlYXNvbkNvZGUSHwoLcmlza19kZXRhaWwYEyABKA'
    'lSCnJpc2tEZXRhaWwSJwoPc2tpcHBlZF9lbnRyaWVzGBQgAygJUg5za2lwcGVkRW50cmllcxJU'
    'ChJyZWNvbW1lbmRlZF9hY3Rpb24YFSABKA4yJS52ZXJkb3IuY29yZS52MS5BcmNoaXZlV29ya3'
    'RyZWVBY3Rpb25SEXJlY29tbWVuZGVkQWN0aW9u');

@$core.Deprecated('Use archiveSessionPreviewItemDescriptor instead')
const ArchiveSessionPreviewItem$json = {
  '1': 'ArchiveSessionPreviewItem',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'pinned', '3': 3, '4': 1, '5': 8, '10': 'pinned'},
    {'1': 'already_archived', '3': 4, '4': 1, '5': 8, '10': 'alreadyArchived'},
    {
      '1': 'highest_risk',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveRiskLevel',
      '10': 'highestRisk'
    },
    {'1': 'is_running', '3': 6, '4': 1, '5': 8, '10': 'isRunning'},
    {
      '1': 'active_subsession_count',
      '3': 7,
      '4': 1,
      '5': 13,
      '10': 'activeSubsessionCount'
    },
    {
      '1': 'pending_approval_count',
      '3': 8,
      '4': 1,
      '5': 13,
      '10': 'pendingApprovalCount'
    },
    {
      '1': 'pending_delivery_count',
      '3': 9,
      '4': 1,
      '5': 13,
      '10': 'pendingDeliveryCount'
    },
    {
      '1': 'session_background_task_count',
      '3': 10,
      '4': 1,
      '5': 13,
      '10': 'sessionBackgroundTaskCount'
    },
    {
      '1': 'total_subsession_count',
      '3': 11,
      '4': 1,
      '5': 13,
      '10': 'totalSubsessionCount'
    },
    {
      '1': 'has_browser_session',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'hasBrowserSession'
    },
    {
      '1': 'main_repos',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArchiveMainRepoNotice',
      '10': 'mainRepos'
    },
    {
      '1': 'worktrees',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArchiveWorktreePreview',
      '10': 'worktrees'
    },
  ],
};

/// Descriptor for `ArchiveSessionPreviewItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List archiveSessionPreviewItemDescriptor = $convert.base64Decode(
    'ChlBcmNoaXZlU2Vzc2lvblByZXZpZXdJdGVtEh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
    '5JZBIUCgV0aXRsZRgCIAEoCVIFdGl0bGUSFgoGcGlubmVkGAMgASgIUgZwaW5uZWQSKQoQYWxy'
    'ZWFkeV9hcmNoaXZlZBgEIAEoCFIPYWxyZWFkeUFyY2hpdmVkEkMKDGhpZ2hlc3RfcmlzaxgFIA'
    'EoDjIgLnZlcmRvci5jb3JlLnYxLkFyY2hpdmVSaXNrTGV2ZWxSC2hpZ2hlc3RSaXNrEh0KCmlz'
    'X3J1bm5pbmcYBiABKAhSCWlzUnVubmluZxI2ChdhY3RpdmVfc3Vic2Vzc2lvbl9jb3VudBgHIA'
    'EoDVIVYWN0aXZlU3Vic2Vzc2lvbkNvdW50EjQKFnBlbmRpbmdfYXBwcm92YWxfY291bnQYCCAB'
    'KA1SFHBlbmRpbmdBcHByb3ZhbENvdW50EjQKFnBlbmRpbmdfZGVsaXZlcnlfY291bnQYCSABKA'
    '1SFHBlbmRpbmdEZWxpdmVyeUNvdW50EkEKHXNlc3Npb25fYmFja2dyb3VuZF90YXNrX2NvdW50'
    'GAogASgNUhpzZXNzaW9uQmFja2dyb3VuZFRhc2tDb3VudBI0ChZ0b3RhbF9zdWJzZXNzaW9uX2'
    'NvdW50GAsgASgNUhR0b3RhbFN1YnNlc3Npb25Db3VudBIuChNoYXNfYnJvd3Nlcl9zZXNzaW9u'
    'GAwgASgIUhFoYXNCcm93c2VyU2Vzc2lvbhJECgptYWluX3JlcG9zGA0gAygLMiUudmVyZG9yLm'
    'NvcmUudjEuQXJjaGl2ZU1haW5SZXBvTm90aWNlUgltYWluUmVwb3MSRAoJd29ya3RyZWVzGA4g'
    'AygLMiYudmVyZG9yLmNvcmUudjEuQXJjaGl2ZVdvcmt0cmVlUHJldmlld1IJd29ya3RyZWVz');

@$core.Deprecated('Use previewArchiveSessionResponseDescriptor instead')
const PreviewArchiveSessionResponse$json = {
  '1': 'PreviewArchiveSessionResponse',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArchiveSessionPreviewItem',
      '10': 'items'
    },
    {
      '1': 'snapshot_retention_days',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'snapshotRetentionDays'
    },
  ],
};

/// Descriptor for `PreviewArchiveSessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previewArchiveSessionResponseDescriptor =
    $convert.base64Decode(
        'Ch1QcmV2aWV3QXJjaGl2ZVNlc3Npb25SZXNwb25zZRI/CgVpdGVtcxgBIAMoCzIpLnZlcmRvci'
        '5jb3JlLnYxLkFyY2hpdmVTZXNzaW9uUHJldmlld0l0ZW1SBWl0ZW1zEjYKF3NuYXBzaG90X3Jl'
        'dGVudGlvbl9kYXlzGAIgASgNUhVzbmFwc2hvdFJldGVudGlvbkRheXM=');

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
    {
      '1': 'snapshot_expires_unix_ms',
      '3': 12,
      '4': 1,
      '5': 3,
      '10': 'snapshotExpiresUnixMs'
    },
    {
      '1': 'snapshot_purged_unix_ms',
      '3': 13,
      '4': 1,
      '5': 3,
      '10': 'snapshotPurgedUnixMs'
    },
    {
      '1': 'main_repo_notices',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArchiveMainRepoNotice',
      '10': 'mainRepoNotices'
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
    '5fY291bnQYCyABKA1SF2FyY2hpdmVkU3Vic2Vzc2lvbkNvdW50EjcKGHNuYXBzaG90X2V4cGly'
    'ZXNfdW5peF9tcxgMIAEoA1IVc25hcHNob3RFeHBpcmVzVW5peE1zEjUKF3NuYXBzaG90X3B1cm'
    'dlZF91bml4X21zGA0gASgDUhRzbmFwc2hvdFB1cmdlZFVuaXhNcxJRChFtYWluX3JlcG9fbm90'
    'aWNlcxgOIAMoCzIlLnZlcmRvci5jb3JlLnYxLkFyY2hpdmVNYWluUmVwb05vdGljZVIPbWFpbl'
    'JlcG9Ob3RpY2Vz');

@$core.Deprecated('Use archiveSessionRequestDescriptor instead')
const ArchiveSessionRequest$json = {
  '1': 'ArchiveSessionRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'force', '3': 2, '4': 1, '5': 8, '10': 'force'},
    {'1': 'reclaim_worktree', '3': 3, '4': 1, '5': 8, '10': 'reclaimWorktree'},
    {
      '1': 'worktree_action',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveWorktreeAction',
      '10': 'worktreeAction'
    },
    {
      '1': 'confirm_discard_untracked_or_unsnapshotable',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'confirmDiscardUntrackedOrUnsnapshotable'
    },
    {
      '1': 'mount_worktree_actions',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ArchiveSessionRequest.MountWorktreeActionsEntry',
      '10': 'mountWorktreeActions'
    },
    {
      '1': 'clear_pending_deliveries',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'clearPendingDeliveries'
    },
  ],
  '3': [ArchiveSessionRequest_MountWorktreeActionsEntry$json],
};

@$core.Deprecated('Use archiveSessionRequestDescriptor instead')
const ArchiveSessionRequest_MountWorktreeActionsEntry$json = {
  '1': 'MountWorktreeActionsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'value',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ArchiveWorktreeAction',
      '10': 'value'
    },
  ],
  '7': {'7': true},
};

/// Descriptor for `ArchiveSessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List archiveSessionRequestDescriptor = $convert.base64Decode(
    'ChVBcmNoaXZlU2Vzc2lvblJlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEh'
    'QKBWZvcmNlGAIgASgIUgVmb3JjZRIpChByZWNsYWltX3dvcmt0cmVlGAMgASgIUg9yZWNsYWlt'
    'V29ya3RyZWUSTgoPd29ya3RyZWVfYWN0aW9uGAQgASgOMiUudmVyZG9yLmNvcmUudjEuQXJjaG'
    'l2ZVdvcmt0cmVlQWN0aW9uUg53b3JrdHJlZUFjdGlvbhJcCitjb25maXJtX2Rpc2NhcmRfdW50'
    'cmFja2VkX29yX3Vuc25hcHNob3RhYmxlGAUgASgIUidjb25maXJtRGlzY2FyZFVudHJhY2tlZE'
    '9yVW5zbmFwc2hvdGFibGUSdQoWbW91bnRfd29ya3RyZWVfYWN0aW9ucxgGIAMoCzI/LnZlcmRv'
    'ci5jb3JlLnYxLkFyY2hpdmVTZXNzaW9uUmVxdWVzdC5Nb3VudFdvcmt0cmVlQWN0aW9uc0VudH'
    'J5UhRtb3VudFdvcmt0cmVlQWN0aW9ucxI4ChhjbGVhcl9wZW5kaW5nX2RlbGl2ZXJpZXMYByAB'
    'KAhSFmNsZWFyUGVuZGluZ0RlbGl2ZXJpZXMabgoZTW91bnRXb3JrdHJlZUFjdGlvbnNFbnRyeR'
    'IQCgNrZXkYASABKAlSA2tleRI7CgV2YWx1ZRgCIAEoDjIlLnZlcmRvci5jb3JlLnYxLkFyY2hp'
    'dmVXb3JrdHJlZUFjdGlvblIFdmFsdWU6AjgB');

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

@$core.Deprecated('Use continuationTargetRefDescriptor instead')
const ContinuationTargetRef$json = {
  '1': 'ContinuationTargetRef',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'harness_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {'1': 'model_provider', '3': 3, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 4, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'harness_options',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationTargetRef.HarnessOptionsEntry',
      '10': 'harnessOptions'
    },
    {'1': 'account_id', '3': 6, '4': 1, '5': 9, '10': 'accountId'},
  ],
  '3': [ContinuationTargetRef_HarnessOptionsEntry$json],
};

@$core.Deprecated('Use continuationTargetRefDescriptor instead')
const ContinuationTargetRef_HarnessOptionsEntry$json = {
  '1': 'HarnessOptionsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `ContinuationTargetRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationTargetRefDescriptor = $convert.base64Decode(
    'ChVDb250aW51YXRpb25UYXJnZXRSZWYSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3ZpZGVySW'
    'QSPgoMaGFybmVzc19raW5kGAIgASgOMhsudmVyZG9yLmNvcmUudjEuSGFybmVzc0tpbmRSC2hh'
    'cm5lc3NLaW5kEiUKDm1vZGVsX3Byb3ZpZGVyGAMgASgJUg1tb2RlbFByb3ZpZGVyEhkKCG1vZG'
    'VsX2lkGAQgASgJUgdtb2RlbElkEmIKD2hhcm5lc3Nfb3B0aW9ucxgFIAMoCzI5LnZlcmRvci5j'
    'b3JlLnYxLkNvbnRpbnVhdGlvblRhcmdldFJlZi5IYXJuZXNzT3B0aW9uc0VudHJ5Ug5oYXJuZX'
    'NzT3B0aW9ucxIdCgphY2NvdW50X2lkGAYgASgJUglhY2NvdW50SWQaQQoTSGFybmVzc09wdGlv'
    'bnNFbnRyeRIQCgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use continuationRecipientDescriptor instead')
const ContinuationRecipient$json = {
  '1': 'ContinuationRecipient',
  '2': [
    {'1': 'display_label', '3': 1, '4': 1, '5': 9, '10': 'displayLabel'},
    {'1': 'provider_label', '3': 2, '4': 1, '5': 9, '10': 'providerLabel'},
    {'1': 'account_alias', '3': 3, '4': 1, '5': 9, '10': 'accountAlias'},
    {
      '1': 'recipient_fingerprint',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'recipientFingerprint'
    },
  ],
};

/// Descriptor for `ContinuationRecipient`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationRecipientDescriptor = $convert.base64Decode(
    'ChVDb250aW51YXRpb25SZWNpcGllbnQSIwoNZGlzcGxheV9sYWJlbBgBIAEoCVIMZGlzcGxheU'
    'xhYmVsEiUKDnByb3ZpZGVyX2xhYmVsGAIgASgJUg1wcm92aWRlckxhYmVsEiMKDWFjY291bnRf'
    'YWxpYXMYAyABKAlSDGFjY291bnRBbGlhcxIzChVyZWNpcGllbnRfZmluZ2VycHJpbnQYBCABKA'
    'lSFHJlY2lwaWVudEZpbmdlcnByaW50');

@$core.Deprecated('Use continuationBudgetDescriptor instead')
const ContinuationBudget$json = {
  '1': 'ContinuationBudget',
  '2': [
    {'1': 'known', '3': 1, '4': 1, '5': 8, '10': 'known'},
    {
      '1': 'context_window_tokens',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'contextWindowTokens'
    },
    {
      '1': 'available_input_tokens',
      '3': 3,
      '4': 1,
      '5': 4,
      '10': 'availableInputTokens'
    },
    {
      '1': 'estimated_full_tokens',
      '3': 4,
      '4': 1,
      '5': 4,
      '10': 'estimatedFullTokens'
    },
    {
      '1': 'estimated_draft_tokens',
      '3': 5,
      '4': 1,
      '5': 4,
      '10': 'estimatedDraftTokens'
    },
    {
      '1': 'fits_full_transcript',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'fitsFullTranscript'
    },
    {'1': 'overflow_tokens', '3': 7, '4': 1, '5': 4, '10': 'overflowTokens'},
  ],
};

/// Descriptor for `ContinuationBudget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationBudgetDescriptor = $convert.base64Decode(
    'ChJDb250aW51YXRpb25CdWRnZXQSFAoFa25vd24YASABKAhSBWtub3duEjIKFWNvbnRleHRfd2'
    'luZG93X3Rva2VucxgCIAEoBFITY29udGV4dFdpbmRvd1Rva2VucxI0ChZhdmFpbGFibGVfaW5w'
    'dXRfdG9rZW5zGAMgASgEUhRhdmFpbGFibGVJbnB1dFRva2VucxIyChVlc3RpbWF0ZWRfZnVsbF'
    '90b2tlbnMYBCABKARSE2VzdGltYXRlZEZ1bGxUb2tlbnMSNAoWZXN0aW1hdGVkX2RyYWZ0X3Rv'
    'a2VucxgFIAEoBFIUZXN0aW1hdGVkRHJhZnRUb2tlbnMSMAoUZml0c19mdWxsX3RyYW5zY3JpcH'
    'QYBiABKAhSEmZpdHNGdWxsVHJhbnNjcmlwdBInCg9vdmVyZmxvd190b2tlbnMYByABKARSDm92'
    'ZXJmbG93VG9rZW5z');

@$core.Deprecated('Use continuationAttachmentCandidateDescriptor instead')
const ContinuationAttachmentCandidate$json = {
  '1': 'ContinuationAttachmentCandidate',
  '2': [
    {'1': 'attachment_key', '3': 1, '4': 1, '5': 9, '10': 'attachmentKey'},
    {'1': 'message_id', '3': 2, '4': 1, '5': 9, '10': 'messageId'},
    {'1': 'turn_number', '3': 3, '4': 1, '5': 13, '10': 'turnNumber'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'mime_type', '3': 5, '4': 1, '5': 9, '10': 'mimeType'},
    {
      '1': 'kind',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AttachmentKind',
      '10': 'kind'
    },
    {'1': 'size_bytes', '3': 7, '4': 1, '5': 4, '10': 'sizeBytes'},
    {
      '1': 'available_locally',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'availableLocally'
    },
    {
      '1': 'supported_by_target',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'supportedByTarget'
    },
    {
      '1': 'unavailable_reason',
      '3': 10,
      '4': 1,
      '5': 9,
      '10': 'unavailableReason'
    },
  ],
};

/// Descriptor for `ContinuationAttachmentCandidate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationAttachmentCandidateDescriptor = $convert.base64Decode(
    'Ch9Db250aW51YXRpb25BdHRhY2htZW50Q2FuZGlkYXRlEiUKDmF0dGFjaG1lbnRfa2V5GAEgAS'
    'gJUg1hdHRhY2htZW50S2V5Eh0KCm1lc3NhZ2VfaWQYAiABKAlSCW1lc3NhZ2VJZBIfCgt0dXJu'
    'X251bWJlchgDIAEoDVIKdHVybk51bWJlchISCgRuYW1lGAQgASgJUgRuYW1lEhsKCW1pbWVfdH'
    'lwZRgFIAEoCVIIbWltZVR5cGUSMgoEa2luZBgGIAEoDjIeLnZlcmRvci5jb3JlLnYxLkF0dGFj'
    'aG1lbnRLaW5kUgRraW5kEh0KCnNpemVfYnl0ZXMYByABKARSCXNpemVCeXRlcxIrChFhdmFpbG'
    'FibGVfbG9jYWxseRgIIAEoCFIQYXZhaWxhYmxlTG9jYWxseRIuChNzdXBwb3J0ZWRfYnlfdGFy'
    'Z2V0GAkgASgIUhFzdXBwb3J0ZWRCeVRhcmdldBItChJ1bmF2YWlsYWJsZV9yZWFzb24YCiABKA'
    'lSEXVuYXZhaWxhYmxlUmVhc29u');

@$core.Deprecated('Use continuationExclusionSummaryDescriptor instead')
const ContinuationExclusionSummary$json = {
  '1': 'ContinuationExclusionSummary',
  '2': [
    {
      '1': 'hidden_thinking_count',
      '3': 1,
      '4': 1,
      '5': 13,
      '10': 'hiddenThinkingCount'
    },
    {
      '1': 'rolled_back_message_count',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'rolledBackMessageCount'
    },
    {
      '1': 'omitted_attachment_count',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'omittedAttachmentCount'
    },
    {
      '1': 'redacted_secret_count',
      '3': 4,
      '4': 1,
      '5': 13,
      '10': 'redactedSecretCount'
    },
    {
      '1': 'stripped_system_count',
      '3': 5,
      '4': 1,
      '5': 13,
      '10': 'strippedSystemCount'
    },
  ],
};

/// Descriptor for `ContinuationExclusionSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationExclusionSummaryDescriptor = $convert.base64Decode(
    'ChxDb250aW51YXRpb25FeGNsdXNpb25TdW1tYXJ5EjIKFWhpZGRlbl90aGlua2luZ19jb3VudB'
    'gBIAEoDVITaGlkZGVuVGhpbmtpbmdDb3VudBI5Chlyb2xsZWRfYmFja19tZXNzYWdlX2NvdW50'
    'GAIgASgNUhZyb2xsZWRCYWNrTWVzc2FnZUNvdW50EjgKGG9taXR0ZWRfYXR0YWNobWVudF9jb3'
    'VudBgDIAEoDVIWb21pdHRlZEF0dGFjaG1lbnRDb3VudBIyChVyZWRhY3RlZF9zZWNyZXRfY291'
    'bnQYBCABKA1SE3JlZGFjdGVkU2VjcmV0Q291bnQSMgoVc3RyaXBwZWRfc3lzdGVtX2NvdW50GA'
    'UgASgNUhNzdHJpcHBlZFN5c3RlbUNvdW50');

@$core.Deprecated('Use prepareContinuationRequestDescriptor instead')
const PrepareContinuationRequest$json = {
  '1': 'PrepareContinuationRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {
      '1': 'expected_segment_id',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'expectedSegmentId'
    },
    {
      '1': 'target',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationTargetRef',
      '10': 'target'
    },
    {
      '1': 'selected_history_attachment_keys',
      '3': 4,
      '4': 3,
      '5': 9,
      '10': 'selectedHistoryAttachmentKeys'
    },
    {'1': 'draft_version', '3': 5, '4': 1, '5': 4, '10': 'draftVersion'},
    {'1': 'draft_char_count', '3': 6, '4': 1, '5': 4, '10': 'draftCharCount'},
    {
      '1': 'new_attachments_bytes',
      '3': 7,
      '4': 1,
      '5': 4,
      '10': 'newAttachmentsBytes'
    },
  ],
};

/// Descriptor for `PrepareContinuationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List prepareContinuationRequestDescriptor = $convert.base64Decode(
    'ChpQcmVwYXJlQ29udGludWF0aW9uUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW'
    '9uSWQSLgoTZXhwZWN0ZWRfc2VnbWVudF9pZBgCIAEoBFIRZXhwZWN0ZWRTZWdtZW50SWQSPQoG'
    'dGFyZ2V0GAMgASgLMiUudmVyZG9yLmNvcmUudjEuQ29udGludWF0aW9uVGFyZ2V0UmVmUgZ0YX'
    'JnZXQSRwogc2VsZWN0ZWRfaGlzdG9yeV9hdHRhY2htZW50X2tleXMYBCADKAlSHXNlbGVjdGVk'
    'SGlzdG9yeUF0dGFjaG1lbnRLZXlzEiMKDWRyYWZ0X3ZlcnNpb24YBSABKARSDGRyYWZ0VmVyc2'
    'lvbhIoChBkcmFmdF9jaGFyX2NvdW50GAYgASgEUg5kcmFmdENoYXJDb3VudBIyChVuZXdfYXR0'
    'YWNobWVudHNfYnl0ZXMYByABKARSE25ld0F0dGFjaG1lbnRzQnl0ZXM=');

@$core.Deprecated('Use prepareContinuationResponseDescriptor instead')
const PrepareContinuationResponse$json = {
  '1': 'PrepareContinuationResponse',
  '2': [
    {'1': 'preview_id', '3': 1, '4': 1, '5': 9, '10': 'previewId'},
    {'1': 'expires_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'expiresUnixMs'},
    {
      '1': 'reason',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationReason',
      '10': 'reason'
    },
    {'1': 'source_segment_id', '3': 4, '4': 1, '5': 4, '10': 'sourceSegmentId'},
    {'1': 'history_version', '3': 5, '4': 1, '5': 9, '10': 'historyVersion'},
    {
      '1': 'purified_content_sha256',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'purifiedContentSha256'
    },
    {
      '1': 'included_turn_count',
      '3': 7,
      '4': 1,
      '5': 13,
      '10': 'includedTurnCount'
    },
    {'1': 'cutoff_turn_id', '3': 8, '4': 1, '5': 9, '10': 'cutoffTurnId'},
    {'1': 'cutoff_seq', '3': 9, '4': 1, '5': 4, '10': 'cutoffSeq'},
    {
      '1': 'target_recipient',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationRecipient',
      '10': 'targetRecipient'
    },
    {
      '1': 'target_budget',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationBudget',
      '10': 'targetBudget'
    },
    {
      '1': 'full_transcript_available',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'fullTranscriptAvailable'
    },
    {
      '1': 'full_transcript_blocked_reason',
      '3': 13,
      '4': 1,
      '5': 9,
      '10': 'fullTranscriptBlockedReason'
    },
    {
      '1': 'summary_available',
      '3': 14,
      '4': 1,
      '5': 8,
      '10': 'summaryAvailable'
    },
    {
      '1': 'summary_blocked_reason',
      '3': 15,
      '4': 1,
      '5': 9,
      '10': 'summaryBlockedReason'
    },
    {
      '1': 'summary_recipient',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationRecipient',
      '10': 'summaryRecipient'
    },
    {
      '1': 'summary_same_as_target',
      '3': 17,
      '4': 1,
      '5': 8,
      '10': 'summarySameAsTarget'
    },
    {
      '1': 'exclusions',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationExclusionSummary',
      '10': 'exclusions'
    },
    {
      '1': 'history_attachments',
      '3': 19,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationAttachmentCandidate',
      '10': 'historyAttachments'
    },
    {
      '1': 'empty_draft_suggestion',
      '3': 20,
      '4': 1,
      '5': 9,
      '10': 'emptyDraftSuggestion'
    },
  ],
};

/// Descriptor for `PrepareContinuationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List prepareContinuationResponseDescriptor = $convert.base64Decode(
    'ChtQcmVwYXJlQ29udGludWF0aW9uUmVzcG9uc2USHQoKcHJldmlld19pZBgBIAEoCVIJcHJldm'
    'lld0lkEiYKD2V4cGlyZXNfdW5peF9tcxgCIAEoA1INZXhwaXJlc1VuaXhNcxI6CgZyZWFzb24Y'
    'AyABKA4yIi52ZXJkb3IuY29yZS52MS5Db250aW51YXRpb25SZWFzb25SBnJlYXNvbhIqChFzb3'
    'VyY2Vfc2VnbWVudF9pZBgEIAEoBFIPc291cmNlU2VnbWVudElkEicKD2hpc3RvcnlfdmVyc2lv'
    'bhgFIAEoCVIOaGlzdG9yeVZlcnNpb24SNgoXcHVyaWZpZWRfY29udGVudF9zaGEyNTYYBiABKA'
    'lSFXB1cmlmaWVkQ29udGVudFNoYTI1NhIuChNpbmNsdWRlZF90dXJuX2NvdW50GAcgASgNUhFp'
    'bmNsdWRlZFR1cm5Db3VudBIkCg5jdXRvZmZfdHVybl9pZBgIIAEoCVIMY3V0b2ZmVHVybklkEh'
    '0KCmN1dG9mZl9zZXEYCSABKARSCWN1dG9mZlNlcRJQChB0YXJnZXRfcmVjaXBpZW50GAogASgL'
    'MiUudmVyZG9yLmNvcmUudjEuQ29udGludWF0aW9uUmVjaXBpZW50Ug90YXJnZXRSZWNpcGllbn'
    'QSRwoNdGFyZ2V0X2J1ZGdldBgLIAEoCzIiLnZlcmRvci5jb3JlLnYxLkNvbnRpbnVhdGlvbkJ1'
    'ZGdldFIMdGFyZ2V0QnVkZ2V0EjoKGWZ1bGxfdHJhbnNjcmlwdF9hdmFpbGFibGUYDCABKAhSF2'
    'Z1bGxUcmFuc2NyaXB0QXZhaWxhYmxlEkMKHmZ1bGxfdHJhbnNjcmlwdF9ibG9ja2VkX3JlYXNv'
    'bhgNIAEoCVIbZnVsbFRyYW5zY3JpcHRCbG9ja2VkUmVhc29uEisKEXN1bW1hcnlfYXZhaWxhYm'
    'xlGA4gASgIUhBzdW1tYXJ5QXZhaWxhYmxlEjQKFnN1bW1hcnlfYmxvY2tlZF9yZWFzb24YDyAB'
    'KAlSFHN1bW1hcnlCbG9ja2VkUmVhc29uElIKEXN1bW1hcnlfcmVjaXBpZW50GBAgASgLMiUudm'
    'VyZG9yLmNvcmUudjEuQ29udGludWF0aW9uUmVjaXBpZW50UhBzdW1tYXJ5UmVjaXBpZW50EjMK'
    'FnN1bW1hcnlfc2FtZV9hc190YXJnZXQYESABKAhSE3N1bW1hcnlTYW1lQXNUYXJnZXQSTAoKZX'
    'hjbHVzaW9ucxgSIAEoCzIsLnZlcmRvci5jb3JlLnYxLkNvbnRpbnVhdGlvbkV4Y2x1c2lvblN1'
    'bW1hcnlSCmV4Y2x1c2lvbnMSYAoTaGlzdG9yeV9hdHRhY2htZW50cxgTIAMoCzIvLnZlcmRvci'
    '5jb3JlLnYxLkNvbnRpbnVhdGlvbkF0dGFjaG1lbnRDYW5kaWRhdGVSEmhpc3RvcnlBdHRhY2ht'
    'ZW50cxI0ChZlbXB0eV9kcmFmdF9zdWdnZXN0aW9uGBQgASgJUhRlbXB0eURyYWZ0U3VnZ2VzdG'
    'lvbg==');

@$core.Deprecated('Use readContinuationPreviewRequestDescriptor instead')
const ReadContinuationPreviewRequest$json = {
  '1': 'ReadContinuationPreviewRequest',
  '2': [
    {'1': 'preview_id', '3': 1, '4': 1, '5': 9, '10': 'previewId'},
    {'1': 'cursor', '3': 2, '4': 1, '5': 9, '10': 'cursor'},
    {'1': 'page_size', '3': 3, '4': 1, '5': 13, '10': 'pageSize'},
  ],
};

/// Descriptor for `ReadContinuationPreviewRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readContinuationPreviewRequestDescriptor =
    $convert.base64Decode(
        'Ch5SZWFkQ29udGludWF0aW9uUHJldmlld1JlcXVlc3QSHQoKcHJldmlld19pZBgBIAEoCVIJcH'
        'Jldmlld0lkEhYKBmN1cnNvchgCIAEoCVIGY3Vyc29yEhsKCXBhZ2Vfc2l6ZRgDIAEoDVIIcGFn'
        'ZVNpemU=');

@$core.Deprecated('Use continuationPreviewRecordDescriptor instead')
const ContinuationPreviewRecord$json = {
  '1': 'ContinuationPreviewRecord',
  '2': [
    {'1': 'turn_number', '3': 1, '4': 1, '5': 13, '10': 'turnNumber'},
    {'1': 'message_id', '3': 2, '4': 1, '5': 9, '10': 'messageId'},
    {
      '1': 'role',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.MessageRole',
      '10': 'role'
    },
    {'1': 'author_label', '3': 4, '4': 1, '5': 9, '10': 'authorLabel'},
    {'1': 'purified_text', '3': 5, '4': 1, '5': 9, '10': 'purifiedText'},
    {'1': 'interrupted', '3': 6, '4': 1, '5': 8, '10': 'interrupted'},
    {'1': 'tool_summaries', '3': 7, '4': 3, '5': 9, '10': 'toolSummaries'},
    {
      '1': 'omitted_attachments',
      '3': 8,
      '4': 3,
      '5': 9,
      '10': 'omittedAttachments'
    },
  ],
};

/// Descriptor for `ContinuationPreviewRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationPreviewRecordDescriptor = $convert.base64Decode(
    'ChlDb250aW51YXRpb25QcmV2aWV3UmVjb3JkEh8KC3R1cm5fbnVtYmVyGAEgASgNUgp0dXJuTn'
    'VtYmVyEh0KCm1lc3NhZ2VfaWQYAiABKAlSCW1lc3NhZ2VJZBIvCgRyb2xlGAMgASgOMhsudmVy'
    'ZG9yLmNvcmUudjEuTWVzc2FnZVJvbGVSBHJvbGUSIQoMYXV0aG9yX2xhYmVsGAQgASgJUgthdX'
    'Rob3JMYWJlbBIjCg1wdXJpZmllZF90ZXh0GAUgASgJUgxwdXJpZmllZFRleHQSIAoLaW50ZXJy'
    'dXB0ZWQYBiABKAhSC2ludGVycnVwdGVkEiUKDnRvb2xfc3VtbWFyaWVzGAcgAygJUg10b29sU3'
    'VtbWFyaWVzEi8KE29taXR0ZWRfYXR0YWNobWVudHMYCCADKAlSEm9taXR0ZWRBdHRhY2htZW50'
    'cw==');

@$core.Deprecated('Use readContinuationPreviewResponseDescriptor instead')
const ReadContinuationPreviewResponse$json = {
  '1': 'ReadContinuationPreviewResponse',
  '2': [
    {
      '1': 'records',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationPreviewRecord',
      '10': 'records'
    },
    {'1': 'next_cursor', '3': 2, '4': 1, '5': 9, '10': 'nextCursor'},
    {'1': 'has_more', '3': 3, '4': 1, '5': 8, '10': 'hasMore'},
    {
      '1': 'exclusions',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationExclusionSummary',
      '10': 'exclusions'
    },
  ],
};

/// Descriptor for `ReadContinuationPreviewResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readContinuationPreviewResponseDescriptor = $convert.base64Decode(
    'Ch9SZWFkQ29udGludWF0aW9uUHJldmlld1Jlc3BvbnNlEkMKB3JlY29yZHMYASADKAsyKS52ZX'
    'Jkb3IuY29yZS52MS5Db250aW51YXRpb25QcmV2aWV3UmVjb3JkUgdyZWNvcmRzEh8KC25leHRf'
    'Y3Vyc29yGAIgASgJUgpuZXh0Q3Vyc29yEhkKCGhhc19tb3JlGAMgASgIUgdoYXNNb3JlEkwKCm'
    'V4Y2x1c2lvbnMYBCABKAsyLC52ZXJkb3IuY29yZS52MS5Db250aW51YXRpb25FeGNsdXNpb25T'
    'dW1tYXJ5UgpleGNsdXNpb25z');

@$core.Deprecated('Use generateContinuationSummaryRequestDescriptor instead')
const GenerateContinuationSummaryRequest$json = {
  '1': 'GenerateContinuationSummaryRequest',
  '2': [
    {'1': 'preview_id', '3': 1, '4': 1, '5': 9, '10': 'previewId'},
    {
      '1': 'summary_request_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'summaryRequestId'
    },
    {
      '1': 'confirmed_summary_recipient_fingerprint',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'confirmedSummaryRecipientFingerprint'
    },
  ],
};

/// Descriptor for `GenerateContinuationSummaryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List generateContinuationSummaryRequestDescriptor =
    $convert.base64Decode(
        'CiJHZW5lcmF0ZUNvbnRpbnVhdGlvblN1bW1hcnlSZXF1ZXN0Eh0KCnByZXZpZXdfaWQYASABKA'
        'lSCXByZXZpZXdJZBIsChJzdW1tYXJ5X3JlcXVlc3RfaWQYAiABKAlSEHN1bW1hcnlSZXF1ZXN0'
        'SWQSVQonY29uZmlybWVkX3N1bW1hcnlfcmVjaXBpZW50X2ZpbmdlcnByaW50GAMgASgJUiRjb2'
        '5maXJtZWRTdW1tYXJ5UmVjaXBpZW50RmluZ2VycHJpbnQ=');

@$core.Deprecated('Use continuationSummaryFrameDescriptor instead')
const ContinuationSummaryFrame$json = {
  '1': 'ContinuationSummaryFrame',
  '2': [
    {
      '1': 'summary_request_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '10': 'summaryRequestId'
    },
    {'1': 'completed_chunks', '3': 2, '4': 1, '5': 13, '10': 'completedChunks'},
    {'1': 'total_chunks', '3': 3, '4': 1, '5': 13, '10': 'totalChunks'},
    {'1': 'stage_label', '3': 4, '4': 1, '5': 9, '10': 'stageLabel'},
    {'1': 'text_delta', '3': 5, '4': 1, '5': 9, '10': 'textDelta'},
    {'1': 'done', '3': 6, '4': 1, '5': 8, '10': 'done'},
    {
      '1': 'final_summary_text',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'finalSummaryText'
    },
    {
      '1': 'estimated_summary_tokens',
      '3': 8,
      '4': 1,
      '5': 4,
      '10': 'estimatedSummaryTokens'
    },
    {
      '1': 'fits_target_budget',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'fitsTargetBudget'
    },
    {
      '1': 'error_code',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationErrorCode',
      '10': 'errorCode'
    },
    {'1': 'error_message', '3': 11, '4': 1, '5': 9, '10': 'errorMessage'},
  ],
};

/// Descriptor for `ContinuationSummaryFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationSummaryFrameDescriptor = $convert.base64Decode(
    'ChhDb250aW51YXRpb25TdW1tYXJ5RnJhbWUSLAoSc3VtbWFyeV9yZXF1ZXN0X2lkGAEgASgJUh'
    'BzdW1tYXJ5UmVxdWVzdElkEikKEGNvbXBsZXRlZF9jaHVua3MYAiABKA1SD2NvbXBsZXRlZENo'
    'dW5rcxIhCgx0b3RhbF9jaHVua3MYAyABKA1SC3RvdGFsQ2h1bmtzEh8KC3N0YWdlX2xhYmVsGA'
    'QgASgJUgpzdGFnZUxhYmVsEh0KCnRleHRfZGVsdGEYBSABKAlSCXRleHREZWx0YRISCgRkb25l'
    'GAYgASgIUgRkb25lEiwKEmZpbmFsX3N1bW1hcnlfdGV4dBgHIAEoCVIQZmluYWxTdW1tYXJ5VG'
    'V4dBI4Chhlc3RpbWF0ZWRfc3VtbWFyeV90b2tlbnMYCCABKARSFmVzdGltYXRlZFN1bW1hcnlU'
    'b2tlbnMSLAoSZml0c190YXJnZXRfYnVkZ2V0GAkgASgIUhBmaXRzVGFyZ2V0QnVkZ2V0EkQKCm'
    'Vycm9yX2NvZGUYCiABKA4yJS52ZXJkb3IuY29yZS52MS5Db250aW51YXRpb25FcnJvckNvZGVS'
    'CWVycm9yQ29kZRIjCg1lcnJvcl9tZXNzYWdlGAsgASgJUgxlcnJvck1lc3NhZ2U=');

@$core.Deprecated('Use commitContinuationRequestDescriptor instead')
const CommitContinuationRequest$json = {
  '1': 'CommitContinuationRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'preview_id', '3': 2, '4': 1, '5': 9, '10': 'previewId'},
    {'1': 'operation_id', '3': 3, '4': 1, '5': 9, '10': 'operationId'},
    {
      '1': 'mode',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationMode',
      '10': 'mode'
    },
    {
      '1': 'confirmed_history_version',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'confirmedHistoryVersion'
    },
    {
      '1': 'confirmed_purified_content_sha256',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'confirmedPurifiedContentSha256'
    },
    {
      '1': 'confirmed_target_recipient_fingerprint',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'confirmedTargetRecipientFingerprint'
    },
    {
      '1': 'selected_history_attachment_keys',
      '3': 8,
      '4': 3,
      '5': 9,
      '10': 'selectedHistoryAttachmentKeys'
    },
    {
      '1': 'confirmed_summary_text',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'confirmedSummaryText'
    },
    {'1': 'draft_version', '3': 10, '4': 1, '5': 4, '10': 'draftVersion'},
    {'1': 'prompt', '3': 11, '4': 1, '5': 9, '10': 'prompt'},
    {'1': 'mentions', '3': 12, '4': 3, '5': 9, '10': 'mentions'},
    {
      '1': 'attachments',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TurnAttachment',
      '10': 'attachments'
    },
  ],
};

/// Descriptor for `CommitContinuationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commitContinuationRequestDescriptor = $convert.base64Decode(
    'ChlDb21taXRDb250aW51YXRpb25SZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
    '5JZBIdCgpwcmV2aWV3X2lkGAIgASgJUglwcmV2aWV3SWQSIQoMb3BlcmF0aW9uX2lkGAMgASgJ'
    'UgtvcGVyYXRpb25JZBI0CgRtb2RlGAQgASgOMiAudmVyZG9yLmNvcmUudjEuQ29udGludWF0aW'
    '9uTW9kZVIEbW9kZRI6Chljb25maXJtZWRfaGlzdG9yeV92ZXJzaW9uGAUgASgJUhdjb25maXJt'
    'ZWRIaXN0b3J5VmVyc2lvbhJJCiFjb25maXJtZWRfcHVyaWZpZWRfY29udGVudF9zaGEyNTYYBi'
    'ABKAlSHmNvbmZpcm1lZFB1cmlmaWVkQ29udGVudFNoYTI1NhJTCiZjb25maXJtZWRfdGFyZ2V0'
    'X3JlY2lwaWVudF9maW5nZXJwcmludBgHIAEoCVIjY29uZmlybWVkVGFyZ2V0UmVjaXBpZW50Rm'
    'luZ2VycHJpbnQSRwogc2VsZWN0ZWRfaGlzdG9yeV9hdHRhY2htZW50X2tleXMYCCADKAlSHXNl'
    'bGVjdGVkSGlzdG9yeUF0dGFjaG1lbnRLZXlzEjQKFmNvbmZpcm1lZF9zdW1tYXJ5X3RleHQYCS'
    'ABKAlSFGNvbmZpcm1lZFN1bW1hcnlUZXh0EiMKDWRyYWZ0X3ZlcnNpb24YCiABKARSDGRyYWZ0'
    'VmVyc2lvbhIWCgZwcm9tcHQYCyABKAlSBnByb21wdBIaCghtZW50aW9ucxgMIAMoCVIIbWVudG'
    'lvbnMSQAoLYXR0YWNobWVudHMYDSADKAsyHi52ZXJkb3IuY29yZS52MS5UdXJuQXR0YWNobWVu'
    'dFILYXR0YWNobWVudHM=');

@$core.Deprecated('Use continuationMarkerDescriptor instead')
const ContinuationMarker$json = {
  '1': 'ContinuationMarker',
  '2': [
    {'1': 'operation_id', '3': 1, '4': 1, '5': 9, '10': 'operationId'},
    {'1': 'first_turn_id', '3': 2, '4': 1, '5': 9, '10': 'firstTurnId'},
    {'1': 'marker_seq', '3': 3, '4': 1, '5': 4, '10': 'markerSeq'},
    {'1': 'source_segment_id', '3': 4, '4': 1, '5': 4, '10': 'sourceSegmentId'},
    {'1': 'target_segment_id', '3': 5, '4': 1, '5': 4, '10': 'targetSegmentId'},
    {
      '1': 'reason',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationReason',
      '10': 'reason'
    },
    {
      '1': 'mode',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationMode',
      '10': 'mode'
    },
    {
      '1': 'source_provider_id',
      '3': 8,
      '4': 1,
      '5': 9,
      '10': 'sourceProviderId'
    },
    {
      '1': 'source_harness_kind',
      '3': 9,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'sourceHarnessKind'
    },
    {
      '1': 'source_model_provider',
      '3': 10,
      '4': 1,
      '5': 9,
      '10': 'sourceModelProvider'
    },
    {'1': 'source_model_id', '3': 11, '4': 1, '5': 9, '10': 'sourceModelId'},
    {
      '1': 'target_provider_id',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'targetProviderId'
    },
    {
      '1': 'target_harness_kind',
      '3': 13,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'targetHarnessKind'
    },
    {
      '1': 'target_model_provider',
      '3': 14,
      '4': 1,
      '5': 9,
      '10': 'targetModelProvider'
    },
    {'1': 'target_model_id', '3': 15, '4': 1, '5': 9, '10': 'targetModelId'},
    {
      '1': 'target_recipient_label',
      '3': 16,
      '4': 1,
      '5': 9,
      '10': 'targetRecipientLabel'
    },
    {
      '1': 'included_turn_count',
      '3': 17,
      '4': 1,
      '5': 13,
      '10': 'includedTurnCount'
    },
    {'1': 'through_turn_id', '3': 18, '4': 1, '5': 9, '10': 'throughTurnId'},
    {
      '1': 'first_source_message_id',
      '3': 19,
      '4': 1,
      '5': 9,
      '10': 'firstSourceMessageId'
    },
    {
      '1': 'last_source_message_id',
      '3': 20,
      '4': 1,
      '5': 9,
      '10': 'lastSourceMessageId'
    },
    {
      '1': 'included_attachment_names',
      '3': 21,
      '4': 3,
      '5': 9,
      '10': 'includedAttachmentNames'
    },
    {
      '1': 'omitted_attachment_names',
      '3': 22,
      '4': 3,
      '5': 9,
      '10': 'omittedAttachmentNames'
    },
    {
      '1': 'confirmed_summary_text',
      '3': 23,
      '4': 1,
      '5': 9,
      '10': 'confirmedSummaryText'
    },
    {'1': 'created_unix_ms', '3': 24, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {
      '1': 'source_account_id',
      '3': 25,
      '4': 1,
      '5': 9,
      '10': 'sourceAccountId'
    },
    {
      '1': 'source_account_label',
      '3': 26,
      '4': 1,
      '5': 9,
      '10': 'sourceAccountLabel'
    },
    {
      '1': 'target_account_id',
      '3': 27,
      '4': 1,
      '5': 9,
      '10': 'targetAccountId'
    },
    {
      '1': 'target_account_label',
      '3': 28,
      '4': 1,
      '5': 9,
      '10': 'targetAccountLabel'
    },
  ],
};

/// Descriptor for `ContinuationMarker`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationMarkerDescriptor = $convert.base64Decode(
    'ChJDb250aW51YXRpb25NYXJrZXISIQoMb3BlcmF0aW9uX2lkGAEgASgJUgtvcGVyYXRpb25JZB'
    'IiCg1maXJzdF90dXJuX2lkGAIgASgJUgtmaXJzdFR1cm5JZBIdCgptYXJrZXJfc2VxGAMgASgE'
    'UgltYXJrZXJTZXESKgoRc291cmNlX3NlZ21lbnRfaWQYBCABKARSD3NvdXJjZVNlZ21lbnRJZB'
    'IqChF0YXJnZXRfc2VnbWVudF9pZBgFIAEoBFIPdGFyZ2V0U2VnbWVudElkEjoKBnJlYXNvbhgG'
    'IAEoDjIiLnZlcmRvci5jb3JlLnYxLkNvbnRpbnVhdGlvblJlYXNvblIGcmVhc29uEjQKBG1vZG'
    'UYByABKA4yIC52ZXJkb3IuY29yZS52MS5Db250aW51YXRpb25Nb2RlUgRtb2RlEiwKEnNvdXJj'
    'ZV9wcm92aWRlcl9pZBgIIAEoCVIQc291cmNlUHJvdmlkZXJJZBJLChNzb3VyY2VfaGFybmVzc1'
    '9raW5kGAkgASgOMhsudmVyZG9yLmNvcmUudjEuSGFybmVzc0tpbmRSEXNvdXJjZUhhcm5lc3NL'
    'aW5kEjIKFXNvdXJjZV9tb2RlbF9wcm92aWRlchgKIAEoCVITc291cmNlTW9kZWxQcm92aWRlch'
    'ImCg9zb3VyY2VfbW9kZWxfaWQYCyABKAlSDXNvdXJjZU1vZGVsSWQSLAoSdGFyZ2V0X3Byb3Zp'
    'ZGVyX2lkGAwgASgJUhB0YXJnZXRQcm92aWRlcklkEksKE3RhcmdldF9oYXJuZXNzX2tpbmQYDS'
    'ABKA4yGy52ZXJkb3IuY29yZS52MS5IYXJuZXNzS2luZFIRdGFyZ2V0SGFybmVzc0tpbmQSMgoV'
    'dGFyZ2V0X21vZGVsX3Byb3ZpZGVyGA4gASgJUhN0YXJnZXRNb2RlbFByb3ZpZGVyEiYKD3Rhcm'
    'dldF9tb2RlbF9pZBgPIAEoCVINdGFyZ2V0TW9kZWxJZBI0ChZ0YXJnZXRfcmVjaXBpZW50X2xh'
    'YmVsGBAgASgJUhR0YXJnZXRSZWNpcGllbnRMYWJlbBIuChNpbmNsdWRlZF90dXJuX2NvdW50GB'
    'EgASgNUhFpbmNsdWRlZFR1cm5Db3VudBImCg90aHJvdWdoX3R1cm5faWQYEiABKAlSDXRocm91'
    'Z2hUdXJuSWQSNQoXZmlyc3Rfc291cmNlX21lc3NhZ2VfaWQYEyABKAlSFGZpcnN0U291cmNlTW'
    'Vzc2FnZUlkEjMKFmxhc3Rfc291cmNlX21lc3NhZ2VfaWQYFCABKAlSE2xhc3RTb3VyY2VNZXNz'
    'YWdlSWQSOgoZaW5jbHVkZWRfYXR0YWNobWVudF9uYW1lcxgVIAMoCVIXaW5jbHVkZWRBdHRhY2'
    'htZW50TmFtZXMSOAoYb21pdHRlZF9hdHRhY2htZW50X25hbWVzGBYgAygJUhZvbWl0dGVkQXR0'
    'YWNobWVudE5hbWVzEjQKFmNvbmZpcm1lZF9zdW1tYXJ5X3RleHQYFyABKAlSFGNvbmZpcm1lZF'
    'N1bW1hcnlUZXh0EiYKD2NyZWF0ZWRfdW5peF9tcxgYIAEoA1INY3JlYXRlZFVuaXhNcxIqChFz'
    'b3VyY2VfYWNjb3VudF9pZBgZIAEoCVIPc291cmNlQWNjb3VudElkEjAKFHNvdXJjZV9hY2NvdW'
    '50X2xhYmVsGBogASgJUhJzb3VyY2VBY2NvdW50TGFiZWwSKgoRdGFyZ2V0X2FjY291bnRfaWQY'
    'GyABKAlSD3RhcmdldEFjY291bnRJZBIwChR0YXJnZXRfYWNjb3VudF9sYWJlbBgcIAEoCVISdG'
    'FyZ2V0QWNjb3VudExhYmVs');

@$core.Deprecated('Use continuationOperationDescriptor instead')
const ContinuationOperation$json = {
  '1': 'ContinuationOperation',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'operation_id', '3': 2, '4': 1, '5': 9, '10': 'operationId'},
    {'1': 'source_segment_id', '3': 3, '4': 1, '5': 4, '10': 'sourceSegmentId'},
    {'1': 'target_segment_id', '3': 4, '4': 1, '5': 4, '10': 'targetSegmentId'},
    {
      '1': 'mode',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationMode',
      '10': 'mode'
    },
    {
      '1': 'phase',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationPhase',
      '10': 'phase'
    },
    {'1': 'target_turn_id', '3': 7, '4': 1, '5': 9, '10': 'targetTurnId'},
    {
      '1': 'error_code',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationErrorCode',
      '10': 'errorCode'
    },
    {'1': 'error_message', '3': 9, '4': 1, '5': 9, '10': 'errorMessage'},
    {
      '1': 'marker',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationMarker',
      '10': 'marker'
    },
    {'1': 'updated_unix_ms', '3': 11, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `ContinuationOperation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationOperationDescriptor = $convert.base64Decode(
    'ChVDb250aW51YXRpb25PcGVyYXRpb24SHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEi'
    'EKDG9wZXJhdGlvbl9pZBgCIAEoCVILb3BlcmF0aW9uSWQSKgoRc291cmNlX3NlZ21lbnRfaWQY'
    'AyABKARSD3NvdXJjZVNlZ21lbnRJZBIqChF0YXJnZXRfc2VnbWVudF9pZBgEIAEoBFIPdGFyZ2'
    'V0U2VnbWVudElkEjQKBG1vZGUYBSABKA4yIC52ZXJkb3IuY29yZS52MS5Db250aW51YXRpb25N'
    'b2RlUgRtb2RlEjcKBXBoYXNlGAYgASgOMiEudmVyZG9yLmNvcmUudjEuQ29udGludWF0aW9uUG'
    'hhc2VSBXBoYXNlEiQKDnRhcmdldF90dXJuX2lkGAcgASgJUgx0YXJnZXRUdXJuSWQSRAoKZXJy'
    'b3JfY29kZRgIIAEoDjIlLnZlcmRvci5jb3JlLnYxLkNvbnRpbnVhdGlvbkVycm9yQ29kZVIJZX'
    'Jyb3JDb2RlEiMKDWVycm9yX21lc3NhZ2UYCSABKAlSDGVycm9yTWVzc2FnZRI6CgZtYXJrZXIY'
    'CiABKAsyIi52ZXJkb3IuY29yZS52MS5Db250aW51YXRpb25NYXJrZXJSBm1hcmtlchImCg91cG'
    'RhdGVkX3VuaXhfbXMYCyABKANSDXVwZGF0ZWRVbml4TXM=');

@$core.Deprecated('Use commitContinuationResponseDescriptor instead')
const CommitContinuationResponse$json = {
  '1': 'CommitContinuationResponse',
  '2': [
    {
      '1': 'operation',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationOperation',
      '10': 'operation'
    },
  ],
};

/// Descriptor for `CommitContinuationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commitContinuationResponseDescriptor =
    $convert.base64Decode(
        'ChpDb21taXRDb250aW51YXRpb25SZXNwb25zZRJDCglvcGVyYXRpb24YASABKAsyJS52ZXJkb3'
        'IuY29yZS52MS5Db250aW51YXRpb25PcGVyYXRpb25SCW9wZXJhdGlvbg==');

@$core.Deprecated('Use getContinuationRequestDescriptor instead')
const GetContinuationRequest$json = {
  '1': 'GetContinuationRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'operation_id', '3': 2, '4': 1, '5': 9, '10': 'operationId'},
  ],
};

/// Descriptor for `GetContinuationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getContinuationRequestDescriptor =
    $convert.base64Decode(
        'ChZHZXRDb250aW51YXRpb25SZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb25JZB'
        'IhCgxvcGVyYXRpb25faWQYAiABKAlSC29wZXJhdGlvbklk');

@$core.Deprecated('Use getContinuationResponseDescriptor instead')
const GetContinuationResponse$json = {
  '1': 'GetContinuationResponse',
  '2': [
    {
      '1': 'operation',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationOperation',
      '10': 'operation'
    },
  ],
};

/// Descriptor for `GetContinuationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getContinuationResponseDescriptor =
    $convert.base64Decode(
        'ChdHZXRDb250aW51YXRpb25SZXNwb25zZRJDCglvcGVyYXRpb24YASABKAsyJS52ZXJkb3IuY2'
        '9yZS52MS5Db250aW51YXRpb25PcGVyYXRpb25SCW9wZXJhdGlvbg==');

@$core.Deprecated('Use cancelContinuationRequestDescriptor instead')
const CancelContinuationRequest$json = {
  '1': 'CancelContinuationRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'preview_id', '3': 2, '4': 1, '5': 9, '10': 'previewId'},
    {'1': 'operation_id', '3': 3, '4': 1, '5': 9, '10': 'operationId'},
    {
      '1': 'abandon_reconcile',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'abandonReconcile'
    },
  ],
};

/// Descriptor for `CancelContinuationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cancelContinuationRequestDescriptor = $convert.base64Decode(
    'ChlDYW5jZWxDb250aW51YXRpb25SZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
    '5JZBIdCgpwcmV2aWV3X2lkGAIgASgJUglwcmV2aWV3SWQSIQoMb3BlcmF0aW9uX2lkGAMgASgJ'
    'UgtvcGVyYXRpb25JZBIrChFhYmFuZG9uX3JlY29uY2lsZRgEIAEoCFIQYWJhbmRvblJlY29uY2'
    'lsZQ==');

@$core.Deprecated('Use cancelContinuationResponseDescriptor instead')
const CancelContinuationResponse$json = {
  '1': 'CancelContinuationResponse',
  '2': [
    {
      '1': 'phase',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ContinuationPhase',
      '10': 'phase'
    },
    {'1': 'released', '3': 2, '4': 1, '5': 8, '10': 'released'},
  ],
};

/// Descriptor for `CancelContinuationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cancelContinuationResponseDescriptor =
    $convert.base64Decode(
        'ChpDYW5jZWxDb250aW51YXRpb25SZXNwb25zZRI3CgVwaGFzZRgBIAEoDjIhLnZlcmRvci5jb3'
        'JlLnYxLkNvbnRpbnVhdGlvblBoYXNlUgVwaGFzZRIaCghyZWxlYXNlZBgCIAEoCFIIcmVsZWFz'
        'ZWQ=');

@$core.Deprecated('Use continuationUpdatedEventDescriptor instead')
const ContinuationUpdatedEvent$json = {
  '1': 'ContinuationUpdatedEvent',
  '2': [
    {
      '1': 'operation',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationOperation',
      '10': 'operation'
    },
  ],
};

/// Descriptor for `ContinuationUpdatedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationUpdatedEventDescriptor =
    $convert.base64Decode(
        'ChhDb250aW51YXRpb25VcGRhdGVkRXZlbnQSQwoJb3BlcmF0aW9uGAEgASgLMiUudmVyZG9yLm'
        'NvcmUudjEuQ29udGludWF0aW9uT3BlcmF0aW9uUglvcGVyYXRpb24=');

@$core.Deprecated('Use continuationCommittedEventDescriptor instead')
const ContinuationCommittedEvent$json = {
  '1': 'ContinuationCommittedEvent',
  '2': [
    {
      '1': 'marker',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ContinuationMarker',
      '10': 'marker'
    },
    {
      '1': 'updated_session',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionSummary',
      '10': 'updatedSession'
    },
  ],
};

/// Descriptor for `ContinuationCommittedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List continuationCommittedEventDescriptor =
    $convert.base64Decode(
        'ChpDb250aW51YXRpb25Db21taXR0ZWRFdmVudBI6CgZtYXJrZXIYASABKAsyIi52ZXJkb3IuY2'
        '9yZS52MS5Db250aW51YXRpb25NYXJrZXJSBm1hcmtlchJHCg91cGRhdGVkX3Nlc3Npb24YAiAB'
        'KAsyHi52ZXJkb3IuY29yZS52MS5TZXNzaW9uU3VtbWFyeVIOdXBkYXRlZFNlc3Npb24=');

@$core.Deprecated('Use composerDraftDescriptor instead')
const ComposerDraft$json = {
  '1': 'ComposerDraft',
  '2': [
    {'1': 'draft_key', '3': 1, '4': 1, '5': 9, '10': 'draftKey'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'markup', '3': 3, '4': 1, '5': 9, '10': 'markup'},
    {
      '1': 'attachments',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TurnAttachment',
      '10': 'attachments'
    },
    {'1': 'payload_json', '3': 5, '4': 1, '5': 9, '10': 'payloadJson'},
    {'1': 'updated_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `ComposerDraft`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List composerDraftDescriptor = $convert.base64Decode(
    'Cg1Db21wb3NlckRyYWZ0EhsKCWRyYWZ0X2tleRgBIAEoCVIIZHJhZnRLZXkSHQoKc2Vzc2lvbl'
    '9pZBgCIAEoCVIJc2Vzc2lvbklkEhYKBm1hcmt1cBgDIAEoCVIGbWFya3VwEkAKC2F0dGFjaG1l'
    'bnRzGAQgAygLMh4udmVyZG9yLmNvcmUudjEuVHVybkF0dGFjaG1lbnRSC2F0dGFjaG1lbnRzEi'
    'EKDHBheWxvYWRfanNvbhgFIAEoCVILcGF5bG9hZEpzb24SJgoPdXBkYXRlZF91bml4X21zGAYg'
    'ASgDUg11cGRhdGVkVW5peE1z');

@$core.Deprecated('Use getComposerDraftRequestDescriptor instead')
const GetComposerDraftRequest$json = {
  '1': 'GetComposerDraftRequest',
  '2': [
    {'1': 'draft_key', '3': 1, '4': 1, '5': 9, '10': 'draftKey'},
  ],
};

/// Descriptor for `GetComposerDraftRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getComposerDraftRequestDescriptor =
    $convert.base64Decode(
        'ChdHZXRDb21wb3NlckRyYWZ0UmVxdWVzdBIbCglkcmFmdF9rZXkYASABKAlSCGRyYWZ0S2V5');

@$core.Deprecated('Use getComposerDraftResponseDescriptor instead')
const GetComposerDraftResponse$json = {
  '1': 'GetComposerDraftResponse',
  '2': [
    {
      '1': 'draft',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComposerDraft',
      '10': 'draft'
    },
  ],
};

/// Descriptor for `GetComposerDraftResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getComposerDraftResponseDescriptor =
    $convert.base64Decode(
        'ChhHZXRDb21wb3NlckRyYWZ0UmVzcG9uc2USMwoFZHJhZnQYASABKAsyHS52ZXJkb3IuY29yZS'
        '52MS5Db21wb3NlckRyYWZ0UgVkcmFmdA==');

@$core.Deprecated('Use upsertComposerDraftRequestDescriptor instead')
const UpsertComposerDraftRequest$json = {
  '1': 'UpsertComposerDraftRequest',
  '2': [
    {
      '1': 'draft',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComposerDraft',
      '10': 'draft'
    },
  ],
};

/// Descriptor for `UpsertComposerDraftRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertComposerDraftRequestDescriptor =
    $convert.base64Decode(
        'ChpVcHNlcnRDb21wb3NlckRyYWZ0UmVxdWVzdBIzCgVkcmFmdBgBIAEoCzIdLnZlcmRvci5jb3'
        'JlLnYxLkNvbXBvc2VyRHJhZnRSBWRyYWZ0');

@$core.Deprecated('Use upsertComposerDraftResponseDescriptor instead')
const UpsertComposerDraftResponse$json = {
  '1': 'UpsertComposerDraftResponse',
  '2': [
    {
      '1': 'draft',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComposerDraft',
      '10': 'draft'
    },
  ],
};

/// Descriptor for `UpsertComposerDraftResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertComposerDraftResponseDescriptor =
    $convert.base64Decode(
        'ChtVcHNlcnRDb21wb3NlckRyYWZ0UmVzcG9uc2USMwoFZHJhZnQYASABKAsyHS52ZXJkb3IuY2'
        '9yZS52MS5Db21wb3NlckRyYWZ0UgVkcmFmdA==');

@$core.Deprecated('Use deleteComposerDraftRequestDescriptor instead')
const DeleteComposerDraftRequest$json = {
  '1': 'DeleteComposerDraftRequest',
  '2': [
    {'1': 'draft_key', '3': 1, '4': 1, '5': 9, '10': 'draftKey'},
  ],
};

/// Descriptor for `DeleteComposerDraftRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteComposerDraftRequestDescriptor =
    $convert.base64Decode(
        'ChpEZWxldGVDb21wb3NlckRyYWZ0UmVxdWVzdBIbCglkcmFmdF9rZXkYASABKAlSCGRyYWZ0S2'
        'V5');

@$core.Deprecated('Use deleteComposerDraftResponseDescriptor instead')
const DeleteComposerDraftResponse$json = {
  '1': 'DeleteComposerDraftResponse',
};

/// Descriptor for `DeleteComposerDraftResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteComposerDraftResponseDescriptor =
    $convert.base64Decode('ChtEZWxldGVDb21wb3NlckRyYWZ0UmVzcG9uc2U=');

@$core.Deprecated('Use sessionRightSideStateDescriptor instead')
const SessionRightSideState$json = {
  '1': 'SessionRightSideState',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'schema_version', '3': 2, '4': 1, '5': 13, '10': 'schemaVersion'},
    {'1': 'revision', '3': 3, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'state_json', '3': 4, '4': 1, '5': 9, '10': 'stateJson'},
    {
      '1': 'updated_by_client_id',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'updatedByClientId'
    },
    {'1': 'updated_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'updatedUnixMs'},
  ],
};

/// Descriptor for `SessionRightSideState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRightSideStateDescriptor = $convert.base64Decode(
    'ChVTZXNzaW9uUmlnaHRTaWRlU3RhdGUSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEi'
    'UKDnNjaGVtYV92ZXJzaW9uGAIgASgNUg1zY2hlbWFWZXJzaW9uEhoKCHJldmlzaW9uGAMgASgE'
    'UghyZXZpc2lvbhIdCgpzdGF0ZV9qc29uGAQgASgJUglzdGF0ZUpzb24SLwoUdXBkYXRlZF9ieV'
    '9jbGllbnRfaWQYBSABKAlSEXVwZGF0ZWRCeUNsaWVudElkEiYKD3VwZGF0ZWRfdW5peF9tcxgG'
    'IAEoA1INdXBkYXRlZFVuaXhNcw==');

@$core.Deprecated('Use getSessionRightSideStateRequestDescriptor instead')
const GetSessionRightSideStateRequest$json = {
  '1': 'GetSessionRightSideStateRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `GetSessionRightSideStateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionRightSideStateRequestDescriptor =
    $convert.base64Decode(
        'Ch9HZXRTZXNzaW9uUmlnaHRTaWRlU3RhdGVSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCX'
        'Nlc3Npb25JZA==');

@$core.Deprecated('Use getSessionRightSideStateResponseDescriptor instead')
const GetSessionRightSideStateResponse$json = {
  '1': 'GetSessionRightSideStateResponse',
  '2': [
    {
      '1': 'state',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRightSideState',
      '10': 'state'
    },
  ],
};

/// Descriptor for `GetSessionRightSideStateResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionRightSideStateResponseDescriptor =
    $convert.base64Decode(
        'CiBHZXRTZXNzaW9uUmlnaHRTaWRlU3RhdGVSZXNwb25zZRI7CgVzdGF0ZRgBIAEoCzIlLnZlcm'
        'Rvci5jb3JlLnYxLlNlc3Npb25SaWdodFNpZGVTdGF0ZVIFc3RhdGU=');

@$core.Deprecated('Use upsertSessionRightSideStateRequestDescriptor instead')
const UpsertSessionRightSideStateRequest$json = {
  '1': 'UpsertSessionRightSideStateRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'schema_version', '3': 2, '4': 1, '5': 13, '10': 'schemaVersion'},
    {
      '1': 'expected_revision',
      '3': 3,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
    {'1': 'state_json', '3': 4, '4': 1, '5': 9, '10': 'stateJson'},
    {'1': 'client_id', '3': 5, '4': 1, '5': 9, '10': 'clientId'},
  ],
};

/// Descriptor for `UpsertSessionRightSideStateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertSessionRightSideStateRequestDescriptor =
    $convert.base64Decode(
        'CiJVcHNlcnRTZXNzaW9uUmlnaHRTaWRlU3RhdGVSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKA'
        'lSCXNlc3Npb25JZBIlCg5zY2hlbWFfdmVyc2lvbhgCIAEoDVINc2NoZW1hVmVyc2lvbhIrChFl'
        'eHBlY3RlZF9yZXZpc2lvbhgDIAEoBFIQZXhwZWN0ZWRSZXZpc2lvbhIdCgpzdGF0ZV9qc29uGA'
        'QgASgJUglzdGF0ZUpzb24SGwoJY2xpZW50X2lkGAUgASgJUghjbGllbnRJZA==');

@$core.Deprecated('Use upsertSessionRightSideStateResponseDescriptor instead')
const UpsertSessionRightSideStateResponse$json = {
  '1': 'UpsertSessionRightSideStateResponse',
  '2': [
    {
      '1': 'state',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SessionRightSideState',
      '10': 'state'
    },
    {'1': 'conflict', '3': 2, '4': 1, '5': 8, '10': 'conflict'},
  ],
};

/// Descriptor for `UpsertSessionRightSideStateResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertSessionRightSideStateResponseDescriptor =
    $convert.base64Decode(
        'CiNVcHNlcnRTZXNzaW9uUmlnaHRTaWRlU3RhdGVSZXNwb25zZRI7CgVzdGF0ZRgBIAEoCzIlLn'
        'ZlcmRvci5jb3JlLnYxLlNlc3Npb25SaWdodFNpZGVTdGF0ZVIFc3RhdGUSGgoIY29uZmxpY3QY'
        'AiABKAhSCGNvbmZsaWN0');

@$core.Deprecated('Use deleteSessionRightSideStateRequestDescriptor instead')
const DeleteSessionRightSideStateRequest$json = {
  '1': 'DeleteSessionRightSideStateRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `DeleteSessionRightSideStateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteSessionRightSideStateRequestDescriptor =
    $convert.base64Decode(
        'CiJEZWxldGVTZXNzaW9uUmlnaHRTaWRlU3RhdGVSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKA'
        'lSCXNlc3Npb25JZA==');

@$core.Deprecated('Use deleteSessionRightSideStateResponseDescriptor instead')
const DeleteSessionRightSideStateResponse$json = {
  '1': 'DeleteSessionRightSideStateResponse',
};

/// Descriptor for `DeleteSessionRightSideStateResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteSessionRightSideStateResponseDescriptor =
    $convert
        .base64Decode('CiNEZWxldGVTZXNzaW9uUmlnaHRTaWRlU3RhdGVSZXNwb25zZQ==');
