// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/computer.proto.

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

@$core.Deprecated('Use computerControlStateDescriptor instead')
const ComputerControlState$json = {
  '1': 'ComputerControlState',
  '2': [
    {'1': 'COMPUTER_CONTROL_STATE_UNSPECIFIED', '2': 0},
    {'1': 'COMPUTER_CONTROL_STATE_IDLE', '2': 1},
    {'1': 'COMPUTER_CONTROL_STATE_ACTIVE', '2': 2},
    {'1': 'COMPUTER_CONTROL_STATE_AWAITING_CONFIRMATION', '2': 3},
    {'1': 'COMPUTER_CONTROL_STATE_PAUSED_BY_HUMAN', '2': 4},
    {'1': 'COMPUTER_CONTROL_STATE_STOPPED', '2': 5},
    {'1': 'COMPUTER_CONTROL_STATE_UNKNOWN', '2': 6},
  ],
};

/// Descriptor for `ComputerControlState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List computerControlStateDescriptor = $convert.base64Decode(
    'ChRDb21wdXRlckNvbnRyb2xTdGF0ZRImCiJDT01QVVRFUl9DT05UUk9MX1NUQVRFX1VOU1BFQ0'
    'lGSUVEEAASHwobQ09NUFVURVJfQ09OVFJPTF9TVEFURV9JRExFEAESIQodQ09NUFVURVJfQ09O'
    'VFJPTF9TVEFURV9BQ1RJVkUQAhIwCixDT01QVVRFUl9DT05UUk9MX1NUQVRFX0FXQUlUSU5HX0'
    'NPTkZJUk1BVElPThADEioKJkNPTVBVVEVSX0NPTlRST0xfU1RBVEVfUEFVU0VEX0JZX0hVTUFO'
    'EAQSIgoeQ09NUFVURVJfQ09OVFJPTF9TVEFURV9TVE9QUEVEEAUSIgoeQ09NUFVURVJfQ09OVF'
    'JPTF9TVEFURV9VTktOT1dOEAY=');

@$core.Deprecated('Use computerDeliveryOutcomeDescriptor instead')
const ComputerDeliveryOutcome$json = {
  '1': 'ComputerDeliveryOutcome',
  '2': [
    {'1': 'COMPUTER_DELIVERY_OUTCOME_UNSPECIFIED', '2': 0},
    {'1': 'COMPUTER_DELIVERY_OUTCOME_NOT_DISPATCHED', '2': 1},
    {'1': 'COMPUTER_DELIVERY_OUTCOME_DISPATCHED', '2': 2},
    {'1': 'COMPUTER_DELIVERY_OUTCOME_UNKNOWN', '2': 3},
  ],
};

/// Descriptor for `ComputerDeliveryOutcome`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List computerDeliveryOutcomeDescriptor = $convert.base64Decode(
    'ChdDb21wdXRlckRlbGl2ZXJ5T3V0Y29tZRIpCiVDT01QVVRFUl9ERUxJVkVSWV9PVVRDT01FX1'
    'VOU1BFQ0lGSUVEEAASLAooQ09NUFVURVJfREVMSVZFUllfT1VUQ09NRV9OT1RfRElTUEFUQ0hF'
    'RBABEigKJENPTVBVVEVSX0RFTElWRVJZX09VVENPTUVfRElTUEFUQ0hFRBACEiUKIUNPTVBVVE'
    'VSX0RFTElWRVJZX09VVENPTUVfVU5LTk9XThAD');

@$core.Deprecated('Use computerActionKindDescriptor instead')
const ComputerActionKind$json = {
  '1': 'ComputerActionKind',
  '2': [
    {'1': 'COMPUTER_ACTION_KIND_UNSPECIFIED', '2': 0},
    {'1': 'COMPUTER_ACTION_KIND_PRESS', '2': 1},
    {'1': 'COMPUTER_ACTION_KIND_SET_VALUE', '2': 2},
  ],
};

/// Descriptor for `ComputerActionKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List computerActionKindDescriptor = $convert.base64Decode(
    'ChJDb21wdXRlckFjdGlvbktpbmQSJAogQ09NUFVURVJfQUNUSU9OX0tJTkRfVU5TUEVDSUZJRU'
    'QQABIeChpDT01QVVRFUl9BQ1RJT05fS0lORF9QUkVTUxABEiIKHkNPTVBVVEVSX0FDVElPTl9L'
    'SU5EX1NFVF9WQUxVRRAC');

@$core.Deprecated('Use computerCapabilitiesDescriptor instead')
const ComputerCapabilities$json = {
  '1': 'ComputerCapabilities',
  '2': [
    {'1': 'platform', '3': 1, '4': 1, '5': 9, '10': 'platform'},
    {'1': 'arch', '3': 2, '4': 1, '5': 9, '10': 'arch'},
    {'1': 'session_type', '3': 3, '4': 1, '5': 9, '10': 'sessionType'},
    {'1': 'helper_version', '3': 4, '4': 1, '5': 9, '10': 'helperVersion'},
    {'1': 'semantic_read', '3': 5, '4': 1, '5': 8, '10': 'semanticRead'},
    {'1': 'semantic_write', '3': 6, '4': 1, '5': 8, '10': 'semanticWrite'},
    {
      '1': 'single_window_image',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'singleWindowImage'
    },
    {
      '1': 'overlay_positioning',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'overlayPositioning'
    },
    {
      '1': 'independent_stop_ready',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'independentStopReady'
    },
    {
      '1': 'human_input_detection',
      '3': 10,
      '4': 1,
      '5': 8,
      '10': 'humanInputDetection'
    },
    {
      '1': 'missing_requirements',
      '3': 11,
      '4': 3,
      '5': 9,
      '10': 'missingRequirements'
    },
    {'1': 'signing_subject', '3': 12, '4': 1, '5': 9, '10': 'signingSubject'},
  ],
};

/// Descriptor for `ComputerCapabilities`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerCapabilitiesDescriptor = $convert.base64Decode(
    'ChRDb21wdXRlckNhcGFiaWxpdGllcxIaCghwbGF0Zm9ybRgBIAEoCVIIcGxhdGZvcm0SEgoEYX'
    'JjaBgCIAEoCVIEYXJjaBIhCgxzZXNzaW9uX3R5cGUYAyABKAlSC3Nlc3Npb25UeXBlEiUKDmhl'
    'bHBlcl92ZXJzaW9uGAQgASgJUg1oZWxwZXJWZXJzaW9uEiMKDXNlbWFudGljX3JlYWQYBSABKA'
    'hSDHNlbWFudGljUmVhZBIlCg5zZW1hbnRpY193cml0ZRgGIAEoCFINc2VtYW50aWNXcml0ZRIu'
    'ChNzaW5nbGVfd2luZG93X2ltYWdlGAcgASgIUhFzaW5nbGVXaW5kb3dJbWFnZRIvChNvdmVybG'
    'F5X3Bvc2l0aW9uaW5nGAggASgIUhJvdmVybGF5UG9zaXRpb25pbmcSNAoWaW5kZXBlbmRlbnRf'
    'c3RvcF9yZWFkeRgJIAEoCFIUaW5kZXBlbmRlbnRTdG9wUmVhZHkSMgoVaHVtYW5faW5wdXRfZG'
    'V0ZWN0aW9uGAogASgIUhNodW1hbklucHV0RGV0ZWN0aW9uEjEKFG1pc3NpbmdfcmVxdWlyZW1l'
    'bnRzGAsgAygJUhNtaXNzaW5nUmVxdWlyZW1lbnRzEicKD3NpZ25pbmdfc3ViamVjdBgMIAEoCV'
    'IOc2lnbmluZ1N1YmplY3Q=');

@$core.Deprecated('Use computerClientHelloDescriptor instead')
const ComputerClientHello$json = {
  '1': 'ComputerClientHello',
  '2': [
    {'1': 'protocol_version', '3': 1, '4': 1, '5': 13, '10': 'protocolVersion'},
    {'1': 'client_id', '3': 2, '4': 1, '5': 9, '10': 'clientId'},
    {
      '1': 'connection_generation',
      '3': 3,
      '4': 1,
      '5': 4,
      '10': 'connectionGeneration'
    },
    {
      '1': 'capabilities',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerCapabilities',
      '10': 'capabilities'
    },
    {
      '1': 'desktop_executable_path',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'desktopExecutablePath'
    },
    {'1': 'desktop_version', '3': 6, '4': 1, '5': 9, '10': 'desktopVersion'},
  ],
};

/// Descriptor for `ComputerClientHello`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerClientHelloDescriptor = $convert.base64Decode(
    'ChNDb21wdXRlckNsaWVudEhlbGxvEikKEHByb3RvY29sX3ZlcnNpb24YASABKA1SD3Byb3RvY2'
    '9sVmVyc2lvbhIbCgljbGllbnRfaWQYAiABKAlSCGNsaWVudElkEjMKFWNvbm5lY3Rpb25fZ2Vu'
    'ZXJhdGlvbhgDIAEoBFIUY29ubmVjdGlvbkdlbmVyYXRpb24SSAoMY2FwYWJpbGl0aWVzGAQgAS'
    'gLMiQudmVyZG9yLmNvcmUudjEuQ29tcHV0ZXJDYXBhYmlsaXRpZXNSDGNhcGFiaWxpdGllcxI2'
    'ChdkZXNrdG9wX2V4ZWN1dGFibGVfcGF0aBgFIAEoCVIVZGVza3RvcEV4ZWN1dGFibGVQYXRoEi'
    'cKD2Rlc2t0b3BfdmVyc2lvbhgGIAEoCVIOZGVza3RvcFZlcnNpb24=');

@$core.Deprecated('Use computerClientHeartbeatDescriptor instead')
const ComputerClientHeartbeat$json = {
  '1': 'ComputerClientHeartbeat',
  '2': [
    {
      '1': 'connection_generation',
      '3': 1,
      '4': 1,
      '5': 4,
      '10': 'connectionGeneration'
    },
    {'1': 'active_lease_id', '3': 2, '4': 1, '5': 9, '10': 'activeLeaseId'},
    {'1': 'control_epoch', '3': 3, '4': 1, '5': 4, '10': 'controlEpoch'},
    {
      '1': 'state',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ComputerControlState',
      '10': 'state'
    },
    {
      '1': 'independent_stop_ready',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'independentStopReady'
    },
    {'1': 'screen_locked', '3': 6, '4': 1, '5': 8, '10': 'screenLocked'},
  ],
};

/// Descriptor for `ComputerClientHeartbeat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerClientHeartbeatDescriptor = $convert.base64Decode(
    'ChdDb21wdXRlckNsaWVudEhlYXJ0YmVhdBIzChVjb25uZWN0aW9uX2dlbmVyYXRpb24YASABKA'
    'RSFGNvbm5lY3Rpb25HZW5lcmF0aW9uEiYKD2FjdGl2ZV9sZWFzZV9pZBgCIAEoCVINYWN0aXZl'
    'TGVhc2VJZBIjCg1jb250cm9sX2Vwb2NoGAMgASgEUgxjb250cm9sRXBvY2gSOgoFc3RhdGUYBC'
    'ABKA4yJC52ZXJkb3IuY29yZS52MS5Db21wdXRlckNvbnRyb2xTdGF0ZVIFc3RhdGUSNAoWaW5k'
    'ZXBlbmRlbnRfc3RvcF9yZWFkeRgFIAEoCFIUaW5kZXBlbmRlbnRTdG9wUmVhZHkSIwoNc2NyZW'
    'VuX2xvY2tlZBgGIAEoCFIMc2NyZWVuTG9ja2Vk');

@$core.Deprecated('Use computerPrepareTurnRequestDescriptor instead')
const ComputerPrepareTurnRequest$json = {
  '1': 'ComputerPrepareTurnRequest',
  '2': [
    {'1': 'prepare_id', '3': 1, '4': 1, '5': 9, '10': 'prepareId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'client_cmd_id', '3': 3, '4': 1, '5': 9, '10': 'clientCmdId'},
    {'1': 'target_alias', '3': 4, '4': 1, '5': 9, '10': 'targetAlias'},
    {
      '1': 'target_fingerprint',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'targetFingerprint'
    },
    {
      '1': 'content_digest_sha256',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'contentDigestSha256'
    },
    {'1': 'idle_timeout_ms', '3': 7, '4': 1, '5': 13, '10': 'idleTimeoutMs'},
    {'1': 'hard_timeout_ms', '3': 8, '4': 1, '5': 13, '10': 'hardTimeoutMs'},
  ],
};

/// Descriptor for `ComputerPrepareTurnRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerPrepareTurnRequestDescriptor = $convert.base64Decode(
    'ChpDb21wdXRlclByZXBhcmVUdXJuUmVxdWVzdBIdCgpwcmVwYXJlX2lkGAEgASgJUglwcmVwYX'
    'JlSWQSHQoKc2Vzc2lvbl9pZBgCIAEoCVIJc2Vzc2lvbklkEiIKDWNsaWVudF9jbWRfaWQYAyAB'
    'KAlSC2NsaWVudENtZElkEiEKDHRhcmdldF9hbGlhcxgEIAEoCVILdGFyZ2V0QWxpYXMSLQoSdG'
    'FyZ2V0X2ZpbmdlcnByaW50GAUgASgJUhF0YXJnZXRGaW5nZXJwcmludBIyChVjb250ZW50X2Rp'
    'Z2VzdF9zaGEyNTYYBiABKAlSE2NvbnRlbnREaWdlc3RTaGEyNTYSJgoPaWRsZV90aW1lb3V0X2'
    '1zGAcgASgNUg1pZGxlVGltZW91dE1zEiYKD2hhcmRfdGltZW91dF9tcxgIIAEoDVINaGFyZFRp'
    'bWVvdXRNcw==');

@$core.Deprecated('Use computerPrepareTurnResponseDescriptor instead')
const ComputerPrepareTurnResponse$json = {
  '1': 'ComputerPrepareTurnResponse',
  '2': [
    {'1': 'prepare_id', '3': 1, '4': 1, '5': 9, '10': 'prepareId'},
    {'1': 'ok', '3': 2, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'commit_ticket', '3': 3, '4': 1, '5': 9, '10': 'commitTicket'},
    {'1': 'expires_in_ms', '3': 4, '4': 1, '5': 13, '10': 'expiresInMs'},
    {'1': 'error_code', '3': 5, '4': 1, '5': 9, '10': 'errorCode'},
    {'1': 'error_message', '3': 6, '4': 1, '5': 9, '10': 'errorMessage'},
  ],
};

/// Descriptor for `ComputerPrepareTurnResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerPrepareTurnResponseDescriptor = $convert.base64Decode(
    'ChtDb21wdXRlclByZXBhcmVUdXJuUmVzcG9uc2USHQoKcHJlcGFyZV9pZBgBIAEoCVIJcHJlcG'
    'FyZUlkEg4KAm9rGAIgASgIUgJvaxIjCg1jb21taXRfdGlja2V0GAMgASgJUgxjb21taXRUaWNr'
    'ZXQSIgoNZXhwaXJlc19pbl9tcxgEIAEoDVILZXhwaXJlc0luTXMSHQoKZXJyb3JfY29kZRgFIA'
    'EoCVIJZXJyb3JDb2RlEiMKDWVycm9yX21lc3NhZ2UYBiABKAlSDGVycm9yTWVzc2FnZQ==');

@$core.Deprecated('Use computerStartTurnRequestDescriptor instead')
const ComputerStartTurnRequest$json = {
  '1': 'ComputerStartTurnRequest',
  '2': [
    {'1': 'start_id', '3': 1, '4': 1, '5': 9, '10': 'startId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'client_cmd_id', '3': 3, '4': 1, '5': 9, '10': 'clientCmdId'},
    {'1': 'commit_ticket', '3': 4, '4': 1, '5': 9, '10': 'commitTicket'},
    {
      '1': 'submit_turn',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.SubmitTurnCommand',
      '10': 'submitTurn'
    },
    {
      '1': 'local_lock_acquired',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'localLockAcquired'
    },
    {
      '1': 'independent_stop_ready',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'independentStopReady'
    },
    {
      '1': 'visible_indicator_ready',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'visibleIndicatorReady'
    },
  ],
};

/// Descriptor for `ComputerStartTurnRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerStartTurnRequestDescriptor = $convert.base64Decode(
    'ChhDb21wdXRlclN0YXJ0VHVyblJlcXVlc3QSGQoIc3RhcnRfaWQYASABKAlSB3N0YXJ0SWQSHQ'
    'oKc2Vzc2lvbl9pZBgCIAEoCVIJc2Vzc2lvbklkEiIKDWNsaWVudF9jbWRfaWQYAyABKAlSC2Ns'
    'aWVudENtZElkEiMKDWNvbW1pdF90aWNrZXQYBCABKAlSDGNvbW1pdFRpY2tldBJCCgtzdWJtaX'
    'RfdHVybhgFIAEoCzIhLnZlcmRvci5jb3JlLnYxLlN1Ym1pdFR1cm5Db21tYW5kUgpzdWJtaXRU'
    'dXJuEi4KE2xvY2FsX2xvY2tfYWNxdWlyZWQYBiABKAhSEWxvY2FsTG9ja0FjcXVpcmVkEjQKFm'
    'luZGVwZW5kZW50X3N0b3BfcmVhZHkYByABKAhSFGluZGVwZW5kZW50U3RvcFJlYWR5EjYKF3Zp'
    'c2libGVfaW5kaWNhdG9yX3JlYWR5GAggASgIUhV2aXNpYmxlSW5kaWNhdG9yUmVhZHk=');

@$core.Deprecated('Use computerStartTurnResponseDescriptor instead')
const ComputerStartTurnResponse$json = {
  '1': 'ComputerStartTurnResponse',
  '2': [
    {'1': 'start_id', '3': 1, '4': 1, '5': 9, '10': 'startId'},
    {'1': 'ok', '3': 2, '4': 1, '5': 8, '10': 'ok'},
    {'1': 'lease_id', '3': 3, '4': 1, '5': 9, '10': 'leaseId'},
    {'1': 'turn_id', '3': 4, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'control_epoch', '3': 5, '4': 1, '5': 4, '10': 'controlEpoch'},
    {'1': 'seq', '3': 6, '4': 1, '5': 4, '10': 'seq'},
    {'1': 'error_code', '3': 7, '4': 1, '5': 9, '10': 'errorCode'},
    {'1': 'error_message', '3': 8, '4': 1, '5': 9, '10': 'errorMessage'},
  ],
};

/// Descriptor for `ComputerStartTurnResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerStartTurnResponseDescriptor = $convert.base64Decode(
    'ChlDb21wdXRlclN0YXJ0VHVyblJlc3BvbnNlEhkKCHN0YXJ0X2lkGAEgASgJUgdzdGFydElkEg'
    '4KAm9rGAIgASgIUgJvaxIZCghsZWFzZV9pZBgDIAEoCVIHbGVhc2VJZBIXCgd0dXJuX2lkGAQg'
    'ASgJUgZ0dXJuSWQSIwoNY29udHJvbF9lcG9jaBgFIAEoBFIMY29udHJvbEVwb2NoEhAKA3NlcR'
    'gGIAEoBFIDc2VxEh0KCmVycm9yX2NvZGUYByABKAlSCWVycm9yQ29kZRIjCg1lcnJvcl9tZXNz'
    'YWdlGAggASgJUgxlcnJvck1lc3NhZ2U=');

@$core.Deprecated('Use computerLeaseStateUpdateDescriptor instead')
const ComputerLeaseStateUpdate$json = {
  '1': 'ComputerLeaseStateUpdate',
  '2': [
    {'1': 'lease_id', '3': 1, '4': 1, '5': 9, '10': 'leaseId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 3, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'control_epoch', '3': 4, '4': 1, '5': 4, '10': 'controlEpoch'},
    {
      '1': 'state',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ComputerControlState',
      '10': 'state'
    },
    {'1': 'reason', '3': 6, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'target_alive', '3': 7, '4': 1, '5': 8, '10': 'targetAlive'},
  ],
};

/// Descriptor for `ComputerLeaseStateUpdate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerLeaseStateUpdateDescriptor = $convert.base64Decode(
    'ChhDb21wdXRlckxlYXNlU3RhdGVVcGRhdGUSGQoIbGVhc2VfaWQYASABKAlSB2xlYXNlSWQSHQ'
    'oKc2Vzc2lvbl9pZBgCIAEoCVIJc2Vzc2lvbklkEhcKB3R1cm5faWQYAyABKAlSBnR1cm5JZBIj'
    'Cg1jb250cm9sX2Vwb2NoGAQgASgEUgxjb250cm9sRXBvY2gSOgoFc3RhdGUYBSABKA4yJC52ZX'
    'Jkb3IuY29yZS52MS5Db21wdXRlckNvbnRyb2xTdGF0ZVIFc3RhdGUSFgoGcmVhc29uGAYgASgJ'
    'UgZyZWFzb24SIQoMdGFyZ2V0X2FsaXZlGAcgASgIUgt0YXJnZXRBbGl2ZQ==');

@$core.Deprecated('Use computerCommandRequestDescriptor instead')
const ComputerCommandRequest$json = {
  '1': 'ComputerCommandRequest',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'lease_id', '3': 2, '4': 1, '5': 9, '10': 'leaseId'},
    {'1': 'session_id', '3': 3, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 4, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'control_epoch', '3': 5, '4': 1, '5': 4, '10': 'controlEpoch'},
    {'1': 'operation', '3': 6, '4': 1, '5': 9, '10': 'operation'},
    {'1': 'payload_json', '3': 7, '4': 1, '5': 9, '10': 'payloadJson'},
    {'1': 'remaining_ms', '3': 8, '4': 1, '5': 13, '10': 'remainingMs'},
    {'1': 'include_image', '3': 9, '4': 1, '5': 8, '10': 'includeImage'},
  ],
};

/// Descriptor for `ComputerCommandRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerCommandRequestDescriptor = $convert.base64Decode(
    'ChZDb21wdXRlckNvbW1hbmRSZXF1ZXN0Eh0KCnJlcXVlc3RfaWQYASABKAlSCXJlcXVlc3RJZB'
    'IZCghsZWFzZV9pZBgCIAEoCVIHbGVhc2VJZBIdCgpzZXNzaW9uX2lkGAMgASgJUglzZXNzaW9u'
    'SWQSFwoHdHVybl9pZBgEIAEoCVIGdHVybklkEiMKDWNvbnRyb2xfZXBvY2gYBSABKARSDGNvbn'
    'Ryb2xFcG9jaBIcCglvcGVyYXRpb24YBiABKAlSCW9wZXJhdGlvbhIhCgxwYXlsb2FkX2pzb24Y'
    'ByABKAlSC3BheWxvYWRKc29uEiEKDHJlbWFpbmluZ19tcxgIIAEoDVILcmVtYWluaW5nTXMSIw'
    'oNaW5jbHVkZV9pbWFnZRgJIAEoCFIMaW5jbHVkZUltYWdl');

@$core.Deprecated('Use computerCancelCommandDescriptor instead')
const ComputerCancelCommand$json = {
  '1': 'ComputerCancelCommand',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'lease_id', '3': 2, '4': 1, '5': 9, '10': 'leaseId'},
    {'1': 'reason', '3': 3, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `ComputerCancelCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerCancelCommandDescriptor = $convert.base64Decode(
    'ChVDb21wdXRlckNhbmNlbENvbW1hbmQSHQoKcmVxdWVzdF9pZBgBIAEoCVIJcmVxdWVzdElkEh'
    'kKCGxlYXNlX2lkGAIgASgJUgdsZWFzZUlkEhYKBnJlYXNvbhgDIAEoCVIGcmVhc29u');

@$core.Deprecated('Use computerRevokeLeaseDescriptor instead')
const ComputerRevokeLease$json = {
  '1': 'ComputerRevokeLease',
  '2': [
    {'1': 'lease_id', '3': 1, '4': 1, '5': 9, '10': 'leaseId'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'turn_id', '3': 3, '4': 1, '5': 9, '10': 'turnId'},
    {'1': 'reason', '3': 4, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `ComputerRevokeLease`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerRevokeLeaseDescriptor = $convert.base64Decode(
    'ChNDb21wdXRlclJldm9rZUxlYXNlEhkKCGxlYXNlX2lkGAEgASgJUgdsZWFzZUlkEh0KCnNlc3'
    'Npb25faWQYAiABKAlSCXNlc3Npb25JZBIXCgd0dXJuX2lkGAMgASgJUgZ0dXJuSWQSFgoGcmVh'
    'c29uGAQgASgJUgZyZWFzb24=');

@$core.Deprecated('Use computerCommandResponseDescriptor instead')
const ComputerCommandResponse$json = {
  '1': 'ComputerCommandResponse',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'lease_id', '3': 2, '4': 1, '5': 9, '10': 'leaseId'},
    {'1': 'control_epoch', '3': 3, '4': 1, '5': 4, '10': 'controlEpoch'},
    {'1': 'ok', '3': 4, '4': 1, '5': 8, '10': 'ok'},
    {
      '1': 'delivery',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ComputerDeliveryOutcome',
      '10': 'delivery'
    },
    {'1': 'error_code', '3': 6, '4': 1, '5': 9, '10': 'errorCode'},
    {'1': 'error_message', '3': 7, '4': 1, '5': 9, '10': 'errorMessage'},
    {'1': 'result_json', '3': 8, '4': 1, '5': 9, '10': 'resultJson'},
    {'1': 'image_png', '3': 9, '4': 1, '5': 12, '10': 'imagePng'},
    {'1': 'image_mime_type', '3': 10, '4': 1, '5': 9, '10': 'imageMimeType'},
  ],
};

/// Descriptor for `ComputerCommandResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerCommandResponseDescriptor = $convert.base64Decode(
    'ChdDb21wdXRlckNvbW1hbmRSZXNwb25zZRIdCgpyZXF1ZXN0X2lkGAEgASgJUglyZXF1ZXN0SW'
    'QSGQoIbGVhc2VfaWQYAiABKAlSB2xlYXNlSWQSIwoNY29udHJvbF9lcG9jaBgDIAEoBFIMY29u'
    'dHJvbEVwb2NoEg4KAm9rGAQgASgIUgJvaxJDCghkZWxpdmVyeRgFIAEoDjInLnZlcmRvci5jb3'
    'JlLnYxLkNvbXB1dGVyRGVsaXZlcnlPdXRjb21lUghkZWxpdmVyeRIdCgplcnJvcl9jb2RlGAYg'
    'ASgJUgllcnJvckNvZGUSIwoNZXJyb3JfbWVzc2FnZRgHIAEoCVIMZXJyb3JNZXNzYWdlEh8KC3'
    'Jlc3VsdF9qc29uGAggASgJUgpyZXN1bHRKc29uEhsKCWltYWdlX3BuZxgJIAEoDFIIaW1hZ2VQ'
    'bmcSJgoPaW1hZ2VfbWltZV90eXBlGAogASgJUg1pbWFnZU1pbWVUeXBl');

@$core.Deprecated('Use computerClientFrameDescriptor instead')
const ComputerClientFrame$json = {
  '1': 'ComputerClientFrame',
  '2': [
    {
      '1': 'hello',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerClientHello',
      '9': 0,
      '10': 'hello'
    },
    {
      '1': 'heartbeat',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerClientHeartbeat',
      '9': 0,
      '10': 'heartbeat'
    },
    {
      '1': 'prepare_turn',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerPrepareTurnRequest',
      '9': 0,
      '10': 'prepareTurn'
    },
    {
      '1': 'start_turn',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerStartTurnRequest',
      '9': 0,
      '10': 'startTurn'
    },
    {
      '1': 'lease_state',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerLeaseStateUpdate',
      '9': 0,
      '10': 'leaseState'
    },
    {
      '1': 'command_response',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerCommandResponse',
      '9': 0,
      '10': 'commandResponse'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `ComputerClientFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerClientFrameDescriptor = $convert.base64Decode(
    'ChNDb21wdXRlckNsaWVudEZyYW1lEjsKBWhlbGxvGAEgASgLMiMudmVyZG9yLmNvcmUudjEuQ2'
    '9tcHV0ZXJDbGllbnRIZWxsb0gAUgVoZWxsbxJHCgloZWFydGJlYXQYAiABKAsyJy52ZXJkb3Iu'
    'Y29yZS52MS5Db21wdXRlckNsaWVudEhlYXJ0YmVhdEgAUgloZWFydGJlYXQSTwoMcHJlcGFyZV'
    '90dXJuGAMgASgLMioudmVyZG9yLmNvcmUudjEuQ29tcHV0ZXJQcmVwYXJlVHVyblJlcXVlc3RI'
    'AFILcHJlcGFyZVR1cm4SSQoKc3RhcnRfdHVybhgEIAEoCzIoLnZlcmRvci5jb3JlLnYxLkNvbX'
    'B1dGVyU3RhcnRUdXJuUmVxdWVzdEgAUglzdGFydFR1cm4SSwoLbGVhc2Vfc3RhdGUYBSABKAsy'
    'KC52ZXJkb3IuY29yZS52MS5Db21wdXRlckxlYXNlU3RhdGVVcGRhdGVIAFIKbGVhc2VTdGF0ZR'
    'JUChBjb21tYW5kX3Jlc3BvbnNlGAYgASgLMicudmVyZG9yLmNvcmUudjEuQ29tcHV0ZXJDb21t'
    'YW5kUmVzcG9uc2VIAFIPY29tbWFuZFJlc3BvbnNlQgkKB3BheWxvYWQ=');

@$core.Deprecated('Use computerDaemonFrameDescriptor instead')
const ComputerDaemonFrame$json = {
  '1': 'ComputerDaemonFrame',
  '2': [
    {
      '1': 'prepare_turn_response',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerPrepareTurnResponse',
      '9': 0,
      '10': 'prepareTurnResponse'
    },
    {
      '1': 'start_turn_response',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerStartTurnResponse',
      '9': 0,
      '10': 'startTurnResponse'
    },
    {
      '1': 'command_request',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerCommandRequest',
      '9': 0,
      '10': 'commandRequest'
    },
    {
      '1': 'cancel_command',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerCancelCommand',
      '9': 0,
      '10': 'cancelCommand'
    },
    {
      '1': 'revoke_lease',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerRevokeLease',
      '9': 0,
      '10': 'revokeLease'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `ComputerDaemonFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List computerDaemonFrameDescriptor = $convert.base64Decode(
    'ChNDb21wdXRlckRhZW1vbkZyYW1lEmEKFXByZXBhcmVfdHVybl9yZXNwb25zZRgBIAEoCzIrLn'
    'ZlcmRvci5jb3JlLnYxLkNvbXB1dGVyUHJlcGFyZVR1cm5SZXNwb25zZUgAUhNwcmVwYXJlVHVy'
    'blJlc3BvbnNlElsKE3N0YXJ0X3R1cm5fcmVzcG9uc2UYAiABKAsyKS52ZXJkb3IuY29yZS52MS'
    '5Db21wdXRlclN0YXJ0VHVyblJlc3BvbnNlSABSEXN0YXJ0VHVyblJlc3BvbnNlElEKD2NvbW1h'
    'bmRfcmVxdWVzdBgDIAEoCzImLnZlcmRvci5jb3JlLnYxLkNvbXB1dGVyQ29tbWFuZFJlcXVlc3'
    'RIAFIOY29tbWFuZFJlcXVlc3QSTgoOY2FuY2VsX2NvbW1hbmQYBCABKAsyJS52ZXJkb3IuY29y'
    'ZS52MS5Db21wdXRlckNhbmNlbENvbW1hbmRIAFINY2FuY2VsQ29tbWFuZBJICgxyZXZva2VfbG'
    'Vhc2UYBSABKAsyIy52ZXJkb3IuY29yZS52MS5Db21wdXRlclJldm9rZUxlYXNlSABSC3Jldm9r'
    'ZUxlYXNlQgkKB3BheWxvYWQ=');

@$core.Deprecated('Use getComputerControlStatusRequestDescriptor instead')
const GetComputerControlStatusRequest$json = {
  '1': 'GetComputerControlStatusRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `GetComputerControlStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getComputerControlStatusRequestDescriptor =
    $convert.base64Decode(
        'Ch9HZXRDb21wdXRlckNvbnRyb2xTdGF0dXNSZXF1ZXN0Eh0KCnNlc3Npb25faWQYASABKAlSCX'
        'Nlc3Npb25JZA==');

@$core.Deprecated('Use getComputerControlStatusResponseDescriptor instead')
const GetComputerControlStatusResponse$json = {
  '1': 'GetComputerControlStatusResponse',
  '2': [
    {
      '1': 'computer_use_enabled',
      '3': 1,
      '4': 1,
      '5': 8,
      '10': 'computerUseEnabled'
    },
    {'1': 'images_enabled', '3': 2, '4': 1, '5': 8, '10': 'imagesEnabled'},
    {
      '1': 'local_client_attached',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'localClientAttached'
    },
    {
      '1': 'capabilities',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.ComputerCapabilities',
      '10': 'capabilities'
    },
    {'1': 'active_lease_id', '3': 5, '4': 1, '5': 9, '10': 'activeLeaseId'},
    {'1': 'active_session_id', '3': 6, '4': 1, '5': 9, '10': 'activeSessionId'},
    {'1': 'active_turn_id', '3': 7, '4': 1, '5': 9, '10': 'activeTurnId'},
    {
      '1': 'state',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ComputerControlState',
      '10': 'state'
    },
    {'1': 'control_epoch', '3': 9, '4': 1, '5': 4, '10': 'controlEpoch'},
    {'1': 'target_alias', '3': 10, '4': 1, '5': 9, '10': 'targetAlias'},
    {'1': 'allowed_apps', '3': 11, '4': 3, '5': 9, '10': 'allowedApps'},
  ],
};

/// Descriptor for `GetComputerControlStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getComputerControlStatusResponseDescriptor = $convert.base64Decode(
    'CiBHZXRDb21wdXRlckNvbnRyb2xTdGF0dXNSZXNwb25zZRIwChRjb21wdXRlcl91c2VfZW5hYm'
    'xlZBgBIAEoCFISY29tcHV0ZXJVc2VFbmFibGVkEiUKDmltYWdlc19lbmFibGVkGAIgASgIUg1p'
    'bWFnZXNFbmFibGVkEjIKFWxvY2FsX2NsaWVudF9hdHRhY2hlZBgDIAEoCFITbG9jYWxDbGllbn'
    'RBdHRhY2hlZBJICgxjYXBhYmlsaXRpZXMYBCABKAsyJC52ZXJkb3IuY29yZS52MS5Db21wdXRl'
    'ckNhcGFiaWxpdGllc1IMY2FwYWJpbGl0aWVzEiYKD2FjdGl2ZV9sZWFzZV9pZBgFIAEoCVINYW'
    'N0aXZlTGVhc2VJZBIqChFhY3RpdmVfc2Vzc2lvbl9pZBgGIAEoCVIPYWN0aXZlU2Vzc2lvbklk'
    'EiQKDmFjdGl2ZV90dXJuX2lkGAcgASgJUgxhY3RpdmVUdXJuSWQSOgoFc3RhdGUYCCABKA4yJC'
    '52ZXJkb3IuY29yZS52MS5Db21wdXRlckNvbnRyb2xTdGF0ZVIFc3RhdGUSIwoNY29udHJvbF9l'
    'cG9jaBgJIAEoBFIMY29udHJvbEVwb2NoEiEKDHRhcmdldF9hbGlhcxgKIAEoCVILdGFyZ2V0QW'
    'xpYXMSIQoMYWxsb3dlZF9hcHBzGAsgAygJUgthbGxvd2VkQXBwcw==');
