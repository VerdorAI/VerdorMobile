// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/computer.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class ComputerControlState extends $pb.ProtobufEnum {
  static const ComputerControlState COMPUTER_CONTROL_STATE_UNSPECIFIED =
      ComputerControlState._(
          0, _omitEnumNames ? '' : 'COMPUTER_CONTROL_STATE_UNSPECIFIED');
  static const ComputerControlState COMPUTER_CONTROL_STATE_IDLE =
      ComputerControlState._(
          1, _omitEnumNames ? '' : 'COMPUTER_CONTROL_STATE_IDLE');
  static const ComputerControlState COMPUTER_CONTROL_STATE_ACTIVE =
      ComputerControlState._(
          2, _omitEnumNames ? '' : 'COMPUTER_CONTROL_STATE_ACTIVE');
  static const ComputerControlState
      COMPUTER_CONTROL_STATE_AWAITING_CONFIRMATION = ComputerControlState._(3,
          _omitEnumNames ? '' : 'COMPUTER_CONTROL_STATE_AWAITING_CONFIRMATION');
  static const ComputerControlState COMPUTER_CONTROL_STATE_PAUSED_BY_HUMAN =
      ComputerControlState._(
          4, _omitEnumNames ? '' : 'COMPUTER_CONTROL_STATE_PAUSED_BY_HUMAN');
  static const ComputerControlState COMPUTER_CONTROL_STATE_STOPPED =
      ComputerControlState._(
          5, _omitEnumNames ? '' : 'COMPUTER_CONTROL_STATE_STOPPED');
  static const ComputerControlState COMPUTER_CONTROL_STATE_UNKNOWN =
      ComputerControlState._(
          6, _omitEnumNames ? '' : 'COMPUTER_CONTROL_STATE_UNKNOWN');

  static const $core.List<ComputerControlState> values = <ComputerControlState>[
    COMPUTER_CONTROL_STATE_UNSPECIFIED,
    COMPUTER_CONTROL_STATE_IDLE,
    COMPUTER_CONTROL_STATE_ACTIVE,
    COMPUTER_CONTROL_STATE_AWAITING_CONFIRMATION,
    COMPUTER_CONTROL_STATE_PAUSED_BY_HUMAN,
    COMPUTER_CONTROL_STATE_STOPPED,
    COMPUTER_CONTROL_STATE_UNKNOWN,
  ];

  static final $core.List<ComputerControlState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static ComputerControlState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ComputerControlState._(super.value, super.name);
}

class ComputerDeliveryOutcome extends $pb.ProtobufEnum {
  static const ComputerDeliveryOutcome COMPUTER_DELIVERY_OUTCOME_UNSPECIFIED =
      ComputerDeliveryOutcome._(
          0, _omitEnumNames ? '' : 'COMPUTER_DELIVERY_OUTCOME_UNSPECIFIED');
  static const ComputerDeliveryOutcome
      COMPUTER_DELIVERY_OUTCOME_NOT_DISPATCHED = ComputerDeliveryOutcome._(
          1, _omitEnumNames ? '' : 'COMPUTER_DELIVERY_OUTCOME_NOT_DISPATCHED');
  static const ComputerDeliveryOutcome COMPUTER_DELIVERY_OUTCOME_DISPATCHED =
      ComputerDeliveryOutcome._(
          2, _omitEnumNames ? '' : 'COMPUTER_DELIVERY_OUTCOME_DISPATCHED');
  static const ComputerDeliveryOutcome COMPUTER_DELIVERY_OUTCOME_UNKNOWN =
      ComputerDeliveryOutcome._(
          3, _omitEnumNames ? '' : 'COMPUTER_DELIVERY_OUTCOME_UNKNOWN');

  static const $core.List<ComputerDeliveryOutcome> values =
      <ComputerDeliveryOutcome>[
    COMPUTER_DELIVERY_OUTCOME_UNSPECIFIED,
    COMPUTER_DELIVERY_OUTCOME_NOT_DISPATCHED,
    COMPUTER_DELIVERY_OUTCOME_DISPATCHED,
    COMPUTER_DELIVERY_OUTCOME_UNKNOWN,
  ];

  static final $core.List<ComputerDeliveryOutcome?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ComputerDeliveryOutcome? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ComputerDeliveryOutcome._(super.value, super.name);
}

class ComputerActionKind extends $pb.ProtobufEnum {
  static const ComputerActionKind COMPUTER_ACTION_KIND_UNSPECIFIED =
      ComputerActionKind._(
          0, _omitEnumNames ? '' : 'COMPUTER_ACTION_KIND_UNSPECIFIED');
  static const ComputerActionKind COMPUTER_ACTION_KIND_PRESS =
      ComputerActionKind._(
          1, _omitEnumNames ? '' : 'COMPUTER_ACTION_KIND_PRESS');
  static const ComputerActionKind COMPUTER_ACTION_KIND_SET_VALUE =
      ComputerActionKind._(
          2, _omitEnumNames ? '' : 'COMPUTER_ACTION_KIND_SET_VALUE');

  static const $core.List<ComputerActionKind> values = <ComputerActionKind>[
    COMPUTER_ACTION_KIND_UNSPECIFIED,
    COMPUTER_ACTION_KIND_PRESS,
    COMPUTER_ACTION_KIND_SET_VALUE,
  ];

  static final $core.List<ComputerActionKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ComputerActionKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ComputerActionKind._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
