// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/automation.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class AutomationTriggerKind extends $pb.ProtobufEnum {
  static const AutomationTriggerKind AUTOMATION_TRIGGER_KIND_UNSPECIFIED =
      AutomationTriggerKind._(
          0, _omitEnumNames ? '' : 'AUTOMATION_TRIGGER_KIND_UNSPECIFIED');
  static const AutomationTriggerKind AUTOMATION_TRIGGER_KIND_TIME =
      AutomationTriggerKind._(
          1, _omitEnumNames ? '' : 'AUTOMATION_TRIGGER_KIND_TIME');
  static const AutomationTriggerKind AUTOMATION_TRIGGER_KIND_MANUAL =
      AutomationTriggerKind._(
          2, _omitEnumNames ? '' : 'AUTOMATION_TRIGGER_KIND_MANUAL');
  static const AutomationTriggerKind AUTOMATION_TRIGGER_KIND_GIT =
      AutomationTriggerKind._(
          3, _omitEnumNames ? '' : 'AUTOMATION_TRIGGER_KIND_GIT');
  static const AutomationTriggerKind AUTOMATION_TRIGGER_KIND_WEBHOOK =
      AutomationTriggerKind._(
          4, _omitEnumNames ? '' : 'AUTOMATION_TRIGGER_KIND_WEBHOOK');

  static const $core.List<AutomationTriggerKind> values =
      <AutomationTriggerKind>[
    AUTOMATION_TRIGGER_KIND_UNSPECIFIED,
    AUTOMATION_TRIGGER_KIND_TIME,
    AUTOMATION_TRIGGER_KIND_MANUAL,
    AUTOMATION_TRIGGER_KIND_GIT,
    AUTOMATION_TRIGGER_KIND_WEBHOOK,
  ];

  static final $core.List<AutomationTriggerKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static AutomationTriggerKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AutomationTriggerKind._(super.value, super.name);
}

class AutomationTimeRuleKind extends $pb.ProtobufEnum {
  static const AutomationTimeRuleKind AUTOMATION_TIME_RULE_KIND_UNSPECIFIED =
      AutomationTimeRuleKind._(
          0, _omitEnumNames ? '' : 'AUTOMATION_TIME_RULE_KIND_UNSPECIFIED');
  static const AutomationTimeRuleKind AUTOMATION_TIME_RULE_KIND_AT =
      AutomationTimeRuleKind._(
          1, _omitEnumNames ? '' : 'AUTOMATION_TIME_RULE_KIND_AT');
  static const AutomationTimeRuleKind AUTOMATION_TIME_RULE_KIND_EVERY =
      AutomationTimeRuleKind._(
          2, _omitEnumNames ? '' : 'AUTOMATION_TIME_RULE_KIND_EVERY');
  static const AutomationTimeRuleKind AUTOMATION_TIME_RULE_KIND_CRON =
      AutomationTimeRuleKind._(
          3, _omitEnumNames ? '' : 'AUTOMATION_TIME_RULE_KIND_CRON');

  static const $core.List<AutomationTimeRuleKind> values =
      <AutomationTimeRuleKind>[
    AUTOMATION_TIME_RULE_KIND_UNSPECIFIED,
    AUTOMATION_TIME_RULE_KIND_AT,
    AUTOMATION_TIME_RULE_KIND_EVERY,
    AUTOMATION_TIME_RULE_KIND_CRON,
  ];

  static final $core.List<AutomationTimeRuleKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static AutomationTimeRuleKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AutomationTimeRuleKind._(super.value, super.name);
}

class AutomationSessionMode extends $pb.ProtobufEnum {
  static const AutomationSessionMode AUTOMATION_SESSION_MODE_UNSPECIFIED =
      AutomationSessionMode._(
          0, _omitEnumNames ? '' : 'AUTOMATION_SESSION_MODE_UNSPECIFIED');
  static const AutomationSessionMode AUTOMATION_SESSION_MODE_NEW_SESSION =
      AutomationSessionMode._(
          1, _omitEnumNames ? '' : 'AUTOMATION_SESSION_MODE_NEW_SESSION');
  static const AutomationSessionMode AUTOMATION_SESSION_MODE_EXISTING_SESSION =
      AutomationSessionMode._(
          2, _omitEnumNames ? '' : 'AUTOMATION_SESSION_MODE_EXISTING_SESSION');

  static const $core.List<AutomationSessionMode> values =
      <AutomationSessionMode>[
    AUTOMATION_SESSION_MODE_UNSPECIFIED,
    AUTOMATION_SESSION_MODE_NEW_SESSION,
    AUTOMATION_SESSION_MODE_EXISTING_SESSION,
  ];

  static final $core.List<AutomationSessionMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static AutomationSessionMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AutomationSessionMode._(super.value, super.name);
}

class AutomationRunState extends $pb.ProtobufEnum {
  static const AutomationRunState AUTOMATION_RUN_STATE_UNSPECIFIED =
      AutomationRunState._(
          0, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_UNSPECIFIED');
  static const AutomationRunState AUTOMATION_RUN_STATE_CLAIMED =
      AutomationRunState._(
          1, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_CLAIMED');
  static const AutomationRunState AUTOMATION_RUN_STATE_DISPATCHING =
      AutomationRunState._(
          2, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_DISPATCHING');
  static const AutomationRunState AUTOMATION_RUN_STATE_RUNNING =
      AutomationRunState._(
          3, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_RUNNING');
  static const AutomationRunState AUTOMATION_RUN_STATE_RETRY_WAIT =
      AutomationRunState._(
          4, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_RETRY_WAIT');
  static const AutomationRunState AUTOMATION_RUN_STATE_UNKNOWN =
      AutomationRunState._(
          5, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_UNKNOWN');
  static const AutomationRunState AUTOMATION_RUN_STATE_SUCCEEDED =
      AutomationRunState._(
          6, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_SUCCEEDED');
  static const AutomationRunState AUTOMATION_RUN_STATE_FAILED =
      AutomationRunState._(
          7, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_FAILED');
  static const AutomationRunState AUTOMATION_RUN_STATE_CANCELLED =
      AutomationRunState._(
          8, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_CANCELLED');
  static const AutomationRunState AUTOMATION_RUN_STATE_SKIPPED =
      AutomationRunState._(
          9, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_SKIPPED');
  static const AutomationRunState AUTOMATION_RUN_STATE_MISSED =
      AutomationRunState._(
          10, _omitEnumNames ? '' : 'AUTOMATION_RUN_STATE_MISSED');

  static const $core.List<AutomationRunState> values = <AutomationRunState>[
    AUTOMATION_RUN_STATE_UNSPECIFIED,
    AUTOMATION_RUN_STATE_CLAIMED,
    AUTOMATION_RUN_STATE_DISPATCHING,
    AUTOMATION_RUN_STATE_RUNNING,
    AUTOMATION_RUN_STATE_RETRY_WAIT,
    AUTOMATION_RUN_STATE_UNKNOWN,
    AUTOMATION_RUN_STATE_SUCCEEDED,
    AUTOMATION_RUN_STATE_FAILED,
    AUTOMATION_RUN_STATE_CANCELLED,
    AUTOMATION_RUN_STATE_SKIPPED,
    AUTOMATION_RUN_STATE_MISSED,
  ];

  static final $core.List<AutomationRunState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static AutomationRunState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AutomationRunState._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
