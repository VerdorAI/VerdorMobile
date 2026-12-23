// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/browser.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class BrowserControlState extends $pb.ProtobufEnum {
  static const BrowserControlState BROWSER_CONTROL_STATE_UNSPECIFIED =
      BrowserControlState._(
          0, _omitEnumNames ? '' : 'BROWSER_CONTROL_STATE_UNSPECIFIED');
  static const BrowserControlState BROWSER_CONTROL_STATE_IDLE =
      BrowserControlState._(
          1, _omitEnumNames ? '' : 'BROWSER_CONTROL_STATE_IDLE');
  static const BrowserControlState BROWSER_CONTROL_STATE_AGENT_CONTROLLED =
      BrowserControlState._(
          2, _omitEnumNames ? '' : 'BROWSER_CONTROL_STATE_AGENT_CONTROLLED');
  static const BrowserControlState BROWSER_CONTROL_STATE_PAUSED_BY_HUMAN =
      BrowserControlState._(
          3, _omitEnumNames ? '' : 'BROWSER_CONTROL_STATE_PAUSED_BY_HUMAN');
  static const BrowserControlState BROWSER_CONTROL_STATE_PAUSED_BY_DEVTOOLS =
      BrowserControlState._(
          4, _omitEnumNames ? '' : 'BROWSER_CONTROL_STATE_PAUSED_BY_DEVTOOLS');
  static const BrowserControlState BROWSER_CONTROL_STATE_AGENT_STANDBY =
      BrowserControlState._(
          5, _omitEnumNames ? '' : 'BROWSER_CONTROL_STATE_AGENT_STANDBY');

  static const $core.List<BrowserControlState> values = <BrowserControlState>[
    BROWSER_CONTROL_STATE_UNSPECIFIED,
    BROWSER_CONTROL_STATE_IDLE,
    BROWSER_CONTROL_STATE_AGENT_CONTROLLED,
    BROWSER_CONTROL_STATE_PAUSED_BY_HUMAN,
    BROWSER_CONTROL_STATE_PAUSED_BY_DEVTOOLS,
    BROWSER_CONTROL_STATE_AGENT_STANDBY,
  ];

  static final $core.List<BrowserControlState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static BrowserControlState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BrowserControlState._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
