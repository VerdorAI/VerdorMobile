// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/artifact.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class CommentTargetKind extends $pb.ProtobufEnum {
  static const CommentTargetKind COMMENT_TARGET_KIND_UNSPECIFIED =
      CommentTargetKind._(
          0, _omitEnumNames ? '' : 'COMMENT_TARGET_KIND_UNSPECIFIED');
  static const CommentTargetKind COMMENT_TARGET_KIND_ARTIFACT =
      CommentTargetKind._(
          1, _omitEnumNames ? '' : 'COMMENT_TARGET_KIND_ARTIFACT');
  static const CommentTargetKind COMMENT_TARGET_KIND_WORKSPACE_FILE =
      CommentTargetKind._(
          2, _omitEnumNames ? '' : 'COMMENT_TARGET_KIND_WORKSPACE_FILE');

  static const $core.List<CommentTargetKind> values = <CommentTargetKind>[
    COMMENT_TARGET_KIND_UNSPECIFIED,
    COMMENT_TARGET_KIND_ARTIFACT,
    COMMENT_TARGET_KIND_WORKSPACE_FILE,
  ];

  static final $core.List<CommentTargetKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CommentTargetKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommentTargetKind._(super.value, super.name);
}

class CommentThreadStatus extends $pb.ProtobufEnum {
  static const CommentThreadStatus COMMENT_THREAD_STATUS_UNSPECIFIED =
      CommentThreadStatus._(
          0, _omitEnumNames ? '' : 'COMMENT_THREAD_STATUS_UNSPECIFIED');
  static const CommentThreadStatus COMMENT_THREAD_STATUS_OPEN =
      CommentThreadStatus._(
          1, _omitEnumNames ? '' : 'COMMENT_THREAD_STATUS_OPEN');
  static const CommentThreadStatus COMMENT_THREAD_STATUS_RESOLVED =
      CommentThreadStatus._(
          2, _omitEnumNames ? '' : 'COMMENT_THREAD_STATUS_RESOLVED');

  static const $core.List<CommentThreadStatus> values = <CommentThreadStatus>[
    COMMENT_THREAD_STATUS_UNSPECIFIED,
    COMMENT_THREAD_STATUS_OPEN,
    COMMENT_THREAD_STATUS_RESOLVED,
  ];

  static final $core.List<CommentThreadStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CommentThreadStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommentThreadStatus._(super.value, super.name);
}

class CommentAuthorKind extends $pb.ProtobufEnum {
  static const CommentAuthorKind COMMENT_AUTHOR_KIND_UNSPECIFIED =
      CommentAuthorKind._(
          0, _omitEnumNames ? '' : 'COMMENT_AUTHOR_KIND_UNSPECIFIED');
  static const CommentAuthorKind COMMENT_AUTHOR_KIND_USER =
      CommentAuthorKind._(1, _omitEnumNames ? '' : 'COMMENT_AUTHOR_KIND_USER');
  static const CommentAuthorKind COMMENT_AUTHOR_KIND_AGENT =
      CommentAuthorKind._(2, _omitEnumNames ? '' : 'COMMENT_AUTHOR_KIND_AGENT');

  static const $core.List<CommentAuthorKind> values = <CommentAuthorKind>[
    COMMENT_AUTHOR_KIND_UNSPECIFIED,
    COMMENT_AUTHOR_KIND_USER,
    COMMENT_AUTHOR_KIND_AGENT,
  ];

  static final $core.List<CommentAuthorKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CommentAuthorKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommentAuthorKind._(super.value, super.name);
}

class ArtifactDiffChangeKind extends $pb.ProtobufEnum {
  static const ArtifactDiffChangeKind ARTIFACT_DIFF_CHANGE_KIND_UNSPECIFIED =
      ArtifactDiffChangeKind._(
          0, _omitEnumNames ? '' : 'ARTIFACT_DIFF_CHANGE_KIND_UNSPECIFIED');
  static const ArtifactDiffChangeKind ARTIFACT_DIFF_CHANGE_KIND_ADDED =
      ArtifactDiffChangeKind._(
          1, _omitEnumNames ? '' : 'ARTIFACT_DIFF_CHANGE_KIND_ADDED');
  static const ArtifactDiffChangeKind ARTIFACT_DIFF_CHANGE_KIND_REMOVED =
      ArtifactDiffChangeKind._(
          2, _omitEnumNames ? '' : 'ARTIFACT_DIFF_CHANGE_KIND_REMOVED');
  static const ArtifactDiffChangeKind ARTIFACT_DIFF_CHANGE_KIND_MODIFIED =
      ArtifactDiffChangeKind._(
          3, _omitEnumNames ? '' : 'ARTIFACT_DIFF_CHANGE_KIND_MODIFIED');

  static const $core.List<ArtifactDiffChangeKind> values =
      <ArtifactDiffChangeKind>[
    ARTIFACT_DIFF_CHANGE_KIND_UNSPECIFIED,
    ARTIFACT_DIFF_CHANGE_KIND_ADDED,
    ARTIFACT_DIFF_CHANGE_KIND_REMOVED,
    ARTIFACT_DIFF_CHANGE_KIND_MODIFIED,
  ];

  static final $core.List<ArtifactDiffChangeKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ArtifactDiffChangeKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArtifactDiffChangeKind._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
