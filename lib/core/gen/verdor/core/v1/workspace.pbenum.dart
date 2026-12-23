// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/workspace.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class GitCommitSortOrder extends $pb.ProtobufEnum {
  static const GitCommitSortOrder GIT_COMMIT_SORT_ORDER_UNSPECIFIED =
      GitCommitSortOrder._(
          0, _omitEnumNames ? '' : 'GIT_COMMIT_SORT_ORDER_UNSPECIFIED');
  static const GitCommitSortOrder GIT_COMMIT_SORT_ORDER_TOPO =
      GitCommitSortOrder._(
          1, _omitEnumNames ? '' : 'GIT_COMMIT_SORT_ORDER_TOPO');
  static const GitCommitSortOrder GIT_COMMIT_SORT_ORDER_DATE =
      GitCommitSortOrder._(
          2, _omitEnumNames ? '' : 'GIT_COMMIT_SORT_ORDER_DATE');

  static const $core.List<GitCommitSortOrder> values = <GitCommitSortOrder>[
    GIT_COMMIT_SORT_ORDER_UNSPECIFIED,
    GIT_COMMIT_SORT_ORDER_TOPO,
    GIT_COMMIT_SORT_ORDER_DATE,
  ];

  static final $core.List<GitCommitSortOrder?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static GitCommitSortOrder? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const GitCommitSortOrder._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
