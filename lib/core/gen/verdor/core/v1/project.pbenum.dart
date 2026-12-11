// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/project.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class PathTranslateDirection extends $pb.ProtobufEnum {
  static const PathTranslateDirection PATH_TRANSLATE_DIRECTION_UNSPECIFIED =
      PathTranslateDirection._(
          0, _omitEnumNames ? '' : 'PATH_TRANSLATE_DIRECTION_UNSPECIFIED');
  static const PathTranslateDirection PATH_TRANSLATE_DIRECTION_VIRTUAL_TO_REAL =
      PathTranslateDirection._(
          1, _omitEnumNames ? '' : 'PATH_TRANSLATE_DIRECTION_VIRTUAL_TO_REAL');
  static const PathTranslateDirection PATH_TRANSLATE_DIRECTION_REAL_TO_VIRTUAL =
      PathTranslateDirection._(
          2, _omitEnumNames ? '' : 'PATH_TRANSLATE_DIRECTION_REAL_TO_VIRTUAL');

  static const $core.List<PathTranslateDirection> values =
      <PathTranslateDirection>[
    PATH_TRANSLATE_DIRECTION_UNSPECIFIED,
    PATH_TRANSLATE_DIRECTION_VIRTUAL_TO_REAL,
    PATH_TRANSLATE_DIRECTION_REAL_TO_VIRTUAL,
  ];

  static final $core.List<PathTranslateDirection?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PathTranslateDirection? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PathTranslateDirection._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
