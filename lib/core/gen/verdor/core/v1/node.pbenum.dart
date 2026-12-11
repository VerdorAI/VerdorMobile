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

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
