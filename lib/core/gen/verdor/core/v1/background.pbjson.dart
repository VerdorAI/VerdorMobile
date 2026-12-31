// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/background.proto.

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

@$core.Deprecated('Use taskCategoryDescriptor instead')
const TaskCategory$json = {
  '1': 'TaskCategory',
  '2': [
    {'1': 'TASK_CATEGORY_UNSPECIFIED', '2': 0},
    {'1': 'TASK_CATEGORY_USER_PTY', '2': 1},
    {'1': 'TASK_CATEGORY_AGENT_PTY', '2': 2},
    {'1': 'TASK_CATEGORY_ACP_HOSTED_TERMINAL', '2': 3},
    {'1': 'TASK_CATEGORY_EXTERNAL_ASYNC_COMMAND', '2': 4},
    {'1': 'TASK_CATEGORY_SCHEDULE_OR_TIMER', '2': 5},
    {'1': 'TASK_CATEGORY_USER_QUICK_SHELL', '2': 6},
  ],
};

/// Descriptor for `TaskCategory`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List taskCategoryDescriptor = $convert.base64Decode(
    'CgxUYXNrQ2F0ZWdvcnkSHQoZVEFTS19DQVRFR09SWV9VTlNQRUNJRklFRBAAEhoKFlRBU0tfQ0'
    'FURUdPUllfVVNFUl9QVFkQARIbChdUQVNLX0NBVEVHT1JZX0FHRU5UX1BUWRACEiUKIVRBU0tf'
    'Q0FURUdPUllfQUNQX0hPU1RFRF9URVJNSU5BTBADEigKJFRBU0tfQ0FURUdPUllfRVhURVJOQU'
    'xfQVNZTkNfQ09NTUFORBAEEiMKH1RBU0tfQ0FURUdPUllfU0NIRURVTEVfT1JfVElNRVIQBRIi'
    'Ch5UQVNLX0NBVEVHT1JZX1VTRVJfUVVJQ0tfU0hFTEwQBg==');

@$core.Deprecated('Use quickShellSourceDescriptor instead')
const QuickShellSource$json = {
  '1': 'QuickShellSource',
  '2': [
    {'1': 'QUICK_SHELL_SOURCE_UNSPECIFIED', '2': 0},
    {'1': 'QUICK_SHELL_SOURCE_CODE_BLOCK', '2': 1},
    {'1': 'QUICK_SHELL_SOURCE_BANG_COMPOSER', '2': 2},
    {'1': 'QUICK_SHELL_SOURCE_CLI', '2': 3},
    {'1': 'QUICK_SHELL_SOURCE_MOBILE', '2': 4},
  ],
};

/// Descriptor for `QuickShellSource`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List quickShellSourceDescriptor = $convert.base64Decode(
    'ChBRdWlja1NoZWxsU291cmNlEiIKHlFVSUNLX1NIRUxMX1NPVVJDRV9VTlNQRUNJRklFRBAAEi'
    'EKHVFVSUNLX1NIRUxMX1NPVVJDRV9DT0RFX0JMT0NLEAESJAogUVVJQ0tfU0hFTExfU09VUkNF'
    'X0JBTkdfQ09NUE9TRVIQAhIaChZRVUlDS19TSEVMTF9TT1VSQ0VfQ0xJEAMSHQoZUVVJQ0tfU0'
    'hFTExfU09VUkNFX01PQklMRRAE');

@$core.Deprecated('Use taskLogFormatDescriptor instead')
const TaskLogFormat$json = {
  '1': 'TaskLogFormat',
  '2': [
    {'1': 'TASK_LOG_FORMAT_UNSPECIFIED', '2': 0},
    {'1': 'TASK_LOG_FORMAT_ANSI_STREAM', '2': 1},
    {'1': 'TASK_LOG_FORMAT_STRUCTURED_TIMELINE', '2': 2},
  ],
};

/// Descriptor for `TaskLogFormat`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List taskLogFormatDescriptor = $convert.base64Decode(
    'Cg1UYXNrTG9nRm9ybWF0Eh8KG1RBU0tfTE9HX0ZPUk1BVF9VTlNQRUNJRklFRBAAEh8KG1RBU0'
    'tfTE9HX0ZPUk1BVF9BTlNJX1NUUkVBTRABEicKI1RBU0tfTE9HX0ZPUk1BVF9TVFJVQ1RVUkVE'
    'X1RJTUVMSU5FEAI=');

@$core.Deprecated('Use taskCapabilitiesDescriptor instead')
const TaskCapabilities$json = {
  '1': 'TaskCapabilities',
  '2': [
    {'1': 'can_write_input', '3': 1, '4': 1, '5': 8, '10': 'canWriteInput'},
    {
      '1': 'can_resize_viewport',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'canResizeViewport'
    },
    {'1': 'can_stop_directly', '3': 3, '4': 1, '5': 8, '10': 'canStopDirectly'},
    {
      '1': 'can_request_agent_stop',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'canRequestAgentStop'
    },
  ],
};

/// Descriptor for `TaskCapabilities`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskCapabilitiesDescriptor = $convert.base64Decode(
    'ChBUYXNrQ2FwYWJpbGl0aWVzEiYKD2Nhbl93cml0ZV9pbnB1dBgBIAEoCFINY2FuV3JpdGVJbn'
    'B1dBIuChNjYW5fcmVzaXplX3ZpZXdwb3J0GAIgASgIUhFjYW5SZXNpemVWaWV3cG9ydBIqChFj'
    'YW5fc3RvcF9kaXJlY3RseRgDIAEoCFIPY2FuU3RvcERpcmVjdGx5EjMKFmNhbl9yZXF1ZXN0X2'
    'FnZW50X3N0b3AYBCABKAhSE2NhblJlcXVlc3RBZ2VudFN0b3A=');

@$core.Deprecated('Use taskScheduleMetaDescriptor instead')
const TaskScheduleMeta$json = {
  '1': 'TaskScheduleMeta',
  '2': [
    {'1': 'kind', '3': 1, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'expression', '3': 2, '4': 1, '5': 9, '10': 'expression'},
    {'1': 'timezone', '3': 3, '4': 1, '5': 9, '10': 'timezone'},
    {'1': 'prompt_summary', '3': 4, '4': 1, '5': 9, '10': 'promptSummary'},
    {'1': 'recurring', '3': 5, '4': 1, '5': 8, '10': 'recurring'},
    {'1': 'durable', '3': 6, '4': 1, '5': 8, '10': 'durable'},
    {'1': 'next_fire_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'nextFireUnixMs'},
    {'1': 'fire_count', '3': 8, '4': 1, '5': 13, '10': 'fireCount'},
    {'1': 'max_iterations', '3': 9, '4': 1, '5': 13, '10': 'maxIterations'},
    {'1': 'automation_id', '3': 10, '4': 1, '5': 9, '10': 'automationId'},
  ],
};

/// Descriptor for `TaskScheduleMeta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskScheduleMetaDescriptor = $convert.base64Decode(
    'ChBUYXNrU2NoZWR1bGVNZXRhEhIKBGtpbmQYASABKAlSBGtpbmQSHgoKZXhwcmVzc2lvbhgCIA'
    'EoCVIKZXhwcmVzc2lvbhIaCgh0aW1lem9uZRgDIAEoCVIIdGltZXpvbmUSJQoOcHJvbXB0X3N1'
    'bW1hcnkYBCABKAlSDXByb21wdFN1bW1hcnkSHAoJcmVjdXJyaW5nGAUgASgIUglyZWN1cnJpbm'
    'cSGAoHZHVyYWJsZRgGIAEoCFIHZHVyYWJsZRIpChFuZXh0X2ZpcmVfdW5peF9tcxgHIAEoA1IO'
    'bmV4dEZpcmVVbml4TXMSHQoKZmlyZV9jb3VudBgIIAEoDVIJZmlyZUNvdW50EiUKDm1heF9pdG'
    'VyYXRpb25zGAkgASgNUg1tYXhJdGVyYXRpb25zEiMKDWF1dG9tYXRpb25faWQYCiABKAlSDGF1'
    'dG9tYXRpb25JZA==');

@$core.Deprecated('Use taskTimelineEventDescriptor instead')
const TaskTimelineEvent$json = {
  '1': 'TaskTimelineEvent',
  '2': [
    {'1': 'event_id', '3': 1, '4': 1, '5': 9, '10': 'eventId'},
    {'1': 'kind', '3': 2, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'summary', '3': 3, '4': 1, '5': 9, '10': 'summary'},
    {'1': 'detail', '3': 4, '4': 1, '5': 9, '10': 'detail'},
    {'1': 'linked_session_id', '3': 5, '4': 1, '5': 9, '10': 'linkedSessionId'},
    {'1': 'timestamp_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'timestampUnixMs'},
  ],
};

/// Descriptor for `TaskTimelineEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskTimelineEventDescriptor = $convert.base64Decode(
    'ChFUYXNrVGltZWxpbmVFdmVudBIZCghldmVudF9pZBgBIAEoCVIHZXZlbnRJZBISCgRraW5kGA'
    'IgASgJUgRraW5kEhgKB3N1bW1hcnkYAyABKAlSB3N1bW1hcnkSFgoGZGV0YWlsGAQgASgJUgZk'
    'ZXRhaWwSKgoRbGlua2VkX3Nlc3Npb25faWQYBSABKAlSD2xpbmtlZFNlc3Npb25JZBIqChF0aW'
    '1lc3RhbXBfdW5peF9tcxgGIAEoA1IPdGltZXN0YW1wVW5peE1z');

@$core.Deprecated('Use backgroundTaskSummaryDescriptor instead')
const BackgroundTaskSummary$json = {
  '1': 'BackgroundTaskSummary',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'workspace_root', '3': 3, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'scope',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskScope',
      '10': 'scope'
    },
    {
      '1': 'status',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskStatus',
      '10': 'status'
    },
    {'1': 'title', '3': 6, '4': 1, '5': 9, '10': 'title'},
    {'1': 'kind', '3': 7, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'command', '3': 8, '4': 1, '5': 9, '10': 'command'},
    {'1': 'cols', '3': 9, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 10, '4': 1, '5': 13, '10': 'rows'},
    {'1': 'exit_code', '3': 11, '4': 1, '5': 5, '10': 'exitCode'},
    {
      '1': 'viewport_owner_client_id',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'viewportOwnerClientId'
    },
    {'1': 'created_unix_ms', '3': 13, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'updated_unix_ms', '3': 14, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {
      '1': 'category',
      '3': 15,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskCategory',
      '10': 'category'
    },
    {
      '1': 'log_format',
      '3': 16,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskLogFormat',
      '10': 'logFormat'
    },
    {
      '1': 'capabilities',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TaskCapabilities',
      '10': 'capabilities'
    },
    {'1': 'source_engine', '3': 18, '4': 1, '5': 9, '10': 'sourceEngine'},
    {'1': 'external_task_id', '3': 19, '4': 1, '5': 9, '10': 'externalTaskId'},
    {'1': 'tool_call_id', '3': 20, '4': 1, '5': 9, '10': 'toolCallId'},
    {'1': 'subagent_id', '3': 21, '4': 1, '5': 9, '10': 'subagentId'},
    {
      '1': 'detected_local_url',
      '3': 22,
      '4': 1,
      '5': 9,
      '10': 'detectedLocalUrl'
    },
    {
      '1': 'schedule_meta',
      '3': 23,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TaskScheduleMeta',
      '10': 'scheduleMeta'
    },
    {'1': 'has_exit_code', '3': 24, '4': 1, '5': 8, '10': 'hasExitCode'},
    {'1': 'log_truncated', '3': 25, '4': 1, '5': 8, '10': 'logTruncated'},
    {'1': 'log_size_bytes', '3': 26, '4': 1, '5': 4, '10': 'logSizeBytes'},
    {'1': 'finished_unix_ms', '3': 27, '4': 1, '5': 3, '10': 'finishedUnixMs'},
    {'1': 'status_reason', '3': 28, '4': 1, '5': 9, '10': 'statusReason'},
    {'1': 'working_dir', '3': 29, '4': 1, '5': 9, '10': 'workingDir'},
    {
      '1': 'quick_shell_source',
      '3': 30,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.QuickShellSource',
      '10': 'quickShellSource'
    },
    {
      '1': 'transcript_available',
      '3': 31,
      '4': 1,
      '5': 8,
      '10': 'transcriptAvailable'
    },
    {
      '1': 'transcript_size_bytes',
      '3': 32,
      '4': 1,
      '5': 4,
      '10': 'transcriptSizeBytes'
    },
    {
      '1': 'transcript_total_lines',
      '3': 33,
      '4': 1,
      '5': 13,
      '10': 'transcriptTotalLines'
    },
    {
      '1': 'source_message_id',
      '3': 34,
      '4': 1,
      '5': 9,
      '10': 'sourceMessageId'
    },
    {
      '1': 'source_block_index',
      '3': 35,
      '4': 1,
      '5': 13,
      '10': 'sourceBlockIndex'
    },
  ],
};

/// Descriptor for `BackgroundTaskSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backgroundTaskSummaryDescriptor = $convert.base64Decode(
    'ChVCYWNrZ3JvdW5kVGFza1N1bW1hcnkSFwoHdGFza19pZBgBIAEoCVIGdGFza0lkEh0KCnNlc3'
    'Npb25faWQYAiABKAlSCXNlc3Npb25JZBIlCg53b3Jrc3BhY2Vfcm9vdBgDIAEoCVINd29ya3Nw'
    'YWNlUm9vdBIvCgVzY29wZRgEIAEoDjIZLnZlcmRvci5jb3JlLnYxLlRhc2tTY29wZVIFc2NvcG'
    'USMgoGc3RhdHVzGAUgASgOMhoudmVyZG9yLmNvcmUudjEuVGFza1N0YXR1c1IGc3RhdHVzEhQK'
    'BXRpdGxlGAYgASgJUgV0aXRsZRISCgRraW5kGAcgASgJUgRraW5kEhgKB2NvbW1hbmQYCCABKA'
    'lSB2NvbW1hbmQSEgoEY29scxgJIAEoDVIEY29scxISCgRyb3dzGAogASgNUgRyb3dzEhsKCWV4'
    'aXRfY29kZRgLIAEoBVIIZXhpdENvZGUSNwoYdmlld3BvcnRfb3duZXJfY2xpZW50X2lkGAwgAS'
    'gJUhV2aWV3cG9ydE93bmVyQ2xpZW50SWQSJgoPY3JlYXRlZF91bml4X21zGA0gASgDUg1jcmVh'
    'dGVkVW5peE1zEiYKD3VwZGF0ZWRfdW5peF9tcxgOIAEoA1INdXBkYXRlZFVuaXhNcxI4CghjYX'
    'RlZ29yeRgPIAEoDjIcLnZlcmRvci5jb3JlLnYxLlRhc2tDYXRlZ29yeVIIY2F0ZWdvcnkSPAoK'
    'bG9nX2Zvcm1hdBgQIAEoDjIdLnZlcmRvci5jb3JlLnYxLlRhc2tMb2dGb3JtYXRSCWxvZ0Zvcm'
    '1hdBJECgxjYXBhYmlsaXRpZXMYESABKAsyIC52ZXJkb3IuY29yZS52MS5UYXNrQ2FwYWJpbGl0'
    'aWVzUgxjYXBhYmlsaXRpZXMSIwoNc291cmNlX2VuZ2luZRgSIAEoCVIMc291cmNlRW5naW5lEi'
    'gKEGV4dGVybmFsX3Rhc2tfaWQYEyABKAlSDmV4dGVybmFsVGFza0lkEiAKDHRvb2xfY2FsbF9p'
    'ZBgUIAEoCVIKdG9vbENhbGxJZBIfCgtzdWJhZ2VudF9pZBgVIAEoCVIKc3ViYWdlbnRJZBIsCh'
    'JkZXRlY3RlZF9sb2NhbF91cmwYFiABKAlSEGRldGVjdGVkTG9jYWxVcmwSRQoNc2NoZWR1bGVf'
    'bWV0YRgXIAEoCzIgLnZlcmRvci5jb3JlLnYxLlRhc2tTY2hlZHVsZU1ldGFSDHNjaGVkdWxlTW'
    'V0YRIiCg1oYXNfZXhpdF9jb2RlGBggASgIUgtoYXNFeGl0Q29kZRIjCg1sb2dfdHJ1bmNhdGVk'
    'GBkgASgIUgxsb2dUcnVuY2F0ZWQSJAoObG9nX3NpemVfYnl0ZXMYGiABKARSDGxvZ1NpemVCeX'
    'RlcxIoChBmaW5pc2hlZF91bml4X21zGBsgASgDUg5maW5pc2hlZFVuaXhNcxIjCg1zdGF0dXNf'
    'cmVhc29uGBwgASgJUgxzdGF0dXNSZWFzb24SHwoLd29ya2luZ19kaXIYHSABKAlSCndvcmtpbm'
    'dEaXISTgoScXVpY2tfc2hlbGxfc291cmNlGB4gASgOMiAudmVyZG9yLmNvcmUudjEuUXVpY2tT'
    'aGVsbFNvdXJjZVIQcXVpY2tTaGVsbFNvdXJjZRIxChR0cmFuc2NyaXB0X2F2YWlsYWJsZRgfIA'
    'EoCFITdHJhbnNjcmlwdEF2YWlsYWJsZRIyChV0cmFuc2NyaXB0X3NpemVfYnl0ZXMYICABKARS'
    'E3RyYW5zY3JpcHRTaXplQnl0ZXMSNAoWdHJhbnNjcmlwdF90b3RhbF9saW5lcxghIAEoDVIUdH'
    'JhbnNjcmlwdFRvdGFsTGluZXMSKgoRc291cmNlX21lc3NhZ2VfaWQYIiABKAlSD3NvdXJjZU1l'
    'c3NhZ2VJZBIsChJzb3VyY2VfYmxvY2tfaW5kZXgYIyABKA1SEHNvdXJjZUJsb2NrSW5kZXg=');

@$core.Deprecated('Use createUserTerminalRequestDescriptor instead')
const CreateUserTerminalRequest$json = {
  '1': 'CreateUserTerminalRequest',
  '2': [
    {'1': 'workspace_root', '3': 1, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {'1': 'shell', '3': 2, '4': 1, '5': 9, '10': 'shell'},
    {'1': 'cols', '3': 3, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 4, '4': 1, '5': 13, '10': 'rows'},
    {'1': 'title', '3': 5, '4': 1, '5': 9, '10': 'title'},
  ],
};

/// Descriptor for `CreateUserTerminalRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createUserTerminalRequestDescriptor = $convert.base64Decode(
    'ChlDcmVhdGVVc2VyVGVybWluYWxSZXF1ZXN0EiUKDndvcmtzcGFjZV9yb290GAEgASgJUg13b3'
    'Jrc3BhY2VSb290EhQKBXNoZWxsGAIgASgJUgVzaGVsbBISCgRjb2xzGAMgASgNUgRjb2xzEhIK'
    'BHJvd3MYBCABKA1SBHJvd3MSFAoFdGl0bGUYBSABKAlSBXRpdGxl');

@$core.Deprecated('Use createUserTerminalResponseDescriptor instead')
const CreateUserTerminalResponse$json = {
  '1': 'CreateUserTerminalResponse',
  '2': [
    {
      '1': 'task',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'task'
    },
  ],
};

/// Descriptor for `CreateUserTerminalResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createUserTerminalResponseDescriptor =
    $convert.base64Decode(
        'ChpDcmVhdGVVc2VyVGVybWluYWxSZXNwb25zZRI5CgR0YXNrGAEgASgLMiUudmVyZG9yLmNvcm'
        'UudjEuQmFja2dyb3VuZFRhc2tTdW1tYXJ5UgR0YXNr');

@$core.Deprecated('Use listBackgroundTasksRequestDescriptor instead')
const ListBackgroundTasksRequest$json = {
  '1': 'ListBackgroundTasksRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'workspace_root', '3': 2, '4': 1, '5': 9, '10': 'workspaceRoot'},
    {
      '1': 'scope',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskScope',
      '10': 'scope'
    },
    {
      '1': 'include_historical',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'includeHistorical'
    },
    {
      '1': 'include_automations',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'includeAutomations'
    },
  ],
};

/// Descriptor for `ListBackgroundTasksRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listBackgroundTasksRequestDescriptor = $convert.base64Decode(
    'ChpMaXN0QmFja2dyb3VuZFRhc2tzUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW'
    '9uSWQSJQoOd29ya3NwYWNlX3Jvb3QYAiABKAlSDXdvcmtzcGFjZVJvb3QSLwoFc2NvcGUYAyAB'
    'KA4yGS52ZXJkb3IuY29yZS52MS5UYXNrU2NvcGVSBXNjb3BlEi0KEmluY2x1ZGVfaGlzdG9yaW'
    'NhbBgEIAEoCFIRaW5jbHVkZUhpc3RvcmljYWwSLwoTaW5jbHVkZV9hdXRvbWF0aW9ucxgFIAEo'
    'CFISaW5jbHVkZUF1dG9tYXRpb25z');

@$core.Deprecated('Use listBackgroundTasksResponseDescriptor instead')
const ListBackgroundTasksResponse$json = {
  '1': 'ListBackgroundTasksResponse',
  '2': [
    {
      '1': 'tasks',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'tasks'
    },
  ],
};

/// Descriptor for `ListBackgroundTasksResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listBackgroundTasksResponseDescriptor =
    $convert.base64Decode(
        'ChtMaXN0QmFja2dyb3VuZFRhc2tzUmVzcG9uc2USOwoFdGFza3MYASADKAsyJS52ZXJkb3IuY2'
        '9yZS52MS5CYWNrZ3JvdW5kVGFza1N1bW1hcnlSBXRhc2tz');

@$core.Deprecated('Use watchBackgroundRequestDescriptor instead')
const WatchBackgroundRequest$json = {
  '1': 'WatchBackgroundRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'after_offset', '3': 2, '4': 1, '5': 4, '10': 'afterOffset'},
  ],
};

/// Descriptor for `WatchBackgroundRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchBackgroundRequestDescriptor =
    $convert.base64Decode(
        'ChZXYXRjaEJhY2tncm91bmRSZXF1ZXN0EhcKB3Rhc2tfaWQYASABKAlSBnRhc2tJZBIhCgxhZn'
        'Rlcl9vZmZzZXQYAiABKARSC2FmdGVyT2Zmc2V0');

@$core.Deprecated('Use backgroundServerFrameDescriptor instead')
const BackgroundServerFrame$json = {
  '1': 'BackgroundServerFrame',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'offset', '3': 2, '4': 1, '5': 4, '10': 'offset'},
    {'1': 'timestamp_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'timestampUnixMs'},
    {
      '1': 'pty_output',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PtyOutputEvent',
      '9': 0,
      '10': 'ptyOutput'
    },
    {
      '1': 'pty_resized',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.PtyResizedEvent',
      '9': 0,
      '10': 'ptyResized'
    },
    {
      '1': 'task_state_changed',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TaskStateChangedEvent',
      '9': 0,
      '10': 'taskStateChanged'
    },
    {
      '1': 'viewport_owner_changed',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ViewportOwnerChangedEvent',
      '9': 0,
      '10': 'viewportOwnerChanged'
    },
    {
      '1': 'heartbeat',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundHeartbeatEvent',
      '9': 0,
      '10': 'heartbeat'
    },
    {
      '1': 'task_timeline_event',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.TaskTimelineEvent',
      '9': 0,
      '10': 'taskTimelineEvent'
    },
  ],
  '8': [
    {'1': 'event'},
  ],
};

/// Descriptor for `BackgroundServerFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backgroundServerFrameDescriptor = $convert.base64Decode(
    'ChVCYWNrZ3JvdW5kU2VydmVyRnJhbWUSFwoHdGFza19pZBgBIAEoCVIGdGFza0lkEhYKBm9mZn'
    'NldBgCIAEoBFIGb2Zmc2V0EioKEXRpbWVzdGFtcF91bml4X21zGAMgASgDUg90aW1lc3RhbXBV'
    'bml4TXMSPwoKcHR5X291dHB1dBgKIAEoCzIeLnZlcmRvci5jb3JlLnYxLlB0eU91dHB1dEV2ZW'
    '50SABSCXB0eU91dHB1dBJCCgtwdHlfcmVzaXplZBgLIAEoCzIfLnZlcmRvci5jb3JlLnYxLlB0'
    'eVJlc2l6ZWRFdmVudEgAUgpwdHlSZXNpemVkElUKEnRhc2tfc3RhdGVfY2hhbmdlZBgMIAEoCz'
    'IlLnZlcmRvci5jb3JlLnYxLlRhc2tTdGF0ZUNoYW5nZWRFdmVudEgAUhB0YXNrU3RhdGVDaGFu'
    'Z2VkEmEKFnZpZXdwb3J0X293bmVyX2NoYW5nZWQYDSABKAsyKS52ZXJkb3IuY29yZS52MS5WaW'
    'V3cG9ydE93bmVyQ2hhbmdlZEV2ZW50SABSFHZpZXdwb3J0T3duZXJDaGFuZ2VkEkgKCWhlYXJ0'
    'YmVhdBgOIAEoCzIoLnZlcmRvci5jb3JlLnYxLkJhY2tncm91bmRIZWFydGJlYXRFdmVudEgAUg'
    'loZWFydGJlYXQSUwoTdGFza190aW1lbGluZV9ldmVudBgPIAEoCzIhLnZlcmRvci5jb3JlLnYx'
    'LlRhc2tUaW1lbGluZUV2ZW50SABSEXRhc2tUaW1lbGluZUV2ZW50QgcKBWV2ZW50');

@$core.Deprecated('Use ptyOutputEventDescriptor instead')
const PtyOutputEvent$json = {
  '1': 'PtyOutputEvent',
  '2': [
    {'1': 'data', '3': 1, '4': 1, '5': 12, '10': 'data'},
  ],
};

/// Descriptor for `PtyOutputEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ptyOutputEventDescriptor =
    $convert.base64Decode('Cg5QdHlPdXRwdXRFdmVudBISCgRkYXRhGAEgASgMUgRkYXRh');

@$core.Deprecated('Use ptyResizedEventDescriptor instead')
const PtyResizedEvent$json = {
  '1': 'PtyResizedEvent',
  '2': [
    {'1': 'cols', '3': 1, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 2, '4': 1, '5': 13, '10': 'rows'},
    {'1': 'owner_client_id', '3': 3, '4': 1, '5': 9, '10': 'ownerClientId'},
  ],
};

/// Descriptor for `PtyResizedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ptyResizedEventDescriptor = $convert.base64Decode(
    'Cg9QdHlSZXNpemVkRXZlbnQSEgoEY29scxgBIAEoDVIEY29scxISCgRyb3dzGAIgASgNUgRyb3'
    'dzEiYKD293bmVyX2NsaWVudF9pZBgDIAEoCVINb3duZXJDbGllbnRJZA==');

@$core.Deprecated('Use taskStateChangedEventDescriptor instead')
const TaskStateChangedEvent$json = {
  '1': 'TaskStateChangedEvent',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.TaskStatus',
      '10': 'status'
    },
    {'1': 'exit_code', '3': 2, '4': 1, '5': 5, '10': 'exitCode'},
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `TaskStateChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskStateChangedEventDescriptor = $convert.base64Decode(
    'ChVUYXNrU3RhdGVDaGFuZ2VkRXZlbnQSMgoGc3RhdHVzGAEgASgOMhoudmVyZG9yLmNvcmUudj'
    'EuVGFza1N0YXR1c1IGc3RhdHVzEhsKCWV4aXRfY29kZRgCIAEoBVIIZXhpdENvZGUSGAoHbWVz'
    'c2FnZRgDIAEoCVIHbWVzc2FnZQ==');

@$core.Deprecated('Use viewportOwnerChangedEventDescriptor instead')
const ViewportOwnerChangedEvent$json = {
  '1': 'ViewportOwnerChangedEvent',
  '2': [
    {'1': 'owner_client_id', '3': 1, '4': 1, '5': 9, '10': 'ownerClientId'},
    {'1': 'cols', '3': 2, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 3, '4': 1, '5': 13, '10': 'rows'},
  ],
};

/// Descriptor for `ViewportOwnerChangedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List viewportOwnerChangedEventDescriptor =
    $convert.base64Decode(
        'ChlWaWV3cG9ydE93bmVyQ2hhbmdlZEV2ZW50EiYKD293bmVyX2NsaWVudF9pZBgBIAEoCVINb3'
        'duZXJDbGllbnRJZBISCgRjb2xzGAIgASgNUgRjb2xzEhIKBHJvd3MYAyABKA1SBHJvd3M=');

@$core.Deprecated('Use backgroundHeartbeatEventDescriptor instead')
const BackgroundHeartbeatEvent$json = {
  '1': 'BackgroundHeartbeatEvent',
  '2': [
    {'1': 'daemon_epoch', '3': 1, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {'1': 'latest_offset', '3': 2, '4': 1, '5': 4, '10': 'latestOffset'},
  ],
};

/// Descriptor for `BackgroundHeartbeatEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backgroundHeartbeatEventDescriptor =
    $convert.base64Decode(
        'ChhCYWNrZ3JvdW5kSGVhcnRiZWF0RXZlbnQSIQoMZGFlbW9uX2Vwb2NoGAEgASgJUgtkYWVtb2'
        '5FcG9jaBIjCg1sYXRlc3Rfb2Zmc2V0GAIgASgEUgxsYXRlc3RPZmZzZXQ=');

@$core.Deprecated('Use controlBackgroundRequestDescriptor instead')
const ControlBackgroundRequest$json = {
  '1': 'ControlBackgroundRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {
      '1': 'write_pty_input',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.WritePtyInputAction',
      '9': 0,
      '10': 'writePtyInput'
    },
    {
      '1': 'resize_pty',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ResizePtyAction',
      '9': 0,
      '10': 'resizePty'
    },
    {
      '1': 'claim_viewport',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ClaimViewportAction',
      '9': 0,
      '10': 'claimViewport'
    },
    {
      '1': 'kill_task',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.KillTaskAction',
      '9': 0,
      '10': 'killTask'
    },
  ],
  '8': [
    {'1': 'action'},
  ],
};

/// Descriptor for `ControlBackgroundRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List controlBackgroundRequestDescriptor = $convert.base64Decode(
    'ChhDb250cm9sQmFja2dyb3VuZFJlcXVlc3QSFwoHdGFza19pZBgBIAEoCVIGdGFza0lkEk0KD3'
    'dyaXRlX3B0eV9pbnB1dBgKIAEoCzIjLnZlcmRvci5jb3JlLnYxLldyaXRlUHR5SW5wdXRBY3Rp'
    'b25IAFINd3JpdGVQdHlJbnB1dBJACgpyZXNpemVfcHR5GAsgASgLMh8udmVyZG9yLmNvcmUudj'
    'EuUmVzaXplUHR5QWN0aW9uSABSCXJlc2l6ZVB0eRJMCg5jbGFpbV92aWV3cG9ydBgMIAEoCzIj'
    'LnZlcmRvci5jb3JlLnYxLkNsYWltVmlld3BvcnRBY3Rpb25IAFINY2xhaW1WaWV3cG9ydBI9Cg'
    'lraWxsX3Rhc2sYDSABKAsyHi52ZXJkb3IuY29yZS52MS5LaWxsVGFza0FjdGlvbkgAUghraWxs'
    'VGFza0IICgZhY3Rpb24=');

@$core.Deprecated('Use writePtyInputActionDescriptor instead')
const WritePtyInputAction$json = {
  '1': 'WritePtyInputAction',
  '2': [
    {'1': 'data', '3': 1, '4': 1, '5': 12, '10': 'data'},
  ],
};

/// Descriptor for `WritePtyInputAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List writePtyInputActionDescriptor = $convert
    .base64Decode('ChNXcml0ZVB0eUlucHV0QWN0aW9uEhIKBGRhdGEYASABKAxSBGRhdGE=');

@$core.Deprecated('Use resizePtyActionDescriptor instead')
const ResizePtyAction$json = {
  '1': 'ResizePtyAction',
  '2': [
    {'1': 'cols', '3': 1, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 2, '4': 1, '5': 13, '10': 'rows'},
  ],
};

/// Descriptor for `ResizePtyAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resizePtyActionDescriptor = $convert.base64Decode(
    'Cg9SZXNpemVQdHlBY3Rpb24SEgoEY29scxgBIAEoDVIEY29scxISCgRyb3dzGAIgASgNUgRyb3'
    'dz');

@$core.Deprecated('Use claimViewportActionDescriptor instead')
const ClaimViewportAction$json = {
  '1': 'ClaimViewportAction',
  '2': [
    {'1': 'cols', '3': 1, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 2, '4': 1, '5': 13, '10': 'rows'},
  ],
};

/// Descriptor for `ClaimViewportAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List claimViewportActionDescriptor = $convert.base64Decode(
    'ChNDbGFpbVZpZXdwb3J0QWN0aW9uEhIKBGNvbHMYASABKA1SBGNvbHMSEgoEcm93cxgCIAEoDV'
    'IEcm93cw==');

@$core.Deprecated('Use killTaskActionDescriptor instead')
const KillTaskAction$json = {
  '1': 'KillTaskAction',
  '2': [
    {'1': 'force', '3': 1, '4': 1, '5': 8, '10': 'force'},
  ],
};

/// Descriptor for `KillTaskAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List killTaskActionDescriptor = $convert
    .base64Decode('Cg5LaWxsVGFza0FjdGlvbhIUCgVmb3JjZRgBIAEoCFIFZm9yY2U=');

@$core.Deprecated('Use controlBackgroundResponseDescriptor instead')
const ControlBackgroundResponse$json = {
  '1': 'ControlBackgroundResponse',
  '2': [
    {'1': 'ok', '3': 1, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
    {
      '1': 'task',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'task'
    },
  ],
};

/// Descriptor for `ControlBackgroundResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List controlBackgroundResponseDescriptor = $convert.base64Decode(
    'ChlDb250cm9sQmFja2dyb3VuZFJlc3BvbnNlEg4KAm9rGAEgASgIUgJvaxIYCgdtZXNzYWdlGA'
    'IgASgJUgdtZXNzYWdlEjkKBHRhc2sYAyABKAsyJS52ZXJkb3IuY29yZS52MS5CYWNrZ3JvdW5k'
    'VGFza1N1bW1hcnlSBHRhc2s=');

@$core.Deprecated('Use getBackgroundTaskHistoryRequestDescriptor instead')
const GetBackgroundTaskHistoryRequest$json = {
  '1': 'GetBackgroundTaskHistoryRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'tail_bytes', '3': 2, '4': 1, '5': 4, '10': 'tailBytes'},
    {'1': 'before_offset', '3': 3, '4': 1, '5': 4, '10': 'beforeOffset'},
    {'1': 'after_offset', '3': 4, '4': 1, '5': 4, '10': 'afterOffset'},
    {'1': 'event_limit', '3': 5, '4': 1, '5': 13, '10': 'eventLimit'},
  ],
};

/// Descriptor for `GetBackgroundTaskHistoryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getBackgroundTaskHistoryRequestDescriptor =
    $convert.base64Decode(
        'Ch9HZXRCYWNrZ3JvdW5kVGFza0hpc3RvcnlSZXF1ZXN0EhcKB3Rhc2tfaWQYASABKAlSBnRhc2'
        'tJZBIdCgp0YWlsX2J5dGVzGAIgASgEUgl0YWlsQnl0ZXMSIwoNYmVmb3JlX29mZnNldBgDIAEo'
        'BFIMYmVmb3JlT2Zmc2V0EiEKDGFmdGVyX29mZnNldBgEIAEoBFILYWZ0ZXJPZmZzZXQSHwoLZX'
        'ZlbnRfbGltaXQYBSABKA1SCmV2ZW50TGltaXQ=');

@$core.Deprecated('Use getBackgroundTaskHistoryResponseDescriptor instead')
const GetBackgroundTaskHistoryResponse$json = {
  '1': 'GetBackgroundTaskHistoryResponse',
  '2': [
    {
      '1': 'task',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'task'
    },
    {'1': 'log_chunk', '3': 2, '4': 1, '5': 12, '10': 'logChunk'},
    {'1': 'start_offset', '3': 3, '4': 1, '5': 4, '10': 'startOffset'},
    {'1': 'end_offset', '3': 4, '4': 1, '5': 4, '10': 'endOffset'},
    {
      '1': 'earliest_available_offset',
      '3': 5,
      '4': 1,
      '5': 4,
      '10': 'earliestAvailableOffset'
    },
    {'1': 'has_more_before', '3': 6, '4': 1, '5': 8, '10': 'hasMoreBefore'},
    {
      '1': 'events',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.TaskTimelineEvent',
      '10': 'events'
    },
  ],
};

/// Descriptor for `GetBackgroundTaskHistoryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getBackgroundTaskHistoryResponseDescriptor = $convert.base64Decode(
    'CiBHZXRCYWNrZ3JvdW5kVGFza0hpc3RvcnlSZXNwb25zZRI5CgR0YXNrGAEgASgLMiUudmVyZG'
    '9yLmNvcmUudjEuQmFja2dyb3VuZFRhc2tTdW1tYXJ5UgR0YXNrEhsKCWxvZ19jaHVuaxgCIAEo'
    'DFIIbG9nQ2h1bmsSIQoMc3RhcnRfb2Zmc2V0GAMgASgEUgtzdGFydE9mZnNldBIdCgplbmRfb2'
    'Zmc2V0GAQgASgEUgllbmRPZmZzZXQSOgoZZWFybGllc3RfYXZhaWxhYmxlX29mZnNldBgFIAEo'
    'BFIXZWFybGllc3RBdmFpbGFibGVPZmZzZXQSJgoPaGFzX21vcmVfYmVmb3JlGAYgASgIUg1oYX'
    'NNb3JlQmVmb3JlEjkKBmV2ZW50cxgHIAMoCzIhLnZlcmRvci5jb3JlLnYxLlRhc2tUaW1lbGlu'
    'ZUV2ZW50UgZldmVudHM=');

@$core.Deprecated('Use deleteBackgroundTaskHistoryRequestDescriptor instead')
const DeleteBackgroundTaskHistoryRequest$json = {
  '1': 'DeleteBackgroundTaskHistoryRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
  ],
};

/// Descriptor for `DeleteBackgroundTaskHistoryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteBackgroundTaskHistoryRequestDescriptor =
    $convert.base64Decode(
        'CiJEZWxldGVCYWNrZ3JvdW5kVGFza0hpc3RvcnlSZXF1ZXN0EhcKB3Rhc2tfaWQYASABKAlSBn'
        'Rhc2tJZA==');

@$core.Deprecated('Use deleteBackgroundTaskHistoryResponseDescriptor instead')
const DeleteBackgroundTaskHistoryResponse$json = {
  '1': 'DeleteBackgroundTaskHistoryResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
    {'1': 'task_id', '3': 2, '4': 1, '5': 9, '10': 'taskId'},
  ],
};

/// Descriptor for `DeleteBackgroundTaskHistoryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteBackgroundTaskHistoryResponseDescriptor =
    $convert.base64Decode(
        'CiNEZWxldGVCYWNrZ3JvdW5kVGFza0hpc3RvcnlSZXNwb25zZRIYCgdkZWxldGVkGAEgASgIUg'
        'dkZWxldGVkEhcKB3Rhc2tfaWQYAiABKAlSBnRhc2tJZA==');

@$core.Deprecated('Use runQuickShellRequestDescriptor instead')
const RunQuickShellRequest$json = {
  '1': 'RunQuickShellRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'working_dir', '3': 2, '4': 1, '5': 9, '10': 'workingDir'},
    {'1': 'command', '3': 3, '4': 1, '5': 9, '10': 'command'},
    {'1': 'shell_hint', '3': 4, '4': 1, '5': 9, '10': 'shellHint'},
    {
      '1': 'source',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.QuickShellSource',
      '10': 'source'
    },
    {'1': 'source_message_id', '3': 6, '4': 1, '5': 9, '10': 'sourceMessageId'},
    {
      '1': 'source_block_index',
      '3': 7,
      '4': 1,
      '5': 13,
      '10': 'sourceBlockIndex'
    },
    {'1': 'cols', '3': 8, '4': 1, '5': 13, '10': 'cols'},
    {'1': 'rows', '3': 9, '4': 1, '5': 13, '10': 'rows'},
    {'1': 'workspace_root', '3': 10, '4': 1, '5': 9, '10': 'workspaceRoot'},
  ],
};

/// Descriptor for `RunQuickShellRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List runQuickShellRequestDescriptor = $convert.base64Decode(
    'ChRSdW5RdWlja1NoZWxsUmVxdWVzdBIdCgpzZXNzaW9uX2lkGAEgASgJUglzZXNzaW9uSWQSHw'
    'oLd29ya2luZ19kaXIYAiABKAlSCndvcmtpbmdEaXISGAoHY29tbWFuZBgDIAEoCVIHY29tbWFu'
    'ZBIdCgpzaGVsbF9oaW50GAQgASgJUglzaGVsbEhpbnQSOAoGc291cmNlGAUgASgOMiAudmVyZG'
    '9yLmNvcmUudjEuUXVpY2tTaGVsbFNvdXJjZVIGc291cmNlEioKEXNvdXJjZV9tZXNzYWdlX2lk'
    'GAYgASgJUg9zb3VyY2VNZXNzYWdlSWQSLAoSc291cmNlX2Jsb2NrX2luZGV4GAcgASgNUhBzb3'
    'VyY2VCbG9ja0luZGV4EhIKBGNvbHMYCCABKA1SBGNvbHMSEgoEcm93cxgJIAEoDVIEcm93cxIl'
    'Cg53b3Jrc3BhY2Vfcm9vdBgKIAEoCVINd29ya3NwYWNlUm9vdA==');

@$core.Deprecated('Use runQuickShellResponseDescriptor instead')
const RunQuickShellResponse$json = {
  '1': 'RunQuickShellResponse',
  '2': [
    {
      '1': 'task',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.BackgroundTaskSummary',
      '10': 'task'
    },
  ],
};

/// Descriptor for `RunQuickShellResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List runQuickShellResponseDescriptor = $convert.base64Decode(
    'ChVSdW5RdWlja1NoZWxsUmVzcG9uc2USOQoEdGFzaxgBIAEoCzIlLnZlcmRvci5jb3JlLnYxLk'
    'JhY2tncm91bmRUYXNrU3VtbWFyeVIEdGFzaw==');

@$core.Deprecated('Use getQuickShellTranscriptRequestDescriptor instead')
const GetQuickShellTranscriptRequest$json = {
  '1': 'GetQuickShellTranscriptRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'start_line', '3': 2, '4': 1, '5': 13, '10': 'startLine'},
    {'1': 'end_line', '3': 3, '4': 1, '5': 13, '10': 'endLine'},
    {'1': 'tail_lines', '3': 4, '4': 1, '5': 13, '10': 'tailLines'},
    {'1': 'grep', '3': 5, '4': 1, '5': 9, '10': 'grep'},
    {'1': 'context_lines', '3': 6, '4': 1, '5': 13, '10': 'contextLines'},
    {'1': 'max_bytes', '3': 7, '4': 1, '5': 13, '10': 'maxBytes'},
  ],
};

/// Descriptor for `GetQuickShellTranscriptRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getQuickShellTranscriptRequestDescriptor = $convert.base64Decode(
    'Ch5HZXRRdWlja1NoZWxsVHJhbnNjcmlwdFJlcXVlc3QSFwoHdGFza19pZBgBIAEoCVIGdGFza0'
    'lkEh0KCnN0YXJ0X2xpbmUYAiABKA1SCXN0YXJ0TGluZRIZCghlbmRfbGluZRgDIAEoDVIHZW5k'
    'TGluZRIdCgp0YWlsX2xpbmVzGAQgASgNUgl0YWlsTGluZXMSEgoEZ3JlcBgFIAEoCVIEZ3JlcB'
    'IjCg1jb250ZXh0X2xpbmVzGAYgASgNUgxjb250ZXh0TGluZXMSGwoJbWF4X2J5dGVzGAcgASgN'
    'UghtYXhCeXRlcw==');

@$core.Deprecated('Use getQuickShellTranscriptResponseDescriptor instead')
const GetQuickShellTranscriptResponse$json = {
  '1': 'GetQuickShellTranscriptResponse',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 9, '10': 'taskId'},
    {'1': 'content', '3': 2, '4': 1, '5': 9, '10': 'content'},
    {'1': 'start_line', '3': 3, '4': 1, '5': 13, '10': 'startLine'},
    {'1': 'end_line', '3': 4, '4': 1, '5': 13, '10': 'endLine'},
    {'1': 'total_lines', '3': 5, '4': 1, '5': 13, '10': 'totalLines'},
    {'1': 'total_bytes', '3': 6, '4': 1, '5': 4, '10': 'totalBytes'},
    {'1': 'truncated', '3': 7, '4': 1, '5': 8, '10': 'truncated'},
    {'1': 'raw_log_rolled', '3': 8, '4': 1, '5': 8, '10': 'rawLogRolled'},
    {'1': 'binary_omitted', '3': 9, '4': 1, '5': 8, '10': 'binaryOmitted'},
    {
      '1': 'transcript_display_path',
      '3': 10,
      '4': 1,
      '5': 9,
      '10': 'transcriptDisplayPath'
    },
  ],
};

/// Descriptor for `GetQuickShellTranscriptResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getQuickShellTranscriptResponseDescriptor = $convert.base64Decode(
    'Ch9HZXRRdWlja1NoZWxsVHJhbnNjcmlwdFJlc3BvbnNlEhcKB3Rhc2tfaWQYASABKAlSBnRhc2'
    'tJZBIYCgdjb250ZW50GAIgASgJUgdjb250ZW50Eh0KCnN0YXJ0X2xpbmUYAyABKA1SCXN0YXJ0'
    'TGluZRIZCghlbmRfbGluZRgEIAEoDVIHZW5kTGluZRIfCgt0b3RhbF9saW5lcxgFIAEoDVIKdG'
    '90YWxMaW5lcxIfCgt0b3RhbF9ieXRlcxgGIAEoBFIKdG90YWxCeXRlcxIcCgl0cnVuY2F0ZWQY'
    'ByABKAhSCXRydW5jYXRlZBIkCg5yYXdfbG9nX3JvbGxlZBgIIAEoCFIMcmF3TG9nUm9sbGVkEi'
    'UKDmJpbmFyeV9vbWl0dGVkGAkgASgIUg1iaW5hcnlPbWl0dGVkEjYKF3RyYW5zY3JpcHRfZGlz'
    'cGxheV9wYXRoGAogASgJUhV0cmFuc2NyaXB0RGlzcGxheVBhdGg=');
