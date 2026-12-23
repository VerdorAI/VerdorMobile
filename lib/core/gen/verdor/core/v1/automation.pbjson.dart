// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/automation.proto.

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

@$core.Deprecated('Use automationTriggerKindDescriptor instead')
const AutomationTriggerKind$json = {
  '1': 'AutomationTriggerKind',
  '2': [
    {'1': 'AUTOMATION_TRIGGER_KIND_UNSPECIFIED', '2': 0},
    {'1': 'AUTOMATION_TRIGGER_KIND_TIME', '2': 1},
    {'1': 'AUTOMATION_TRIGGER_KIND_MANUAL', '2': 2},
    {'1': 'AUTOMATION_TRIGGER_KIND_GIT', '2': 3},
    {'1': 'AUTOMATION_TRIGGER_KIND_WEBHOOK', '2': 4},
  ],
};

/// Descriptor for `AutomationTriggerKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List automationTriggerKindDescriptor = $convert.base64Decode(
    'ChVBdXRvbWF0aW9uVHJpZ2dlcktpbmQSJwojQVVUT01BVElPTl9UUklHR0VSX0tJTkRfVU5TUE'
    'VDSUZJRUQQABIgChxBVVRPTUFUSU9OX1RSSUdHRVJfS0lORF9USU1FEAESIgoeQVVUT01BVElP'
    'Tl9UUklHR0VSX0tJTkRfTUFOVUFMEAISHwobQVVUT01BVElPTl9UUklHR0VSX0tJTkRfR0lUEA'
    'MSIwofQVVUT01BVElPTl9UUklHR0VSX0tJTkRfV0VCSE9PSxAE');

@$core.Deprecated('Use automationTimeRuleKindDescriptor instead')
const AutomationTimeRuleKind$json = {
  '1': 'AutomationTimeRuleKind',
  '2': [
    {'1': 'AUTOMATION_TIME_RULE_KIND_UNSPECIFIED', '2': 0},
    {'1': 'AUTOMATION_TIME_RULE_KIND_AT', '2': 1},
    {'1': 'AUTOMATION_TIME_RULE_KIND_EVERY', '2': 2},
    {'1': 'AUTOMATION_TIME_RULE_KIND_CRON', '2': 3},
  ],
};

/// Descriptor for `AutomationTimeRuleKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List automationTimeRuleKindDescriptor = $convert.base64Decode(
    'ChZBdXRvbWF0aW9uVGltZVJ1bGVLaW5kEikKJUFVVE9NQVRJT05fVElNRV9SVUxFX0tJTkRfVU'
    '5TUEVDSUZJRUQQABIgChxBVVRPTUFUSU9OX1RJTUVfUlVMRV9LSU5EX0FUEAESIwofQVVUT01B'
    'VElPTl9USU1FX1JVTEVfS0lORF9FVkVSWRACEiIKHkFVVE9NQVRJT05fVElNRV9SVUxFX0tJTk'
    'RfQ1JPThAD');

@$core.Deprecated('Use automationSessionModeDescriptor instead')
const AutomationSessionMode$json = {
  '1': 'AutomationSessionMode',
  '2': [
    {'1': 'AUTOMATION_SESSION_MODE_UNSPECIFIED', '2': 0},
    {'1': 'AUTOMATION_SESSION_MODE_NEW_SESSION', '2': 1},
    {'1': 'AUTOMATION_SESSION_MODE_EXISTING_SESSION', '2': 2},
  ],
};

/// Descriptor for `AutomationSessionMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List automationSessionModeDescriptor = $convert.base64Decode(
    'ChVBdXRvbWF0aW9uU2Vzc2lvbk1vZGUSJwojQVVUT01BVElPTl9TRVNTSU9OX01PREVfVU5TUE'
    'VDSUZJRUQQABInCiNBVVRPTUFUSU9OX1NFU1NJT05fTU9ERV9ORVdfU0VTU0lPThABEiwKKEFV'
    'VE9NQVRJT05fU0VTU0lPTl9NT0RFX0VYSVNUSU5HX1NFU1NJT04QAg==');

@$core.Deprecated('Use automationRunStateDescriptor instead')
const AutomationRunState$json = {
  '1': 'AutomationRunState',
  '2': [
    {'1': 'AUTOMATION_RUN_STATE_UNSPECIFIED', '2': 0},
    {'1': 'AUTOMATION_RUN_STATE_CLAIMED', '2': 1},
    {'1': 'AUTOMATION_RUN_STATE_DISPATCHING', '2': 2},
    {'1': 'AUTOMATION_RUN_STATE_RUNNING', '2': 3},
    {'1': 'AUTOMATION_RUN_STATE_RETRY_WAIT', '2': 4},
    {'1': 'AUTOMATION_RUN_STATE_UNKNOWN', '2': 5},
    {'1': 'AUTOMATION_RUN_STATE_SUCCEEDED', '2': 6},
    {'1': 'AUTOMATION_RUN_STATE_FAILED', '2': 7},
    {'1': 'AUTOMATION_RUN_STATE_CANCELLED', '2': 8},
    {'1': 'AUTOMATION_RUN_STATE_SKIPPED', '2': 9},
    {'1': 'AUTOMATION_RUN_STATE_MISSED', '2': 10},
  ],
};

/// Descriptor for `AutomationRunState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List automationRunStateDescriptor = $convert.base64Decode(
    'ChJBdXRvbWF0aW9uUnVuU3RhdGUSJAogQVVUT01BVElPTl9SVU5fU1RBVEVfVU5TUEVDSUZJRU'
    'QQABIgChxBVVRPTUFUSU9OX1JVTl9TVEFURV9DTEFJTUVEEAESJAogQVVUT01BVElPTl9SVU5f'
    'U1RBVEVfRElTUEFUQ0hJTkcQAhIgChxBVVRPTUFUSU9OX1JVTl9TVEFURV9SVU5OSU5HEAMSIw'
    'ofQVVUT01BVElPTl9SVU5fU1RBVEVfUkVUUllfV0FJVBAEEiAKHEFVVE9NQVRJT05fUlVOX1NU'
    'QVRFX1VOS05PV04QBRIiCh5BVVRPTUFUSU9OX1JVTl9TVEFURV9TVUNDRUVERUQQBhIfChtBVV'
    'RPTUFUSU9OX1JVTl9TVEFURV9GQUlMRUQQBxIiCh5BVVRPTUFUSU9OX1JVTl9TVEFURV9DQU5D'
    'RUxMRUQQCBIgChxBVVRPTUFUSU9OX1JVTl9TVEFURV9TS0lQUEVEEAkSHwobQVVUT01BVElPTl'
    '9SVU5fU1RBVEVfTUlTU0VEEAo=');

@$core.Deprecated('Use automationTimeRuleConfigDescriptor instead')
const AutomationTimeRuleConfig$json = {
  '1': 'AutomationTimeRuleConfig',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AutomationTimeRuleKind',
      '10': 'kind'
    },
    {'1': 'at_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'atUnixMs'},
    {'1': 'every_seconds', '3': 3, '4': 1, '5': 4, '10': 'everySeconds'},
    {'1': 'cron_expr', '3': 4, '4': 1, '5': 9, '10': 'cronExpr'},
    {'1': 'timezone', '3': 5, '4': 1, '5': 9, '10': 'timezone'},
  ],
};

/// Descriptor for `AutomationTimeRuleConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationTimeRuleConfigDescriptor = $convert.base64Decode(
    'ChhBdXRvbWF0aW9uVGltZVJ1bGVDb25maWcSOgoEa2luZBgBIAEoDjImLnZlcmRvci5jb3JlLn'
    'YxLkF1dG9tYXRpb25UaW1lUnVsZUtpbmRSBGtpbmQSHAoKYXRfdW5peF9tcxgCIAEoA1IIYXRV'
    'bml4TXMSIwoNZXZlcnlfc2Vjb25kcxgDIAEoBFIMZXZlcnlTZWNvbmRzEhsKCWNyb25fZXhwch'
    'gEIAEoCVIIY3JvbkV4cHISGgoIdGltZXpvbmUYBSABKAlSCHRpbWV6b25l');

@$core.Deprecated('Use automationGitTriggerConfigDescriptor instead')
const AutomationGitTriggerConfig$json = {
  '1': 'AutomationGitTriggerConfig',
  '2': [
    {'1': 'repo_id', '3': 1, '4': 1, '5': 9, '10': 'repoId'},
    {'1': 'branch', '3': 2, '4': 1, '5': 9, '10': 'branch'},
    {'1': 'last_seen_oid', '3': 3, '4': 1, '5': 9, '10': 'lastSeenOid'},
  ],
};

/// Descriptor for `AutomationGitTriggerConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationGitTriggerConfigDescriptor =
    $convert.base64Decode(
        'ChpBdXRvbWF0aW9uR2l0VHJpZ2dlckNvbmZpZxIXCgdyZXBvX2lkGAEgASgJUgZyZXBvSWQSFg'
        'oGYnJhbmNoGAIgASgJUgZicmFuY2gSIgoNbGFzdF9zZWVuX29pZBgDIAEoCVILbGFzdFNlZW5P'
        'aWQ=');

@$core.Deprecated('Use automationWebhookTriggerConfigDescriptor instead')
const AutomationWebhookTriggerConfig$json = {
  '1': 'AutomationWebhookTriggerConfig',
  '2': [
    {
      '1': 'secret_configured',
      '3': 1,
      '4': 1,
      '5': 8,
      '10': 'secretConfigured'
    },
    {'1': 'secret_hint', '3': 2, '4': 1, '5': 9, '10': 'secretHint'},
    {'1': 'endpoint_path', '3': 3, '4': 1, '5': 9, '10': 'endpointPath'},
    {
      '1': 'secret_rotated_unix_ms',
      '3': 4,
      '4': 1,
      '5': 3,
      '10': 'secretRotatedUnixMs'
    },
  ],
};

/// Descriptor for `AutomationWebhookTriggerConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationWebhookTriggerConfigDescriptor =
    $convert.base64Decode(
        'Ch5BdXRvbWF0aW9uV2ViaG9va1RyaWdnZXJDb25maWcSKwoRc2VjcmV0X2NvbmZpZ3VyZWQYAS'
        'ABKAhSEHNlY3JldENvbmZpZ3VyZWQSHwoLc2VjcmV0X2hpbnQYAiABKAlSCnNlY3JldEhpbnQS'
        'IwoNZW5kcG9pbnRfcGF0aBgDIAEoCVIMZW5kcG9pbnRQYXRoEjMKFnNlY3JldF9yb3RhdGVkX3'
        'VuaXhfbXMYBCABKANSE3NlY3JldFJvdGF0ZWRVbml4TXM=');

@$core.Deprecated('Use automationScheduleInputDescriptor instead')
const AutomationScheduleInput$json = {
  '1': 'AutomationScheduleInput',
  '2': [
    {'1': 'title', '3': 1, '4': 1, '5': 9, '10': 'title'},
    {'1': 'enabled', '3': 2, '4': 1, '5': 8, '10': 'enabled'},
    {
      '1': 'trigger_kind',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AutomationTriggerKind',
      '10': 'triggerKind'
    },
    {
      '1': 'time_rule',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationTimeRuleConfig',
      '10': 'timeRule'
    },
    {
      '1': 'git_trigger',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationGitTriggerConfig',
      '10': 'gitTrigger'
    },
    {
      '1': 'session_mode',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AutomationSessionMode',
      '10': 'sessionMode'
    },
    {'1': 'target_session_id', '3': 7, '4': 1, '5': 9, '10': 'targetSessionId'},
    {'1': 'project_id', '3': 8, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'workspace_root', '3': 9, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'harness_kind',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {'1': 'provider_id', '3': 11, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_provider', '3': 12, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 13, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'instruction_text', '3': 14, '4': 1, '5': 9, '10': 'instructionText'},
    {'1': 'max_retries', '3': 15, '4': 1, '5': 13, '10': 'maxRetries'},
    {'1': 'busy_policy', '3': 16, '4': 1, '5': 9, '10': 'busyPolicy'},
    {'1': 'account_id', '3': 17, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `AutomationScheduleInput`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationScheduleInputDescriptor = $convert.base64Decode(
    'ChdBdXRvbWF0aW9uU2NoZWR1bGVJbnB1dBIUCgV0aXRsZRgBIAEoCVIFdGl0bGUSGAoHZW5hYm'
    'xlZBgCIAEoCFIHZW5hYmxlZBJICgx0cmlnZ2VyX2tpbmQYAyABKA4yJS52ZXJkb3IuY29yZS52'
    'MS5BdXRvbWF0aW9uVHJpZ2dlcktpbmRSC3RyaWdnZXJLaW5kEkUKCXRpbWVfcnVsZRgEIAEoCz'
    'IoLnZlcmRvci5jb3JlLnYxLkF1dG9tYXRpb25UaW1lUnVsZUNvbmZpZ1IIdGltZVJ1bGUSSwoL'
    'Z2l0X3RyaWdnZXIYBSABKAsyKi52ZXJkb3IuY29yZS52MS5BdXRvbWF0aW9uR2l0VHJpZ2dlck'
    'NvbmZpZ1IKZ2l0VHJpZ2dlchJICgxzZXNzaW9uX21vZGUYBiABKA4yJS52ZXJkb3IuY29yZS52'
    'MS5BdXRvbWF0aW9uU2Vzc2lvbk1vZGVSC3Nlc3Npb25Nb2RlEioKEXRhcmdldF9zZXNzaW9uX2'
    'lkGAcgASgJUg90YXJnZXRTZXNzaW9uSWQSHQoKcHJvamVjdF9pZBgIIAEoCVIJcHJvamVjdElk'
    'EiUKDndvcmtzcGFjZV9yb290GAkgASgJUg13b3Jrc3BhY2VSb290Ej4KDGhhcm5lc3Nfa2luZB'
    'gKIAEoDjIbLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NLaW5kUgtoYXJuZXNzS2luZBIfCgtwcm92'
    'aWRlcl9pZBgLIAEoCVIKcHJvdmlkZXJJZBIlCg5tb2RlbF9wcm92aWRlchgMIAEoCVINbW9kZW'
    'xQcm92aWRlchIZCghtb2RlbF9pZBgNIAEoCVIHbW9kZWxJZBIpChBpbnN0cnVjdGlvbl90ZXh0'
    'GA4gASgJUg9pbnN0cnVjdGlvblRleHQSHwoLbWF4X3JldHJpZXMYDyABKA1SCm1heFJldHJpZX'
    'MSHwoLYnVzeV9wb2xpY3kYECABKAlSCmJ1c3lQb2xpY3kSHQoKYWNjb3VudF9pZBgRIAEoCVIJ'
    'YWNjb3VudElk');

@$core.Deprecated('Use automationRunSummaryDescriptor instead')
const AutomationRunSummary$json = {
  '1': 'AutomationRunSummary',
  '2': [
    {'1': 'run_id', '3': 1, '4': 1, '5': 9, '10': 'runId'},
    {'1': 'schedule_id', '3': 2, '4': 1, '5': 9, '10': 'scheduleId'},
    {
      '1': 'schedule_revision',
      '3': 3,
      '4': 1,
      '5': 4,
      '10': 'scheduleRevision'
    },
    {
      '1': 'source',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AutomationTriggerKind',
      '10': 'source'
    },
    {'1': 'trigger_key', '3': 5, '4': 1, '5': 9, '10': 'triggerKey'},
    {'1': 'scheduled_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'scheduledUnixMs'},
    {'1': 'triggered_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'triggeredUnixMs'},
    {
      '1': 'state',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AutomationRunState',
      '10': 'state'
    },
    {'1': 'reason_code', '3': 9, '4': 1, '5': 9, '10': 'reasonCode'},
    {'1': 'reason_message', '3': 10, '4': 1, '5': 9, '10': 'reasonMessage'},
    {'1': 'session_id', '3': 11, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 12, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'attempt_no', '3': 13, '4': 1, '5': 13, '10': 'attemptNo'},
    {'1': 'max_retries', '3': 14, '4': 1, '5': 13, '10': 'maxRetries'},
    {'1': 'retry_unix_ms', '3': 15, '4': 1, '5': 3, '10': 'retryUnixMs'},
    {'1': 'started_unix_ms', '3': 16, '4': 1, '5': 3, '10': 'startedUnixMs'},
    {'1': 'finished_unix_ms', '3': 17, '4': 1, '5': 3, '10': 'finishedUnixMs'},
    {'1': 'duration_ms', '3': 18, '4': 1, '5': 3, '10': 'durationMs'},
  ],
};

/// Descriptor for `AutomationRunSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationRunSummaryDescriptor = $convert.base64Decode(
    'ChRBdXRvbWF0aW9uUnVuU3VtbWFyeRIVCgZydW5faWQYASABKAlSBXJ1bklkEh8KC3NjaGVkdW'
    'xlX2lkGAIgASgJUgpzY2hlZHVsZUlkEisKEXNjaGVkdWxlX3JldmlzaW9uGAMgASgEUhBzY2hl'
    'ZHVsZVJldmlzaW9uEj0KBnNvdXJjZRgEIAEoDjIlLnZlcmRvci5jb3JlLnYxLkF1dG9tYXRpb2'
    '5UcmlnZ2VyS2luZFIGc291cmNlEh8KC3RyaWdnZXJfa2V5GAUgASgJUgp0cmlnZ2VyS2V5EioK'
    'EXNjaGVkdWxlZF91bml4X21zGAYgASgDUg9zY2hlZHVsZWRVbml4TXMSKgoRdHJpZ2dlcmVkX3'
    'VuaXhfbXMYByABKANSD3RyaWdnZXJlZFVuaXhNcxI4CgVzdGF0ZRgIIAEoDjIiLnZlcmRvci5j'
    'b3JlLnYxLkF1dG9tYXRpb25SdW5TdGF0ZVIFc3RhdGUSHwoLcmVhc29uX2NvZGUYCSABKAlSCn'
    'JlYXNvbkNvZGUSJQoOcmVhc29uX21lc3NhZ2UYCiABKAlSDXJlYXNvbk1lc3NhZ2USHQoKc2Vz'
    'c2lvbl9pZBgLIAEoCVIJc2Vzc2lvbklkEhcKB3R1cm5faWQYDCABKAlSBnR1cm5JZBIdCgphdH'
    'RlbXB0X25vGA0gASgNUglhdHRlbXB0Tm8SHwoLbWF4X3JldHJpZXMYDiABKA1SCm1heFJldHJp'
    'ZXMSIgoNcmV0cnlfdW5peF9tcxgPIAEoA1ILcmV0cnlVbml4TXMSJgoPc3RhcnRlZF91bml4X2'
    '1zGBAgASgDUg1zdGFydGVkVW5peE1zEigKEGZpbmlzaGVkX3VuaXhfbXMYESABKANSDmZpbmlz'
    'aGVkVW5peE1zEh8KC2R1cmF0aW9uX21zGBIgASgDUgpkdXJhdGlvbk1z');

@$core.Deprecated('Use automationAttemptRecordDescriptor instead')
const AutomationAttemptRecord$json = {
  '1': 'AutomationAttemptRecord',
  '2': [
    {'1': 'run_id', '3': 1, '4': 1, '5': 9, '10': 'runId'},
    {'1': 'attempt_no', '3': 2, '4': 1, '5': 13, '10': 'attemptNo'},
    {'1': 'client_cmd_id', '3': 3, '4': 1, '5': 9, '10': 'clientCmdId'},
    {'1': 'turn_id', '3': 4, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'state', '3': 5, '4': 1, '5': 9, '10': 'state'},
    {'1': 'reason_code', '3': 6, '4': 1, '5': 9, '10': 'reasonCode'},
    {'1': 'reason_message', '3': 7, '4': 1, '5': 9, '10': 'reasonMessage'},
    {'1': 'started_unix_ms', '3': 8, '4': 1, '5': 3, '10': 'startedUnixMs'},
    {'1': 'finished_unix_ms', '3': 9, '4': 1, '5': 3, '10': 'finishedUnixMs'},
    {'1': 'duration_ms', '3': 10, '4': 1, '5': 3, '10': 'durationMs'},
  ],
};

/// Descriptor for `AutomationAttemptRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationAttemptRecordDescriptor = $convert.base64Decode(
    'ChdBdXRvbWF0aW9uQXR0ZW1wdFJlY29yZBIVCgZydW5faWQYASABKAlSBXJ1bklkEh0KCmF0dG'
    'VtcHRfbm8YAiABKA1SCWF0dGVtcHRObxIiCg1jbGllbnRfY21kX2lkGAMgASgJUgtjbGllbnRD'
    'bWRJZBIXCgd0dXJuX2lkGAQgASgJUgZ0dXJuSWQSFAoFc3RhdGUYBSABKAlSBXN0YXRlEh8KC3'
    'JlYXNvbl9jb2RlGAYgASgJUgpyZWFzb25Db2RlEiUKDnJlYXNvbl9tZXNzYWdlGAcgASgJUg1y'
    'ZWFzb25NZXNzYWdlEiYKD3N0YXJ0ZWRfdW5peF9tcxgIIAEoA1INc3RhcnRlZFVuaXhNcxIoCh'
    'BmaW5pc2hlZF91bml4X21zGAkgASgDUg5maW5pc2hlZFVuaXhNcxIfCgtkdXJhdGlvbl9tcxgK'
    'IAEoA1IKZHVyYXRpb25Ncw==');

@$core.Deprecated('Use automationRunDetailDescriptor instead')
const AutomationRunDetail$json = {
  '1': 'AutomationRunDetail',
  '2': [
    {
      '1': 'run',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationRunSummary',
      '10': 'run'
    },
    {
      '1': 'attempts',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.AutomationAttemptRecord',
      '10': 'attempts'
    },
  ],
};

/// Descriptor for `AutomationRunDetail`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationRunDetailDescriptor = $convert.base64Decode(
    'ChNBdXRvbWF0aW9uUnVuRGV0YWlsEjYKA3J1bhgBIAEoCzIkLnZlcmRvci5jb3JlLnYxLkF1dG'
    '9tYXRpb25SdW5TdW1tYXJ5UgNydW4SQwoIYXR0ZW1wdHMYAiADKAsyJy52ZXJkb3IuY29yZS52'
    'MS5BdXRvbWF0aW9uQXR0ZW1wdFJlY29yZFIIYXR0ZW1wdHM=');

@$core.Deprecated('Use automationScheduleDescriptor instead')
const AutomationSchedule$json = {
  '1': 'AutomationSchedule',
  '2': [
    {'1': 'schedule_id', '3': 1, '4': 1, '5': 9, '10': 'scheduleId'},
    {'1': 'revision', '3': 2, '4': 1, '5': 4, '10': 'revision'},
    {'1': 'enabled', '3': 3, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'title', '3': 4, '4': 1, '5': 9, '10': 'title'},
    {
      '1': 'trigger_kind',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AutomationTriggerKind',
      '10': 'triggerKind'
    },
    {
      '1': 'time_rule',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationTimeRuleConfig',
      '10': 'timeRule'
    },
    {
      '1': 'git_trigger',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationGitTriggerConfig',
      '10': 'gitTrigger'
    },
    {
      '1': 'webhook_trigger',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationWebhookTriggerConfig',
      '10': 'webhookTrigger'
    },
    {'1': 'anchor_unix_ms', '3': 9, '4': 1, '5': 3, '10': 'anchorUnixMs'},
    {'1': 'next_unix_ms', '3': 10, '4': 1, '5': 3, '10': 'nextUnixMs'},
    {
      '1': 'session_mode',
      '3': 11,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AutomationSessionMode',
      '10': 'sessionMode'
    },
    {
      '1': 'target_session_id',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'targetSessionId'
    },
    {'1': 'project_id', '3': 13, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'workspace_root', '3': 14, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'harness_kind',
      '3': 15,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {'1': 'provider_id', '3': 16, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'model_provider', '3': 17, '4': 1, '5': 9, '10': 'modelProvider'},
    {'1': 'model_id', '3': 18, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'instruction_text', '3': 19, '4': 1, '5': 9, '10': 'instructionText'},
    {'1': 'max_retries', '3': 20, '4': 1, '5': 13, '10': 'maxRetries'},
    {'1': 'busy_policy', '3': 21, '4': 1, '5': 9, '10': 'busyPolicy'},
    {'1': 'upcoming_unix_ms', '3': 22, '4': 3, '5': 3, '10': 'upcomingUnixMs'},
    {'1': 'created_unix_ms', '3': 23, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 24, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {
      '1': 'latest_run',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationRunSummary',
      '10': 'latestRun'
    },
    {'1': 'account_id', '3': 26, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `AutomationSchedule`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationScheduleDescriptor = $convert.base64Decode(
    'ChJBdXRvbWF0aW9uU2NoZWR1bGUSHwoLc2NoZWR1bGVfaWQYASABKAlSCnNjaGVkdWxlSWQSGg'
    'oIcmV2aXNpb24YAiABKARSCHJldmlzaW9uEhgKB2VuYWJsZWQYAyABKAhSB2VuYWJsZWQSFAoF'
    'dGl0bGUYBCABKAlSBXRpdGxlEkgKDHRyaWdnZXJfa2luZBgFIAEoDjIlLnZlcmRvci5jb3JlLn'
    'YxLkF1dG9tYXRpb25UcmlnZ2VyS2luZFILdHJpZ2dlcktpbmQSRQoJdGltZV9ydWxlGAYgASgL'
    'MigudmVyZG9yLmNvcmUudjEuQXV0b21hdGlvblRpbWVSdWxlQ29uZmlnUgh0aW1lUnVsZRJLCg'
    'tnaXRfdHJpZ2dlchgHIAEoCzIqLnZlcmRvci5jb3JlLnYxLkF1dG9tYXRpb25HaXRUcmlnZ2Vy'
    'Q29uZmlnUgpnaXRUcmlnZ2VyElcKD3dlYmhvb2tfdHJpZ2dlchgIIAEoCzIuLnZlcmRvci5jb3'
    'JlLnYxLkF1dG9tYXRpb25XZWJob29rVHJpZ2dlckNvbmZpZ1IOd2ViaG9va1RyaWdnZXISJAoO'
    'YW5jaG9yX3VuaXhfbXMYCSABKANSDGFuY2hvclVuaXhNcxIgCgxuZXh0X3VuaXhfbXMYCiABKA'
    'NSCm5leHRVbml4TXMSSAoMc2Vzc2lvbl9tb2RlGAsgASgOMiUudmVyZG9yLmNvcmUudjEuQXV0'
    'b21hdGlvblNlc3Npb25Nb2RlUgtzZXNzaW9uTW9kZRIqChF0YXJnZXRfc2Vzc2lvbl9pZBgMIA'
    'EoCVIPdGFyZ2V0U2Vzc2lvbklkEh0KCnByb2plY3RfaWQYDSABKAlSCXByb2plY3RJZBIlCg53'
    'b3Jrc3BhY2Vfcm9vdBgOIAEoCVINd29ya3NwYWNlUm9vdBI+CgxoYXJuZXNzX2tpbmQYDyABKA'
    '4yGy52ZXJkb3IuY29yZS52MS5IYXJuZXNzS2luZFILaGFybmVzc0tpbmQSHwoLcHJvdmlkZXJf'
    'aWQYECABKAlSCnByb3ZpZGVySWQSJQoObW9kZWxfcHJvdmlkZXIYESABKAlSDW1vZGVsUHJvdm'
    'lkZXISGQoIbW9kZWxfaWQYEiABKAlSB21vZGVsSWQSKQoQaW5zdHJ1Y3Rpb25fdGV4dBgTIAEo'
    'CVIPaW5zdHJ1Y3Rpb25UZXh0Eh8KC21heF9yZXRyaWVzGBQgASgNUgptYXhSZXRyaWVzEh8KC2'
    'J1c3lfcG9saWN5GBUgASgJUgpidXN5UG9saWN5EigKEHVwY29taW5nX3VuaXhfbXMYFiADKANS'
    'DnVwY29taW5nVW5peE1zEiYKD2NyZWF0ZWRfdW5peF9tcxgXIAEoA1INY3JlYXRlZFVuaXhNcx'
    'ImCg91cGRhdGVkX3VuaXhfbXMYGCABKANSDXVwZGF0ZWRVbml4TXMSQwoKbGF0ZXN0X3J1bhgZ'
    'IAEoCzIkLnZlcmRvci5jb3JlLnYxLkF1dG9tYXRpb25SdW5TdW1tYXJ5UglsYXRlc3RSdW4SHQ'
    'oKYWNjb3VudF9pZBgaIAEoCVIJYWNjb3VudElk');

@$core.Deprecated('Use listAutomationsRequestDescriptor instead')
const ListAutomationsRequest$json = {
  '1': 'ListAutomationsRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {
      '1': 'trigger_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.AutomationTriggerKind',
      '10': 'triggerKind'
    },
  ],
};

/// Descriptor for `ListAutomationsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAutomationsRequestDescriptor = $convert.base64Decode(
    'ChZMaXN0QXV0b21hdGlvbnNSZXF1ZXN0Eh0KCnByb2plY3RfaWQYASABKAlSCXByb2plY3RJZB'
    'JICgx0cmlnZ2VyX2tpbmQYAiABKA4yJS52ZXJkb3IuY29yZS52MS5BdXRvbWF0aW9uVHJpZ2dl'
    'cktpbmRSC3RyaWdnZXJLaW5k');

@$core.Deprecated('Use listAutomationsResponseDescriptor instead')
const ListAutomationsResponse$json = {
  '1': 'ListAutomationsResponse',
  '2': [
    {
      '1': 'schedules',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.AutomationSchedule',
      '10': 'schedules'
    },
    {
      '1': 'automation_enabled',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'automationEnabled'
    },
    {'1': 'webhook_enabled', '3': 3, '4': 1, '5': 8, '10': 'webhookEnabled'},
    {
      '1': 'webhook_listen_addr',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'webhookListenAddr'
    },
    {'1': 'active_run_count', '3': 5, '4': 1, '5': 13, '10': 'activeRunCount'},
    {
      '1': 'max_concurrent_runs',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'maxConcurrentRuns'
    },
  ],
};

/// Descriptor for `ListAutomationsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAutomationsResponseDescriptor = $convert.base64Decode(
    'ChdMaXN0QXV0b21hdGlvbnNSZXNwb25zZRJACglzY2hlZHVsZXMYASADKAsyIi52ZXJkb3IuY2'
    '9yZS52MS5BdXRvbWF0aW9uU2NoZWR1bGVSCXNjaGVkdWxlcxItChJhdXRvbWF0aW9uX2VuYWJs'
    'ZWQYAiABKAhSEWF1dG9tYXRpb25FbmFibGVkEicKD3dlYmhvb2tfZW5hYmxlZBgDIAEoCFIOd2'
    'ViaG9va0VuYWJsZWQSLgoTd2ViaG9va19saXN0ZW5fYWRkchgEIAEoCVIRd2ViaG9va0xpc3Rl'
    'bkFkZHISKAoQYWN0aXZlX3J1bl9jb3VudBgFIAEoDVIOYWN0aXZlUnVuQ291bnQSLgoTbWF4X2'
    'NvbmN1cnJlbnRfcnVucxgGIAEoDVIRbWF4Q29uY3VycmVudFJ1bnM=');

@$core.Deprecated('Use getAutomationRequestDescriptor instead')
const GetAutomationRequest$json = {
  '1': 'GetAutomationRequest',
  '2': [
    {'1': 'schedule_id', '3': 1, '4': 1, '5': 9, '10': 'scheduleId'},
  ],
};

/// Descriptor for `GetAutomationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAutomationRequestDescriptor = $convert.base64Decode(
    'ChRHZXRBdXRvbWF0aW9uUmVxdWVzdBIfCgtzY2hlZHVsZV9pZBgBIAEoCVIKc2NoZWR1bGVJZA'
    '==');

@$core.Deprecated('Use getAutomationResponseDescriptor instead')
const GetAutomationResponse$json = {
  '1': 'GetAutomationResponse',
  '2': [
    {
      '1': 'schedule',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationSchedule',
      '10': 'schedule'
    },
  ],
};

/// Descriptor for `GetAutomationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAutomationResponseDescriptor = $convert.base64Decode(
    'ChVHZXRBdXRvbWF0aW9uUmVzcG9uc2USPgoIc2NoZWR1bGUYASABKAsyIi52ZXJkb3IuY29yZS'
    '52MS5BdXRvbWF0aW9uU2NoZWR1bGVSCHNjaGVkdWxl');

@$core.Deprecated('Use createAutomationRequestDescriptor instead')
const CreateAutomationRequest$json = {
  '1': 'CreateAutomationRequest',
  '2': [
    {
      '1': 'input',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationScheduleInput',
      '10': 'input'
    },
  ],
};

/// Descriptor for `CreateAutomationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createAutomationRequestDescriptor =
    $convert.base64Decode(
        'ChdDcmVhdGVBdXRvbWF0aW9uUmVxdWVzdBI9CgVpbnB1dBgBIAEoCzInLnZlcmRvci5jb3JlLn'
        'YxLkF1dG9tYXRpb25TY2hlZHVsZUlucHV0UgVpbnB1dA==');

@$core.Deprecated('Use createAutomationResponseDescriptor instead')
const CreateAutomationResponse$json = {
  '1': 'CreateAutomationResponse',
  '2': [
    {
      '1': 'schedule',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationSchedule',
      '10': 'schedule'
    },
    {'1': 'webhook_secret', '3': 2, '4': 1, '5': 9, '10': 'webhookSecret'},
  ],
};

/// Descriptor for `CreateAutomationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createAutomationResponseDescriptor = $convert.base64Decode(
    'ChhDcmVhdGVBdXRvbWF0aW9uUmVzcG9uc2USPgoIc2NoZWR1bGUYASABKAsyIi52ZXJkb3IuY2'
    '9yZS52MS5BdXRvbWF0aW9uU2NoZWR1bGVSCHNjaGVkdWxlEiUKDndlYmhvb2tfc2VjcmV0GAIg'
    'ASgJUg13ZWJob29rU2VjcmV0');

@$core.Deprecated('Use updateAutomationRequestDescriptor instead')
const UpdateAutomationRequest$json = {
  '1': 'UpdateAutomationRequest',
  '2': [
    {'1': 'schedule_id', '3': 1, '4': 1, '5': 9, '10': 'scheduleId'},
    {
      '1': 'expected_revision',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
    {
      '1': 'input',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationScheduleInput',
      '10': 'input'
    },
  ],
};

/// Descriptor for `UpdateAutomationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateAutomationRequestDescriptor = $convert.base64Decode(
    'ChdVcGRhdGVBdXRvbWF0aW9uUmVxdWVzdBIfCgtzY2hlZHVsZV9pZBgBIAEoCVIKc2NoZWR1bG'
    'VJZBIrChFleHBlY3RlZF9yZXZpc2lvbhgCIAEoBFIQZXhwZWN0ZWRSZXZpc2lvbhI9CgVpbnB1'
    'dBgDIAEoCzInLnZlcmRvci5jb3JlLnYxLkF1dG9tYXRpb25TY2hlZHVsZUlucHV0UgVpbnB1dA'
    '==');

@$core.Deprecated('Use updateAutomationResponseDescriptor instead')
const UpdateAutomationResponse$json = {
  '1': 'UpdateAutomationResponse',
  '2': [
    {
      '1': 'schedule',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationSchedule',
      '10': 'schedule'
    },
  ],
};

/// Descriptor for `UpdateAutomationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateAutomationResponseDescriptor =
    $convert.base64Decode(
        'ChhVcGRhdGVBdXRvbWF0aW9uUmVzcG9uc2USPgoIc2NoZWR1bGUYASABKAsyIi52ZXJkb3IuY2'
        '9yZS52MS5BdXRvbWF0aW9uU2NoZWR1bGVSCHNjaGVkdWxl');

@$core.Deprecated('Use deleteAutomationRequestDescriptor instead')
const DeleteAutomationRequest$json = {
  '1': 'DeleteAutomationRequest',
  '2': [
    {'1': 'schedule_id', '3': 1, '4': 1, '5': 9, '10': 'scheduleId'},
    {
      '1': 'expected_revision',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
  ],
};

/// Descriptor for `DeleteAutomationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteAutomationRequestDescriptor =
    $convert.base64Decode(
        'ChdEZWxldGVBdXRvbWF0aW9uUmVxdWVzdBIfCgtzY2hlZHVsZV9pZBgBIAEoCVIKc2NoZWR1bG'
        'VJZBIrChFleHBlY3RlZF9yZXZpc2lvbhgCIAEoBFIQZXhwZWN0ZWRSZXZpc2lvbg==');

@$core.Deprecated('Use deleteAutomationResponseDescriptor instead')
const DeleteAutomationResponse$json = {
  '1': 'DeleteAutomationResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
    {'1': 'schedule_id', '3': 2, '4': 1, '5': 9, '10': 'scheduleId'},
  ],
};

/// Descriptor for `DeleteAutomationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteAutomationResponseDescriptor =
    $convert.base64Decode(
        'ChhEZWxldGVBdXRvbWF0aW9uUmVzcG9uc2USGAoHZGVsZXRlZBgBIAEoCFIHZGVsZXRlZBIfCg'
        'tzY2hlZHVsZV9pZBgCIAEoCVIKc2NoZWR1bGVJZA==');

@$core.Deprecated('Use previewAutomationScheduleRequestDescriptor instead')
const PreviewAutomationScheduleRequest$json = {
  '1': 'PreviewAutomationScheduleRequest',
  '2': [
    {
      '1': 'time_rule',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationTimeRuleConfig',
      '10': 'timeRule'
    },
    {'1': 'count', '3': 2, '4': 1, '5': 13, '10': 'count'},
  ],
};

/// Descriptor for `PreviewAutomationScheduleRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previewAutomationScheduleRequestDescriptor =
    $convert.base64Decode(
        'CiBQcmV2aWV3QXV0b21hdGlvblNjaGVkdWxlUmVxdWVzdBJFCgl0aW1lX3J1bGUYASABKAsyKC'
        '52ZXJkb3IuY29yZS52MS5BdXRvbWF0aW9uVGltZVJ1bGVDb25maWdSCHRpbWVSdWxlEhQKBWNv'
        'dW50GAIgASgNUgVjb3VudA==');

@$core.Deprecated('Use previewAutomationScheduleResponseDescriptor instead')
const PreviewAutomationScheduleResponse$json = {
  '1': 'PreviewAutomationScheduleResponse',
  '2': [
    {'1': 'valid', '3': 1, '4': 1, '5': 8, '10': 'valid'},
    {'1': 'error_message', '3': 2, '4': 1, '5': 9, '10': 'errorMessage'},
    {'1': 'upcoming_unix_ms', '3': 3, '4': 3, '5': 3, '10': 'upcomingUnixMs'},
    {'1': 'timezone_offsets', '3': 4, '4': 3, '5': 9, '10': 'timezoneOffsets'},
  ],
};

/// Descriptor for `PreviewAutomationScheduleResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previewAutomationScheduleResponseDescriptor =
    $convert.base64Decode(
        'CiFQcmV2aWV3QXV0b21hdGlvblNjaGVkdWxlUmVzcG9uc2USFAoFdmFsaWQYASABKAhSBXZhbG'
        'lkEiMKDWVycm9yX21lc3NhZ2UYAiABKAlSDGVycm9yTWVzc2FnZRIoChB1cGNvbWluZ191bml4'
        'X21zGAMgAygDUg51cGNvbWluZ1VuaXhNcxIpChB0aW1lem9uZV9vZmZzZXRzGAQgAygJUg90aW'
        '1lem9uZU9mZnNldHM=');

@$core.Deprecated('Use runAutomationRequestDescriptor instead')
const RunAutomationRequest$json = {
  '1': 'RunAutomationRequest',
  '2': [
    {'1': 'schedule_id', '3': 1, '4': 1, '5': 9, '10': 'scheduleId'},
    {'1': 'request_id', '3': 2, '4': 1, '5': 9, '10': 'requestId'},
    {
      '1': 'expected_revision',
      '3': 3,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
  ],
};

/// Descriptor for `RunAutomationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List runAutomationRequestDescriptor = $convert.base64Decode(
    'ChRSdW5BdXRvbWF0aW9uUmVxdWVzdBIfCgtzY2hlZHVsZV9pZBgBIAEoCVIKc2NoZWR1bGVJZB'
    'IdCgpyZXF1ZXN0X2lkGAIgASgJUglyZXF1ZXN0SWQSKwoRZXhwZWN0ZWRfcmV2aXNpb24YAyAB'
    'KARSEGV4cGVjdGVkUmV2aXNpb24=');

@$core.Deprecated('Use runAutomationResponseDescriptor instead')
const RunAutomationResponse$json = {
  '1': 'RunAutomationResponse',
  '2': [
    {
      '1': 'run',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationRunSummary',
      '10': 'run'
    },
    {'1': 'deduplicated', '3': 2, '4': 1, '5': 8, '10': 'deduplicated'},
  ],
};

/// Descriptor for `RunAutomationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List runAutomationResponseDescriptor = $convert.base64Decode(
    'ChVSdW5BdXRvbWF0aW9uUmVzcG9uc2USNgoDcnVuGAEgASgLMiQudmVyZG9yLmNvcmUudjEuQX'
    'V0b21hdGlvblJ1blN1bW1hcnlSA3J1bhIiCgxkZWR1cGxpY2F0ZWQYAiABKAhSDGRlZHVwbGlj'
    'YXRlZA==');

@$core.Deprecated('Use listAutomationRunsRequestDescriptor instead')
const ListAutomationRunsRequest$json = {
  '1': 'ListAutomationRunsRequest',
  '2': [
    {'1': 'schedule_id', '3': 1, '4': 1, '5': 9, '10': 'scheduleId'},
    {'1': 'limit', '3': 2, '4': 1, '5': 13, '10': 'limit'},
    {'1': 'cursor', '3': 3, '4': 1, '5': 9, '10': 'cursor'},
  ],
};

/// Descriptor for `ListAutomationRunsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAutomationRunsRequestDescriptor =
    $convert.base64Decode(
        'ChlMaXN0QXV0b21hdGlvblJ1bnNSZXF1ZXN0Eh8KC3NjaGVkdWxlX2lkGAEgASgJUgpzY2hlZH'
        'VsZUlkEhQKBWxpbWl0GAIgASgNUgVsaW1pdBIWCgZjdXJzb3IYAyABKAlSBmN1cnNvcg==');

@$core.Deprecated('Use listAutomationRunsResponseDescriptor instead')
const ListAutomationRunsResponse$json = {
  '1': 'ListAutomationRunsResponse',
  '2': [
    {
      '1': 'runs',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.AutomationRunSummary',
      '10': 'runs'
    },
    {'1': 'next_cursor', '3': 2, '4': 1, '5': 9, '10': 'nextCursor'},
  ],
};

/// Descriptor for `ListAutomationRunsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAutomationRunsResponseDescriptor =
    $convert.base64Decode(
        'ChpMaXN0QXV0b21hdGlvblJ1bnNSZXNwb25zZRI4CgRydW5zGAEgAygLMiQudmVyZG9yLmNvcm'
        'UudjEuQXV0b21hdGlvblJ1blN1bW1hcnlSBHJ1bnMSHwoLbmV4dF9jdXJzb3IYAiABKAlSCm5l'
        'eHRDdXJzb3I=');

@$core.Deprecated('Use getAutomationRunRequestDescriptor instead')
const GetAutomationRunRequest$json = {
  '1': 'GetAutomationRunRequest',
  '2': [
    {'1': 'run_id', '3': 1, '4': 1, '5': 9, '10': 'runId'},
  ],
};

/// Descriptor for `GetAutomationRunRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAutomationRunRequestDescriptor =
    $convert.base64Decode(
        'ChdHZXRBdXRvbWF0aW9uUnVuUmVxdWVzdBIVCgZydW5faWQYASABKAlSBXJ1bklk');

@$core.Deprecated('Use getAutomationRunResponseDescriptor instead')
const GetAutomationRunResponse$json = {
  '1': 'GetAutomationRunResponse',
  '2': [
    {
      '1': 'detail',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationRunDetail',
      '10': 'detail'
    },
  ],
};

/// Descriptor for `GetAutomationRunResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAutomationRunResponseDescriptor =
    $convert.base64Decode(
        'ChhHZXRBdXRvbWF0aW9uUnVuUmVzcG9uc2USOwoGZGV0YWlsGAEgASgLMiMudmVyZG9yLmNvcm'
        'UudjEuQXV0b21hdGlvblJ1bkRldGFpbFIGZGV0YWls');

@$core.Deprecated('Use rotateAutomationWebhookSecretRequestDescriptor instead')
const RotateAutomationWebhookSecretRequest$json = {
  '1': 'RotateAutomationWebhookSecretRequest',
  '2': [
    {'1': 'schedule_id', '3': 1, '4': 1, '5': 9, '10': 'scheduleId'},
    {
      '1': 'expected_revision',
      '3': 2,
      '4': 1,
      '5': 4,
      '10': 'expectedRevision'
    },
  ],
};

/// Descriptor for `RotateAutomationWebhookSecretRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rotateAutomationWebhookSecretRequestDescriptor =
    $convert.base64Decode(
        'CiRSb3RhdGVBdXRvbWF0aW9uV2ViaG9va1NlY3JldFJlcXVlc3QSHwoLc2NoZWR1bGVfaWQYAS'
        'ABKAlSCnNjaGVkdWxlSWQSKwoRZXhwZWN0ZWRfcmV2aXNpb24YAiABKARSEGV4cGVjdGVkUmV2'
        'aXNpb24=');

@$core.Deprecated('Use rotateAutomationWebhookSecretResponseDescriptor instead')
const RotateAutomationWebhookSecretResponse$json = {
  '1': 'RotateAutomationWebhookSecretResponse',
  '2': [
    {
      '1': 'schedule',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.AutomationSchedule',
      '10': 'schedule'
    },
    {'1': 'webhook_secret', '3': 2, '4': 1, '5': 9, '10': 'webhookSecret'},
  ],
};

/// Descriptor for `RotateAutomationWebhookSecretResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rotateAutomationWebhookSecretResponseDescriptor =
    $convert.base64Decode(
        'CiVSb3RhdGVBdXRvbWF0aW9uV2ViaG9va1NlY3JldFJlc3BvbnNlEj4KCHNjaGVkdWxlGAEgAS'
        'gLMiIudmVyZG9yLmNvcmUudjEuQXV0b21hdGlvblNjaGVkdWxlUghzY2hlZHVsZRIlCg53ZWJo'
        'b29rX3NlY3JldBgCIAEoCVINd2ViaG9va1NlY3JldA==');
