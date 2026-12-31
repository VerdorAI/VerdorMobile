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

@$core.Deprecated('Use goroutineCategoryDescriptor instead')
const GoroutineCategory$json = {
  '1': 'GoroutineCategory',
  '2': [
    {'1': 'GOROUTINE_CATEGORY_UNSPECIFIED', '2': 0},
    {'1': 'GOROUTINE_CATEGORY_SESSION_ACTORS', '2': 1},
    {'1': 'GOROUTINE_CATEGORY_HARNESS_IO', '2': 2},
    {'1': 'GOROUTINE_CATEGORY_BACKGROUND_TASKS', '2': 3},
    {'1': 'GOROUTINE_CATEGORY_PLUGIN_AND_MCP', '2': 4},
    {'1': 'GOROUTINE_CATEGORY_WATCHERS_SCHEDULERS', '2': 5},
    {'1': 'GOROUTINE_CATEGORY_TRANSPORT_RUNTIME', '2': 6},
  ],
};

/// Descriptor for `GoroutineCategory`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List goroutineCategoryDescriptor = $convert.base64Decode(
    'ChFHb3JvdXRpbmVDYXRlZ29yeRIiCh5HT1JPVVRJTkVfQ0FURUdPUllfVU5TUEVDSUZJRUQQAB'
    'IlCiFHT1JPVVRJTkVfQ0FURUdPUllfU0VTU0lPTl9BQ1RPUlMQARIhCh1HT1JPVVRJTkVfQ0FU'
    'RUdPUllfSEFSTkVTU19JTxACEicKI0dPUk9VVElORV9DQVRFR09SWV9CQUNLR1JPVU5EX1RBU0'
    'tTEAMSJQohR09ST1VUSU5FX0NBVEVHT1JZX1BMVUdJTl9BTkRfTUNQEAQSKgomR09ST1VUSU5F'
    'X0NBVEVHT1JZX1dBVENIRVJTX1NDSEVEVUxFUlMQBRIoCiRHT1JPVVRJTkVfQ0FURUdPUllfVF'
    'JBTlNQT1JUX1JVTlRJTUUQBg==');

@$core.Deprecated('Use harnessTopologyKindDescriptor instead')
const HarnessTopologyKind$json = {
  '1': 'HarnessTopologyKind',
  '2': [
    {'1': 'HARNESS_TOPOLOGY_KIND_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_TOPOLOGY_KIND_POOLED', '2': 1},
    {'1': 'HARNESS_TOPOLOGY_KIND_DEDICATED', '2': 2},
    {'1': 'HARNESS_TOPOLOGY_KIND_IN_PROCESS', '2': 3},
  ],
};

/// Descriptor for `HarnessTopologyKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessTopologyKindDescriptor = $convert.base64Decode(
    'ChNIYXJuZXNzVG9wb2xvZ3lLaW5kEiUKIUhBUk5FU1NfVE9QT0xPR1lfS0lORF9VTlNQRUNJRk'
    'lFRBAAEiAKHEhBUk5FU1NfVE9QT0xPR1lfS0lORF9QT09MRUQQARIjCh9IQVJORVNTX1RPUE9M'
    'T0dZX0tJTkRfREVESUNBVEVEEAISJAogSEFSTkVTU19UT1BPTE9HWV9LSU5EX0lOX1BST0NFU1'
    'MQAw==');

@$core.Deprecated('Use harnessRuntimeLifecycleDescriptor instead')
const HarnessRuntimeLifecycle$json = {
  '1': 'HarnessRuntimeLifecycle',
  '2': [
    {'1': 'HARNESS_RUNTIME_LIFECYCLE_UNSPECIFIED', '2': 0},
    {'1': 'HARNESS_RUNTIME_LIFECYCLE_ACTIVE', '2': 1},
    {'1': 'HARNESS_RUNTIME_LIFECYCLE_IDLE', '2': 2},
    {'1': 'HARNESS_RUNTIME_LIFECYCLE_DRAINING', '2': 3},
  ],
};

/// Descriptor for `HarnessRuntimeLifecycle`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List harnessRuntimeLifecycleDescriptor = $convert.base64Decode(
    'ChdIYXJuZXNzUnVudGltZUxpZmVjeWNsZRIpCiVIQVJORVNTX1JVTlRJTUVfTElGRUNZQ0xFX1'
    'VOU1BFQ0lGSUVEEAASJAogSEFSTkVTU19SVU5USU1FX0xJRkVDWUNMRV9BQ1RJVkUQARIiCh5I'
    'QVJORVNTX1JVTlRJTUVfTElGRUNZQ0xFX0lETEUQAhImCiJIQVJORVNTX1JVTlRJTUVfTElGRU'
    'NZQ0xFX0RSQUlOSU5HEAM=');

@$core.Deprecated('Use managedProcessCategoryDescriptor instead')
const ManagedProcessCategory$json = {
  '1': 'ManagedProcessCategory',
  '2': [
    {'1': 'MANAGED_PROCESS_CATEGORY_UNSPECIFIED', '2': 0},
    {'1': 'MANAGED_PROCESS_CATEGORY_DAEMON', '2': 1},
    {'1': 'MANAGED_PROCESS_CATEGORY_HARNESS', '2': 2},
    {'1': 'MANAGED_PROCESS_CATEGORY_BACKGROUND_PTY', '2': 3},
    {'1': 'MANAGED_PROCESS_CATEGORY_PLUGIN', '2': 4},
    {'1': 'MANAGED_PROCESS_CATEGORY_EXTERNAL_MCP', '2': 5},
    {'1': 'MANAGED_PROCESS_CATEGORY_OTHER', '2': 6},
  ],
};

/// Descriptor for `ManagedProcessCategory`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List managedProcessCategoryDescriptor = $convert.base64Decode(
    'ChZNYW5hZ2VkUHJvY2Vzc0NhdGVnb3J5EigKJE1BTkFHRURfUFJPQ0VTU19DQVRFR09SWV9VTl'
    'NQRUNJRklFRBAAEiMKH01BTkFHRURfUFJPQ0VTU19DQVRFR09SWV9EQUVNT04QARIkCiBNQU5B'
    'R0VEX1BST0NFU1NfQ0FURUdPUllfSEFSTkVTUxACEisKJ01BTkFHRURfUFJPQ0VTU19DQVRFR0'
    '9SWV9CQUNLR1JPVU5EX1BUWRADEiMKH01BTkFHRURfUFJPQ0VTU19DQVRFR09SWV9QTFVHSU4Q'
    'BBIpCiVNQU5BR0VEX1BST0NFU1NfQ0FURUdPUllfRVhURVJOQUxfTUNQEAUSIgoeTUFOQUdFRF'
    '9QUk9DRVNTX0NBVEVHT1JZX09USEVSEAY=');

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
    {'1': 'home_dir', '3': 17, '4': 1, '5': 9, '10': 'homeDir'},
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
    'IsChJydW5uaW5nX3Rhc2tfY291bnQYECABKA1SEHJ1bm5pbmdUYXNrQ291bnQSGQoIaG9tZV9k'
    'aXIYESABKAlSB2hvbWVEaXI=');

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

@$core.Deprecated('Use getRuntimeMonitorSnapshotRequestDescriptor instead')
const GetRuntimeMonitorSnapshotRequest$json = {
  '1': 'GetRuntimeMonitorSnapshotRequest',
  '2': [
    {
      '1': 'include_child_processes',
      '3': 1,
      '4': 1,
      '5': 8,
      '10': 'includeChildProcesses'
    },
  ],
};

/// Descriptor for `GetRuntimeMonitorSnapshotRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getRuntimeMonitorSnapshotRequestDescriptor =
    $convert.base64Decode(
        'CiBHZXRSdW50aW1lTW9uaXRvclNuYXBzaG90UmVxdWVzdBI2ChdpbmNsdWRlX2NoaWxkX3Byb2'
        'Nlc3NlcxgBIAEoCFIVaW5jbHVkZUNoaWxkUHJvY2Vzc2Vz');

@$core.Deprecated('Use getRuntimeMonitorSnapshotResponseDescriptor instead')
const GetRuntimeMonitorSnapshotResponse$json = {
  '1': 'GetRuntimeMonitorSnapshotResponse',
  '2': [
    {
      '1': 'snapshot',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.RuntimeMonitorSnapshot',
      '10': 'snapshot'
    },
  ],
};

/// Descriptor for `GetRuntimeMonitorSnapshotResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getRuntimeMonitorSnapshotResponseDescriptor =
    $convert.base64Decode(
        'CiFHZXRSdW50aW1lTW9uaXRvclNuYXBzaG90UmVzcG9uc2USQgoIc25hcHNob3QYASABKAsyJi'
        '52ZXJkb3IuY29yZS52MS5SdW50aW1lTW9uaXRvclNuYXBzaG90UghzbmFwc2hvdA==');

@$core.Deprecated('Use watchRuntimeMonitorRequestDescriptor instead')
const WatchRuntimeMonitorRequest$json = {
  '1': 'WatchRuntimeMonitorRequest',
  '2': [
    {'1': 'interval_ms', '3': 1, '4': 1, '5': 13, '10': 'intervalMs'},
    {
      '1': 'include_child_processes',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'includeChildProcesses'
    },
  ],
};

/// Descriptor for `WatchRuntimeMonitorRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchRuntimeMonitorRequestDescriptor =
    $convert.base64Decode(
        'ChpXYXRjaFJ1bnRpbWVNb25pdG9yUmVxdWVzdBIfCgtpbnRlcnZhbF9tcxgBIAEoDVIKaW50ZX'
        'J2YWxNcxI2ChdpbmNsdWRlX2NoaWxkX3Byb2Nlc3NlcxgCIAEoCFIVaW5jbHVkZUNoaWxkUHJv'
        'Y2Vzc2Vz');

@$core.Deprecated('Use hostResourceSummaryDescriptor instead')
const HostResourceSummary$json = {
  '1': 'HostResourceSummary',
  '2': [
    {'1': 'os', '3': 1, '4': 1, '5': 9, '10': 'os'},
    {'1': 'arch', '3': 2, '4': 1, '5': 9, '10': 'arch'},
    {
      '1': 'logical_cpu_cores',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'logicalCpuCores'
    },
    {
      '1': 'total_memory_bytes',
      '3': 4,
      '4': 1,
      '5': 4,
      '10': 'totalMemoryBytes'
    },
    {
      '1': 'verdor_total_cpu_percent',
      '3': 5,
      '4': 1,
      '5': 1,
      '10': 'verdorTotalCpuPercent'
    },
    {
      '1': 'verdor_total_rss_bytes',
      '3': 6,
      '4': 1,
      '5': 4,
      '10': 'verdorTotalRssBytes'
    },
    {'1': 'cpu_sample_ready', '3': 7, '4': 1, '5': 8, '10': 'cpuSampleReady'},
    {
      '1': 'memory_limit_bytes',
      '3': 8,
      '4': 1,
      '5': 4,
      '10': 'memoryLimitBytes'
    },
    {
      '1': 'memory_metric_kind',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'memoryMetricKind'
    },
    {'1': 'sample_partial', '3': 10, '4': 1, '5': 8, '10': 'samplePartial'},
  ],
};

/// Descriptor for `HostResourceSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List hostResourceSummaryDescriptor = $convert.base64Decode(
    'ChNIb3N0UmVzb3VyY2VTdW1tYXJ5Eg4KAm9zGAEgASgJUgJvcxISCgRhcmNoGAIgASgJUgRhcm'
    'NoEioKEWxvZ2ljYWxfY3B1X2NvcmVzGAMgASgNUg9sb2dpY2FsQ3B1Q29yZXMSLAoSdG90YWxf'
    'bWVtb3J5X2J5dGVzGAQgASgEUhB0b3RhbE1lbW9yeUJ5dGVzEjcKGHZlcmRvcl90b3RhbF9jcH'
    'VfcGVyY2VudBgFIAEoAVIVdmVyZG9yVG90YWxDcHVQZXJjZW50EjMKFnZlcmRvcl90b3RhbF9y'
    'c3NfYnl0ZXMYBiABKARSE3ZlcmRvclRvdGFsUnNzQnl0ZXMSKAoQY3B1X3NhbXBsZV9yZWFkeR'
    'gHIAEoCFIOY3B1U2FtcGxlUmVhZHkSLAoSbWVtb3J5X2xpbWl0X2J5dGVzGAggASgEUhBtZW1v'
    'cnlMaW1pdEJ5dGVzEiwKEm1lbW9yeV9tZXRyaWNfa2luZBgJIAEoCVIQbWVtb3J5TWV0cmljS2'
    'luZBIlCg5zYW1wbGVfcGFydGlhbBgKIAEoCFINc2FtcGxlUGFydGlhbA==');

@$core.Deprecated('Use goroutineCategoryCountDescriptor instead')
const GoroutineCategoryCount$json = {
  '1': 'GoroutineCategoryCount',
  '2': [
    {
      '1': 'category',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.GoroutineCategory',
      '10': 'category'
    },
    {'1': 'count', '3': 2, '4': 1, '5': 13, '10': 'count'},
  ],
};

/// Descriptor for `GoroutineCategoryCount`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List goroutineCategoryCountDescriptor = $convert.base64Decode(
    'ChZHb3JvdXRpbmVDYXRlZ29yeUNvdW50Ej0KCGNhdGVnb3J5GAEgASgOMiEudmVyZG9yLmNvcm'
    'UudjEuR29yb3V0aW5lQ2F0ZWdvcnlSCGNhdGVnb3J5EhQKBWNvdW50GAIgASgNUgVjb3VudA==');

@$core.Deprecated('Use daemonRuntimeMetricsDescriptor instead')
const DaemonRuntimeMetrics$json = {
  '1': 'DaemonRuntimeMetrics',
  '2': [
    {'1': 'pid', '3': 1, '4': 1, '5': 5, '10': 'pid'},
    {'1': 'daemon_version', '3': 2, '4': 1, '5': 9, '10': 'daemonVersion'},
    {'1': 'daemon_epoch', '3': 3, '4': 1, '5': 9, '10': 'daemonEpoch'},
    {'1': 'started_unix_ms', '3': 4, '4': 1, '5': 3, '10': 'startedUnixMs'},
    {'1': 'uptime_sec', '3': 5, '4': 1, '5': 4, '10': 'uptimeSec'},
    {'1': 'goroutines_total', '3': 6, '4': 1, '5': 13, '10': 'goroutinesTotal'},
    {
      '1': 'goroutine_breakdown',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.GoroutineCategoryCount',
      '10': 'goroutineBreakdown'
    },
    {'1': 'go_max_procs', '3': 8, '4': 1, '5': 13, '10': 'goMaxProcs'},
    {'1': 'heap_alloc_bytes', '3': 9, '4': 1, '5': 4, '10': 'heapAllocBytes'},
    {'1': 'heap_inuse_bytes', '3': 10, '4': 1, '5': 4, '10': 'heapInuseBytes'},
    {'1': 'heap_sys_bytes', '3': 11, '4': 1, '5': 4, '10': 'heapSysBytes'},
    {
      '1': 'stack_inuse_bytes',
      '3': 12,
      '4': 1,
      '5': 4,
      '10': 'stackInuseBytes'
    },
    {'1': 'num_gc', '3': 13, '4': 1, '5': 13, '10': 'numGc'},
    {'1': 'last_gc_pause_ns', '3': 14, '4': 1, '5': 4, '10': 'lastGcPauseNs'},
    {'1': 'rss_bytes', '3': 15, '4': 1, '5': 4, '10': 'rssBytes'},
    {'1': 'cpu_percent', '3': 16, '4': 1, '5': 1, '10': 'cpuPercent'},
    {'1': 'open_fds', '3': 17, '4': 1, '5': 5, '10': 'openFds'},
    {
      '1': 'active_session_actors',
      '3': 18,
      '4': 1,
      '5': 13,
      '10': 'activeSessionActors'
    },
    {
      '1': 'dormant_session_count',
      '3': 19,
      '4': 1,
      '5': 13,
      '10': 'dormantSessionCount'
    },
    {
      '1': 'active_turn_count',
      '3': 20,
      '4': 1,
      '5': 13,
      '10': 'activeTurnCount'
    },
    {
      '1': 'running_background_tasks',
      '3': 21,
      '4': 1,
      '5': 13,
      '10': 'runningBackgroundTasks'
    },
    {
      '1': 'watch_stream_count',
      '3': 22,
      '4': 1,
      '5': 13,
      '10': 'watchStreamCount'
    },
  ],
};

/// Descriptor for `DaemonRuntimeMetrics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List daemonRuntimeMetricsDescriptor = $convert.base64Decode(
    'ChREYWVtb25SdW50aW1lTWV0cmljcxIQCgNwaWQYASABKAVSA3BpZBIlCg5kYWVtb25fdmVyc2'
    'lvbhgCIAEoCVINZGFlbW9uVmVyc2lvbhIhCgxkYWVtb25fZXBvY2gYAyABKAlSC2RhZW1vbkVw'
    'b2NoEiYKD3N0YXJ0ZWRfdW5peF9tcxgEIAEoA1INc3RhcnRlZFVuaXhNcxIdCgp1cHRpbWVfc2'
    'VjGAUgASgEUgl1cHRpbWVTZWMSKQoQZ29yb3V0aW5lc190b3RhbBgGIAEoDVIPZ29yb3V0aW5l'
    'c1RvdGFsElcKE2dvcm91dGluZV9icmVha2Rvd24YByADKAsyJi52ZXJkb3IuY29yZS52MS5Hb3'
    'JvdXRpbmVDYXRlZ29yeUNvdW50UhJnb3JvdXRpbmVCcmVha2Rvd24SIAoMZ29fbWF4X3Byb2Nz'
    'GAggASgNUgpnb01heFByb2NzEigKEGhlYXBfYWxsb2NfYnl0ZXMYCSABKARSDmhlYXBBbGxvY0'
    'J5dGVzEigKEGhlYXBfaW51c2VfYnl0ZXMYCiABKARSDmhlYXBJbnVzZUJ5dGVzEiQKDmhlYXBf'
    'c3lzX2J5dGVzGAsgASgEUgxoZWFwU3lzQnl0ZXMSKgoRc3RhY2tfaW51c2VfYnl0ZXMYDCABKA'
    'RSD3N0YWNrSW51c2VCeXRlcxIVCgZudW1fZ2MYDSABKA1SBW51bUdjEicKEGxhc3RfZ2NfcGF1'
    'c2VfbnMYDiABKARSDWxhc3RHY1BhdXNlTnMSGwoJcnNzX2J5dGVzGA8gASgEUghyc3NCeXRlcx'
    'IfCgtjcHVfcGVyY2VudBgQIAEoAVIKY3B1UGVyY2VudBIZCghvcGVuX2ZkcxgRIAEoBVIHb3Bl'
    'bkZkcxIyChVhY3RpdmVfc2Vzc2lvbl9hY3RvcnMYEiABKA1SE2FjdGl2ZVNlc3Npb25BY3Rvcn'
    'MSMgoVZG9ybWFudF9zZXNzaW9uX2NvdW50GBMgASgNUhNkb3JtYW50U2Vzc2lvbkNvdW50EioK'
    'EWFjdGl2ZV90dXJuX2NvdW50GBQgASgNUg9hY3RpdmVUdXJuQ291bnQSOAoYcnVubmluZ19iYW'
    'NrZ3JvdW5kX3Rhc2tzGBUgASgNUhZydW5uaW5nQmFja2dyb3VuZFRhc2tzEiwKEndhdGNoX3N0'
    'cmVhbV9jb3VudBgWIAEoDVIQd2F0Y2hTdHJlYW1Db3VudA==');

@$core.Deprecated('Use harnessSessionBindingDescriptor instead')
const HarnessSessionBinding$json = {
  '1': 'HarnessSessionBinding',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'project_label', '3': 3, '4': 1, '5': 9, '10': 'projectLabel'},
    {'1': 'model_id', '3': 4, '4': 1, '5': 9, '10': 'modelId'},
    {'1': 'turn_state', '3': 5, '4': 1, '5': 9, '10': 'turnState'},
    {'1': 'is_sub_session', '3': 6, '4': 1, '5': 8, '10': 'isSubSession'},
    {'1': 'parent_session_id', '3': 7, '4': 1, '5': 9, '10': 'parentSessionId'},
    {
      '1': 'last_active_unix_ms',
      '3': 8,
      '4': 1,
      '5': 3,
      '10': 'lastActiveUnixMs'
    },
    {
      '1': 'is_ephemeral_platform_task',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'isEphemeralPlatformTask'
    },
  ],
};

/// Descriptor for `HarnessSessionBinding`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessSessionBindingDescriptor = $convert.base64Decode(
    'ChVIYXJuZXNzU2Vzc2lvbkJpbmRpbmcSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbklkEh'
    'QKBXRpdGxlGAIgASgJUgV0aXRsZRIjCg1wcm9qZWN0X2xhYmVsGAMgASgJUgxwcm9qZWN0TGFi'
    'ZWwSGQoIbW9kZWxfaWQYBCABKAlSB21vZGVsSWQSHQoKdHVybl9zdGF0ZRgFIAEoCVIJdHVybl'
    'N0YXRlEiQKDmlzX3N1Yl9zZXNzaW9uGAYgASgIUgxpc1N1YlNlc3Npb24SKgoRcGFyZW50X3Nl'
    'c3Npb25faWQYByABKAlSD3BhcmVudFNlc3Npb25JZBItChNsYXN0X2FjdGl2ZV91bml4X21zGA'
    'ggASgDUhBsYXN0QWN0aXZlVW5peE1zEjsKGmlzX2VwaGVtZXJhbF9wbGF0Zm9ybV90YXNrGAkg'
    'ASgIUhdpc0VwaGVtZXJhbFBsYXRmb3JtVGFzaw==');

@$core.Deprecated('Use harnessRuntimeInstanceDescriptor instead')
const HarnessRuntimeInstance$json = {
  '1': 'HarnessRuntimeInstance',
  '2': [
    {'1': 'instance_id', '3': 1, '4': 1, '5': 9, '10': 'instanceId'},
    {
      '1': 'harness_kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessKind',
      '10': 'harnessKind'
    },
    {'1': 'provider_id', '3': 3, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'display_name', '3': 4, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'account_label', '3': 5, '4': 1, '5': 9, '10': 'accountLabel'},
    {
      '1': 'topology',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessTopologyKind',
      '10': 'topology'
    },
    {
      '1': 'lifecycle',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.HarnessRuntimeLifecycle',
      '10': 'lifecycle'
    },
    {'1': 'pid', '3': 8, '4': 1, '5': 5, '10': 'pid'},
    {'1': 'pgid', '3': 9, '4': 1, '5': 5, '10': 'pgid'},
    {
      '1': 'descendant_process_count',
      '3': 10,
      '4': 1,
      '5': 13,
      '10': 'descendantProcessCount'
    },
    {'1': 'cpu_percent', '3': 11, '4': 1, '5': 1, '10': 'cpuPercent'},
    {'1': 'rss_bytes', '3': 12, '4': 1, '5': 4, '10': 'rssBytes'},
    {'1': 'open_fds', '3': 13, '4': 1, '5': 5, '10': 'openFds'},
    {'1': 'soft_max_fds', '3': 14, '4': 1, '5': 5, '10': 'softMaxFds'},
    {
      '1': 'bucket_scope_label',
      '3': 15,
      '4': 1,
      '5': 9,
      '10': 'bucketScopeLabel'
    },
    {'1': 'started_unix_ms', '3': 16, '4': 1, '5': 3, '10': 'startedUnixMs'},
    {
      '1': 'idle_since_unix_ms',
      '3': 17,
      '4': 1,
      '5': 3,
      '10': 'idleSinceUnixMs'
    },
    {
      '1': 'cumulative_sessions',
      '3': 18,
      '4': 1,
      '5': 13,
      '10': 'cumulativeSessions'
    },
    {
      '1': 'sessions',
      '3': 19,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessSessionBinding',
      '10': 'sessions'
    },
    {
      '1': 'is_ephemeral_platform_pool',
      '3': 20,
      '4': 1,
      '5': 8,
      '10': 'isEphemeralPlatformPool'
    },
    {'1': 'cpu_sample_ready', '3': 21, '4': 1, '5': 8, '10': 'cpuSampleReady'},
    {
      '1': 'metrics_unavailable',
      '3': 22,
      '4': 1,
      '5': 8,
      '10': 'metricsUnavailable'
    },
  ],
};

/// Descriptor for `HarnessRuntimeInstance`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List harnessRuntimeInstanceDescriptor = $convert.base64Decode(
    'ChZIYXJuZXNzUnVudGltZUluc3RhbmNlEh8KC2luc3RhbmNlX2lkGAEgASgJUgppbnN0YW5jZU'
    'lkEj4KDGhhcm5lc3Nfa2luZBgCIAEoDjIbLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NLaW5kUgto'
    'YXJuZXNzS2luZBIfCgtwcm92aWRlcl9pZBgDIAEoCVIKcHJvdmlkZXJJZBIhCgxkaXNwbGF5X2'
    '5hbWUYBCABKAlSC2Rpc3BsYXlOYW1lEiMKDWFjY291bnRfbGFiZWwYBSABKAlSDGFjY291bnRM'
    'YWJlbBI/Cgh0b3BvbG9neRgGIAEoDjIjLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NUb3BvbG9neU'
    'tpbmRSCHRvcG9sb2d5EkUKCWxpZmVjeWNsZRgHIAEoDjInLnZlcmRvci5jb3JlLnYxLkhhcm5l'
    'c3NSdW50aW1lTGlmZWN5Y2xlUglsaWZlY3ljbGUSEAoDcGlkGAggASgFUgNwaWQSEgoEcGdpZB'
    'gJIAEoBVIEcGdpZBI4ChhkZXNjZW5kYW50X3Byb2Nlc3NfY291bnQYCiABKA1SFmRlc2NlbmRh'
    'bnRQcm9jZXNzQ291bnQSHwoLY3B1X3BlcmNlbnQYCyABKAFSCmNwdVBlcmNlbnQSGwoJcnNzX2'
    'J5dGVzGAwgASgEUghyc3NCeXRlcxIZCghvcGVuX2ZkcxgNIAEoBVIHb3BlbkZkcxIgCgxzb2Z0'
    'X21heF9mZHMYDiABKAVSCnNvZnRNYXhGZHMSLAoSYnVja2V0X3Njb3BlX2xhYmVsGA8gASgJUh'
    'BidWNrZXRTY29wZUxhYmVsEiYKD3N0YXJ0ZWRfdW5peF9tcxgQIAEoA1INc3RhcnRlZFVuaXhN'
    'cxIrChJpZGxlX3NpbmNlX3VuaXhfbXMYESABKANSD2lkbGVTaW5jZVVuaXhNcxIvChNjdW11bG'
    'F0aXZlX3Nlc3Npb25zGBIgASgNUhJjdW11bGF0aXZlU2Vzc2lvbnMSQQoIc2Vzc2lvbnMYEyAD'
    'KAsyJS52ZXJkb3IuY29yZS52MS5IYXJuZXNzU2Vzc2lvbkJpbmRpbmdSCHNlc3Npb25zEjsKGm'
    'lzX2VwaGVtZXJhbF9wbGF0Zm9ybV9wb29sGBQgASgIUhdpc0VwaGVtZXJhbFBsYXRmb3JtUG9v'
    'bBIoChBjcHVfc2FtcGxlX3JlYWR5GBUgASgIUg5jcHVTYW1wbGVSZWFkeRIvChNtZXRyaWNzX3'
    'VuYXZhaWxhYmxlGBYgASgIUhJtZXRyaWNzVW5hdmFpbGFibGU=');

@$core.Deprecated('Use managedProcessMetricsDescriptor instead')
const ManagedProcessMetrics$json = {
  '1': 'ManagedProcessMetrics',
  '2': [
    {'1': 'pid', '3': 1, '4': 1, '5': 5, '10': 'pid'},
    {'1': 'pgid', '3': 2, '4': 1, '5': 5, '10': 'pgid'},
    {'1': 'ppid', '3': 3, '4': 1, '5': 5, '10': 'ppid'},
    {
      '1': 'category',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.core.v1.ManagedProcessCategory',
      '10': 'category'
    },
    {'1': 'label', '3': 5, '4': 1, '5': 9, '10': 'label'},
    {'1': 'provider_id', '3': 6, '4': 1, '5': 9, '10': 'providerId'},
    {
      '1': 'related_instance_id',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'relatedInstanceId'
    },
    {'1': 'session_ids', '3': 8, '4': 3, '5': 9, '10': 'sessionIds'},
    {'1': 'cpu_percent', '3': 9, '4': 1, '5': 1, '10': 'cpuPercent'},
    {'1': 'rss_bytes', '3': 10, '4': 1, '5': 4, '10': 'rssBytes'},
    {'1': 'open_fds', '3': 11, '4': 1, '5': 5, '10': 'openFds'},
    {'1': 'thread_count', '3': 12, '4': 1, '5': 5, '10': 'threadCount'},
    {
      '1': 'descendant_process_count',
      '3': 13,
      '4': 1,
      '5': 13,
      '10': 'descendantProcessCount'
    },
    {'1': 'started_unix_ms', '3': 14, '4': 1, '5': 3, '10': 'startedUnixMs'},
    {'1': 'state_label', '3': 15, '4': 1, '5': 9, '10': 'stateLabel'},
    {'1': 'cpu_sample_ready', '3': 16, '4': 1, '5': 8, '10': 'cpuSampleReady'},
    {
      '1': 'start_time_marker',
      '3': 17,
      '4': 1,
      '5': 9,
      '10': 'startTimeMarker'
    },
    {
      '1': 'metrics_unavailable',
      '3': 18,
      '4': 1,
      '5': 8,
      '10': 'metricsUnavailable'
    },
  ],
};

/// Descriptor for `ManagedProcessMetrics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List managedProcessMetricsDescriptor = $convert.base64Decode(
    'ChVNYW5hZ2VkUHJvY2Vzc01ldHJpY3MSEAoDcGlkGAEgASgFUgNwaWQSEgoEcGdpZBgCIAEoBV'
    'IEcGdpZBISCgRwcGlkGAMgASgFUgRwcGlkEkIKCGNhdGVnb3J5GAQgASgOMiYudmVyZG9yLmNv'
    'cmUudjEuTWFuYWdlZFByb2Nlc3NDYXRlZ29yeVIIY2F0ZWdvcnkSFAoFbGFiZWwYBSABKAlSBW'
    'xhYmVsEh8KC3Byb3ZpZGVyX2lkGAYgASgJUgpwcm92aWRlcklkEi4KE3JlbGF0ZWRfaW5zdGFu'
    'Y2VfaWQYByABKAlSEXJlbGF0ZWRJbnN0YW5jZUlkEh8KC3Nlc3Npb25faWRzGAggAygJUgpzZX'
    'NzaW9uSWRzEh8KC2NwdV9wZXJjZW50GAkgASgBUgpjcHVQZXJjZW50EhsKCXJzc19ieXRlcxgK'
    'IAEoBFIIcnNzQnl0ZXMSGQoIb3Blbl9mZHMYCyABKAVSB29wZW5GZHMSIQoMdGhyZWFkX2NvdW'
    '50GAwgASgFUgt0aHJlYWRDb3VudBI4ChhkZXNjZW5kYW50X3Byb2Nlc3NfY291bnQYDSABKA1S'
    'FmRlc2NlbmRhbnRQcm9jZXNzQ291bnQSJgoPc3RhcnRlZF91bml4X21zGA4gASgDUg1zdGFydG'
    'VkVW5peE1zEh8KC3N0YXRlX2xhYmVsGA8gASgJUgpzdGF0ZUxhYmVsEigKEGNwdV9zYW1wbGVf'
    'cmVhZHkYECABKAhSDmNwdVNhbXBsZVJlYWR5EioKEXN0YXJ0X3RpbWVfbWFya2VyGBEgASgJUg'
    '9zdGFydFRpbWVNYXJrZXISLwoTbWV0cmljc191bmF2YWlsYWJsZRgSIAEoCFISbWV0cmljc1Vu'
    'YXZhaWxhYmxl');

@$core.Deprecated('Use runtimeMonitorSnapshotDescriptor instead')
const RuntimeMonitorSnapshot$json = {
  '1': 'RuntimeMonitorSnapshot',
  '2': [
    {'1': 'sampled_unix_ms', '3': 1, '4': 1, '5': 3, '10': 'sampledUnixMs'},
    {'1': 'interval_ms', '3': 2, '4': 1, '5': 13, '10': 'intervalMs'},
    {
      '1': 'host',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.HostResourceSummary',
      '10': 'host'
    },
    {
      '1': 'daemon',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.verdor.core.v1.DaemonRuntimeMetrics',
      '10': 'daemon'
    },
    {
      '1': 'harnesses',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.HarnessRuntimeInstance',
      '10': 'harnesses'
    },
    {
      '1': 'processes',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.ManagedProcessMetrics',
      '10': 'processes'
    },
    {
      '1': 'pooled_saved_process_count',
      '3': 7,
      '4': 1,
      '5': 13,
      '10': 'pooledSavedProcessCount'
    },
    {'1': 'truncated', '3': 8, '4': 1, '5': 8, '10': 'truncated'},
    {
      '1': 'harnesses_truncated',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'harnessesTruncated'
    },
    {
      '1': 'processes_truncated',
      '3': 10,
      '4': 1,
      '5': 8,
      '10': 'processesTruncated'
    },
    {
      '1': 'total_external_harness_count',
      '3': 11,
      '4': 1,
      '5': 13,
      '10': 'totalExternalHarnessCount'
    },
  ],
};

/// Descriptor for `RuntimeMonitorSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List runtimeMonitorSnapshotDescriptor = $convert.base64Decode(
    'ChZSdW50aW1lTW9uaXRvclNuYXBzaG90EiYKD3NhbXBsZWRfdW5peF9tcxgBIAEoA1INc2FtcG'
    'xlZFVuaXhNcxIfCgtpbnRlcnZhbF9tcxgCIAEoDVIKaW50ZXJ2YWxNcxI3CgRob3N0GAMgASgL'
    'MiMudmVyZG9yLmNvcmUudjEuSG9zdFJlc291cmNlU3VtbWFyeVIEaG9zdBI8CgZkYWVtb24YBC'
    'ABKAsyJC52ZXJkb3IuY29yZS52MS5EYWVtb25SdW50aW1lTWV0cmljc1IGZGFlbW9uEkQKCWhh'
    'cm5lc3NlcxgFIAMoCzImLnZlcmRvci5jb3JlLnYxLkhhcm5lc3NSdW50aW1lSW5zdGFuY2VSCW'
    'hhcm5lc3NlcxJDCglwcm9jZXNzZXMYBiADKAsyJS52ZXJkb3IuY29yZS52MS5NYW5hZ2VkUHJv'
    'Y2Vzc01ldHJpY3NSCXByb2Nlc3NlcxI7Chpwb29sZWRfc2F2ZWRfcHJvY2Vzc19jb3VudBgHIA'
    'EoDVIXcG9vbGVkU2F2ZWRQcm9jZXNzQ291bnQSHAoJdHJ1bmNhdGVkGAggASgIUgl0cnVuY2F0'
    'ZWQSLwoTaGFybmVzc2VzX3RydW5jYXRlZBgJIAEoCFISaGFybmVzc2VzVHJ1bmNhdGVkEi8KE3'
    'Byb2Nlc3Nlc190cnVuY2F0ZWQYCiABKAhSEnByb2Nlc3Nlc1RydW5jYXRlZBI/Chx0b3RhbF9l'
    'eHRlcm5hbF9oYXJuZXNzX2NvdW50GAsgASgNUhl0b3RhbEV4dGVybmFsSGFybmVzc0NvdW50');

@$core.Deprecated('Use sampleLocalClientProcessesRequestDescriptor instead')
const SampleLocalClientProcessesRequest$json = {
  '1': 'SampleLocalClientProcessesRequest',
  '2': [
    {'1': 'pids', '3': 1, '4': 3, '5': 5, '10': 'pids'},
  ],
};

/// Descriptor for `SampleLocalClientProcessesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sampleLocalClientProcessesRequestDescriptor =
    $convert.base64Decode(
        'CiFTYW1wbGVMb2NhbENsaWVudFByb2Nlc3Nlc1JlcXVlc3QSEgoEcGlkcxgBIAMoBVIEcGlkcw'
        '==');

@$core.Deprecated('Use localClientProcessSampleDescriptor instead')
const LocalClientProcessSample$json = {
  '1': 'LocalClientProcessSample',
  '2': [
    {'1': 'pid', '3': 1, '4': 1, '5': 5, '10': 'pid'},
    {'1': 'cpu_percent', '3': 2, '4': 1, '5': 1, '10': 'cpuPercent'},
    {'1': 'memory_bytes', '3': 3, '4': 1, '5': 4, '10': 'memoryBytes'},
    {'1': 'cpu_sample_ready', '3': 4, '4': 1, '5': 8, '10': 'cpuSampleReady'},
    {'1': 'start_time_marker', '3': 5, '4': 1, '5': 9, '10': 'startTimeMarker'},
    {'1': 'started_unix_ms', '3': 6, '4': 1, '5': 3, '10': 'startedUnixMs'},
    {
      '1': 'memory_metric_kind',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'memoryMetricKind'
    },
    {'1': 'memory_available', '3': 8, '4': 1, '5': 8, '10': 'memoryAvailable'},
  ],
};

/// Descriptor for `LocalClientProcessSample`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List localClientProcessSampleDescriptor = $convert.base64Decode(
    'ChhMb2NhbENsaWVudFByb2Nlc3NTYW1wbGUSEAoDcGlkGAEgASgFUgNwaWQSHwoLY3B1X3Blcm'
    'NlbnQYAiABKAFSCmNwdVBlcmNlbnQSIQoMbWVtb3J5X2J5dGVzGAMgASgEUgttZW1vcnlCeXRl'
    'cxIoChBjcHVfc2FtcGxlX3JlYWR5GAQgASgIUg5jcHVTYW1wbGVSZWFkeRIqChFzdGFydF90aW'
    '1lX21hcmtlchgFIAEoCVIPc3RhcnRUaW1lTWFya2VyEiYKD3N0YXJ0ZWRfdW5peF9tcxgGIAEo'
    'A1INc3RhcnRlZFVuaXhNcxIsChJtZW1vcnlfbWV0cmljX2tpbmQYByABKAlSEG1lbW9yeU1ldH'
    'JpY0tpbmQSKQoQbWVtb3J5X2F2YWlsYWJsZRgIIAEoCFIPbWVtb3J5QXZhaWxhYmxl');

@$core.Deprecated('Use sampleLocalClientProcessesResponseDescriptor instead')
const SampleLocalClientProcessesResponse$json = {
  '1': 'SampleLocalClientProcessesResponse',
  '2': [
    {'1': 'sampled_unix_ms', '3': 1, '4': 1, '5': 3, '10': 'sampledUnixMs'},
    {'1': 'os', '3': 2, '4': 1, '5': 9, '10': 'os'},
    {
      '1': 'logical_cpu_cores',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'logicalCpuCores'
    },
    {
      '1': 'memory_metric_kind',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'memoryMetricKind'
    },
    {
      '1': 'samples',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.verdor.core.v1.LocalClientProcessSample',
      '10': 'samples'
    },
  ],
};

/// Descriptor for `SampleLocalClientProcessesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sampleLocalClientProcessesResponseDescriptor =
    $convert.base64Decode(
        'CiJTYW1wbGVMb2NhbENsaWVudFByb2Nlc3Nlc1Jlc3BvbnNlEiYKD3NhbXBsZWRfdW5peF9tcx'
        'gBIAEoA1INc2FtcGxlZFVuaXhNcxIOCgJvcxgCIAEoCVICb3MSKgoRbG9naWNhbF9jcHVfY29y'
        'ZXMYAyABKA1SD2xvZ2ljYWxDcHVDb3JlcxIsChJtZW1vcnlfbWV0cmljX2tpbmQYBCABKAlSEG'
        '1lbW9yeU1ldHJpY0tpbmQSQgoHc2FtcGxlcxgFIAMoCzIoLnZlcmRvci5jb3JlLnYxLkxvY2Fs'
        'Q2xpZW50UHJvY2Vzc1NhbXBsZVIHc2FtcGxlcw==');
