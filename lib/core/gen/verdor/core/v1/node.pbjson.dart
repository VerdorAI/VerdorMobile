// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/node.proto.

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

@$core.Deprecated('Use daemonInstallKindDescriptor instead')
const DaemonInstallKind$json = {
  '1': 'DaemonInstallKind',
  '2': [
    {'1': 'DAEMON_INSTALL_KIND_UNSPECIFIED', '2': 0},
    {'1': 'DAEMON_INSTALL_KIND_STANDALONE', '2': 1},
    {'1': 'DAEMON_INSTALL_KIND_MANAGED_LOCAL', '2': 2},
    {'1': 'DAEMON_INSTALL_KIND_SYSTEM_SERVICE', '2': 3},
    {'1': 'DAEMON_INSTALL_KIND_CONTAINER', '2': 4},
    {'1': 'DAEMON_INSTALL_KIND_PACKAGE_MANAGED', '2': 5},
  ],
};

/// Descriptor for `DaemonInstallKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List daemonInstallKindDescriptor = $convert.base64Decode(
    'ChFEYWVtb25JbnN0YWxsS2luZBIjCh9EQUVNT05fSU5TVEFMTF9LSU5EX1VOU1BFQ0lGSUVEEA'
    'ASIgoeREFFTU9OX0lOU1RBTExfS0lORF9TVEFOREFMT05FEAESJQohREFFTU9OX0lOU1RBTExf'
    'S0lORF9NQU5BR0VEX0xPQ0FMEAISJgoiREFFTU9OX0lOU1RBTExfS0lORF9TWVNURU1fU0VSVk'
    'lDRRADEiEKHURBRU1PTl9JTlNUQUxMX0tJTkRfQ09OVEFJTkVSEAQSJwojREFFTU9OX0lOU1RB'
    'TExfS0lORF9QQUNLQUdFX01BTkFHRUQQBQ==');

@$core.Deprecated('Use daemonUpdateStageDescriptor instead')
const DaemonUpdateStage$json = {
  '1': 'DaemonUpdateStage',
  '2': [
    {'1': 'DAEMON_UPDATE_STAGE_UNSPECIFIED', '2': 0},
    {'1': 'DAEMON_UPDATE_STAGE_CHECKING', '2': 1},
    {'1': 'DAEMON_UPDATE_STAGE_DOWNLOADING', '2': 2},
    {'1': 'DAEMON_UPDATE_STAGE_VERIFYING', '2': 3},
    {'1': 'DAEMON_UPDATE_STAGE_STAGING', '2': 4},
    {'1': 'DAEMON_UPDATE_STAGE_BLOCKED_BUSY', '2': 5},
    {'1': 'DAEMON_UPDATE_STAGE_RESTARTING', '2': 6},
    {'1': 'DAEMON_UPDATE_STAGE_UP_TO_DATE', '2': 7},
    {'1': 'DAEMON_UPDATE_STAGE_FAILED', '2': 8},
  ],
};

/// Descriptor for `DaemonUpdateStage`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List daemonUpdateStageDescriptor = $convert.base64Decode(
    'ChFEYWVtb25VcGRhdGVTdGFnZRIjCh9EQUVNT05fVVBEQVRFX1NUQUdFX1VOU1BFQ0lGSUVEEA'
    'ASIAocREFFTU9OX1VQREFURV9TVEFHRV9DSEVDS0lORxABEiMKH0RBRU1PTl9VUERBVEVfU1RB'
    'R0VfRE9XTkxPQURJTkcQAhIhCh1EQUVNT05fVVBEQVRFX1NUQUdFX1ZFUklGWUlORxADEh8KG0'
    'RBRU1PTl9VUERBVEVfU1RBR0VfU1RBR0lORxAEEiQKIERBRU1PTl9VUERBVEVfU1RBR0VfQkxP'
    'Q0tFRF9CVVNZEAUSIgoeREFFTU9OX1VQREFURV9TVEFHRV9SRVNUQVJUSU5HEAYSIgoeREFFTU'
    '9OX1VQREFURV9TVEFHRV9VUF9UT19EQVRFEAcSHgoaREFFTU9OX1VQREFURV9TVEFHRV9GQUlM'
    'RUQQCA==');

@$core.Deprecated('Use handshakeRequestDescriptor instead')
const HandshakeRequest$json = {
  '1': 'HandshakeRequest',
  '2': [
    {'1': 'client_kind', '3': 1, '4': 1, '5': 9, '10': 'clientKind'},
    {'1': 'client_id', '3': 2, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'client_version', '3': 3, '4': 1, '5': 9, '10': 'clientVersion'},
    {'1': 'protocol_version', '3': 4, '4': 1, '5': 13, '10': 'protocolVersion'},
  ],
};

/// Descriptor for `HandshakeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List handshakeRequestDescriptor = $convert.base64Decode(
    'ChBIYW5kc2hha2VSZXF1ZXN0Eh8KC2NsaWVudF9raW5kGAEgASgJUgpjbGllbnRLaW5kEhsKCW'
    'NsaWVudF9pZBgCIAEoCVIIY2xpZW50SWQSJQoOY2xpZW50X3ZlcnNpb24YAyABKAlSDWNsaWVu'
    'dFZlcnNpb24SKQoQcHJvdG9jb2xfdmVyc2lvbhgEIAEoDVIPcHJvdG9jb2xWZXJzaW9u');

@$core.Deprecated('Use handshakeResponseDescriptor instead')
const HandshakeResponse$json = {
  '1': 'HandshakeResponse',
  '2': [
    {'1': 'protocol_version', '3': 1, '4': 1, '5': 13, '10': 'protocolVersion'},
    {'1': 'daemon_id', '3': 2, '4': 1, '5': 9, '10': 'daemonId'},
    {'1': 'daemon_epoch', '3': 3, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {'1': 'hostname', '3': 4, '4': 1, '5': 9, '10': 'hostname'},
    {'1': 'capabilities', '3': 5, '4': 3, '5': 9, '10': 'capabilities'},
    {'1': 'ephemeral', '3': 6, '4': 1, '5': 8, '10': 'ephemeral'},
    {'1': 'daemon_version', '3': 7, '4': 1, '5': 9, '10': 'daemonVersion'},
    {'1': 'daemon_os', '3': 8, '4': 1, '5': 9, '10': 'daemonOs'},
    {'1': 'daemon_arch', '3': 9, '4': 1, '5': 9, '10': 'daemonArch'},
    {'1': 'release_channel', '3': 10, '4': 1, '5': 9, '10': 'releaseChannel'},
    {
      '1': 'install_kind',
      '3': 11,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.DaemonInstallKind',
      '10': 'installKind'
    },
    {'1': 'updatable', '3': 12, '4': 1, '5': 8, '10': 'updatable'},
    {
      '1': 'update_blocked_reason',
      '3': 13,
      '4': 1,
      '5': 9,
      '10': 'updateBlockedReason'
    },
    {
      '1': 'remote_update_allowed',
      '3': 14,
      '4': 1,
      '5': 8,
      '10': 'remoteUpdateAllowed'
    },
    {
      '1': 'active_turn_count',
      '3': 15,
      '4': 1,
      '5': 13,
      '10': 'activeTurnCount'
    },
    {
      '1': 'running_task_count',
      '3': 16,
      '4': 1,
      '5': 13,
      '10': 'runningTaskCount'
    },
  ],
};

/// Descriptor for `HandshakeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List handshakeResponseDescriptor = $convert.base64Decode(
    'ChFIYW5kc2hha2VSZXNwb25zZRIpChBwcm90b2NvbF92ZXJzaW9uGAEgASgNUg9wcm90b2NvbF'
    'ZlcnNpb24SGwoJZGFlbW9uX2lkGAIgASgJUghkYWVtb25JZBIhCgxkYWVtb25fZXBvY2gYAyAB'
    'KAlSC2RhZW1vbkVwb2NoEhoKCGhvc3RuYW1lGAQgASgJUghob3N0bmFtZRIiCgxjYXBhYmlsaX'
    'RpZXMYBSADKAlSDGNhcGFiaWxpdGllcxIcCgllcGhlbWVyYWwYBiABKAhSCWVwaGVtZXJhbBIl'
    'Cg5kYWVtb25fdmVyc2lvbhgHIAEoCVINZGFlbW9uVmVyc2lvbhIbCglkYWVtb25fb3MYCCABKA'
    'lSCGRhZW1vbk9zEh8KC2RhZW1vbl9hcmNoGAkgASgJUgpkYWVtb25BcmNoEicKD3JlbGVhc2Vf'
    'Y2hhbm5lbBgKIAEoCVIOcmVsZWFzZUNoYW5uZWwSRAoMaW5zdGFsbF9raW5kGAsgASgOMiEudm'
    'VyZG9yLmNvcmUudjEuRGFlbW9uSW5zdGFsbEtpbmRSC2luc3RhbGxLaW5kEhwKCXVwZGF0YWJs'
    'ZRgMIAEoCFIJdXBkYXRhYmxlEjIKFXVwZGF0ZV9ibG9ja2VkX3JlYXNvbhgNIAEoCVITdXBkYX'
    'RlQmxvY2tlZFJlYXNvbhIyChVyZW1vdGVfdXBkYXRlX2FsbG93ZWQYDiABKAhSE3JlbW90ZVVw'
    'ZGF0ZUFsbG93ZWQSKgoRYWN0aXZlX3R1cm5fY291bnQYDyABKA1SD2FjdGl2ZVR1cm5Db3VudB'
    'IsChJydW5uaW5nX3Rhc2tfY291bnQYECABKA1SEHJ1bm5pbmdUYXNrQ291bnQ=');

@$core.Deprecated('Use listHarnessesRequestDescriptor instead')
const ListHarnessesRequest$json = {
  '1': 'ListHarnessesRequest',
  '2': [
    {'1': 'force_probe', '3': 1, '4': 1, '5': 8, '10': 'forceProbe'},
    {
      '1': 'exclude_unavailable_catalog',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'excludeUnavailableCatalog'
    },
  ],
};

/// Descriptor for `ListHarnessesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listHarnessesRequestDescriptor = $convert.base64Decode(
    'ChRMaXN0SGFybmVzc2VzUmVxdWVzdBIfCgtmb3JjZV9wcm9iZRgBIAEoCFIKZm9yY2VQcm9iZR'
    'I+ChtleGNsdWRlX3VuYXZhaWxhYmxlX2NhdGFsb2cYAiABKAhSGWV4Y2x1ZGVVbmF2YWlsYWJs'
    'ZUNhdGFsb2c=');

@$core.Deprecated('Use listHarnessesResponseDescriptor instead')
const ListHarnessesResponse$json = {
  '1': 'ListHarnessesResponse',
  '2': [
    {
      '1': 'harnesses',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessInfo',
      '10': 'harnesses'
    },
  ],
};

/// Descriptor for `ListHarnessesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listHarnessesResponseDescriptor = $convert.base64Decode(
    'ChVMaXN0SGFybmVzc2VzUmVzcG9uc2USOQoJaGFybmVzc2VzGAEgAygLMhsudmVyZG9yLmNvcm'
    'UudjEuSGFybmVzc0luZm9SCWhhcm5lc3Nlcw==');

@$core.Deprecated('Use warmupHarnessRequestDescriptor instead')
const WarmupHarnessRequest$json = {
  '1': 'WarmupHarnessRequest',
  '2': [
    {
      '1': 'harness_kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {'1': 'force_refresh', '3': 2, '4': 1, '5': 8, '10': 'forceRefresh'},
    {
      '1': 'harness_options',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.WarmupHarnessRequest.HarnessOptionsEntry',
      '10': 'harnessOptions'
    },
    {'1': 'provider_id', '3': 4, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'account_id', '3': 5, '4': 1, '5': 9, '10': 'accountId'},
  ],
  '3': [WarmupHarnessRequest_HarnessOptionsEntry$json],
};

@$core.Deprecated('Use warmupHarnessRequestDescriptor instead')
const WarmupHarnessRequest_HarnessOptionsEntry$json = {
  '1': 'HarnessOptionsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `WarmupHarnessRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List warmupHarnessRequestDescriptor = $convert.base64Decode(
    'ChRXYXJtdXBIYXJuZXNzUmVxdWVzdBI+CgxoYXJuZXNzX2tpbmQYASABKA4yGy52ZXJkb3IuY2'
    '9yZS52MS5IYXJuZXNzS2luZFILaGFybmVzc0tpbmQSIwoNZm9yY2VfcmVmcmVzaBgCIAEoCFIM'
    'Zm9yY2VSZWZyZXNoEmEKD2hhcm5lc3Nfb3B0aW9ucxgDIAMoCzI4LnZlcmRvci5jb3JlLnYxLl'
    'dhcm11cEhhcm5lc3NSZXF1ZXN0Lkhhcm5lc3NPcHRpb25zRW50cnlSDmhhcm5lc3NPcHRpb25z'
    'Eh8KC3Byb3ZpZGVyX2lkGAQgASgJUgpwcm92aWRlcklkEh0KCmFjY291bnRfaWQYBSABKAlSCW'
    'FjY291bnRJZBpBChNIYXJuZXNzT3B0aW9uc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZh'
    'bHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use warmupHarnessResponseDescriptor instead')
const WarmupHarnessResponse$json = {
  '1': 'WarmupHarnessResponse',
  '2': [
    {
      '1': 'harness_kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {'1': 'ready', '3': 2, '4': 1, '5': 8, '10': 'ready'},
    {'1': 'auth_required', '3': 3, '4': 1, '5': 8, '10': 'authRequired'},
    {'1': 'error_message', '3': 4, '4': 1, '5': 9, '10': 'errorMessage'},
    {
      '1': 'config_options',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.SessionConfigOption',
      '10': 'configOptions'
    },
    {'1': 'from_cache', '3': 6, '4': 1, '5': 8, '10': 'fromCache'},
    {'1': 'provider_id', '3': 7, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'auth_methods',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessAuthMethod',
      '10': 'authMethods'
    },
    {'1': 'account_id', '3': 9, '4': 1, '5': 9, '10': 'accountId'},
    {
      '1': 'capabilities',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HarnessCapabilities',
      '10': 'capabilities'
    },
  ],
};

/// Descriptor for `WarmupHarnessResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List warmupHarnessResponseDescriptor = $convert.base64Decode(
    'ChVXYXJtdXBIYXJuZXNzUmVzcG9uc2USPgoMaGFybmVzc19raW5kGAEgASgOMhsudmVyZG9yLm'
    'NvcmUudjEuSGFybmVzc0tpbmRSC2hhcm5lc3NLaW5kEhQKBXJlYWR5GAIgASgIUgVyZWFkeRIj'
    'Cg1hdXRoX3JlcXVpcmVkGAMgASgIUgxhdXRoUmVxdWlyZWQSIwoNZXJyb3JfbWVzc2FnZRgEIA'
    'EoCVIMZXJyb3JNZXNzYWdlEkoKDmNvbmZpZ19vcHRpb25zGAUgAygLMiMudmVyZG9yLmNvcmUu'
    'djEuU2Vzc2lvbkNvbmZpZ09wdGlvblINY29uZmlnT3B0aW9ucxIdCgpmcm9tX2NhY2hlGAYgAS'
    'gIUglmcm9tQ2FjaGUSHwoLcHJvdmlkZXJfaWQYByABKAlSCnByb3ZpZGVySWQSRAoMYXV0aF9t'
    'ZXRob2RzGAggAygLMiEudmVyZG9yLmNvcmUudjEuSGFybmVzc0F1dGhNZXRob2RSC2F1dGhNZX'
    'Rob2RzEh0KCmFjY291bnRfaWQYCSABKAlSCWFjY291bnRJZBJHCgxjYXBhYmlsaXRpZXMYCiAB'
    'KAsyIy52ZXJkb3IuY29yZS52MS5IYXJuZXNzQ2FwYWJpbGl0aWVzUgxjYXBhYmlsaXRpZXM=');

@$core.Deprecated('Use startHarnessAuthRequestDescriptor instead')
const StartHarnessAuthRequest$json = {
  '1': 'StartHarnessAuthRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'method_id', '3': 2, '4': 1, '5': 9, '10': 'methodId'},
    {'1': 'account_id', '3': 3, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `StartHarnessAuthRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List startHarnessAuthRequestDescriptor = $convert.base64Decode(
    'ChdTdGFydEhhcm5lc3NBdXRoUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdmlkZX'
    'JJZBIbCgltZXRob2RfaWQYAiABKAlSCG1ldGhvZElkEh0KCmFjY291bnRfaWQYAyABKAlSCWFj'
    'Y291bnRJZA==');

@$core.Deprecated('Use startHarnessAuthResponseDescriptor instead')
const StartHarnessAuthResponse$json = {
  '1': 'StartHarnessAuthResponse',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'stage',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessAuthStage',
      '10': 'stage'
    },
    {'1': 'method_type', '3': 3, '4': 1, '5': 9, '10': 'methodType'},
    {'1': 'completed', '3': 4, '4': 1, '5': 8, '10': 'completed'},
    {'1': 'auth_url', '3': 5, '4': 1, '5': 9, '10': 'authUrl'},
    {'1': 'pty_task_id', '3': 6, '4': 1, '5': 9, '10': 'ptyTaskId'},
    {'1': 'message', '3': 7, '4': 1, '5': 9, '10': 'message'},
    {'1': 'error_code', '3': 8, '4': 1, '5': 9, '10': 'errorCode'},
    {'1': 'account_id', '3': 9, '4': 1, '5': 9, '10': 'accountId'},
    {'1': 'masked_identity', '3': 10, '4': 1, '5': 9, '10': 'maskedIdentity'},
    {'1': 'plan_label', '3': 11, '4': 1, '5': 9, '10': 'planLabel'},
    {
      '1': 'duplicate_of_account_label',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'duplicateOfAccountLabel'
    },
  ],
};

/// Descriptor for `StartHarnessAuthResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List startHarnessAuthResponseDescriptor = $convert.base64Decode(
    'ChhTdGFydEhhcm5lc3NBdXRoUmVzcG9uc2USHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3ZpZG'
    'VySWQSNgoFc3RhZ2UYAiABKA4yIC52ZXJkb3IuY29yZS52MS5IYXJuZXNzQXV0aFN0YWdlUgVz'
    'dGFnZRIfCgttZXRob2RfdHlwZRgDIAEoCVIKbWV0aG9kVHlwZRIcCgljb21wbGV0ZWQYBCABKA'
    'hSCWNvbXBsZXRlZBIZCghhdXRoX3VybBgFIAEoCVIHYXV0aFVybBIeCgtwdHlfdGFza19pZBgG'
    'IAEoCVIJcHR5VGFza0lkEhgKB21lc3NhZ2UYByABKAlSB21lc3NhZ2USHQoKZXJyb3JfY29kZR'
    'gIIAEoCVIJZXJyb3JDb2RlEh0KCmFjY291bnRfaWQYCSABKAlSCWFjY291bnRJZBInCg9tYXNr'
    'ZWRfaWRlbnRpdHkYCiABKAlSDm1hc2tlZElkZW50aXR5Eh0KCnBsYW5fbGFiZWwYCyABKAlSCX'
    'BsYW5MYWJlbBI7ChpkdXBsaWNhdGVfb2ZfYWNjb3VudF9sYWJlbBgMIAEoCVIXZHVwbGljYXRl'
    'T2ZBY2NvdW50TGFiZWw=');

@$core.Deprecated('Use logoutHarnessRequestDescriptor instead')
const LogoutHarnessRequest$json = {
  '1': 'LogoutHarnessRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'account_id', '3': 2, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `LogoutHarnessRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List logoutHarnessRequestDescriptor = $convert.base64Decode(
    'ChRMb2dvdXRIYXJuZXNzUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdmlkZXJJZB'
    'IdCgphY2NvdW50X2lkGAIgASgJUglhY2NvdW50SWQ=');

@$core.Deprecated('Use logoutHarnessResponseDescriptor instead')
const LogoutHarnessResponse$json = {
  '1': 'LogoutHarnessResponse',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'logged_out', '3': 2, '4': 1, '5': 8, '10': 'loggedOut'},
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
    {'1': 'account_id', '3': 4, '4': 1, '5': 9, '10': 'accountId'},
  ],
};

/// Descriptor for `LogoutHarnessResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List logoutHarnessResponseDescriptor = $convert.base64Decode(
    'ChVMb2dvdXRIYXJuZXNzUmVzcG9uc2USHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3ZpZGVySW'
    'QSHQoKbG9nZ2VkX291dBgCIAEoCFIJbG9nZ2VkT3V0EhgKB21lc3NhZ2UYAyABKAlSB21lc3Nh'
    'Z2USHQoKYWNjb3VudF9pZBgEIAEoCVIJYWNjb3VudElk');

@$core.Deprecated('Use installHarnessRequestDescriptor instead')
const InstallHarnessRequest$json = {
  '1': 'InstallHarnessRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'force_reinstall', '3': 2, '4': 1, '5': 8, '10': 'forceReinstall'},
    {'1': 'allow_unverified', '3': 3, '4': 1, '5': 8, '10': 'allowUnverified'},
  ],
};

/// Descriptor for `InstallHarnessRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List installHarnessRequestDescriptor = $convert.base64Decode(
    'ChVJbnN0YWxsSGFybmVzc1JlcXVlc3QSHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3ZpZGVySW'
    'QSJwoPZm9yY2VfcmVpbnN0YWxsGAIgASgIUg5mb3JjZVJlaW5zdGFsbBIpChBhbGxvd191bnZl'
    'cmlmaWVkGAMgASgIUg9hbGxvd1VudmVyaWZpZWQ=');

@$core.Deprecated('Use installHarnessResponseDescriptor instead')
const InstallHarnessResponse$json = {
  '1': 'InstallHarnessResponse',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'stage',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessInstallStage',
      '10': 'stage'
    },
    {'1': 'progress_percent', '3': 3, '4': 1, '5': 13, '10': 'progressPercent'},
    {'1': 'downloaded_bytes', '3': 4, '4': 1, '5': 4, '10': 'downloadedBytes'},
    {'1': 'total_bytes', '3': 5, '4': 1, '5': 4, '10': 'totalBytes'},
    {'1': 'target_version', '3': 6, '4': 1, '5': 9, '10': 'targetVersion'},
    {'1': 'message', '3': 7, '4': 1, '5': 9, '10': 'message'},
    {'1': 'error_code', '3': 8, '4': 1, '5': 9, '10': 'errorCode'},
  ],
};

/// Descriptor for `InstallHarnessResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List installHarnessResponseDescriptor = $convert.base64Decode(
    'ChZJbnN0YWxsSGFybmVzc1Jlc3BvbnNlEh8KC3Byb3ZpZGVyX2lkGAEgASgJUgpwcm92aWRlck'
    'lkEjkKBXN0YWdlGAIgASgOMiMudmVyZG9yLmNvcmUudjEuSGFybmVzc0luc3RhbGxTdGFnZVIF'
    'c3RhZ2USKQoQcHJvZ3Jlc3NfcGVyY2VudBgDIAEoDVIPcHJvZ3Jlc3NQZXJjZW50EikKEGRvd2'
    '5sb2FkZWRfYnl0ZXMYBCABKARSD2Rvd25sb2FkZWRCeXRlcxIfCgt0b3RhbF9ieXRlcxgFIAEo'
    'BFIKdG90YWxCeXRlcxIlCg50YXJnZXRfdmVyc2lvbhgGIAEoCVINdGFyZ2V0VmVyc2lvbhIYCg'
    'dtZXNzYWdlGAcgASgJUgdtZXNzYWdlEh0KCmVycm9yX2NvZGUYCCABKAlSCWVycm9yQ29kZQ==');

@$core.Deprecated('Use uninstallHarnessRequestDescriptor instead')
const UninstallHarnessRequest$json = {
  '1': 'UninstallHarnessRequest',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'migrate_config_to_system',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'migrateConfigToSystem'
    },
  ],
};

/// Descriptor for `UninstallHarnessRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uninstallHarnessRequestDescriptor = $convert.base64Decode(
    'ChdVbmluc3RhbGxIYXJuZXNzUmVxdWVzdBIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdmlkZX'
    'JJZBI3ChhtaWdyYXRlX2NvbmZpZ190b19zeXN0ZW0YAiABKAhSFW1pZ3JhdGVDb25maWdUb1N5'
    'c3RlbQ==');

@$core.Deprecated('Use uninstallHarnessResponseDescriptor instead')
const UninstallHarnessResponse$json = {
  '1': 'UninstallHarnessResponse',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'uninstalled', '3': 2, '4': 1, '5': 8, '10': 'uninstalled'},
    {'1': 'fallback_source', '3': 3, '4': 1, '5': 9, '10': 'fallbackSource'},
    {'1': 'message', '3': 4, '4': 1, '5': 9, '10': 'message'},
    {'1': 'config_migrated', '3': 5, '4': 1, '5': 8, '10': 'configMigrated'},
    {'1': 'migrated_fields', '3': 6, '4': 3, '5': 9, '10': 'migratedFields'},
    {
      '1': 'requires_reauth_hint',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'requiresReauthHint'
    },
  ],
};

/// Descriptor for `UninstallHarnessResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uninstallHarnessResponseDescriptor = $convert.base64Decode(
    'ChhVbmluc3RhbGxIYXJuZXNzUmVzcG9uc2USHwoLcHJvdmlkZXJfaWQYASABKAlSCnByb3ZpZG'
    'VySWQSIAoLdW5pbnN0YWxsZWQYAiABKAhSC3VuaW5zdGFsbGVkEicKD2ZhbGxiYWNrX3NvdXJj'
    'ZRgDIAEoCVIOZmFsbGJhY2tTb3VyY2USGAoHbWVzc2FnZRgEIAEoCVIHbWVzc2FnZRInCg9jb2'
    '5maWdfbWlncmF0ZWQYBSABKAhSDmNvbmZpZ01pZ3JhdGVkEicKD21pZ3JhdGVkX2ZpZWxkcxgG'
    'IAMoCVIObWlncmF0ZWRGaWVsZHMSMAoUcmVxdWlyZXNfcmVhdXRoX2hpbnQYByABKAhSEnJlcX'
    'VpcmVzUmVhdXRoSGludA==');

@$core.Deprecated('Use checkHarnessCatalogUpdatesRequestDescriptor instead')
const CheckHarnessCatalogUpdatesRequest$json = {
  '1': 'CheckHarnessCatalogUpdatesRequest',
  '2': [
    {'1': 'force_refresh', '3': 1, '4': 1, '5': 8, '10': 'forceRefresh'},
  ],
};

/// Descriptor for `CheckHarnessCatalogUpdatesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkHarnessCatalogUpdatesRequestDescriptor =
    $convert.base64Decode(
        'CiFDaGVja0hhcm5lc3NDYXRhbG9nVXBkYXRlc1JlcXVlc3QSIwoNZm9yY2VfcmVmcmVzaBgBIA'
        'EoCFIMZm9yY2VSZWZyZXNo');

@$core.Deprecated('Use harnessCatalogVersionEntryDescriptor instead')
const HarnessCatalogVersionEntry$json = {
  '1': 'HarnessCatalogVersionEntry',
  '2': [
    {'1': 'provider_id', '3': 1, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'registry_id', '3': 2, '4': 1, '5': 9, '10': 'registryId'},
    {'1': 'latest_version', '3': 3, '4': 1, '5': 9, '10': 'latestVersion'},
    {'1': 'managed_version', '3': 4, '4': 1, '5': 9, '10': 'managedVersion'},
    {'1': 'has_update', '3': 5, '4': 1, '5': 8, '10': 'hasUpdate'},
    {
      '1': 'distribution_kind',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'distributionKind'
    },
  ],
};

/// Descriptor for `HarnessCatalogVersionEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessCatalogVersionEntryDescriptor = $convert.base64Decode(
    'ChpIYXJuZXNzQ2F0YWxvZ1ZlcnNpb25FbnRyeRIfCgtwcm92aWRlcl9pZBgBIAEoCVIKcHJvdm'
    'lkZXJJZBIfCgtyZWdpc3RyeV9pZBgCIAEoCVIKcmVnaXN0cnlJZBIlCg5sYXRlc3RfdmVyc2lv'
    'bhgDIAEoCVINbGF0ZXN0VmVyc2lvbhInCg9tYW5hZ2VkX3ZlcnNpb24YBCABKAlSDm1hbmFnZW'
    'RWZXJzaW9uEh0KCmhhc191cGRhdGUYBSABKAhSCWhhc1VwZGF0ZRIrChFkaXN0cmlidXRpb25f'
    'a2luZBgGIAEoCVIQZGlzdHJpYnV0aW9uS2luZA==');

@$core.Deprecated('Use checkHarnessCatalogUpdatesResponseDescriptor instead')
const CheckHarnessCatalogUpdatesResponse$json = {
  '1': 'CheckHarnessCatalogUpdatesResponse',
  '2': [
    {'1': 'updated_unix_ms', '3': 1, '4': 1, '5': 3, '10': 'updatedUnixMs'},
    {
      '1': 'entries',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessCatalogVersionEntry',
      '10': 'entries'
    },
  ],
};

/// Descriptor for `CheckHarnessCatalogUpdatesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkHarnessCatalogUpdatesResponseDescriptor =
    $convert.base64Decode(
        'CiJDaGVja0hhcm5lc3NDYXRhbG9nVXBkYXRlc1Jlc3BvbnNlEiYKD3VwZGF0ZWRfdW5peF9tcx'
        'gBIAEoA1INdXBkYXRlZFVuaXhNcxJECgdlbnRyaWVzGAIgAygLMioudmVyZG9yLmNvcmUudjEu'
        'SGFybmVzc0NhdGFsb2dWZXJzaW9uRW50cnlSB2VudHJpZXM=');

@$core.Deprecated('Use checkDaemonUpdateRequestDescriptor instead')
const CheckDaemonUpdateRequest$json = {
  '1': 'CheckDaemonUpdateRequest',
  '2': [
    {'1': 'channel', '3': 1, '4': 1, '5': 9, '10': 'channel'},
  ],
};

/// Descriptor for `CheckDaemonUpdateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkDaemonUpdateRequestDescriptor =
    $convert.base64Decode(
        'ChhDaGVja0RhZW1vblVwZGF0ZVJlcXVlc3QSGAoHY2hhbm5lbBgBIAEoCVIHY2hhbm5lbA==');

@$core.Deprecated('Use checkDaemonUpdateResponseDescriptor instead')
const CheckDaemonUpdateResponse$json = {
  '1': 'CheckDaemonUpdateResponse',
  '2': [
    {'1': 'current_version', '3': 1, '4': 1, '5': 9, '10': 'currentVersion'},
    {'1': 'latest_version', '3': 2, '4': 1, '5': 9, '10': 'latestVersion'},
    {'1': 'has_update', '3': 3, '4': 1, '5': 8, '10': 'hasUpdate'},
    {'1': 'mandatory', '3': 4, '4': 1, '5': 8, '10': 'mandatory'},
    {'1': 'update_urgency', '3': 5, '4': 1, '5': 9, '10': 'updateUrgency'},
    {'1': 'release_notes', '3': 6, '4': 1, '5': 9, '10': 'releaseNotes'},
    {'1': 'html_url', '3': 7, '4': 1, '5': 9, '10': 'htmlUrl'},
    {'1': 'published_at', '3': 8, '4': 1, '5': 9, '10': 'publishedAt'},
    {'1': 'daemon_os', '3': 9, '4': 1, '5': 9, '10': 'daemonOs'},
    {'1': 'daemon_arch', '3': 10, '4': 1, '5': 9, '10': 'daemonArch'},
    {'1': 'channel', '3': 11, '4': 1, '5': 9, '10': 'channel'},
    {
      '1': 'install_kind',
      '3': 12,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.DaemonInstallKind',
      '10': 'installKind'
    },
    {'1': 'updatable', '3': 13, '4': 1, '5': 8, '10': 'updatable'},
    {
      '1': 'update_blocked_reason',
      '3': 14,
      '4': 1,
      '5': 9,
      '10': 'updateBlockedReason'
    },
    {
      '1': 'remote_update_allowed',
      '3': 15,
      '4': 1,
      '5': 8,
      '10': 'remoteUpdateAllowed'
    },
    {
      '1': 'active_turn_count',
      '3': 16,
      '4': 1,
      '5': 13,
      '10': 'activeTurnCount'
    },
    {
      '1': 'running_task_count',
      '3': 17,
      '4': 1,
      '5': 13,
      '10': 'runningTaskCount'
    },
    {
      '1': 'min_core_protocol',
      '3': 18,
      '4': 1,
      '5': 13,
      '10': 'minCoreProtocol'
    },
  ],
};

/// Descriptor for `CheckDaemonUpdateResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkDaemonUpdateResponseDescriptor = $convert.base64Decode(
    'ChlDaGVja0RhZW1vblVwZGF0ZVJlc3BvbnNlEicKD2N1cnJlbnRfdmVyc2lvbhgBIAEoCVIOY3'
    'VycmVudFZlcnNpb24SJQoObGF0ZXN0X3ZlcnNpb24YAiABKAlSDWxhdGVzdFZlcnNpb24SHQoK'
    'aGFzX3VwZGF0ZRgDIAEoCFIJaGFzVXBkYXRlEhwKCW1hbmRhdG9yeRgEIAEoCFIJbWFuZGF0b3'
    'J5EiUKDnVwZGF0ZV91cmdlbmN5GAUgASgJUg11cGRhdGVVcmdlbmN5EiMKDXJlbGVhc2Vfbm90'
    'ZXMYBiABKAlSDHJlbGVhc2VOb3RlcxIZCghodG1sX3VybBgHIAEoCVIHaHRtbFVybBIhCgxwdW'
    'JsaXNoZWRfYXQYCCABKAlSC3B1Ymxpc2hlZEF0EhsKCWRhZW1vbl9vcxgJIAEoCVIIZGFlbW9u'
    'T3MSHwoLZGFlbW9uX2FyY2gYCiABKAlSCmRhZW1vbkFyY2gSGAoHY2hhbm5lbBgLIAEoCVIHY2'
    'hhbm5lbBJECgxpbnN0YWxsX2tpbmQYDCABKA4yIS52ZXJkb3IuY29yZS52MS5EYWVtb25JbnN0'
    'YWxsS2luZFILaW5zdGFsbEtpbmQSHAoJdXBkYXRhYmxlGA0gASgIUgl1cGRhdGFibGUSMgoVdX'
    'BkYXRlX2Jsb2NrZWRfcmVhc29uGA4gASgJUhN1cGRhdGVCbG9ja2VkUmVhc29uEjIKFXJlbW90'
    'ZV91cGRhdGVfYWxsb3dlZBgPIAEoCFITcmVtb3RlVXBkYXRlQWxsb3dlZBIqChFhY3RpdmVfdH'
    'Vybl9jb3VudBgQIAEoDVIPYWN0aXZlVHVybkNvdW50EiwKEnJ1bm5pbmdfdGFza19jb3VudBgR'
    'IAEoDVIQcnVubmluZ1Rhc2tDb3VudBIqChFtaW5fY29yZV9wcm90b2NvbBgSIAEoDVIPbWluQ2'
    '9yZVByb3RvY29s');

@$core.Deprecated('Use updateDaemonRequestDescriptor instead')
const UpdateDaemonRequest$json = {
  '1': 'UpdateDaemonRequest',
  '2': [
    {'1': 'channel', '3': 1, '4': 1, '5': 9, '10': 'channel'},
    {'1': 'force_when_busy', '3': 2, '4': 1, '5': 8, '10': 'forceWhenBusy'},
    {'1': 'restart', '3': 3, '4': 1, '5': 8, '10': 'restart'},
  ],
};

/// Descriptor for `UpdateDaemonRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateDaemonRequestDescriptor = $convert.base64Decode(
    'ChNVcGRhdGVEYWVtb25SZXF1ZXN0EhgKB2NoYW5uZWwYASABKAlSB2NoYW5uZWwSJgoPZm9yY2'
    'Vfd2hlbl9idXN5GAIgASgIUg1mb3JjZVdoZW5CdXN5EhgKB3Jlc3RhcnQYAyABKAhSB3Jlc3Rh'
    'cnQ=');

@$core.Deprecated('Use updateDaemonResponseDescriptor instead')
const UpdateDaemonResponse$json = {
  '1': 'UpdateDaemonResponse',
  '2': [
    {
      '1': 'stage',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.DaemonUpdateStage',
      '10': 'stage'
    },
    {'1': 'progress_percent', '3': 2, '4': 1, '5': 13, '10': 'progressPercent'},
    {'1': 'current_version', '3': 3, '4': 1, '5': 9, '10': 'currentVersion'},
    {'1': 'target_version', '3': 4, '4': 1, '5': 9, '10': 'targetVersion'},
    {'1': 'message', '3': 5, '4': 1, '5': 9, '10': 'message'},
    {
      '1': 'active_turn_count',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'activeTurnCount'
    },
    {
      '1': 'running_task_count',
      '3': 7,
      '4': 1,
      '5': 13,
      '10': 'runningTaskCount'
    },
    {
      '1': 'restart_scheduled',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'restartScheduled'
    },
    {'1': 'error_code', '3': 9, '4': 1, '5': 9, '10': 'errorCode'},
  ],
};

/// Descriptor for `UpdateDaemonResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateDaemonResponseDescriptor = $convert.base64Decode(
    'ChRVcGRhdGVEYWVtb25SZXNwb25zZRI3CgVzdGFnZRgBIAEoDjIhLnZlcmRvci5jb3JlLnYxLk'
    'RhZW1vblVwZGF0ZVN0YWdlUgVzdGFnZRIpChBwcm9ncmVzc19wZXJjZW50GAIgASgNUg9wcm9n'
    'cmVzc1BlcmNlbnQSJwoPY3VycmVudF92ZXJzaW9uGAMgASgJUg5jdXJyZW50VmVyc2lvbhIlCg'
    '50YXJnZXRfdmVyc2lvbhgEIAEoCVINdGFyZ2V0VmVyc2lvbhIYCgdtZXNzYWdlGAUgASgJUgdt'
    'ZXNzYWdlEioKEWFjdGl2ZV90dXJuX2NvdW50GAYgASgNUg9hY3RpdmVUdXJuQ291bnQSLAoScn'
    'VubmluZ190YXNrX2NvdW50GAcgASgNUhBydW5uaW5nVGFza0NvdW50EisKEXJlc3RhcnRfc2No'
    'ZWR1bGVkGAggASgIUhByZXN0YXJ0U2NoZWR1bGVkEh0KCmVycm9yX2NvZGUYCSABKAlSCWVycm'
    '9yQ29kZQ==');

@$core.Deprecated('Use directEndpointInfoDescriptor instead')
const DirectEndpointInfo$json = {
  '1': 'DirectEndpointInfo',
  '2': [
    {'1': 'kind', '3': 1, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'addr', '3': 2, '4': 1, '5': 9, '10': 'addr'},
  ],
};

/// Descriptor for `DirectEndpointInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List directEndpointInfoDescriptor = $convert.base64Decode(
    'ChJEaXJlY3RFbmRwb2ludEluZm8SEgoEa2luZBgBIAEoCVIEa2luZBISCgRhZGRyGAIgASgJUg'
    'RhZGRy');

@$core.Deprecated('Use issueDirectCredentialRequestDescriptor instead')
const IssueDirectCredentialRequest$json = {
  '1': 'IssueDirectCredentialRequest',
  '2': [
    {'1': 'client_id', '3': 1, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'device_name', '3': 2, '4': 1, '5': 9, '10': 'deviceName'},
    {'1': 'client_kind', '3': 3, '4': 1, '5': 9, '10': 'clientKind'},
    {
      '1': 'renew_credential_id',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'renewCredentialId'
    },
  ],
};

/// Descriptor for `IssueDirectCredentialRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List issueDirectCredentialRequestDescriptor = $convert.base64Decode(
    'ChxJc3N1ZURpcmVjdENyZWRlbnRpYWxSZXF1ZXN0EhsKCWNsaWVudF9pZBgBIAEoCVIIY2xpZW'
    '50SWQSHwoLZGV2aWNlX25hbWUYAiABKAlSCmRldmljZU5hbWUSHwoLY2xpZW50X2tpbmQYAyAB'
    'KAlSCmNsaWVudEtpbmQSLgoTcmVuZXdfY3JlZGVudGlhbF9pZBgEIAEoCVIRcmVuZXdDcmVkZW'
    '50aWFsSWQ=');

@$core.Deprecated('Use issueDirectCredentialResponseDescriptor instead')
const IssueDirectCredentialResponse$json = {
  '1': 'IssueDirectCredentialResponse',
  '2': [
    {'1': 'credential_id', '3': 1, '4': 1, '5': 9, '10': 'credentialId'},
    {'1': 'bearer_token', '3': 2, '4': 1, '5': 9, '10': 'bearerToken'},
    {'1': 'token_prefix', '3': 3, '4': 1, '5': 9, '10': 'tokenPrefix'},
    {'1': 'cert_sha256', '3': 4, '4': 1, '5': 9, '10': 'certSha256'},
    {'1': 'cert_spki_der', '3': 5, '4': 1, '5': 12, '10': 'certSpkiDer'},
    {
      '1': 'direct_endpoints',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.DirectEndpointInfo',
      '10': 'directEndpoints'
    },
    {'1': 'expires_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'expiresUnixMs'},
  ],
};

/// Descriptor for `IssueDirectCredentialResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List issueDirectCredentialResponseDescriptor = $convert.base64Decode(
    'Ch1Jc3N1ZURpcmVjdENyZWRlbnRpYWxSZXNwb25zZRIjCg1jcmVkZW50aWFsX2lkGAEgASgJUg'
    'xjcmVkZW50aWFsSWQSIQoMYmVhcmVyX3Rva2VuGAIgASgJUgtiZWFyZXJUb2tlbhIhCgx0b2tl'
    'bl9wcmVmaXgYAyABKAlSC3Rva2VuUHJlZml4Eh8KC2NlcnRfc2hhMjU2GAQgASgJUgpjZXJ0U2'
    'hhMjU2EiIKDWNlcnRfc3BraV9kZXIYBSABKAxSC2NlcnRTcGtpRGVyEk0KEGRpcmVjdF9lbmRw'
    'b2ludHMYBiADKAsyIi52ZXJkb3IuY29yZS52MS5EaXJlY3RFbmRwb2ludEluZm9SD2RpcmVjdE'
    'VuZHBvaW50cxImCg9leHBpcmVzX3VuaXhfbXMYByABKANSDWV4cGlyZXNVbml4TXM=');

@$core.Deprecated('Use directCredentialSummaryDescriptor instead')
const DirectCredentialSummary$json = {
  '1': 'DirectCredentialSummary',
  '2': [
    {'1': 'credential_id', '3': 1, '4': 1, '5': 9, '10': 'credentialId'},
    {'1': 'client_id', '3': 2, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'device_name', '3': 3, '4': 1, '5': 9, '10': 'deviceName'},
    {'1': 'client_kind', '3': 4, '4': 1, '5': 9, '10': 'clientKind'},
    {'1': 'token_prefix', '3': 5, '4': 1, '5': 9, '10': 'tokenPrefix'},
    {'1': 'created_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'last_used_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'lastUsedUnixMs'},
    {'1': 'expires_unix_ms', '3': 8, '4': 1, '5': 3, '10': 'expiresUnixMs'},
  ],
};

/// Descriptor for `DirectCredentialSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List directCredentialSummaryDescriptor = $convert.base64Decode(
    'ChdEaXJlY3RDcmVkZW50aWFsU3VtbWFyeRIjCg1jcmVkZW50aWFsX2lkGAEgASgJUgxjcmVkZW'
    '50aWFsSWQSGwoJY2xpZW50X2lkGAIgASgJUghjbGllbnRJZBIfCgtkZXZpY2VfbmFtZRgDIAEo'
    'CVIKZGV2aWNlTmFtZRIfCgtjbGllbnRfa2luZBgEIAEoCVIKY2xpZW50S2luZBIhCgx0b2tlbl'
    '9wcmVmaXgYBSABKAlSC3Rva2VuUHJlZml4EiYKD2NyZWF0ZWRfdW5peF9tcxgGIAEoA1INY3Jl'
    'YXRlZFVuaXhNcxIpChFsYXN0X3VzZWRfdW5peF9tcxgHIAEoA1IObGFzdFVzZWRVbml4TXMSJg'
    'oPZXhwaXJlc191bml4X21zGAggASgDUg1leHBpcmVzVW5peE1z');

@$core.Deprecated('Use listDirectCredentialsRequestDescriptor instead')
const ListDirectCredentialsRequest$json = {
  '1': 'ListDirectCredentialsRequest',
};

/// Descriptor for `ListDirectCredentialsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDirectCredentialsRequestDescriptor =
    $convert.base64Decode('ChxMaXN0RGlyZWN0Q3JlZGVudGlhbHNSZXF1ZXN0');

@$core.Deprecated('Use listDirectCredentialsResponseDescriptor instead')
const ListDirectCredentialsResponse$json = {
  '1': 'ListDirectCredentialsResponse',
  '2': [
    {
      '1': 'credentials',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.DirectCredentialSummary',
      '10': 'credentials'
    },
  ],
};

/// Descriptor for `ListDirectCredentialsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDirectCredentialsResponseDescriptor =
    $convert.base64Decode(
        'Ch1MaXN0RGlyZWN0Q3JlZGVudGlhbHNSZXNwb25zZRJJCgtjcmVkZW50aWFscxgBIAMoCzInLn'
        'ZlcmRvci5jb3JlLnYxLkRpcmVjdENyZWRlbnRpYWxTdW1tYXJ5UgtjcmVkZW50aWFscw==');

@$core.Deprecated('Use revokeDirectCredentialRequestDescriptor instead')
const RevokeDirectCredentialRequest$json = {
  '1': 'RevokeDirectCredentialRequest',
  '2': [
    {'1': 'credential_id', '3': 1, '4': 1, '5': 9, '10': 'credentialId'},
  ],
};

/// Descriptor for `RevokeDirectCredentialRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeDirectCredentialRequestDescriptor =
    $convert.base64Decode(
        'Ch1SZXZva2VEaXJlY3RDcmVkZW50aWFsUmVxdWVzdBIjCg1jcmVkZW50aWFsX2lkGAEgASgJUg'
        'xjcmVkZW50aWFsSWQ=');

@$core.Deprecated('Use revokeDirectCredentialResponseDescriptor instead')
const RevokeDirectCredentialResponse$json = {
  '1': 'RevokeDirectCredentialResponse',
  '2': [
    {'1': 'revoked', '3': 1, '4': 1, '5': 8, '10': 'revoked'},
  ],
};

/// Descriptor for `RevokeDirectCredentialResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeDirectCredentialResponseDescriptor =
    $convert.base64Decode(
        'Ch5SZXZva2VEaXJlY3RDcmVkZW50aWFsUmVzcG9uc2USGAoHcmV2b2tlZBgBIAEoCFIHcmV2b2'
        'tlZA==');

@$core.Deprecated('Use createDirectPairLinkRequestDescriptor instead')
const CreateDirectPairLinkRequest$json = {
  '1': 'CreateDirectPairLinkRequest',
  '2': [
    {'1': 'ttl_sec', '3': 1, '4': 1, '5': 13, '10': 'ttlSec'},
  ],
};

/// Descriptor for `CreateDirectPairLinkRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createDirectPairLinkRequestDescriptor =
    $convert.base64Decode(
        'ChtDcmVhdGVEaXJlY3RQYWlyTGlua1JlcXVlc3QSFwoHdHRsX3NlYxgBIAEoDVIGdHRsU2Vj');

@$core.Deprecated('Use createDirectPairLinkResponseDescriptor instead')
const CreateDirectPairLinkResponse$json = {
  '1': 'CreateDirectPairLinkResponse',
  '2': [
    {'1': 'pair_uri', '3': 1, '4': 1, '5': 9, '10': 'pairUri'},
    {'1': 'expires_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'expiresUnixMs'},
    {'1': 'cert_sha256', '3': 3, '4': 1, '5': 9, '10': 'certSha256'},
    {
      '1': 'direct_endpoints',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.DirectEndpointInfo',
      '10': 'directEndpoints'
    },
  ],
};

/// Descriptor for `CreateDirectPairLinkResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createDirectPairLinkResponseDescriptor = $convert.base64Decode(
    'ChxDcmVhdGVEaXJlY3RQYWlyTGlua1Jlc3BvbnNlEhkKCHBhaXJfdXJpGAEgASgJUgdwYWlyVX'
    'JpEiYKD2V4cGlyZXNfdW5peF9tcxgCIAEoA1INZXhwaXJlc1VuaXhNcxIfCgtjZXJ0X3NoYTI1'
    'NhgDIAEoCVIKY2VydFNoYTI1NhJNChBkaXJlY3RfZW5kcG9pbnRzGAQgAygLMiIudmVyZG9yLm'
    'NvcmUudjEuRGlyZWN0RW5kcG9pbnRJbmZvUg9kaXJlY3RFbmRwb2ludHM=');
