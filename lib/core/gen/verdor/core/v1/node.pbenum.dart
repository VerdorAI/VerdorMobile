// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/node.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class DaemonInstallKind extends $pb.ProtobufEnum {
  static const DaemonInstallKind DAEMON_INSTALL_KIND_UNSPECIFIED =
      DaemonInstallKind._(
          0, _omitEnumNames ? '' : 'DAEMON_INSTALL_KIND_UNSPECIFIED');
  static const DaemonInstallKind DAEMON_INSTALL_KIND_STANDALONE =
      DaemonInstallKind._(
          1, _omitEnumNames ? '' : 'DAEMON_INSTALL_KIND_STANDALONE');
  static const DaemonInstallKind DAEMON_INSTALL_KIND_MANAGED_LOCAL =
      DaemonInstallKind._(
          2, _omitEnumNames ? '' : 'DAEMON_INSTALL_KIND_MANAGED_LOCAL');
  static const DaemonInstallKind DAEMON_INSTALL_KIND_SYSTEM_SERVICE =
      DaemonInstallKind._(
          3, _omitEnumNames ? '' : 'DAEMON_INSTALL_KIND_SYSTEM_SERVICE');
  static const DaemonInstallKind DAEMON_INSTALL_KIND_CONTAINER =
      DaemonInstallKind._(
          4, _omitEnumNames ? '' : 'DAEMON_INSTALL_KIND_CONTAINER');
  static const DaemonInstallKind DAEMON_INSTALL_KIND_PACKAGE_MANAGED =
      DaemonInstallKind._(
          5, _omitEnumNames ? '' : 'DAEMON_INSTALL_KIND_PACKAGE_MANAGED');

  static const $core.List<DaemonInstallKind> values = <DaemonInstallKind>[
    DAEMON_INSTALL_KIND_UNSPECIFIED,
    DAEMON_INSTALL_KIND_STANDALONE,
    DAEMON_INSTALL_KIND_MANAGED_LOCAL,
    DAEMON_INSTALL_KIND_SYSTEM_SERVICE,
    DAEMON_INSTALL_KIND_CONTAINER,
    DAEMON_INSTALL_KIND_PACKAGE_MANAGED,
  ];

  static final $core.List<DaemonInstallKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static DaemonInstallKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DaemonInstallKind._(super.value, super.name);
}

class DaemonUpdateStage extends $pb.ProtobufEnum {
  static const DaemonUpdateStage DAEMON_UPDATE_STAGE_UNSPECIFIED =
      DaemonUpdateStage._(
          0, _omitEnumNames ? '' : 'DAEMON_UPDATE_STAGE_UNSPECIFIED');
  static const DaemonUpdateStage DAEMON_UPDATE_STAGE_CHECKING =
      DaemonUpdateStage._(
          1, _omitEnumNames ? '' : 'DAEMON_UPDATE_STAGE_CHECKING');
  static const DaemonUpdateStage DAEMON_UPDATE_STAGE_DOWNLOADING =
      DaemonUpdateStage._(
          2, _omitEnumNames ? '' : 'DAEMON_UPDATE_STAGE_DOWNLOADING');
  static const DaemonUpdateStage DAEMON_UPDATE_STAGE_VERIFYING =
      DaemonUpdateStage._(
          3, _omitEnumNames ? '' : 'DAEMON_UPDATE_STAGE_VERIFYING');
  static const DaemonUpdateStage DAEMON_UPDATE_STAGE_STAGING =
      DaemonUpdateStage._(
          4, _omitEnumNames ? '' : 'DAEMON_UPDATE_STAGE_STAGING');
  static const DaemonUpdateStage DAEMON_UPDATE_STAGE_BLOCKED_BUSY =
      DaemonUpdateStage._(
          5, _omitEnumNames ? '' : 'DAEMON_UPDATE_STAGE_BLOCKED_BUSY');
  static const DaemonUpdateStage DAEMON_UPDATE_STAGE_RESTARTING =
      DaemonUpdateStage._(
          6, _omitEnumNames ? '' : 'DAEMON_UPDATE_STAGE_RESTARTING');
  static const DaemonUpdateStage DAEMON_UPDATE_STAGE_UP_TO_DATE =
      DaemonUpdateStage._(
          7, _omitEnumNames ? '' : 'DAEMON_UPDATE_STAGE_UP_TO_DATE');
  static const DaemonUpdateStage DAEMON_UPDATE_STAGE_FAILED =
      DaemonUpdateStage._(
          8, _omitEnumNames ? '' : 'DAEMON_UPDATE_STAGE_FAILED');

  static const $core.List<DaemonUpdateStage> values = <DaemonUpdateStage>[
    DAEMON_UPDATE_STAGE_UNSPECIFIED,
    DAEMON_UPDATE_STAGE_CHECKING,
    DAEMON_UPDATE_STAGE_DOWNLOADING,
    DAEMON_UPDATE_STAGE_VERIFYING,
    DAEMON_UPDATE_STAGE_STAGING,
    DAEMON_UPDATE_STAGE_BLOCKED_BUSY,
    DAEMON_UPDATE_STAGE_RESTARTING,
    DAEMON_UPDATE_STAGE_UP_TO_DATE,
    DAEMON_UPDATE_STAGE_FAILED,
  ];

  static final $core.List<DaemonUpdateStage?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static DaemonUpdateStage? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DaemonUpdateStage._(super.value, super.name);
}

class GoroutineCategory extends $pb.ProtobufEnum {
  static const GoroutineCategory GOROUTINE_CATEGORY_UNSPECIFIED =
      GoroutineCategory._(
          0, _omitEnumNames ? '' : 'GOROUTINE_CATEGORY_UNSPECIFIED');
  static const GoroutineCategory GOROUTINE_CATEGORY_SESSION_ACTORS =
      GoroutineCategory._(
          1, _omitEnumNames ? '' : 'GOROUTINE_CATEGORY_SESSION_ACTORS');
  static const GoroutineCategory GOROUTINE_CATEGORY_HARNESS_IO =
      GoroutineCategory._(
          2, _omitEnumNames ? '' : 'GOROUTINE_CATEGORY_HARNESS_IO');
  static const GoroutineCategory GOROUTINE_CATEGORY_BACKGROUND_TASKS =
      GoroutineCategory._(
          3, _omitEnumNames ? '' : 'GOROUTINE_CATEGORY_BACKGROUND_TASKS');
  static const GoroutineCategory GOROUTINE_CATEGORY_PLUGIN_AND_MCP =
      GoroutineCategory._(
          4, _omitEnumNames ? '' : 'GOROUTINE_CATEGORY_PLUGIN_AND_MCP');
  static const GoroutineCategory GOROUTINE_CATEGORY_WATCHERS_SCHEDULERS =
      GoroutineCategory._(
          5, _omitEnumNames ? '' : 'GOROUTINE_CATEGORY_WATCHERS_SCHEDULERS');
  static const GoroutineCategory GOROUTINE_CATEGORY_TRANSPORT_RUNTIME =
      GoroutineCategory._(
          6, _omitEnumNames ? '' : 'GOROUTINE_CATEGORY_TRANSPORT_RUNTIME');

  static const $core.List<GoroutineCategory> values = <GoroutineCategory>[
    GOROUTINE_CATEGORY_UNSPECIFIED,
    GOROUTINE_CATEGORY_SESSION_ACTORS,
    GOROUTINE_CATEGORY_HARNESS_IO,
    GOROUTINE_CATEGORY_BACKGROUND_TASKS,
    GOROUTINE_CATEGORY_PLUGIN_AND_MCP,
    GOROUTINE_CATEGORY_WATCHERS_SCHEDULERS,
    GOROUTINE_CATEGORY_TRANSPORT_RUNTIME,
  ];

  static final $core.List<GoroutineCategory?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static GoroutineCategory? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const GoroutineCategory._(super.value, super.name);
}

class HarnessTopologyKind extends $pb.ProtobufEnum {
  static const HarnessTopologyKind HARNESS_TOPOLOGY_KIND_UNSPECIFIED =
      HarnessTopologyKind._(
          0, _omitEnumNames ? '' : 'HARNESS_TOPOLOGY_KIND_UNSPECIFIED');
  static const HarnessTopologyKind HARNESS_TOPOLOGY_KIND_POOLED =
      HarnessTopologyKind._(
          1, _omitEnumNames ? '' : 'HARNESS_TOPOLOGY_KIND_POOLED');
  static const HarnessTopologyKind HARNESS_TOPOLOGY_KIND_DEDICATED =
      HarnessTopologyKind._(
          2, _omitEnumNames ? '' : 'HARNESS_TOPOLOGY_KIND_DEDICATED');
  static const HarnessTopologyKind HARNESS_TOPOLOGY_KIND_IN_PROCESS =
      HarnessTopologyKind._(
          3, _omitEnumNames ? '' : 'HARNESS_TOPOLOGY_KIND_IN_PROCESS');

  static const $core.List<HarnessTopologyKind> values = <HarnessTopologyKind>[
    HARNESS_TOPOLOGY_KIND_UNSPECIFIED,
    HARNESS_TOPOLOGY_KIND_POOLED,
    HARNESS_TOPOLOGY_KIND_DEDICATED,
    HARNESS_TOPOLOGY_KIND_IN_PROCESS,
  ];

  static final $core.List<HarnessTopologyKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HarnessTopologyKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessTopologyKind._(super.value, super.name);
}

class HarnessRuntimeLifecycle extends $pb.ProtobufEnum {
  static const HarnessRuntimeLifecycle HARNESS_RUNTIME_LIFECYCLE_UNSPECIFIED =
      HarnessRuntimeLifecycle._(
          0, _omitEnumNames ? '' : 'HARNESS_RUNTIME_LIFECYCLE_UNSPECIFIED');
  static const HarnessRuntimeLifecycle HARNESS_RUNTIME_LIFECYCLE_ACTIVE =
      HarnessRuntimeLifecycle._(
          1, _omitEnumNames ? '' : 'HARNESS_RUNTIME_LIFECYCLE_ACTIVE');
  static const HarnessRuntimeLifecycle HARNESS_RUNTIME_LIFECYCLE_IDLE =
      HarnessRuntimeLifecycle._(
          2, _omitEnumNames ? '' : 'HARNESS_RUNTIME_LIFECYCLE_IDLE');
  static const HarnessRuntimeLifecycle HARNESS_RUNTIME_LIFECYCLE_DRAINING =
      HarnessRuntimeLifecycle._(
          3, _omitEnumNames ? '' : 'HARNESS_RUNTIME_LIFECYCLE_DRAINING');

  static const $core.List<HarnessRuntimeLifecycle> values =
      <HarnessRuntimeLifecycle>[
    HARNESS_RUNTIME_LIFECYCLE_UNSPECIFIED,
    HARNESS_RUNTIME_LIFECYCLE_ACTIVE,
    HARNESS_RUNTIME_LIFECYCLE_IDLE,
    HARNESS_RUNTIME_LIFECYCLE_DRAINING,
  ];

  static final $core.List<HarnessRuntimeLifecycle?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HarnessRuntimeLifecycle? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HarnessRuntimeLifecycle._(super.value, super.name);
}

class ManagedProcessCategory extends $pb.ProtobufEnum {
  static const ManagedProcessCategory MANAGED_PROCESS_CATEGORY_UNSPECIFIED =
      ManagedProcessCategory._(
          0, _omitEnumNames ? '' : 'MANAGED_PROCESS_CATEGORY_UNSPECIFIED');
  static const ManagedProcessCategory MANAGED_PROCESS_CATEGORY_DAEMON =
      ManagedProcessCategory._(
          1, _omitEnumNames ? '' : 'MANAGED_PROCESS_CATEGORY_DAEMON');
  static const ManagedProcessCategory MANAGED_PROCESS_CATEGORY_HARNESS =
      ManagedProcessCategory._(
          2, _omitEnumNames ? '' : 'MANAGED_PROCESS_CATEGORY_HARNESS');
  static const ManagedProcessCategory MANAGED_PROCESS_CATEGORY_BACKGROUND_PTY =
      ManagedProcessCategory._(
          3, _omitEnumNames ? '' : 'MANAGED_PROCESS_CATEGORY_BACKGROUND_PTY');
  static const ManagedProcessCategory MANAGED_PROCESS_CATEGORY_PLUGIN =
      ManagedProcessCategory._(
          4, _omitEnumNames ? '' : 'MANAGED_PROCESS_CATEGORY_PLUGIN');
  static const ManagedProcessCategory MANAGED_PROCESS_CATEGORY_EXTERNAL_MCP =
      ManagedProcessCategory._(
          5, _omitEnumNames ? '' : 'MANAGED_PROCESS_CATEGORY_EXTERNAL_MCP');
  static const ManagedProcessCategory MANAGED_PROCESS_CATEGORY_OTHER =
      ManagedProcessCategory._(
          6, _omitEnumNames ? '' : 'MANAGED_PROCESS_CATEGORY_OTHER');

  static const $core.List<ManagedProcessCategory> values =
      <ManagedProcessCategory>[
    MANAGED_PROCESS_CATEGORY_UNSPECIFIED,
    MANAGED_PROCESS_CATEGORY_DAEMON,
    MANAGED_PROCESS_CATEGORY_HARNESS,
    MANAGED_PROCESS_CATEGORY_BACKGROUND_PTY,
    MANAGED_PROCESS_CATEGORY_PLUGIN,
    MANAGED_PROCESS_CATEGORY_EXTERNAL_MCP,
    MANAGED_PROCESS_CATEGORY_OTHER,
  ];

  static final $core.List<ManagedProcessCategory?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static ManagedProcessCategory? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ManagedProcessCategory._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
