// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/session.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'background.pb.dart' as $4;
import 'common.pb.dart' as $2;
import 'native_tool.pb.dart' as $1;
import 'project.pb.dart' as $3;
import 'session.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'session.pbenum.dart';

class TextContentBlock extends $pb.GeneratedMessage {
  factory TextContentBlock({
    $core.String? text,
  }) {
    final result = TextContentBlock._();
    if (text != null) result.text = text;
    return result;
  }

  TextContentBlock._();

  factory TextContentBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TextContentBlock()..mergeFromBuffer(data, registry);
  factory TextContentBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TextContentBlock()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TextContentBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TextContentBlock.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TextContentBlock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TextContentBlock copyWith(void Function(TextContentBlock) updates) =>
      super.copyWith((message) => updates(message as TextContentBlock))
          as TextContentBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TextContentBlock() / TextContentBlock.new instead')
  static TextContentBlock create() => TextContentBlock._();
  static $pb.GeneratedMessage $_createMessage() => TextContentBlock._();
  @$core.override
  TextContentBlock createEmptyInstance() => TextContentBlock._();
  @$core.pragma('dart2js:noInline')
  static TextContentBlock getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TextContentBlock>(
          TextContentBlock.$_createMessage);
  static TextContentBlock? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);
}

class ThinkingContentBlock extends $pb.GeneratedMessage {
  factory ThinkingContentBlock({
    $core.String? thinking,
    $core.String? signature,
  }) {
    final result = ThinkingContentBlock._();
    if (thinking != null) result.thinking = thinking;
    if (signature != null) result.signature = signature;
    return result;
  }

  ThinkingContentBlock._();

  factory ThinkingContentBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ThinkingContentBlock()..mergeFromBuffer(data, registry);
  factory ThinkingContentBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ThinkingContentBlock()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ThinkingContentBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ThinkingContentBlock.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'thinking')
    ..aOS(2, _omitFieldNames ? '' : 'signature')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ThinkingContentBlock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ThinkingContentBlock copyWith(void Function(ThinkingContentBlock) updates) =>
      super.copyWith((message) => updates(message as ThinkingContentBlock))
          as ThinkingContentBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ThinkingContentBlock() / ThinkingContentBlock.new instead')
  static ThinkingContentBlock create() => ThinkingContentBlock._();
  static $pb.GeneratedMessage $_createMessage() => ThinkingContentBlock._();
  @$core.override
  ThinkingContentBlock createEmptyInstance() => ThinkingContentBlock._();
  @$core.pragma('dart2js:noInline')
  static ThinkingContentBlock getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ThinkingContentBlock>(
          ThinkingContentBlock.$_createMessage);
  static ThinkingContentBlock? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get thinking => $_getSZ(0);
  @$pb.TagNumber(1)
  set thinking($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasThinking() => $_has(0);
  @$pb.TagNumber(1)
  void clearThinking() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get signature => $_getSZ(1);
  @$pb.TagNumber(2)
  set signature($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSignature() => $_has(1);
  @$pb.TagNumber(2)
  void clearSignature() => $_clearField(2);
}

class ToolUseContentBlock extends $pb.GeneratedMessage {
  factory ToolUseContentBlock({
    $core.String? toolCallId,
    $core.String? toolName,
    $core.String? inputJson,
    $1.ToolInvocationMeta? toolMeta,
  }) {
    final result = ToolUseContentBlock._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (inputJson != null) result.inputJson = inputJson;
    if (toolMeta != null) result.toolMeta = toolMeta;
    return result;
  }

  ToolUseContentBlock._();

  factory ToolUseContentBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolUseContentBlock()..mergeFromBuffer(data, registry);
  factory ToolUseContentBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolUseContentBlock()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ToolUseContentBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ToolUseContentBlock.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(2, _omitFieldNames ? '' : 'toolName')
    ..aOS(3, _omitFieldNames ? '' : 'inputJson')
    ..aOM<$1.ToolInvocationMeta>(4, _omitFieldNames ? '' : 'toolMeta',
        subBuilder: $1.ToolInvocationMeta.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolUseContentBlock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolUseContentBlock copyWith(void Function(ToolUseContentBlock) updates) =>
      super.copyWith((message) => updates(message as ToolUseContentBlock))
          as ToolUseContentBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ToolUseContentBlock() / ToolUseContentBlock.new instead')
  static ToolUseContentBlock create() => ToolUseContentBlock._();
  static $pb.GeneratedMessage $_createMessage() => ToolUseContentBlock._();
  @$core.override
  ToolUseContentBlock createEmptyInstance() => ToolUseContentBlock._();
  @$core.pragma('dart2js:noInline')
  static ToolUseContentBlock getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ToolUseContentBlock>(
          ToolUseContentBlock.$_createMessage);
  static ToolUseContentBlock? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get toolCallId => $_getSZ(0);
  @$pb.TagNumber(1)
  set toolCallId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToolCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearToolCallId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get toolName => $_getSZ(1);
  @$pb.TagNumber(2)
  set toolName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToolName() => $_has(1);
  @$pb.TagNumber(2)
  void clearToolName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get inputJson => $_getSZ(2);
  @$pb.TagNumber(3)
  set inputJson($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasInputJson() => $_has(2);
  @$pb.TagNumber(3)
  void clearInputJson() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.ToolInvocationMeta get toolMeta => $_getN(3);
  @$pb.TagNumber(4)
  set toolMeta($1.ToolInvocationMeta value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasToolMeta() => $_has(3);
  @$pb.TagNumber(4)
  void clearToolMeta() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.ToolInvocationMeta ensureToolMeta() => $_ensure(3);
}

class ToolResultContentBlock extends $pb.GeneratedMessage {
  factory ToolResultContentBlock({
    $core.String? toolCallId,
    $core.String? toolName,
    $core.String? output,
    $core.bool? isError,
    $1.ToolInvocationMeta? toolMeta,
  }) {
    final result = ToolResultContentBlock._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (output != null) result.output = output;
    if (isError != null) result.isError = isError;
    if (toolMeta != null) result.toolMeta = toolMeta;
    return result;
  }

  ToolResultContentBlock._();

  factory ToolResultContentBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolResultContentBlock()..mergeFromBuffer(data, registry);
  factory ToolResultContentBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolResultContentBlock()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ToolResultContentBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ToolResultContentBlock.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(2, _omitFieldNames ? '' : 'toolName')
    ..aOS(3, _omitFieldNames ? '' : 'output')
    ..aOB(4, _omitFieldNames ? '' : 'isError')
    ..aOM<$1.ToolInvocationMeta>(5, _omitFieldNames ? '' : 'toolMeta',
        subBuilder: $1.ToolInvocationMeta.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolResultContentBlock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolResultContentBlock copyWith(
          void Function(ToolResultContentBlock) updates) =>
      super.copyWith((message) => updates(message as ToolResultContentBlock))
          as ToolResultContentBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ToolResultContentBlock() / ToolResultContentBlock.new instead')
  static ToolResultContentBlock create() => ToolResultContentBlock._();
  static $pb.GeneratedMessage $_createMessage() => ToolResultContentBlock._();
  @$core.override
  ToolResultContentBlock createEmptyInstance() => ToolResultContentBlock._();
  @$core.pragma('dart2js:noInline')
  static ToolResultContentBlock getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ToolResultContentBlock>(
          ToolResultContentBlock.$_createMessage);
  static ToolResultContentBlock? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get toolCallId => $_getSZ(0);
  @$pb.TagNumber(1)
  set toolCallId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToolCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearToolCallId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get toolName => $_getSZ(1);
  @$pb.TagNumber(2)
  set toolName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToolName() => $_has(1);
  @$pb.TagNumber(2)
  void clearToolName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get output => $_getSZ(2);
  @$pb.TagNumber(3)
  set output($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOutput() => $_has(2);
  @$pb.TagNumber(3)
  void clearOutput() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isError => $_getBF(3);
  @$pb.TagNumber(4)
  set isError($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsError() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsError() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.ToolInvocationMeta get toolMeta => $_getN(4);
  @$pb.TagNumber(5)
  set toolMeta($1.ToolInvocationMeta value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasToolMeta() => $_has(4);
  @$pb.TagNumber(5)
  void clearToolMeta() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.ToolInvocationMeta ensureToolMeta() => $_ensure(4);
}

class TurnAttachment extends $pb.GeneratedMessage {
  factory TurnAttachment({
    $core.String? name,
    $core.String? mimeType,
    AttachmentKind? kind,
    $core.List<$core.int>? data,
    $core.String? localPath,
    $fixnum.Int64? sizeBytes,
    $core.List<$core.int>? thumbnailData,
  }) {
    final result = TurnAttachment._();
    if (name != null) result.name = name;
    if (mimeType != null) result.mimeType = mimeType;
    if (kind != null) result.kind = kind;
    if (data != null) result.data = data;
    if (localPath != null) result.localPath = localPath;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    if (thumbnailData != null) result.thumbnailData = thumbnailData;
    return result;
  }

  TurnAttachment._();

  factory TurnAttachment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TurnAttachment()..mergeFromBuffer(data, registry);
  factory TurnAttachment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TurnAttachment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TurnAttachment',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TurnAttachment.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'mimeType')
    ..aE<AttachmentKind>(3, _omitFieldNames ? '' : 'kind',
        enumValues: AttachmentKind.values)
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..aOS(5, _omitFieldNames ? '' : 'localPath')
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'sizeBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        7, _omitFieldNames ? '' : 'thumbnailData', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TurnAttachment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TurnAttachment copyWith(void Function(TurnAttachment) updates) =>
      super.copyWith((message) => updates(message as TurnAttachment))
          as TurnAttachment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TurnAttachment() / TurnAttachment.new instead')
  static TurnAttachment create() => TurnAttachment._();
  static $pb.GeneratedMessage $_createMessage() => TurnAttachment._();
  @$core.override
  TurnAttachment createEmptyInstance() => TurnAttachment._();
  @$core.pragma('dart2js:noInline')
  static TurnAttachment getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TurnAttachment>(
          TurnAttachment.$_createMessage);
  static TurnAttachment? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mimeType => $_getSZ(1);
  @$pb.TagNumber(2)
  set mimeType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMimeType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMimeType() => $_clearField(2);

  @$pb.TagNumber(3)
  AttachmentKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind(AttachmentKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get data => $_getN(3);
  @$pb.TagNumber(4)
  set data($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasData() => $_has(3);
  @$pb.TagNumber(4)
  void clearData() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get localPath => $_getSZ(4);
  @$pb.TagNumber(5)
  set localPath($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLocalPath() => $_has(4);
  @$pb.TagNumber(5)
  void clearLocalPath() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get sizeBytes => $_getI64(5);
  @$pb.TagNumber(6)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSizeBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearSizeBytes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.int> get thumbnailData => $_getN(6);
  @$pb.TagNumber(7)
  set thumbnailData($core.List<$core.int> value) => $_setBytes(6, value);
  @$pb.TagNumber(7)
  $core.bool hasThumbnailData() => $_has(6);
  @$pb.TagNumber(7)
  void clearThumbnailData() => $_clearField(7);
}

class AttachmentContentBlock extends $pb.GeneratedMessage {
  factory AttachmentContentBlock({
    $core.String? name,
    $core.String? mimeType,
    AttachmentKind? kind,
    $core.String? localPath,
    $fixnum.Int64? sizeBytes,
    $core.List<$core.int>? thumbnailData,
  }) {
    final result = AttachmentContentBlock._();
    if (name != null) result.name = name;
    if (mimeType != null) result.mimeType = mimeType;
    if (kind != null) result.kind = kind;
    if (localPath != null) result.localPath = localPath;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    if (thumbnailData != null) result.thumbnailData = thumbnailData;
    return result;
  }

  AttachmentContentBlock._();

  factory AttachmentContentBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachmentContentBlock()..mergeFromBuffer(data, registry);
  factory AttachmentContentBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachmentContentBlock()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AttachmentContentBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AttachmentContentBlock.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'mimeType')
    ..aE<AttachmentKind>(3, _omitFieldNames ? '' : 'kind',
        enumValues: AttachmentKind.values)
    ..aOS(4, _omitFieldNames ? '' : 'localPath')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'sizeBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'thumbnailData', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachmentContentBlock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachmentContentBlock copyWith(
          void Function(AttachmentContentBlock) updates) =>
      super.copyWith((message) => updates(message as AttachmentContentBlock))
          as AttachmentContentBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AttachmentContentBlock() / AttachmentContentBlock.new instead')
  static AttachmentContentBlock create() => AttachmentContentBlock._();
  static $pb.GeneratedMessage $_createMessage() => AttachmentContentBlock._();
  @$core.override
  AttachmentContentBlock createEmptyInstance() => AttachmentContentBlock._();
  @$core.pragma('dart2js:noInline')
  static AttachmentContentBlock getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AttachmentContentBlock>(
          AttachmentContentBlock.$_createMessage);
  static AttachmentContentBlock? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mimeType => $_getSZ(1);
  @$pb.TagNumber(2)
  set mimeType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMimeType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMimeType() => $_clearField(2);

  @$pb.TagNumber(3)
  AttachmentKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind(AttachmentKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get localPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set localPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLocalPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocalPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get sizeBytes => $_getI64(4);
  @$pb.TagNumber(5)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSizeBytes() => $_has(4);
  @$pb.TagNumber(5)
  void clearSizeBytes() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get thumbnailData => $_getN(5);
  @$pb.TagNumber(6)
  set thumbnailData($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasThumbnailData() => $_has(5);
  @$pb.TagNumber(6)
  void clearThumbnailData() => $_clearField(6);
}

class QuickShellContentBlock extends $pb.GeneratedMessage {
  factory QuickShellContentBlock({
    $core.String? taskId,
    $core.String? command,
    $core.String? workingDir,
    $core.String? shellHint,
    $4.QuickShellSource? source,
    $2.TaskStatus? status,
    $core.int? exitCode,
    $core.bool? hasExitCode_8,
    $fixnum.Int64? durationMs,
    $core.String? outputPreview,
    $core.bool? outputTruncated,
    $core.int? totalLines,
    $fixnum.Int64? totalBytes,
    $core.bool? rawLogRolled,
    $core.bool? binaryOmitted,
    $core.bool? transcriptAvailable,
    $core.String? detectedLocalUrl,
    $core.bool? detachedToBackground,
    QuickShellContinuationState? continuationState,
    $core.String? continuationTurnId,
    $core.String? userNote,
  }) {
    final result = QuickShellContentBlock._();
    if (taskId != null) result.taskId = taskId;
    if (command != null) result.command = command;
    if (workingDir != null) result.workingDir = workingDir;
    if (shellHint != null) result.shellHint = shellHint;
    if (source != null) result.source = source;
    if (status != null) result.status = status;
    if (exitCode != null) result.exitCode = exitCode;
    if (hasExitCode_8 != null) result.hasExitCode_8 = hasExitCode_8;
    if (durationMs != null) result.durationMs = durationMs;
    if (outputPreview != null) result.outputPreview = outputPreview;
    if (outputTruncated != null) result.outputTruncated = outputTruncated;
    if (totalLines != null) result.totalLines = totalLines;
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (rawLogRolled != null) result.rawLogRolled = rawLogRolled;
    if (binaryOmitted != null) result.binaryOmitted = binaryOmitted;
    if (transcriptAvailable != null)
      result.transcriptAvailable = transcriptAvailable;
    if (detectedLocalUrl != null) result.detectedLocalUrl = detectedLocalUrl;
    if (detachedToBackground != null)
      result.detachedToBackground = detachedToBackground;
    if (continuationState != null) result.continuationState = continuationState;
    if (continuationTurnId != null)
      result.continuationTurnId = continuationTurnId;
    if (userNote != null) result.userNote = userNote;
    return result;
  }

  QuickShellContentBlock._();

  factory QuickShellContentBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuickShellContentBlock()..mergeFromBuffer(data, registry);
  factory QuickShellContentBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuickShellContentBlock()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QuickShellContentBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: QuickShellContentBlock.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aOS(2, _omitFieldNames ? '' : 'command')
    ..aOS(3, _omitFieldNames ? '' : 'workingDir')
    ..aOS(4, _omitFieldNames ? '' : 'shellHint')
    ..aE<$4.QuickShellSource>(5, _omitFieldNames ? '' : 'source',
        enumValues: $4.QuickShellSource.values)
    ..aE<$2.TaskStatus>(6, _omitFieldNames ? '' : 'status',
        enumValues: $2.TaskStatus.values)
    ..aI(7, _omitFieldNames ? '' : 'exitCode')
    ..aOB(8, _omitFieldNames ? '' : 'hasExitCode')
    ..aInt64(9, _omitFieldNames ? '' : 'durationMs')
    ..aOS(10, _omitFieldNames ? '' : 'outputPreview')
    ..aOB(11, _omitFieldNames ? '' : 'outputTruncated')
    ..aI(12, _omitFieldNames ? '' : 'totalLines',
        fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        13, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(14, _omitFieldNames ? '' : 'rawLogRolled')
    ..aOB(15, _omitFieldNames ? '' : 'binaryOmitted')
    ..aOB(16, _omitFieldNames ? '' : 'transcriptAvailable')
    ..aOS(17, _omitFieldNames ? '' : 'detectedLocalUrl')
    ..aOB(18, _omitFieldNames ? '' : 'detachedToBackground')
    ..aE<QuickShellContinuationState>(
        19, _omitFieldNames ? '' : 'continuationState',
        enumValues: QuickShellContinuationState.values)
    ..aOS(20, _omitFieldNames ? '' : 'continuationTurnId')
    ..aOS(21, _omitFieldNames ? '' : 'userNote')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuickShellContentBlock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuickShellContentBlock copyWith(
          void Function(QuickShellContentBlock) updates) =>
      super.copyWith((message) => updates(message as QuickShellContentBlock))
          as QuickShellContentBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QuickShellContentBlock() / QuickShellContentBlock.new instead')
  static QuickShellContentBlock create() => QuickShellContentBlock._();
  static $pb.GeneratedMessage $_createMessage() => QuickShellContentBlock._();
  @$core.override
  QuickShellContentBlock createEmptyInstance() => QuickShellContentBlock._();
  @$core.pragma('dart2js:noInline')
  static QuickShellContentBlock getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QuickShellContentBlock>(
          QuickShellContentBlock.$_createMessage);
  static QuickShellContentBlock? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get command => $_getSZ(1);
  @$pb.TagNumber(2)
  set command($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCommand() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommand() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workingDir => $_getSZ(2);
  @$pb.TagNumber(3)
  set workingDir($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkingDir() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkingDir() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get shellHint => $_getSZ(3);
  @$pb.TagNumber(4)
  set shellHint($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasShellHint() => $_has(3);
  @$pb.TagNumber(4)
  void clearShellHint() => $_clearField(4);

  @$pb.TagNumber(5)
  $4.QuickShellSource get source => $_getN(4);
  @$pb.TagNumber(5)
  set source($4.QuickShellSource value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSource() => $_has(4);
  @$pb.TagNumber(5)
  void clearSource() => $_clearField(5);

  @$pb.TagNumber(6)
  $2.TaskStatus get status => $_getN(5);
  @$pb.TagNumber(6)
  set status($2.TaskStatus value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasStatus() => $_has(5);
  @$pb.TagNumber(6)
  void clearStatus() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get exitCode => $_getIZ(6);
  @$pb.TagNumber(7)
  set exitCode($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExitCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearExitCode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get hasExitCode_8 => $_getBF(7);
  @$pb.TagNumber(8)
  set hasExitCode_8($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHasExitCode_8() => $_has(7);
  @$pb.TagNumber(8)
  void clearHasExitCode_8() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get durationMs => $_getI64(8);
  @$pb.TagNumber(9)
  set durationMs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDurationMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearDurationMs() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get outputPreview => $_getSZ(9);
  @$pb.TagNumber(10)
  set outputPreview($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasOutputPreview() => $_has(9);
  @$pb.TagNumber(10)
  void clearOutputPreview() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get outputTruncated => $_getBF(10);
  @$pb.TagNumber(11)
  set outputTruncated($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasOutputTruncated() => $_has(10);
  @$pb.TagNumber(11)
  void clearOutputTruncated() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get totalLines => $_getIZ(11);
  @$pb.TagNumber(12)
  set totalLines($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasTotalLines() => $_has(11);
  @$pb.TagNumber(12)
  void clearTotalLines() => $_clearField(12);

  @$pb.TagNumber(13)
  $fixnum.Int64 get totalBytes => $_getI64(12);
  @$pb.TagNumber(13)
  set totalBytes($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(13)
  $core.bool hasTotalBytes() => $_has(12);
  @$pb.TagNumber(13)
  void clearTotalBytes() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get rawLogRolled => $_getBF(13);
  @$pb.TagNumber(14)
  set rawLogRolled($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRawLogRolled() => $_has(13);
  @$pb.TagNumber(14)
  void clearRawLogRolled() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get binaryOmitted => $_getBF(14);
  @$pb.TagNumber(15)
  set binaryOmitted($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasBinaryOmitted() => $_has(14);
  @$pb.TagNumber(15)
  void clearBinaryOmitted() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get transcriptAvailable => $_getBF(15);
  @$pb.TagNumber(16)
  set transcriptAvailable($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasTranscriptAvailable() => $_has(15);
  @$pb.TagNumber(16)
  void clearTranscriptAvailable() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get detectedLocalUrl => $_getSZ(16);
  @$pb.TagNumber(17)
  set detectedLocalUrl($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasDetectedLocalUrl() => $_has(16);
  @$pb.TagNumber(17)
  void clearDetectedLocalUrl() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.bool get detachedToBackground => $_getBF(17);
  @$pb.TagNumber(18)
  set detachedToBackground($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(18)
  $core.bool hasDetachedToBackground() => $_has(17);
  @$pb.TagNumber(18)
  void clearDetachedToBackground() => $_clearField(18);

  @$pb.TagNumber(19)
  QuickShellContinuationState get continuationState => $_getN(18);
  @$pb.TagNumber(19)
  set continuationState(QuickShellContinuationState value) =>
      $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasContinuationState() => $_has(18);
  @$pb.TagNumber(19)
  void clearContinuationState() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get continuationTurnId => $_getSZ(19);
  @$pb.TagNumber(20)
  set continuationTurnId($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasContinuationTurnId() => $_has(19);
  @$pb.TagNumber(20)
  void clearContinuationTurnId() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get userNote => $_getSZ(20);
  @$pb.TagNumber(21)
  set userNote($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasUserNote() => $_has(20);
  @$pb.TagNumber(21)
  void clearUserNote() => $_clearField(21);
}

enum ContentBlock_Block {
  text,
  thinking,
  toolUse,
  toolResult,
  attachment,
  quickShell,
  notSet
}

class ContentBlock extends $pb.GeneratedMessage {
  factory ContentBlock({
    TextContentBlock? text,
    ThinkingContentBlock? thinking,
    ToolUseContentBlock? toolUse,
    ToolResultContentBlock? toolResult,
    AttachmentContentBlock? attachment,
    QuickShellContentBlock? quickShell,
  }) {
    final result = ContentBlock._();
    if (text != null) result.text = text;
    if (thinking != null) result.thinking = thinking;
    if (toolUse != null) result.toolUse = toolUse;
    if (toolResult != null) result.toolResult = toolResult;
    if (attachment != null) result.attachment = attachment;
    if (quickShell != null) result.quickShell = quickShell;
    return result;
  }

  ContentBlock._();

  factory ContentBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContentBlock()..mergeFromBuffer(data, registry);
  factory ContentBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContentBlock()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ContentBlock_Block>
      _ContentBlock_BlockByTag = {
    10: ContentBlock_Block.text,
    11: ContentBlock_Block.thinking,
    12: ContentBlock_Block.toolUse,
    13: ContentBlock_Block.toolResult,
    14: ContentBlock_Block.attachment,
    15: ContentBlock_Block.quickShell,
    0: ContentBlock_Block.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContentBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContentBlock.$_createMessage)
    ..oo(0, [10, 11, 12, 13, 14, 15])
    ..aOM<TextContentBlock>(10, _omitFieldNames ? '' : 'text',
        subBuilder: TextContentBlock.$_createMessage)
    ..aOM<ThinkingContentBlock>(11, _omitFieldNames ? '' : 'thinking',
        subBuilder: ThinkingContentBlock.$_createMessage)
    ..aOM<ToolUseContentBlock>(12, _omitFieldNames ? '' : 'toolUse',
        subBuilder: ToolUseContentBlock.$_createMessage)
    ..aOM<ToolResultContentBlock>(13, _omitFieldNames ? '' : 'toolResult',
        subBuilder: ToolResultContentBlock.$_createMessage)
    ..aOM<AttachmentContentBlock>(14, _omitFieldNames ? '' : 'attachment',
        subBuilder: AttachmentContentBlock.$_createMessage)
    ..aOM<QuickShellContentBlock>(15, _omitFieldNames ? '' : 'quickShell',
        subBuilder: QuickShellContentBlock.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContentBlock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContentBlock copyWith(void Function(ContentBlock) updates) =>
      super.copyWith((message) => updates(message as ContentBlock))
          as ContentBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ContentBlock() / ContentBlock.new instead')
  static ContentBlock create() => ContentBlock._();
  static $pb.GeneratedMessage $_createMessage() => ContentBlock._();
  @$core.override
  ContentBlock createEmptyInstance() => ContentBlock._();
  @$core.pragma('dart2js:noInline')
  static ContentBlock getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ContentBlock>(
          ContentBlock.$_createMessage);
  static ContentBlock? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  ContentBlock_Block whichBlock() => _ContentBlock_BlockByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  void clearBlock() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(10)
  TextContentBlock get text => $_getN(0);
  @$pb.TagNumber(10)
  set text(TextContentBlock value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(10)
  void clearText() => $_clearField(10);
  @$pb.TagNumber(10)
  TextContentBlock ensureText() => $_ensure(0);

  @$pb.TagNumber(11)
  ThinkingContentBlock get thinking => $_getN(1);
  @$pb.TagNumber(11)
  set thinking(ThinkingContentBlock value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasThinking() => $_has(1);
  @$pb.TagNumber(11)
  void clearThinking() => $_clearField(11);
  @$pb.TagNumber(11)
  ThinkingContentBlock ensureThinking() => $_ensure(1);

  @$pb.TagNumber(12)
  ToolUseContentBlock get toolUse => $_getN(2);
  @$pb.TagNumber(12)
  set toolUse(ToolUseContentBlock value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasToolUse() => $_has(2);
  @$pb.TagNumber(12)
  void clearToolUse() => $_clearField(12);
  @$pb.TagNumber(12)
  ToolUseContentBlock ensureToolUse() => $_ensure(2);

  @$pb.TagNumber(13)
  ToolResultContentBlock get toolResult => $_getN(3);
  @$pb.TagNumber(13)
  set toolResult(ToolResultContentBlock value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasToolResult() => $_has(3);
  @$pb.TagNumber(13)
  void clearToolResult() => $_clearField(13);
  @$pb.TagNumber(13)
  ToolResultContentBlock ensureToolResult() => $_ensure(3);

  @$pb.TagNumber(14)
  AttachmentContentBlock get attachment => $_getN(4);
  @$pb.TagNumber(14)
  set attachment(AttachmentContentBlock value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasAttachment() => $_has(4);
  @$pb.TagNumber(14)
  void clearAttachment() => $_clearField(14);
  @$pb.TagNumber(14)
  AttachmentContentBlock ensureAttachment() => $_ensure(4);

  @$pb.TagNumber(15)
  QuickShellContentBlock get quickShell => $_getN(5);
  @$pb.TagNumber(15)
  set quickShell(QuickShellContentBlock value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasQuickShell() => $_has(5);
  @$pb.TagNumber(15)
  void clearQuickShell() => $_clearField(15);
  @$pb.TagNumber(15)
  QuickShellContentBlock ensureQuickShell() => $_ensure(5);
}

/// The exact provider and model requested for this turn, not the session default.
class RequestedModel extends $pb.GeneratedMessage {
  factory RequestedModel({
    $core.String? modelProvider,
    $core.String? modelId,
  }) {
    final result = RequestedModel._();
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    return result;
  }

  RequestedModel._();

  factory RequestedModel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RequestedModel()..mergeFromBuffer(data, registry);
  factory RequestedModel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RequestedModel()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestedModel',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RequestedModel.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(2, _omitFieldNames ? '' : 'modelId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestedModel clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestedModel copyWith(void Function(RequestedModel) updates) =>
      super.copyWith((message) => updates(message as RequestedModel))
          as RequestedModel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RequestedModel() / RequestedModel.new instead')
  static RequestedModel create() => RequestedModel._();
  static $pb.GeneratedMessage $_createMessage() => RequestedModel._();
  @$core.override
  RequestedModel createEmptyInstance() => RequestedModel._();
  @$core.pragma('dart2js:noInline')
  static RequestedModel getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RequestedModel>(
          RequestedModel.$_createMessage);
  static RequestedModel? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get modelProvider => $_getSZ(0);
  @$pb.TagNumber(1)
  set modelProvider($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModelProvider() => $_has(0);
  @$pb.TagNumber(1)
  void clearModelProvider() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelId => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelId() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelId() => $_clearField(2);
}

class StoredMessage extends $pb.GeneratedMessage {
  factory StoredMessage({
    $core.String? messageId,
    $core.String? sessionId,
    $core.String? turnId,
    MessageRole? role,
    $core.Iterable<ContentBlock>? blocks,
    $fixnum.Int64? seq,
    $fixnum.Int64? createdUnixMs,
    RequestedModel? requestedModel,
    $fixnum.Int64? segmentId,
    $core.String? segmentProviderId,
    $2.HarnessKind? segmentHarnessKind,
    $core.String? segmentAccountId,
  }) {
    final result = StoredMessage._();
    if (messageId != null) result.messageId = messageId;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (role != null) result.role = role;
    if (blocks != null) result.blocks.addAll(blocks);
    if (seq != null) result.seq = seq;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (requestedModel != null) result.requestedModel = requestedModel;
    if (segmentId != null) result.segmentId = segmentId;
    if (segmentProviderId != null) result.segmentProviderId = segmentProviderId;
    if (segmentHarnessKind != null)
      result.segmentHarnessKind = segmentHarnessKind;
    if (segmentAccountId != null) result.segmentAccountId = segmentAccountId;
    return result;
  }

  StoredMessage._();

  factory StoredMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StoredMessage()..mergeFromBuffer(data, registry);
  factory StoredMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StoredMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StoredMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: StoredMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'messageId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'turnId')
    ..aE<MessageRole>(4, _omitFieldNames ? '' : 'role',
        enumValues: MessageRole.values)
    ..pPM<ContentBlock>(5, _omitFieldNames ? '' : 'blocks',
        subBuilder: ContentBlock.$_createMessage)
    ..a<$fixnum.Int64>(6, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(7, _omitFieldNames ? '' : 'createdUnixMs')
    ..aOM<RequestedModel>(8, _omitFieldNames ? '' : 'requestedModel',
        subBuilder: RequestedModel.$_createMessage)
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'segmentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(10, _omitFieldNames ? '' : 'segmentProviderId')
    ..aE<$2.HarnessKind>(11, _omitFieldNames ? '' : 'segmentHarnessKind',
        enumValues: $2.HarnessKind.values)
    ..aOS(12, _omitFieldNames ? '' : 'segmentAccountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StoredMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StoredMessage copyWith(void Function(StoredMessage) updates) =>
      super.copyWith((message) => updates(message as StoredMessage))
          as StoredMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StoredMessage() / StoredMessage.new instead')
  static StoredMessage create() => StoredMessage._();
  static $pb.GeneratedMessage $_createMessage() => StoredMessage._();
  @$core.override
  StoredMessage createEmptyInstance() => StoredMessage._();
  @$core.pragma('dart2js:noInline')
  static StoredMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StoredMessage>(
          StoredMessage.$_createMessage);
  static StoredMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get messageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get turnId => $_getSZ(2);
  @$pb.TagNumber(3)
  set turnId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnId() => $_clearField(3);

  @$pb.TagNumber(4)
  MessageRole get role => $_getN(3);
  @$pb.TagNumber(4)
  set role(MessageRole value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRole() => $_has(3);
  @$pb.TagNumber(4)
  void clearRole() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<ContentBlock> get blocks => $_getList(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get seq => $_getI64(5);
  @$pb.TagNumber(6)
  set seq($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSeq() => $_has(5);
  @$pb.TagNumber(6)
  void clearSeq() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get createdUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedUnixMs() => $_clearField(7);

  @$pb.TagNumber(8)
  RequestedModel get requestedModel => $_getN(7);
  @$pb.TagNumber(8)
  set requestedModel(RequestedModel value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasRequestedModel() => $_has(7);
  @$pb.TagNumber(8)
  void clearRequestedModel() => $_clearField(8);
  @$pb.TagNumber(8)
  RequestedModel ensureRequestedModel() => $_ensure(7);

  @$pb.TagNumber(9)
  $fixnum.Int64 get segmentId => $_getI64(8);
  @$pb.TagNumber(9)
  set segmentId($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSegmentId() => $_has(8);
  @$pb.TagNumber(9)
  void clearSegmentId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get segmentProviderId => $_getSZ(9);
  @$pb.TagNumber(10)
  set segmentProviderId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSegmentProviderId() => $_has(9);
  @$pb.TagNumber(10)
  void clearSegmentProviderId() => $_clearField(10);

  @$pb.TagNumber(11)
  $2.HarnessKind get segmentHarnessKind => $_getN(10);
  @$pb.TagNumber(11)
  set segmentHarnessKind($2.HarnessKind value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasSegmentHarnessKind() => $_has(10);
  @$pb.TagNumber(11)
  void clearSegmentHarnessKind() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get segmentAccountId => $_getSZ(11);
  @$pb.TagNumber(12)
  set segmentAccountId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSegmentAccountId() => $_has(11);
  @$pb.TagNumber(12)
  void clearSegmentAccountId() => $_clearField(12);
}

class PendingApproval extends $pb.GeneratedMessage {
  factory PendingApproval({
    $core.String? approvalId,
    $core.String? sessionId,
    $core.String? turnId,
    $core.String? toolCallId,
    $core.String? toolName,
    $core.String? inputJson,
    $core.String? reason,
    $core.bool? supportsRewrite,
    $fixnum.Int64? createdUnixMs,
    $core.String? originSessionId,
    $core.Iterable<$core.String>? syncProjectIds,
    $core.bool? expandsParentScope,
    $core.String? interactionKind,
    $core.Iterable<$core.String>? options,
    $core.String? placeholder,
    $core.String? prefill,
    $core.String? subagentId,
    $core.String? subagentTitle,
    $core.String? elicitationId,
    $core.String? elicitationUrl,
    $2.HarnessKind? originHarnessKind,
    $core.String? originModelId,
    $core.String? originTitle,
    $core.String? decisionContext,
    $1.ToolInvocationMeta? toolMeta,
  }) {
    final result = PendingApproval._();
    if (approvalId != null) result.approvalId = approvalId;
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (inputJson != null) result.inputJson = inputJson;
    if (reason != null) result.reason = reason;
    if (supportsRewrite != null) result.supportsRewrite = supportsRewrite;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (originSessionId != null) result.originSessionId = originSessionId;
    if (syncProjectIds != null) result.syncProjectIds.addAll(syncProjectIds);
    if (expandsParentScope != null)
      result.expandsParentScope = expandsParentScope;
    if (interactionKind != null) result.interactionKind = interactionKind;
    if (options != null) result.options.addAll(options);
    if (placeholder != null) result.placeholder = placeholder;
    if (prefill != null) result.prefill = prefill;
    if (subagentId != null) result.subagentId = subagentId;
    if (subagentTitle != null) result.subagentTitle = subagentTitle;
    if (elicitationId != null) result.elicitationId = elicitationId;
    if (elicitationUrl != null) result.elicitationUrl = elicitationUrl;
    if (originHarnessKind != null) result.originHarnessKind = originHarnessKind;
    if (originModelId != null) result.originModelId = originModelId;
    if (originTitle != null) result.originTitle = originTitle;
    if (decisionContext != null) result.decisionContext = decisionContext;
    if (toolMeta != null) result.toolMeta = toolMeta;
    return result;
  }

  PendingApproval._();

  factory PendingApproval.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PendingApproval()..mergeFromBuffer(data, registry);
  factory PendingApproval.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PendingApproval()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PendingApproval',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PendingApproval.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'approvalId')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'turnId')
    ..aOS(4, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(5, _omitFieldNames ? '' : 'toolName')
    ..aOS(6, _omitFieldNames ? '' : 'inputJson')
    ..aOS(7, _omitFieldNames ? '' : 'reason')
    ..aOB(8, _omitFieldNames ? '' : 'supportsRewrite')
    ..aInt64(9, _omitFieldNames ? '' : 'createdUnixMs')
    ..aOS(10, _omitFieldNames ? '' : 'originSessionId')
    ..pPS(11, _omitFieldNames ? '' : 'syncProjectIds')
    ..aOB(12, _omitFieldNames ? '' : 'expandsParentScope')
    ..aOS(13, _omitFieldNames ? '' : 'interactionKind')
    ..pPS(14, _omitFieldNames ? '' : 'options')
    ..aOS(15, _omitFieldNames ? '' : 'placeholder')
    ..aOS(16, _omitFieldNames ? '' : 'prefill')
    ..aOS(17, _omitFieldNames ? '' : 'subagentId')
    ..aOS(18, _omitFieldNames ? '' : 'subagentTitle')
    ..aOS(19, _omitFieldNames ? '' : 'elicitationId')
    ..aOS(20, _omitFieldNames ? '' : 'elicitationUrl')
    ..aE<$2.HarnessKind>(21, _omitFieldNames ? '' : 'originHarnessKind',
        enumValues: $2.HarnessKind.values)
    ..aOS(22, _omitFieldNames ? '' : 'originModelId')
    ..aOS(23, _omitFieldNames ? '' : 'originTitle')
    ..aOS(24, _omitFieldNames ? '' : 'decisionContext')
    ..aOM<$1.ToolInvocationMeta>(25, _omitFieldNames ? '' : 'toolMeta',
        subBuilder: $1.ToolInvocationMeta.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PendingApproval clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PendingApproval copyWith(void Function(PendingApproval) updates) =>
      super.copyWith((message) => updates(message as PendingApproval))
          as PendingApproval;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PendingApproval() / PendingApproval.new instead')
  static PendingApproval create() => PendingApproval._();
  static $pb.GeneratedMessage $_createMessage() => PendingApproval._();
  @$core.override
  PendingApproval createEmptyInstance() => PendingApproval._();
  @$core.pragma('dart2js:noInline')
  static PendingApproval getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PendingApproval>(
          PendingApproval.$_createMessage);
  static PendingApproval? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get approvalId => $_getSZ(0);
  @$pb.TagNumber(1)
  set approvalId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApprovalId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApprovalId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get turnId => $_getSZ(2);
  @$pb.TagNumber(3)
  set turnId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get toolCallId => $_getSZ(3);
  @$pb.TagNumber(4)
  set toolCallId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasToolCallId() => $_has(3);
  @$pb.TagNumber(4)
  void clearToolCallId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get toolName => $_getSZ(4);
  @$pb.TagNumber(5)
  set toolName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasToolName() => $_has(4);
  @$pb.TagNumber(5)
  void clearToolName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get inputJson => $_getSZ(5);
  @$pb.TagNumber(6)
  set inputJson($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInputJson() => $_has(5);
  @$pb.TagNumber(6)
  void clearInputJson() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get reason => $_getSZ(6);
  @$pb.TagNumber(7)
  set reason($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReason() => $_has(6);
  @$pb.TagNumber(7)
  void clearReason() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get supportsRewrite => $_getBF(7);
  @$pb.TagNumber(8)
  set supportsRewrite($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSupportsRewrite() => $_has(7);
  @$pb.TagNumber(8)
  void clearSupportsRewrite() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get createdUnixMs => $_getI64(8);
  @$pb.TagNumber(9)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedUnixMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreatedUnixMs() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get originSessionId => $_getSZ(9);
  @$pb.TagNumber(10)
  set originSessionId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasOriginSessionId() => $_has(9);
  @$pb.TagNumber(10)
  void clearOriginSessionId() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<$core.String> get syncProjectIds => $_getList(10);

  @$pb.TagNumber(12)
  $core.bool get expandsParentScope => $_getBF(11);
  @$pb.TagNumber(12)
  set expandsParentScope($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasExpandsParentScope() => $_has(11);
  @$pb.TagNumber(12)
  void clearExpandsParentScope() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get interactionKind => $_getSZ(12);
  @$pb.TagNumber(13)
  set interactionKind($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasInteractionKind() => $_has(12);
  @$pb.TagNumber(13)
  void clearInteractionKind() => $_clearField(13);

  @$pb.TagNumber(14)
  $pb.PbList<$core.String> get options => $_getList(13);

  @$pb.TagNumber(15)
  $core.String get placeholder => $_getSZ(14);
  @$pb.TagNumber(15)
  set placeholder($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasPlaceholder() => $_has(14);
  @$pb.TagNumber(15)
  void clearPlaceholder() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get prefill => $_getSZ(15);
  @$pb.TagNumber(16)
  set prefill($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasPrefill() => $_has(15);
  @$pb.TagNumber(16)
  void clearPrefill() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get subagentId => $_getSZ(16);
  @$pb.TagNumber(17)
  set subagentId($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasSubagentId() => $_has(16);
  @$pb.TagNumber(17)
  void clearSubagentId() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get subagentTitle => $_getSZ(17);
  @$pb.TagNumber(18)
  set subagentTitle($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasSubagentTitle() => $_has(17);
  @$pb.TagNumber(18)
  void clearSubagentTitle() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get elicitationId => $_getSZ(18);
  @$pb.TagNumber(19)
  set elicitationId($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasElicitationId() => $_has(18);
  @$pb.TagNumber(19)
  void clearElicitationId() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get elicitationUrl => $_getSZ(19);
  @$pb.TagNumber(20)
  set elicitationUrl($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasElicitationUrl() => $_has(19);
  @$pb.TagNumber(20)
  void clearElicitationUrl() => $_clearField(20);

  @$pb.TagNumber(21)
  $2.HarnessKind get originHarnessKind => $_getN(20);
  @$pb.TagNumber(21)
  set originHarnessKind($2.HarnessKind value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasOriginHarnessKind() => $_has(20);
  @$pb.TagNumber(21)
  void clearOriginHarnessKind() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get originModelId => $_getSZ(21);
  @$pb.TagNumber(22)
  set originModelId($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasOriginModelId() => $_has(21);
  @$pb.TagNumber(22)
  void clearOriginModelId() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.String get originTitle => $_getSZ(22);
  @$pb.TagNumber(23)
  set originTitle($core.String value) => $_setString(22, value);
  @$pb.TagNumber(23)
  $core.bool hasOriginTitle() => $_has(22);
  @$pb.TagNumber(23)
  void clearOriginTitle() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.String get decisionContext => $_getSZ(23);
  @$pb.TagNumber(24)
  set decisionContext($core.String value) => $_setString(23, value);
  @$pb.TagNumber(24)
  $core.bool hasDecisionContext() => $_has(23);
  @$pb.TagNumber(24)
  void clearDecisionContext() => $_clearField(24);

  @$pb.TagNumber(25)
  $1.ToolInvocationMeta get toolMeta => $_getN(24);
  @$pb.TagNumber(25)
  set toolMeta($1.ToolInvocationMeta value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasToolMeta() => $_has(24);
  @$pb.TagNumber(25)
  void clearToolMeta() => $_clearField(25);
  @$pb.TagNumber(25)
  $1.ToolInvocationMeta ensureToolMeta() => $_ensure(24);
}

class SessionSummary extends $pb.GeneratedMessage {
  factory SessionSummary({
    $core.String? sessionId,
    $core.String? title,
    $core.String? workspaceRoot,
    $core.String? effectiveCwd,
    $core.String? worktreePath,
    $core.String? worktreeBranch,
    $2.HarnessKind? harnessKind,
    $2.HarnessCapabilities? harnessCapabilities,
    $core.String? externalSessionId,
    $2.InstructionSnapshotMeta? instructionMeta,
    $fixnum.Int64? latestSeq,
    $core.String? activeTurnId,
    $2.TurnStatus? turnStatus,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.int? undoCount,
    $core.String? projectId,
    $core.String? projectHash,
    $core.Iterable<$3.ProjectMount>? mountedRepos,
    $core.String? parentSessionId,
    $core.int? subsessionDepth,
    $core.String? subsessionState,
    $core.String? spawnPurpose,
    $core.Iterable<$2.SessionConfigOption>? configOptions,
    $core.Iterable<SessionTagBinding>? tags,
    $fixnum.Int64? lastReadSeq,
    $core.int? pendingContextDeltaCount,
    $core.bool? pinned,
    $core.String? forkedFromSessionId,
    $core.int? redoCount,
    $fixnum.Int64? archivedUnixMs,
    $core.bool? hasArchiveSnapshot,
    ArchiveWorktreeState? archiveWorktreeState,
    $core.String? providerId,
    $2.SessionControlMode? controlMode,
    $core.String? spawnedBySessionId,
    $fixnum.Int64? controlUpdatedUnixMs,
    $fixnum.Int64? activeSegmentId,
    $core.int? segmentCount,
    $core.String? pendingContinuationId,
    ContinuationPhase? continuationState,
    $core.String? accountId,
    $core.String? accountLabel,
    $core.String? workspaceId,
    $core.bool? waitingForDecision,
    $2.SessionForegroundPhase? foregroundPhase,
    $2.SessionEditDiffSummary? editDiff,
  }) {
    final result = SessionSummary._();
    if (sessionId != null) result.sessionId = sessionId;
    if (title != null) result.title = title;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (effectiveCwd != null) result.effectiveCwd = effectiveCwd;
    if (worktreePath != null) result.worktreePath = worktreePath;
    if (worktreeBranch != null) result.worktreeBranch = worktreeBranch;
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (harnessCapabilities != null)
      result.harnessCapabilities = harnessCapabilities;
    if (externalSessionId != null) result.externalSessionId = externalSessionId;
    if (instructionMeta != null) result.instructionMeta = instructionMeta;
    if (latestSeq != null) result.latestSeq = latestSeq;
    if (activeTurnId != null) result.activeTurnId = activeTurnId;
    if (turnStatus != null) result.turnStatus = turnStatus;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (undoCount != null) result.undoCount = undoCount;
    if (projectId != null) result.projectId = projectId;
    if (projectHash != null) result.projectHash = projectHash;
    if (mountedRepos != null) result.mountedRepos.addAll(mountedRepos);
    if (parentSessionId != null) result.parentSessionId = parentSessionId;
    if (subsessionDepth != null) result.subsessionDepth = subsessionDepth;
    if (subsessionState != null) result.subsessionState = subsessionState;
    if (spawnPurpose != null) result.spawnPurpose = spawnPurpose;
    if (configOptions != null) result.configOptions.addAll(configOptions);
    if (tags != null) result.tags.addAll(tags);
    if (lastReadSeq != null) result.lastReadSeq = lastReadSeq;
    if (pendingContextDeltaCount != null)
      result.pendingContextDeltaCount = pendingContextDeltaCount;
    if (pinned != null) result.pinned = pinned;
    if (forkedFromSessionId != null)
      result.forkedFromSessionId = forkedFromSessionId;
    if (redoCount != null) result.redoCount = redoCount;
    if (archivedUnixMs != null) result.archivedUnixMs = archivedUnixMs;
    if (hasArchiveSnapshot != null)
      result.hasArchiveSnapshot = hasArchiveSnapshot;
    if (archiveWorktreeState != null)
      result.archiveWorktreeState = archiveWorktreeState;
    if (providerId != null) result.providerId = providerId;
    if (controlMode != null) result.controlMode = controlMode;
    if (spawnedBySessionId != null)
      result.spawnedBySessionId = spawnedBySessionId;
    if (controlUpdatedUnixMs != null)
      result.controlUpdatedUnixMs = controlUpdatedUnixMs;
    if (activeSegmentId != null) result.activeSegmentId = activeSegmentId;
    if (segmentCount != null) result.segmentCount = segmentCount;
    if (pendingContinuationId != null)
      result.pendingContinuationId = pendingContinuationId;
    if (continuationState != null) result.continuationState = continuationState;
    if (accountId != null) result.accountId = accountId;
    if (accountLabel != null) result.accountLabel = accountLabel;
    if (workspaceId != null) result.workspaceId = workspaceId;
    if (waitingForDecision != null)
      result.waitingForDecision = waitingForDecision;
    if (foregroundPhase != null) result.foregroundPhase = foregroundPhase;
    if (editDiff != null) result.editDiff = editDiff;
    return result;
  }

  SessionSummary._();

  factory SessionSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionSummary()..mergeFromBuffer(data, registry);
  factory SessionSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(4, _omitFieldNames ? '' : 'effectiveCwd')
    ..aOS(5, _omitFieldNames ? '' : 'worktreePath')
    ..aOS(6, _omitFieldNames ? '' : 'worktreeBranch')
    ..aE<$2.HarnessKind>(7, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $2.HarnessKind.values)
    ..aOM<$2.HarnessCapabilities>(
        8, _omitFieldNames ? '' : 'harnessCapabilities',
        subBuilder: $2.HarnessCapabilities.$_createMessage)
    ..aOS(9, _omitFieldNames ? '' : 'externalSessionId')
    ..aOM<$2.InstructionSnapshotMeta>(
        10, _omitFieldNames ? '' : 'instructionMeta',
        subBuilder: $2.InstructionSnapshotMeta.$_createMessage)
    ..a<$fixnum.Int64>(
        11, _omitFieldNames ? '' : 'latestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(12, _omitFieldNames ? '' : 'activeTurnId')
    ..aE<$2.TurnStatus>(13, _omitFieldNames ? '' : 'turnStatus',
        enumValues: $2.TurnStatus.values)
    ..aInt64(14, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(15, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aOS(16, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(17, _omitFieldNames ? '' : 'modelId')
    ..aI(18, _omitFieldNames ? '' : 'undoCount', fieldType: $pb.PbFieldType.OU3)
    ..aOS(19, _omitFieldNames ? '' : 'projectId')
    ..aOS(20, _omitFieldNames ? '' : 'projectHash')
    ..pPM<$3.ProjectMount>(21, _omitFieldNames ? '' : 'mountedRepos',
        subBuilder: $3.ProjectMount.$_createMessage)
    ..aOS(22, _omitFieldNames ? '' : 'parentSessionId')
    ..aI(23, _omitFieldNames ? '' : 'subsessionDepth',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(24, _omitFieldNames ? '' : 'subsessionState')
    ..aOS(25, _omitFieldNames ? '' : 'spawnPurpose')
    ..pPM<$2.SessionConfigOption>(26, _omitFieldNames ? '' : 'configOptions',
        subBuilder: $2.SessionConfigOption.$_createMessage)
    ..pPM<SessionTagBinding>(27, _omitFieldNames ? '' : 'tags',
        subBuilder: SessionTagBinding.$_createMessage)
    ..a<$fixnum.Int64>(
        28, _omitFieldNames ? '' : 'lastReadSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(29, _omitFieldNames ? '' : 'pendingContextDeltaCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(30, _omitFieldNames ? '' : 'pinned')
    ..aOS(31, _omitFieldNames ? '' : 'forkedFromSessionId')
    ..aI(32, _omitFieldNames ? '' : 'redoCount', fieldType: $pb.PbFieldType.OU3)
    ..aInt64(33, _omitFieldNames ? '' : 'archivedUnixMs')
    ..aOB(34, _omitFieldNames ? '' : 'hasArchiveSnapshot')
    ..aE<ArchiveWorktreeState>(
        35, _omitFieldNames ? '' : 'archiveWorktreeState',
        enumValues: ArchiveWorktreeState.values)
    ..aOS(36, _omitFieldNames ? '' : 'providerId')
    ..aE<$2.SessionControlMode>(37, _omitFieldNames ? '' : 'controlMode',
        enumValues: $2.SessionControlMode.values)
    ..aOS(38, _omitFieldNames ? '' : 'spawnedBySessionId')
    ..aInt64(39, _omitFieldNames ? '' : 'controlUpdatedUnixMs')
    ..a<$fixnum.Int64>(
        40, _omitFieldNames ? '' : 'activeSegmentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(41, _omitFieldNames ? '' : 'segmentCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(42, _omitFieldNames ? '' : 'pendingContinuationId')
    ..aE<ContinuationPhase>(43, _omitFieldNames ? '' : 'continuationState',
        enumValues: ContinuationPhase.values)
    ..aOS(44, _omitFieldNames ? '' : 'accountId')
    ..aOS(45, _omitFieldNames ? '' : 'accountLabel')
    ..aOS(46, _omitFieldNames ? '' : 'workspaceId')
    ..aOB(47, _omitFieldNames ? '' : 'waitingForDecision')
    ..aE<$2.SessionForegroundPhase>(
        48, _omitFieldNames ? '' : 'foregroundPhase',
        enumValues: $2.SessionForegroundPhase.values)
    ..aOM<$2.SessionEditDiffSummary>(49, _omitFieldNames ? '' : 'editDiff',
        subBuilder: $2.SessionEditDiffSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionSummary copyWith(void Function(SessionSummary) updates) =>
      super.copyWith((message) => updates(message as SessionSummary))
          as SessionSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionSummary() / SessionSummary.new instead')
  static SessionSummary create() => SessionSummary._();
  static $pb.GeneratedMessage $_createMessage() => SessionSummary._();
  @$core.override
  SessionSummary createEmptyInstance() => SessionSummary._();
  @$core.pragma('dart2js:noInline')
  static SessionSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionSummary>(
          SessionSummary.$_createMessage);
  static SessionSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workspaceRoot => $_getSZ(2);
  @$pb.TagNumber(3)
  set workspaceRoot($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkspaceRoot() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkspaceRoot() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get effectiveCwd => $_getSZ(3);
  @$pb.TagNumber(4)
  set effectiveCwd($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEffectiveCwd() => $_has(3);
  @$pb.TagNumber(4)
  void clearEffectiveCwd() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get worktreePath => $_getSZ(4);
  @$pb.TagNumber(5)
  set worktreePath($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWorktreePath() => $_has(4);
  @$pb.TagNumber(5)
  void clearWorktreePath() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get worktreeBranch => $_getSZ(5);
  @$pb.TagNumber(6)
  set worktreeBranch($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasWorktreeBranch() => $_has(5);
  @$pb.TagNumber(6)
  void clearWorktreeBranch() => $_clearField(6);

  @$pb.TagNumber(7)
  $2.HarnessKind get harnessKind => $_getN(6);
  @$pb.TagNumber(7)
  set harnessKind($2.HarnessKind value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasHarnessKind() => $_has(6);
  @$pb.TagNumber(7)
  void clearHarnessKind() => $_clearField(7);

  @$pb.TagNumber(8)
  $2.HarnessCapabilities get harnessCapabilities => $_getN(7);
  @$pb.TagNumber(8)
  set harnessCapabilities($2.HarnessCapabilities value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasHarnessCapabilities() => $_has(7);
  @$pb.TagNumber(8)
  void clearHarnessCapabilities() => $_clearField(8);
  @$pb.TagNumber(8)
  $2.HarnessCapabilities ensureHarnessCapabilities() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.String get externalSessionId => $_getSZ(8);
  @$pb.TagNumber(9)
  set externalSessionId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasExternalSessionId() => $_has(8);
  @$pb.TagNumber(9)
  void clearExternalSessionId() => $_clearField(9);

  @$pb.TagNumber(10)
  $2.InstructionSnapshotMeta get instructionMeta => $_getN(9);
  @$pb.TagNumber(10)
  set instructionMeta($2.InstructionSnapshotMeta value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasInstructionMeta() => $_has(9);
  @$pb.TagNumber(10)
  void clearInstructionMeta() => $_clearField(10);
  @$pb.TagNumber(10)
  $2.InstructionSnapshotMeta ensureInstructionMeta() => $_ensure(9);

  @$pb.TagNumber(11)
  $fixnum.Int64 get latestSeq => $_getI64(10);
  @$pb.TagNumber(11)
  set latestSeq($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasLatestSeq() => $_has(10);
  @$pb.TagNumber(11)
  void clearLatestSeq() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get activeTurnId => $_getSZ(11);
  @$pb.TagNumber(12)
  set activeTurnId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasActiveTurnId() => $_has(11);
  @$pb.TagNumber(12)
  void clearActiveTurnId() => $_clearField(12);

  @$pb.TagNumber(13)
  $2.TurnStatus get turnStatus => $_getN(12);
  @$pb.TagNumber(13)
  set turnStatus($2.TurnStatus value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasTurnStatus() => $_has(12);
  @$pb.TagNumber(13)
  void clearTurnStatus() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get createdUnixMs => $_getI64(13);
  @$pb.TagNumber(14)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasCreatedUnixMs() => $_has(13);
  @$pb.TagNumber(14)
  void clearCreatedUnixMs() => $_clearField(14);

  @$pb.TagNumber(15)
  $fixnum.Int64 get updatedUnixMs => $_getI64(14);
  @$pb.TagNumber(15)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(15)
  $core.bool hasUpdatedUnixMs() => $_has(14);
  @$pb.TagNumber(15)
  void clearUpdatedUnixMs() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get modelProvider => $_getSZ(15);
  @$pb.TagNumber(16)
  set modelProvider($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasModelProvider() => $_has(15);
  @$pb.TagNumber(16)
  void clearModelProvider() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get modelId => $_getSZ(16);
  @$pb.TagNumber(17)
  set modelId($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasModelId() => $_has(16);
  @$pb.TagNumber(17)
  void clearModelId() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.int get undoCount => $_getIZ(17);
  @$pb.TagNumber(18)
  set undoCount($core.int value) => $_setUnsignedInt32(17, value);
  @$pb.TagNumber(18)
  $core.bool hasUndoCount() => $_has(17);
  @$pb.TagNumber(18)
  void clearUndoCount() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get projectId => $_getSZ(18);
  @$pb.TagNumber(19)
  set projectId($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasProjectId() => $_has(18);
  @$pb.TagNumber(19)
  void clearProjectId() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get projectHash => $_getSZ(19);
  @$pb.TagNumber(20)
  set projectHash($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasProjectHash() => $_has(19);
  @$pb.TagNumber(20)
  void clearProjectHash() => $_clearField(20);

  @$pb.TagNumber(21)
  $pb.PbList<$3.ProjectMount> get mountedRepos => $_getList(20);

  @$pb.TagNumber(22)
  $core.String get parentSessionId => $_getSZ(21);
  @$pb.TagNumber(22)
  set parentSessionId($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasParentSessionId() => $_has(21);
  @$pb.TagNumber(22)
  void clearParentSessionId() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.int get subsessionDepth => $_getIZ(22);
  @$pb.TagNumber(23)
  set subsessionDepth($core.int value) => $_setUnsignedInt32(22, value);
  @$pb.TagNumber(23)
  $core.bool hasSubsessionDepth() => $_has(22);
  @$pb.TagNumber(23)
  void clearSubsessionDepth() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.String get subsessionState => $_getSZ(23);
  @$pb.TagNumber(24)
  set subsessionState($core.String value) => $_setString(23, value);
  @$pb.TagNumber(24)
  $core.bool hasSubsessionState() => $_has(23);
  @$pb.TagNumber(24)
  void clearSubsessionState() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.String get spawnPurpose => $_getSZ(24);
  @$pb.TagNumber(25)
  set spawnPurpose($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasSpawnPurpose() => $_has(24);
  @$pb.TagNumber(25)
  void clearSpawnPurpose() => $_clearField(25);

  @$pb.TagNumber(26)
  $pb.PbList<$2.SessionConfigOption> get configOptions => $_getList(25);

  @$pb.TagNumber(27)
  $pb.PbList<SessionTagBinding> get tags => $_getList(26);

  @$pb.TagNumber(28)
  $fixnum.Int64 get lastReadSeq => $_getI64(27);
  @$pb.TagNumber(28)
  set lastReadSeq($fixnum.Int64 value) => $_setInt64(27, value);
  @$pb.TagNumber(28)
  $core.bool hasLastReadSeq() => $_has(27);
  @$pb.TagNumber(28)
  void clearLastReadSeq() => $_clearField(28);

  @$pb.TagNumber(29)
  $core.int get pendingContextDeltaCount => $_getIZ(28);
  @$pb.TagNumber(29)
  set pendingContextDeltaCount($core.int value) =>
      $_setUnsignedInt32(28, value);
  @$pb.TagNumber(29)
  $core.bool hasPendingContextDeltaCount() => $_has(28);
  @$pb.TagNumber(29)
  void clearPendingContextDeltaCount() => $_clearField(29);

  @$pb.TagNumber(30)
  $core.bool get pinned => $_getBF(29);
  @$pb.TagNumber(30)
  set pinned($core.bool value) => $_setBool(29, value);
  @$pb.TagNumber(30)
  $core.bool hasPinned() => $_has(29);
  @$pb.TagNumber(30)
  void clearPinned() => $_clearField(30);

  @$pb.TagNumber(31)
  $core.String get forkedFromSessionId => $_getSZ(30);
  @$pb.TagNumber(31)
  set forkedFromSessionId($core.String value) => $_setString(30, value);
  @$pb.TagNumber(31)
  $core.bool hasForkedFromSessionId() => $_has(30);
  @$pb.TagNumber(31)
  void clearForkedFromSessionId() => $_clearField(31);

  @$pb.TagNumber(32)
  $core.int get redoCount => $_getIZ(31);
  @$pb.TagNumber(32)
  set redoCount($core.int value) => $_setUnsignedInt32(31, value);
  @$pb.TagNumber(32)
  $core.bool hasRedoCount() => $_has(31);
  @$pb.TagNumber(32)
  void clearRedoCount() => $_clearField(32);

  @$pb.TagNumber(33)
  $fixnum.Int64 get archivedUnixMs => $_getI64(32);
  @$pb.TagNumber(33)
  set archivedUnixMs($fixnum.Int64 value) => $_setInt64(32, value);
  @$pb.TagNumber(33)
  $core.bool hasArchivedUnixMs() => $_has(32);
  @$pb.TagNumber(33)
  void clearArchivedUnixMs() => $_clearField(33);

  @$pb.TagNumber(34)
  $core.bool get hasArchiveSnapshot => $_getBF(33);
  @$pb.TagNumber(34)
  set hasArchiveSnapshot($core.bool value) => $_setBool(33, value);
  @$pb.TagNumber(34)
  $core.bool hasHasArchiveSnapshot() => $_has(33);
  @$pb.TagNumber(34)
  void clearHasArchiveSnapshot() => $_clearField(34);

  @$pb.TagNumber(35)
  ArchiveWorktreeState get archiveWorktreeState => $_getN(34);
  @$pb.TagNumber(35)
  set archiveWorktreeState(ArchiveWorktreeState value) => $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasArchiveWorktreeState() => $_has(34);
  @$pb.TagNumber(35)
  void clearArchiveWorktreeState() => $_clearField(35);

  @$pb.TagNumber(36)
  $core.String get providerId => $_getSZ(35);
  @$pb.TagNumber(36)
  set providerId($core.String value) => $_setString(35, value);
  @$pb.TagNumber(36)
  $core.bool hasProviderId() => $_has(35);
  @$pb.TagNumber(36)
  void clearProviderId() => $_clearField(36);

  @$pb.TagNumber(37)
  $2.SessionControlMode get controlMode => $_getN(36);
  @$pb.TagNumber(37)
  set controlMode($2.SessionControlMode value) => $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasControlMode() => $_has(36);
  @$pb.TagNumber(37)
  void clearControlMode() => $_clearField(37);

  @$pb.TagNumber(38)
  $core.String get spawnedBySessionId => $_getSZ(37);
  @$pb.TagNumber(38)
  set spawnedBySessionId($core.String value) => $_setString(37, value);
  @$pb.TagNumber(38)
  $core.bool hasSpawnedBySessionId() => $_has(37);
  @$pb.TagNumber(38)
  void clearSpawnedBySessionId() => $_clearField(38);

  @$pb.TagNumber(39)
  $fixnum.Int64 get controlUpdatedUnixMs => $_getI64(38);
  @$pb.TagNumber(39)
  set controlUpdatedUnixMs($fixnum.Int64 value) => $_setInt64(38, value);
  @$pb.TagNumber(39)
  $core.bool hasControlUpdatedUnixMs() => $_has(38);
  @$pb.TagNumber(39)
  void clearControlUpdatedUnixMs() => $_clearField(39);

  @$pb.TagNumber(40)
  $fixnum.Int64 get activeSegmentId => $_getI64(39);
  @$pb.TagNumber(40)
  set activeSegmentId($fixnum.Int64 value) => $_setInt64(39, value);
  @$pb.TagNumber(40)
  $core.bool hasActiveSegmentId() => $_has(39);
  @$pb.TagNumber(40)
  void clearActiveSegmentId() => $_clearField(40);

  @$pb.TagNumber(41)
  $core.int get segmentCount => $_getIZ(40);
  @$pb.TagNumber(41)
  set segmentCount($core.int value) => $_setUnsignedInt32(40, value);
  @$pb.TagNumber(41)
  $core.bool hasSegmentCount() => $_has(40);
  @$pb.TagNumber(41)
  void clearSegmentCount() => $_clearField(41);

  @$pb.TagNumber(42)
  $core.String get pendingContinuationId => $_getSZ(41);
  @$pb.TagNumber(42)
  set pendingContinuationId($core.String value) => $_setString(41, value);
  @$pb.TagNumber(42)
  $core.bool hasPendingContinuationId() => $_has(41);
  @$pb.TagNumber(42)
  void clearPendingContinuationId() => $_clearField(42);

  @$pb.TagNumber(43)
  ContinuationPhase get continuationState => $_getN(42);
  @$pb.TagNumber(43)
  set continuationState(ContinuationPhase value) => $_setField(43, value);
  @$pb.TagNumber(43)
  $core.bool hasContinuationState() => $_has(42);
  @$pb.TagNumber(43)
  void clearContinuationState() => $_clearField(43);

  @$pb.TagNumber(44)
  $core.String get accountId => $_getSZ(43);
  @$pb.TagNumber(44)
  set accountId($core.String value) => $_setString(43, value);
  @$pb.TagNumber(44)
  $core.bool hasAccountId() => $_has(43);
  @$pb.TagNumber(44)
  void clearAccountId() => $_clearField(44);

  @$pb.TagNumber(45)
  $core.String get accountLabel => $_getSZ(44);
  @$pb.TagNumber(45)
  set accountLabel($core.String value) => $_setString(44, value);
  @$pb.TagNumber(45)
  $core.bool hasAccountLabel() => $_has(44);
  @$pb.TagNumber(45)
  void clearAccountLabel() => $_clearField(45);

  @$pb.TagNumber(46)
  $core.String get workspaceId => $_getSZ(45);
  @$pb.TagNumber(46)
  set workspaceId($core.String value) => $_setString(45, value);
  @$pb.TagNumber(46)
  $core.bool hasWorkspaceId() => $_has(45);
  @$pb.TagNumber(46)
  void clearWorkspaceId() => $_clearField(46);

  @$pb.TagNumber(47)
  $core.bool get waitingForDecision => $_getBF(46);
  @$pb.TagNumber(47)
  set waitingForDecision($core.bool value) => $_setBool(46, value);
  @$pb.TagNumber(47)
  $core.bool hasWaitingForDecision() => $_has(46);
  @$pb.TagNumber(47)
  void clearWaitingForDecision() => $_clearField(47);

  @$pb.TagNumber(48)
  $2.SessionForegroundPhase get foregroundPhase => $_getN(47);
  @$pb.TagNumber(48)
  set foregroundPhase($2.SessionForegroundPhase value) => $_setField(48, value);
  @$pb.TagNumber(48)
  $core.bool hasForegroundPhase() => $_has(47);
  @$pb.TagNumber(48)
  void clearForegroundPhase() => $_clearField(48);

  @$pb.TagNumber(49)
  $2.SessionEditDiffSummary get editDiff => $_getN(48);
  @$pb.TagNumber(49)
  set editDiff($2.SessionEditDiffSummary value) => $_setField(49, value);
  @$pb.TagNumber(49)
  $core.bool hasEditDiff() => $_has(48);
  @$pb.TagNumber(49)
  void clearEditDiff() => $_clearField(49);
  @$pb.TagNumber(49)
  $2.SessionEditDiffSummary ensureEditDiff() => $_ensure(48);
}

class CreateSessionRequest extends $pb.GeneratedMessage {
  factory CreateSessionRequest({
    $core.String? workspaceRoot,
    $2.HarnessKind? harnessKind,
    $core.String? title,
    $2.WorktreeMode? worktreeMode,
    $core.String? worktreeBranch,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? harnessOptions,
    $core.String? projectId,
    $core.Iterable<$core.String>? repoIds,
    $core.String? parentSessionId,
    $core.String? spawnPurpose,
    $2.SessionControlMode? initialControlMode,
    $core.String? spawnedBySessionId,
    $core.bool? handoverToUserAfterFirstTurn,
    $core.String? providerId,
    $core.bool? titleIsPreview,
    $core.String? accountId,
    $core.String? workspaceId,
    $core.bool? deferHarnessOpen,
    $core.Iterable<$core.String>? initialTagIds,
  }) {
    final result = CreateSessionRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (title != null) result.title = title;
    if (worktreeMode != null) result.worktreeMode = worktreeMode;
    if (worktreeBranch != null) result.worktreeBranch = worktreeBranch;
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (harnessOptions != null)
      result.harnessOptions.addEntries(harnessOptions);
    if (projectId != null) result.projectId = projectId;
    if (repoIds != null) result.repoIds.addAll(repoIds);
    if (parentSessionId != null) result.parentSessionId = parentSessionId;
    if (spawnPurpose != null) result.spawnPurpose = spawnPurpose;
    if (initialControlMode != null)
      result.initialControlMode = initialControlMode;
    if (spawnedBySessionId != null)
      result.spawnedBySessionId = spawnedBySessionId;
    if (handoverToUserAfterFirstTurn != null)
      result.handoverToUserAfterFirstTurn = handoverToUserAfterFirstTurn;
    if (providerId != null) result.providerId = providerId;
    if (titleIsPreview != null) result.titleIsPreview = titleIsPreview;
    if (accountId != null) result.accountId = accountId;
    if (workspaceId != null) result.workspaceId = workspaceId;
    if (deferHarnessOpen != null) result.deferHarnessOpen = deferHarnessOpen;
    if (initialTagIds != null) result.initialTagIds.addAll(initialTagIds);
    return result;
  }

  CreateSessionRequest._();

  factory CreateSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSessionRequest()..mergeFromBuffer(data, registry);
  factory CreateSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateSessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<$2.HarnessKind>(2, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $2.HarnessKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aE<$2.WorktreeMode>(4, _omitFieldNames ? '' : 'worktreeMode',
        enumValues: $2.WorktreeMode.values)
    ..aOS(5, _omitFieldNames ? '' : 'worktreeBranch')
    ..aOS(6, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(7, _omitFieldNames ? '' : 'modelId')
    ..m<$core.String, $core.String>(8, _omitFieldNames ? '' : 'harnessOptions',
        entryClassName: 'CreateSessionRequest.HarnessOptionsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOS(9, _omitFieldNames ? '' : 'projectId')
    ..pPS(10, _omitFieldNames ? '' : 'repoIds')
    ..aOS(11, _omitFieldNames ? '' : 'parentSessionId')
    ..aOS(12, _omitFieldNames ? '' : 'spawnPurpose')
    ..aE<$2.SessionControlMode>(13, _omitFieldNames ? '' : 'initialControlMode',
        enumValues: $2.SessionControlMode.values)
    ..aOS(14, _omitFieldNames ? '' : 'spawnedBySessionId')
    ..aOB(15, _omitFieldNames ? '' : 'handoverToUserAfterFirstTurn')
    ..aOS(16, _omitFieldNames ? '' : 'providerId')
    ..aOB(17, _omitFieldNames ? '' : 'titleIsPreview')
    ..aOS(18, _omitFieldNames ? '' : 'accountId')
    ..aOS(19, _omitFieldNames ? '' : 'workspaceId')
    ..aOB(20, _omitFieldNames ? '' : 'deferHarnessOpen')
    ..pPS(21, _omitFieldNames ? '' : 'initialTagIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSessionRequest copyWith(void Function(CreateSessionRequest) updates) =>
      super.copyWith((message) => updates(message as CreateSessionRequest))
          as CreateSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateSessionRequest() / CreateSessionRequest.new instead')
  static CreateSessionRequest create() => CreateSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateSessionRequest._();
  @$core.override
  CreateSessionRequest createEmptyInstance() => CreateSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateSessionRequest>(
          CreateSessionRequest.$_createMessage);
  static CreateSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.HarnessKind get harnessKind => $_getN(1);
  @$pb.TagNumber(2)
  set harnessKind($2.HarnessKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHarnessKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearHarnessKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $2.WorktreeMode get worktreeMode => $_getN(3);
  @$pb.TagNumber(4)
  set worktreeMode($2.WorktreeMode value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasWorktreeMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearWorktreeMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get worktreeBranch => $_getSZ(4);
  @$pb.TagNumber(5)
  set worktreeBranch($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWorktreeBranch() => $_has(4);
  @$pb.TagNumber(5)
  void clearWorktreeBranch() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get modelProvider => $_getSZ(5);
  @$pb.TagNumber(6)
  set modelProvider($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasModelProvider() => $_has(5);
  @$pb.TagNumber(6)
  void clearModelProvider() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get modelId => $_getSZ(6);
  @$pb.TagNumber(7)
  set modelId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasModelId() => $_has(6);
  @$pb.TagNumber(7)
  void clearModelId() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbMap<$core.String, $core.String> get harnessOptions => $_getMap(7);

  @$pb.TagNumber(9)
  $core.String get projectId => $_getSZ(8);
  @$pb.TagNumber(9)
  set projectId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasProjectId() => $_has(8);
  @$pb.TagNumber(9)
  void clearProjectId() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get repoIds => $_getList(9);

  @$pb.TagNumber(11)
  $core.String get parentSessionId => $_getSZ(10);
  @$pb.TagNumber(11)
  set parentSessionId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasParentSessionId() => $_has(10);
  @$pb.TagNumber(11)
  void clearParentSessionId() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get spawnPurpose => $_getSZ(11);
  @$pb.TagNumber(12)
  set spawnPurpose($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSpawnPurpose() => $_has(11);
  @$pb.TagNumber(12)
  void clearSpawnPurpose() => $_clearField(12);

  @$pb.TagNumber(13)
  $2.SessionControlMode get initialControlMode => $_getN(12);
  @$pb.TagNumber(13)
  set initialControlMode($2.SessionControlMode value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasInitialControlMode() => $_has(12);
  @$pb.TagNumber(13)
  void clearInitialControlMode() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get spawnedBySessionId => $_getSZ(13);
  @$pb.TagNumber(14)
  set spawnedBySessionId($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasSpawnedBySessionId() => $_has(13);
  @$pb.TagNumber(14)
  void clearSpawnedBySessionId() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get handoverToUserAfterFirstTurn => $_getBF(14);
  @$pb.TagNumber(15)
  set handoverToUserAfterFirstTurn($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasHandoverToUserAfterFirstTurn() => $_has(14);
  @$pb.TagNumber(15)
  void clearHandoverToUserAfterFirstTurn() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get providerId => $_getSZ(15);
  @$pb.TagNumber(16)
  set providerId($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasProviderId() => $_has(15);
  @$pb.TagNumber(16)
  void clearProviderId() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.bool get titleIsPreview => $_getBF(16);
  @$pb.TagNumber(17)
  set titleIsPreview($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(17)
  $core.bool hasTitleIsPreview() => $_has(16);
  @$pb.TagNumber(17)
  void clearTitleIsPreview() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get accountId => $_getSZ(17);
  @$pb.TagNumber(18)
  set accountId($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasAccountId() => $_has(17);
  @$pb.TagNumber(18)
  void clearAccountId() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get workspaceId => $_getSZ(18);
  @$pb.TagNumber(19)
  set workspaceId($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasWorkspaceId() => $_has(18);
  @$pb.TagNumber(19)
  void clearWorkspaceId() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.bool get deferHarnessOpen => $_getBF(19);
  @$pb.TagNumber(20)
  set deferHarnessOpen($core.bool value) => $_setBool(19, value);
  @$pb.TagNumber(20)
  $core.bool hasDeferHarnessOpen() => $_has(19);
  @$pb.TagNumber(20)
  void clearDeferHarnessOpen() => $_clearField(20);

  @$pb.TagNumber(21)
  $pb.PbList<$core.String> get initialTagIds => $_getList(20);
}

class CreateSessionResponse extends $pb.GeneratedMessage {
  factory CreateSessionResponse({
    SessionSummary? session,
  }) {
    final result = CreateSessionResponse._();
    if (session != null) result.session = session;
    return result;
  }

  CreateSessionResponse._();

  factory CreateSessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSessionResponse()..mergeFromBuffer(data, registry);
  factory CreateSessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateSessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateSessionResponse.$_createMessage)
    ..aOM<SessionSummary>(1, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSessionResponse copyWith(
          void Function(CreateSessionResponse) updates) =>
      super.copyWith((message) => updates(message as CreateSessionResponse))
          as CreateSessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateSessionResponse() / CreateSessionResponse.new instead')
  static CreateSessionResponse create() => CreateSessionResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateSessionResponse._();
  @$core.override
  CreateSessionResponse createEmptyInstance() => CreateSessionResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateSessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateSessionResponse>(
          CreateSessionResponse.$_createMessage);
  static CreateSessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionSummary get session => $_getN(0);
  @$pb.TagNumber(1)
  set session(SessionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionSummary ensureSession() => $_ensure(0);
}

class BootstrapStepEvent extends $pb.GeneratedMessage {
  factory BootstrapStepEvent({
    $core.String? phase,
    BootstrapStepStatus? status,
    $core.String? target,
    $core.String? detail,
    $fixnum.Int64? durationMs,
    $core.String? errorMessage,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = BootstrapStepEvent._();
    if (phase != null) result.phase = phase;
    if (status != null) result.status = status;
    if (target != null) result.target = target;
    if (detail != null) result.detail = detail;
    if (durationMs != null) result.durationMs = durationMs;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    return result;
  }

  BootstrapStepEvent._();

  factory BootstrapStepEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BootstrapStepEvent()..mergeFromBuffer(data, registry);
  factory BootstrapStepEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BootstrapStepEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BootstrapStepEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BootstrapStepEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'phase')
    ..aE<BootstrapStepStatus>(2, _omitFieldNames ? '' : 'status',
        enumValues: BootstrapStepStatus.values)
    ..aOS(3, _omitFieldNames ? '' : 'target')
    ..aOS(4, _omitFieldNames ? '' : 'detail')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'durationMs', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(6, _omitFieldNames ? '' : 'errorMessage')
    ..aOS(7, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(8, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'BootstrapStepEvent.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BootstrapStepEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BootstrapStepEvent copyWith(void Function(BootstrapStepEvent) updates) =>
      super.copyWith((message) => updates(message as BootstrapStepEvent))
          as BootstrapStepEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BootstrapStepEvent() / BootstrapStepEvent.new instead')
  static BootstrapStepEvent create() => BootstrapStepEvent._();
  static $pb.GeneratedMessage $_createMessage() => BootstrapStepEvent._();
  @$core.override
  BootstrapStepEvent createEmptyInstance() => BootstrapStepEvent._();
  @$core.pragma('dart2js:noInline')
  static BootstrapStepEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BootstrapStepEvent>(
          BootstrapStepEvent.$_createMessage);
  static BootstrapStepEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get phase => $_getSZ(0);
  @$pb.TagNumber(1)
  set phase($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPhase() => $_has(0);
  @$pb.TagNumber(1)
  void clearPhase() => $_clearField(1);

  @$pb.TagNumber(2)
  BootstrapStepStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(BootstrapStepStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get target => $_getSZ(2);
  @$pb.TagNumber(3)
  set target($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTarget() => $_has(2);
  @$pb.TagNumber(3)
  void clearTarget() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get detail => $_getSZ(3);
  @$pb.TagNumber(4)
  set detail($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDetail() => $_has(3);
  @$pb.TagNumber(4)
  void clearDetail() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get durationMs => $_getI64(4);
  @$pb.TagNumber(5)
  set durationMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDurationMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearDurationMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get errorMessage => $_getSZ(5);
  @$pb.TagNumber(6)
  set errorMessage($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasErrorMessage() => $_has(5);
  @$pb.TagNumber(6)
  void clearErrorMessage() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get errorReason => $_getSZ(6);
  @$pb.TagNumber(7)
  set errorReason($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasErrorReason() => $_has(6);
  @$pb.TagNumber(7)
  void clearErrorReason() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbMap<$core.String, $core.String> get errorMetadata => $_getMap(7);
}

class BootstrapAuthRequiredEvent extends $pb.GeneratedMessage {
  factory BootstrapAuthRequiredEvent({
    $core.String? providerId,
    $core.String? providerName,
    $core.String? reason,
    $core.String? authUrl,
    $core.String? failedPhase,
    $core.Iterable<$2.HarnessAuthMethod>? authMethods,
    $core.String? accountId,
    $core.String? accountLabel,
  }) {
    final result = BootstrapAuthRequiredEvent._();
    if (providerId != null) result.providerId = providerId;
    if (providerName != null) result.providerName = providerName;
    if (reason != null) result.reason = reason;
    if (authUrl != null) result.authUrl = authUrl;
    if (failedPhase != null) result.failedPhase = failedPhase;
    if (authMethods != null) result.authMethods.addAll(authMethods);
    if (accountId != null) result.accountId = accountId;
    if (accountLabel != null) result.accountLabel = accountLabel;
    return result;
  }

  BootstrapAuthRequiredEvent._();

  factory BootstrapAuthRequiredEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BootstrapAuthRequiredEvent()..mergeFromBuffer(data, registry);
  factory BootstrapAuthRequiredEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BootstrapAuthRequiredEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BootstrapAuthRequiredEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BootstrapAuthRequiredEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'providerName')
    ..aOS(3, _omitFieldNames ? '' : 'reason')
    ..aOS(4, _omitFieldNames ? '' : 'authUrl')
    ..aOS(5, _omitFieldNames ? '' : 'failedPhase')
    ..pPM<$2.HarnessAuthMethod>(6, _omitFieldNames ? '' : 'authMethods',
        subBuilder: $2.HarnessAuthMethod.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'accountId')
    ..aOS(8, _omitFieldNames ? '' : 'accountLabel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BootstrapAuthRequiredEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BootstrapAuthRequiredEvent copyWith(
          void Function(BootstrapAuthRequiredEvent) updates) =>
      super.copyWith(
              (message) => updates(message as BootstrapAuthRequiredEvent))
          as BootstrapAuthRequiredEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BootstrapAuthRequiredEvent() / BootstrapAuthRequiredEvent.new instead')
  static BootstrapAuthRequiredEvent create() => BootstrapAuthRequiredEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      BootstrapAuthRequiredEvent._();
  @$core.override
  BootstrapAuthRequiredEvent createEmptyInstance() =>
      BootstrapAuthRequiredEvent._();
  @$core.pragma('dart2js:noInline')
  static BootstrapAuthRequiredEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BootstrapAuthRequiredEvent>(
          BootstrapAuthRequiredEvent.$_createMessage);
  static BootstrapAuthRequiredEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get providerName => $_getSZ(1);
  @$pb.TagNumber(2)
  set providerName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProviderName() => $_has(1);
  @$pb.TagNumber(2)
  void clearProviderName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get reason => $_getSZ(2);
  @$pb.TagNumber(3)
  set reason($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearReason() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get authUrl => $_getSZ(3);
  @$pb.TagNumber(4)
  set authUrl($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthUrl() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthUrl() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get failedPhase => $_getSZ(4);
  @$pb.TagNumber(5)
  set failedPhase($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFailedPhase() => $_has(4);
  @$pb.TagNumber(5)
  void clearFailedPhase() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$2.HarnessAuthMethod> get authMethods => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get accountId => $_getSZ(6);
  @$pb.TagNumber(7)
  set accountId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAccountId() => $_has(6);
  @$pb.TagNumber(7)
  void clearAccountId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get accountLabel => $_getSZ(7);
  @$pb.TagNumber(8)
  set accountLabel($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAccountLabel() => $_has(7);
  @$pb.TagNumber(8)
  void clearAccountLabel() => $_clearField(8);
}

class BootstrapReadyEvent extends $pb.GeneratedMessage {
  factory BootstrapReadyEvent({
    SessionSummary? session,
  }) {
    final result = BootstrapReadyEvent._();
    if (session != null) result.session = session;
    return result;
  }

  BootstrapReadyEvent._();

  factory BootstrapReadyEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BootstrapReadyEvent()..mergeFromBuffer(data, registry);
  factory BootstrapReadyEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BootstrapReadyEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BootstrapReadyEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BootstrapReadyEvent.$_createMessage)
    ..aOM<SessionSummary>(1, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BootstrapReadyEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BootstrapReadyEvent copyWith(void Function(BootstrapReadyEvent) updates) =>
      super.copyWith((message) => updates(message as BootstrapReadyEvent))
          as BootstrapReadyEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use BootstrapReadyEvent() / BootstrapReadyEvent.new instead')
  static BootstrapReadyEvent create() => BootstrapReadyEvent._();
  static $pb.GeneratedMessage $_createMessage() => BootstrapReadyEvent._();
  @$core.override
  BootstrapReadyEvent createEmptyInstance() => BootstrapReadyEvent._();
  @$core.pragma('dart2js:noInline')
  static BootstrapReadyEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BootstrapReadyEvent>(
          BootstrapReadyEvent.$_createMessage);
  static BootstrapReadyEvent? _defaultInstance;

  @$pb.TagNumber(1)
  SessionSummary get session => $_getN(0);
  @$pb.TagNumber(1)
  set session(SessionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionSummary ensureSession() => $_ensure(0);
}

enum CreateSessionStreamFrame_Event { step, authRequired, ready, notSet }

class CreateSessionStreamFrame extends $pb.GeneratedMessage {
  factory CreateSessionStreamFrame({
    BootstrapStepEvent? step,
    BootstrapAuthRequiredEvent? authRequired,
    BootstrapReadyEvent? ready,
  }) {
    final result = CreateSessionStreamFrame._();
    if (step != null) result.step = step;
    if (authRequired != null) result.authRequired = authRequired;
    if (ready != null) result.ready = ready;
    return result;
  }

  CreateSessionStreamFrame._();

  factory CreateSessionStreamFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSessionStreamFrame()..mergeFromBuffer(data, registry);
  factory CreateSessionStreamFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSessionStreamFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, CreateSessionStreamFrame_Event>
      _CreateSessionStreamFrame_EventByTag = {
    10: CreateSessionStreamFrame_Event.step,
    11: CreateSessionStreamFrame_Event.authRequired,
    12: CreateSessionStreamFrame_Event.ready,
    0: CreateSessionStreamFrame_Event.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateSessionStreamFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateSessionStreamFrame.$_createMessage)
    ..oo(0, [10, 11, 12])
    ..aOM<BootstrapStepEvent>(10, _omitFieldNames ? '' : 'step',
        subBuilder: BootstrapStepEvent.$_createMessage)
    ..aOM<BootstrapAuthRequiredEvent>(11, _omitFieldNames ? '' : 'authRequired',
        subBuilder: BootstrapAuthRequiredEvent.$_createMessage)
    ..aOM<BootstrapReadyEvent>(12, _omitFieldNames ? '' : 'ready',
        subBuilder: BootstrapReadyEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSessionStreamFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSessionStreamFrame copyWith(
          void Function(CreateSessionStreamFrame) updates) =>
      super.copyWith((message) => updates(message as CreateSessionStreamFrame))
          as CreateSessionStreamFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateSessionStreamFrame() / CreateSessionStreamFrame.new instead')
  static CreateSessionStreamFrame create() => CreateSessionStreamFrame._();
  static $pb.GeneratedMessage $_createMessage() => CreateSessionStreamFrame._();
  @$core.override
  CreateSessionStreamFrame createEmptyInstance() =>
      CreateSessionStreamFrame._();
  @$core.pragma('dart2js:noInline')
  static CreateSessionStreamFrame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateSessionStreamFrame>(
          CreateSessionStreamFrame.$_createMessage);
  static CreateSessionStreamFrame? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  CreateSessionStreamFrame_Event whichEvent() =>
      _CreateSessionStreamFrame_EventByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  void clearEvent() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(10)
  BootstrapStepEvent get step => $_getN(0);
  @$pb.TagNumber(10)
  set step(BootstrapStepEvent value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasStep() => $_has(0);
  @$pb.TagNumber(10)
  void clearStep() => $_clearField(10);
  @$pb.TagNumber(10)
  BootstrapStepEvent ensureStep() => $_ensure(0);

  @$pb.TagNumber(11)
  BootstrapAuthRequiredEvent get authRequired => $_getN(1);
  @$pb.TagNumber(11)
  set authRequired(BootstrapAuthRequiredEvent value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasAuthRequired() => $_has(1);
  @$pb.TagNumber(11)
  void clearAuthRequired() => $_clearField(11);
  @$pb.TagNumber(11)
  BootstrapAuthRequiredEvent ensureAuthRequired() => $_ensure(1);

  @$pb.TagNumber(12)
  BootstrapReadyEvent get ready => $_getN(2);
  @$pb.TagNumber(12)
  set ready(BootstrapReadyEvent value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasReady() => $_has(2);
  @$pb.TagNumber(12)
  void clearReady() => $_clearField(12);
  @$pb.TagNumber(12)
  BootstrapReadyEvent ensureReady() => $_ensure(2);
}

class ListSessionsRequest extends $pb.GeneratedMessage {
  factory ListSessionsRequest({
    $core.String? workspaceRoot,
    $core.int? limit,
    $core.int? offset,
    $core.String? projectId,
    $core.String? parentSessionId,
    $core.bool? includeSubsessions,
    SessionArchiveFilter? archiveFilter,
    $core.String? query,
  }) {
    final result = ListSessionsRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (limit != null) result.limit = limit;
    if (offset != null) result.offset = offset;
    if (projectId != null) result.projectId = projectId;
    if (parentSessionId != null) result.parentSessionId = parentSessionId;
    if (includeSubsessions != null)
      result.includeSubsessions = includeSubsessions;
    if (archiveFilter != null) result.archiveFilter = archiveFilter;
    if (query != null) result.query = query;
    return result;
  }

  ListSessionsRequest._();

  factory ListSessionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionsRequest()..mergeFromBuffer(data, registry);
  factory ListSessionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSessionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListSessionsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aI(2, _omitFieldNames ? '' : 'limit', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'offset', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'projectId')
    ..aOS(5, _omitFieldNames ? '' : 'parentSessionId')
    ..aOB(6, _omitFieldNames ? '' : 'includeSubsessions')
    ..aE<SessionArchiveFilter>(7, _omitFieldNames ? '' : 'archiveFilter',
        enumValues: SessionArchiveFilter.values)
    ..aOS(8, _omitFieldNames ? '' : 'query')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionsRequest copyWith(void Function(ListSessionsRequest) updates) =>
      super.copyWith((message) => updates(message as ListSessionsRequest))
          as ListSessionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ListSessionsRequest() / ListSessionsRequest.new instead')
  static ListSessionsRequest create() => ListSessionsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListSessionsRequest._();
  @$core.override
  ListSessionsRequest createEmptyInstance() => ListSessionsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListSessionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSessionsRequest>(
          ListSessionsRequest.$_createMessage);
  static ListSessionsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get limit => $_getIZ(1);
  @$pb.TagNumber(2)
  set limit($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get offset => $_getIZ(2);
  @$pb.TagNumber(3)
  set offset($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOffset() => $_has(2);
  @$pb.TagNumber(3)
  void clearOffset() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get projectId => $_getSZ(3);
  @$pb.TagNumber(4)
  set projectId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProjectId() => $_has(3);
  @$pb.TagNumber(4)
  void clearProjectId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get parentSessionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set parentSessionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasParentSessionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearParentSessionId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get includeSubsessions => $_getBF(5);
  @$pb.TagNumber(6)
  set includeSubsessions($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIncludeSubsessions() => $_has(5);
  @$pb.TagNumber(6)
  void clearIncludeSubsessions() => $_clearField(6);

  @$pb.TagNumber(7)
  SessionArchiveFilter get archiveFilter => $_getN(6);
  @$pb.TagNumber(7)
  set archiveFilter(SessionArchiveFilter value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasArchiveFilter() => $_has(6);
  @$pb.TagNumber(7)
  void clearArchiveFilter() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get query => $_getSZ(7);
  @$pb.TagNumber(8)
  set query($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasQuery() => $_has(7);
  @$pb.TagNumber(8)
  void clearQuery() => $_clearField(8);
}

class ListSessionsResponse extends $pb.GeneratedMessage {
  factory ListSessionsResponse({
    $core.Iterable<SessionSummary>? sessions,
    $core.int? total,
    $core.bool? archiveSupported,
  }) {
    final result = ListSessionsResponse._();
    if (sessions != null) result.sessions.addAll(sessions);
    if (total != null) result.total = total;
    if (archiveSupported != null) result.archiveSupported = archiveSupported;
    return result;
  }

  ListSessionsResponse._();

  factory ListSessionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionsResponse()..mergeFromBuffer(data, registry);
  factory ListSessionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSessionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListSessionsResponse.$_createMessage)
    ..pPM<SessionSummary>(1, _omitFieldNames ? '' : 'sessions',
        subBuilder: SessionSummary.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'total', fieldType: $pb.PbFieldType.OU3)
    ..aOB(3, _omitFieldNames ? '' : 'archiveSupported')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionsResponse copyWith(void Function(ListSessionsResponse) updates) =>
      super.copyWith((message) => updates(message as ListSessionsResponse))
          as ListSessionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListSessionsResponse() / ListSessionsResponse.new instead')
  static ListSessionsResponse create() => ListSessionsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListSessionsResponse._();
  @$core.override
  ListSessionsResponse createEmptyInstance() => ListSessionsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListSessionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSessionsResponse>(
          ListSessionsResponse.$_createMessage);
  static ListSessionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SessionSummary> get sessions => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get total => $_getIZ(1);
  @$pb.TagNumber(2)
  set total($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotal() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotal() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get archiveSupported => $_getBF(2);
  @$pb.TagNumber(3)
  set archiveSupported($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasArchiveSupported() => $_has(2);
  @$pb.TagNumber(3)
  void clearArchiveSupported() => $_clearField(3);
}

class GetSessionSnapshotRequest extends $pb.GeneratedMessage {
  factory GetSessionSnapshotRequest({
    $core.String? sessionId,
    $core.int? recentEventLimit,
    $core.int? recentMessageLimit,
  }) {
    final result = GetSessionSnapshotRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (recentEventLimit != null) result.recentEventLimit = recentEventLimit;
    if (recentMessageLimit != null)
      result.recentMessageLimit = recentMessageLimit;
    return result;
  }

  GetSessionSnapshotRequest._();

  factory GetSessionSnapshotRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionSnapshotRequest()..mergeFromBuffer(data, registry);
  factory GetSessionSnapshotRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionSnapshotRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSessionSnapshotRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetSessionSnapshotRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aI(2, _omitFieldNames ? '' : 'recentEventLimit',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'recentMessageLimit',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionSnapshotRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionSnapshotRequest copyWith(
          void Function(GetSessionSnapshotRequest) updates) =>
      super.copyWith((message) => updates(message as GetSessionSnapshotRequest))
          as GetSessionSnapshotRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSessionSnapshotRequest() / GetSessionSnapshotRequest.new instead')
  static GetSessionSnapshotRequest create() => GetSessionSnapshotRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSessionSnapshotRequest._();
  @$core.override
  GetSessionSnapshotRequest createEmptyInstance() =>
      GetSessionSnapshotRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSessionSnapshotRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSessionSnapshotRequest>(
          GetSessionSnapshotRequest.$_createMessage);
  static GetSessionSnapshotRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get recentEventLimit => $_getIZ(1);
  @$pb.TagNumber(2)
  set recentEventLimit($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRecentEventLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearRecentEventLimit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get recentMessageLimit => $_getIZ(2);
  @$pb.TagNumber(3)
  set recentMessageLimit($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRecentMessageLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearRecentMessageLimit() => $_clearField(3);
}

class GetSessionSnapshotResponse extends $pb.GeneratedMessage {
  factory GetSessionSnapshotResponse({
    SessionSummary? session,
    $fixnum.Int64? latestSeq,
    $core.Iterable<StoredMessage>? messages,
    $core.Iterable<PendingApproval>? pendingApprovals,
    $core.Iterable<SessionServerFrame>? recentEvents,
    $core.bool? hasMoreMessages,
    $fixnum.Int64? oldestMessageSeq,
    $core.Iterable<ExternalSubagentSnapshot>? externalSubagents,
    $core.Iterable<$2.SlashCommandInfo>? availableCommands,
    SessionRecap? recap,
    QueueUpdatedEvent? deliveryQueue,
    $core.Iterable<ContinuationMarker>? continuationMarkers,
    ContinuationOperation? activeContinuation,
    $core.Iterable<ApprovalExecution>? approvalExecutions,
    SessionRuntimeState? runtimeState,
    ComposerDraft? composerDraft,
    SessionRightSideState? rightSideState,
    SessionRecapStatus? recapStatus,
    $core.Iterable<SessionPlanSnapshot>? plans,
    $core.Iterable<$4.BackgroundTaskSummary>? sessionTasks,
    ContextWindowMetrics? latestContextWindow,
  }) {
    final result = GetSessionSnapshotResponse._();
    if (session != null) result.session = session;
    if (latestSeq != null) result.latestSeq = latestSeq;
    if (messages != null) result.messages.addAll(messages);
    if (pendingApprovals != null)
      result.pendingApprovals.addAll(pendingApprovals);
    if (recentEvents != null) result.recentEvents.addAll(recentEvents);
    if (hasMoreMessages != null) result.hasMoreMessages = hasMoreMessages;
    if (oldestMessageSeq != null) result.oldestMessageSeq = oldestMessageSeq;
    if (externalSubagents != null)
      result.externalSubagents.addAll(externalSubagents);
    if (availableCommands != null)
      result.availableCommands.addAll(availableCommands);
    if (recap != null) result.recap = recap;
    if (deliveryQueue != null) result.deliveryQueue = deliveryQueue;
    if (continuationMarkers != null)
      result.continuationMarkers.addAll(continuationMarkers);
    if (activeContinuation != null)
      result.activeContinuation = activeContinuation;
    if (approvalExecutions != null)
      result.approvalExecutions.addAll(approvalExecutions);
    if (runtimeState != null) result.runtimeState = runtimeState;
    if (composerDraft != null) result.composerDraft = composerDraft;
    if (rightSideState != null) result.rightSideState = rightSideState;
    if (recapStatus != null) result.recapStatus = recapStatus;
    if (plans != null) result.plans.addAll(plans);
    if (sessionTasks != null) result.sessionTasks.addAll(sessionTasks);
    if (latestContextWindow != null)
      result.latestContextWindow = latestContextWindow;
    return result;
  }

  GetSessionSnapshotResponse._();

  factory GetSessionSnapshotResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionSnapshotResponse()..mergeFromBuffer(data, registry);
  factory GetSessionSnapshotResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionSnapshotResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSessionSnapshotResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetSessionSnapshotResponse.$_createMessage)
    ..aOM<SessionSummary>(1, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'latestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPM<StoredMessage>(3, _omitFieldNames ? '' : 'messages',
        subBuilder: StoredMessage.$_createMessage)
    ..pPM<PendingApproval>(4, _omitFieldNames ? '' : 'pendingApprovals',
        subBuilder: PendingApproval.$_createMessage)
    ..pPM<SessionServerFrame>(5, _omitFieldNames ? '' : 'recentEvents',
        subBuilder: SessionServerFrame.$_createMessage)
    ..aOB(6, _omitFieldNames ? '' : 'hasMoreMessages')
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'oldestMessageSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPM<ExternalSubagentSnapshot>(
        8, _omitFieldNames ? '' : 'externalSubagents',
        subBuilder: ExternalSubagentSnapshot.$_createMessage)
    ..pPM<$2.SlashCommandInfo>(9, _omitFieldNames ? '' : 'availableCommands',
        subBuilder: $2.SlashCommandInfo.$_createMessage)
    ..aOM<SessionRecap>(10, _omitFieldNames ? '' : 'recap',
        subBuilder: SessionRecap.$_createMessage)
    ..aOM<QueueUpdatedEvent>(11, _omitFieldNames ? '' : 'deliveryQueue',
        subBuilder: QueueUpdatedEvent.$_createMessage)
    ..pPM<ContinuationMarker>(12, _omitFieldNames ? '' : 'continuationMarkers',
        subBuilder: ContinuationMarker.$_createMessage)
    ..aOM<ContinuationOperation>(
        13, _omitFieldNames ? '' : 'activeContinuation',
        subBuilder: ContinuationOperation.$_createMessage)
    ..pPM<ApprovalExecution>(14, _omitFieldNames ? '' : 'approvalExecutions',
        subBuilder: ApprovalExecution.$_createMessage)
    ..aOM<SessionRuntimeState>(15, _omitFieldNames ? '' : 'runtimeState',
        subBuilder: SessionRuntimeState.$_createMessage)
    ..aOM<ComposerDraft>(16, _omitFieldNames ? '' : 'composerDraft',
        subBuilder: ComposerDraft.$_createMessage)
    ..aOM<SessionRightSideState>(17, _omitFieldNames ? '' : 'rightSideState',
        subBuilder: SessionRightSideState.$_createMessage)
    ..aOM<SessionRecapStatus>(18, _omitFieldNames ? '' : 'recapStatus',
        subBuilder: SessionRecapStatus.$_createMessage)
    ..pPM<SessionPlanSnapshot>(19, _omitFieldNames ? '' : 'plans',
        subBuilder: SessionPlanSnapshot.$_createMessage)
    ..pPM<$4.BackgroundTaskSummary>(20, _omitFieldNames ? '' : 'sessionTasks',
        subBuilder: $4.BackgroundTaskSummary.$_createMessage)
    ..aOM<ContextWindowMetrics>(
        21, _omitFieldNames ? '' : 'latestContextWindow',
        subBuilder: ContextWindowMetrics.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionSnapshotResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionSnapshotResponse copyWith(
          void Function(GetSessionSnapshotResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetSessionSnapshotResponse))
          as GetSessionSnapshotResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSessionSnapshotResponse() / GetSessionSnapshotResponse.new instead')
  static GetSessionSnapshotResponse create() => GetSessionSnapshotResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSessionSnapshotResponse._();
  @$core.override
  GetSessionSnapshotResponse createEmptyInstance() =>
      GetSessionSnapshotResponse._();
  @$core.pragma('dart2js:noInline')
  static GetSessionSnapshotResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSessionSnapshotResponse>(
          GetSessionSnapshotResponse.$_createMessage);
  static GetSessionSnapshotResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionSummary get session => $_getN(0);
  @$pb.TagNumber(1)
  set session(SessionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionSummary ensureSession() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get latestSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set latestSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatestSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatestSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<StoredMessage> get messages => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<PendingApproval> get pendingApprovals => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<SessionServerFrame> get recentEvents => $_getList(4);

  @$pb.TagNumber(6)
  $core.bool get hasMoreMessages => $_getBF(5);
  @$pb.TagNumber(6)
  set hasMoreMessages($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHasMoreMessages() => $_has(5);
  @$pb.TagNumber(6)
  void clearHasMoreMessages() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get oldestMessageSeq => $_getI64(6);
  @$pb.TagNumber(7)
  set oldestMessageSeq($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOldestMessageSeq() => $_has(6);
  @$pb.TagNumber(7)
  void clearOldestMessageSeq() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<ExternalSubagentSnapshot> get externalSubagents => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<$2.SlashCommandInfo> get availableCommands => $_getList(8);

  @$pb.TagNumber(10)
  SessionRecap get recap => $_getN(9);
  @$pb.TagNumber(10)
  set recap(SessionRecap value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasRecap() => $_has(9);
  @$pb.TagNumber(10)
  void clearRecap() => $_clearField(10);
  @$pb.TagNumber(10)
  SessionRecap ensureRecap() => $_ensure(9);

  @$pb.TagNumber(11)
  QueueUpdatedEvent get deliveryQueue => $_getN(10);
  @$pb.TagNumber(11)
  set deliveryQueue(QueueUpdatedEvent value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasDeliveryQueue() => $_has(10);
  @$pb.TagNumber(11)
  void clearDeliveryQueue() => $_clearField(11);
  @$pb.TagNumber(11)
  QueueUpdatedEvent ensureDeliveryQueue() => $_ensure(10);

  @$pb.TagNumber(12)
  $pb.PbList<ContinuationMarker> get continuationMarkers => $_getList(11);

  @$pb.TagNumber(13)
  ContinuationOperation get activeContinuation => $_getN(12);
  @$pb.TagNumber(13)
  set activeContinuation(ContinuationOperation value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasActiveContinuation() => $_has(12);
  @$pb.TagNumber(13)
  void clearActiveContinuation() => $_clearField(13);
  @$pb.TagNumber(13)
  ContinuationOperation ensureActiveContinuation() => $_ensure(12);

  @$pb.TagNumber(14)
  $pb.PbList<ApprovalExecution> get approvalExecutions => $_getList(13);

  @$pb.TagNumber(15)
  SessionRuntimeState get runtimeState => $_getN(14);
  @$pb.TagNumber(15)
  set runtimeState(SessionRuntimeState value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasRuntimeState() => $_has(14);
  @$pb.TagNumber(15)
  void clearRuntimeState() => $_clearField(15);
  @$pb.TagNumber(15)
  SessionRuntimeState ensureRuntimeState() => $_ensure(14);

  @$pb.TagNumber(16)
  ComposerDraft get composerDraft => $_getN(15);
  @$pb.TagNumber(16)
  set composerDraft(ComposerDraft value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasComposerDraft() => $_has(15);
  @$pb.TagNumber(16)
  void clearComposerDraft() => $_clearField(16);
  @$pb.TagNumber(16)
  ComposerDraft ensureComposerDraft() => $_ensure(15);

  @$pb.TagNumber(17)
  SessionRightSideState get rightSideState => $_getN(16);
  @$pb.TagNumber(17)
  set rightSideState(SessionRightSideState value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasRightSideState() => $_has(16);
  @$pb.TagNumber(17)
  void clearRightSideState() => $_clearField(17);
  @$pb.TagNumber(17)
  SessionRightSideState ensureRightSideState() => $_ensure(16);

  @$pb.TagNumber(18)
  SessionRecapStatus get recapStatus => $_getN(17);
  @$pb.TagNumber(18)
  set recapStatus(SessionRecapStatus value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasRecapStatus() => $_has(17);
  @$pb.TagNumber(18)
  void clearRecapStatus() => $_clearField(18);
  @$pb.TagNumber(18)
  SessionRecapStatus ensureRecapStatus() => $_ensure(17);

  @$pb.TagNumber(19)
  $pb.PbList<SessionPlanSnapshot> get plans => $_getList(18);

  @$pb.TagNumber(20)
  $pb.PbList<$4.BackgroundTaskSummary> get sessionTasks => $_getList(19);

  @$pb.TagNumber(21)
  ContextWindowMetrics get latestContextWindow => $_getN(20);
  @$pb.TagNumber(21)
  set latestContextWindow(ContextWindowMetrics value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasLatestContextWindow() => $_has(20);
  @$pb.TagNumber(21)
  void clearLatestContextWindow() => $_clearField(21);
  @$pb.TagNumber(21)
  ContextWindowMetrics ensureLatestContextWindow() => $_ensure(20);
}

/// Latest completed recap; never included in the conversation transcript.
class SessionRecap extends $pb.GeneratedMessage {
  factory SessionRecap({
    $core.String? throughTurnId,
    $fixnum.Int64? throughSeq,
    $fixnum.Int64? generatedUnixMs,
    $core.bool? partial,
    $core.Iterable<$core.String>? done,
    $core.Iterable<$core.String>? next,
    $core.Iterable<$core.String>? blockers,
    $core.Iterable<$core.String>? nextActions,
    $core.Iterable<SessionRecapTagChange>? appliedTagChanges,
  }) {
    final result = SessionRecap._();
    if (throughTurnId != null) result.throughTurnId = throughTurnId;
    if (throughSeq != null) result.throughSeq = throughSeq;
    if (generatedUnixMs != null) result.generatedUnixMs = generatedUnixMs;
    if (partial != null) result.partial = partial;
    if (done != null) result.done.addAll(done);
    if (next != null) result.next.addAll(next);
    if (blockers != null) result.blockers.addAll(blockers);
    if (nextActions != null) result.nextActions.addAll(nextActions);
    if (appliedTagChanges != null)
      result.appliedTagChanges.addAll(appliedTagChanges);
    return result;
  }

  SessionRecap._();

  factory SessionRecap.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRecap()..mergeFromBuffer(data, registry);
  factory SessionRecap.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRecap()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRecap',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionRecap.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'throughTurnId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'throughSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(3, _omitFieldNames ? '' : 'generatedUnixMs')
    ..aOB(4, _omitFieldNames ? '' : 'partial')
    ..pPS(5, _omitFieldNames ? '' : 'done')
    ..pPS(6, _omitFieldNames ? '' : 'next')
    ..pPS(7, _omitFieldNames ? '' : 'blockers')
    ..pPS(8, _omitFieldNames ? '' : 'nextActions')
    ..pPM<SessionRecapTagChange>(9, _omitFieldNames ? '' : 'appliedTagChanges',
        subBuilder: SessionRecapTagChange.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRecap clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRecap copyWith(void Function(SessionRecap) updates) =>
      super.copyWith((message) => updates(message as SessionRecap))
          as SessionRecap;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionRecap() / SessionRecap.new instead')
  static SessionRecap create() => SessionRecap._();
  static $pb.GeneratedMessage $_createMessage() => SessionRecap._();
  @$core.override
  SessionRecap createEmptyInstance() => SessionRecap._();
  @$core.pragma('dart2js:noInline')
  static SessionRecap getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionRecap>(
          SessionRecap.$_createMessage);
  static SessionRecap? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get throughTurnId => $_getSZ(0);
  @$pb.TagNumber(1)
  set throughTurnId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasThroughTurnId() => $_has(0);
  @$pb.TagNumber(1)
  void clearThroughTurnId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get throughSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set throughSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasThroughSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearThroughSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get generatedUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set generatedUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGeneratedUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearGeneratedUnixMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get partial => $_getBF(3);
  @$pb.TagNumber(4)
  set partial($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPartial() => $_has(3);
  @$pb.TagNumber(4)
  void clearPartial() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get done => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get next => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get blockers => $_getList(6);

  /// 「下一步推荐」可直接作为用户消息发送的后续建议短句（最多 3 条）。
  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get nextActions => $_getList(7);

  /// 本轮对话结束后实际生效的已有标签增删审计（用于前端轻反馈与撤回）。
  @$pb.TagNumber(9)
  $pb.PbList<SessionRecapTagChange> get appliedTagChanges => $_getList(8);
}

class SessionRecapTagChange extends $pb.GeneratedMessage {
  factory SessionRecapTagChange({
    $core.String? tagId,
    $core.String? name,
    $core.String? icon,
    $core.String? colorToken,
    $core.String? action,
    $core.String? reason,
  }) {
    final result = SessionRecapTagChange._();
    if (tagId != null) result.tagId = tagId;
    if (name != null) result.name = name;
    if (icon != null) result.icon = icon;
    if (colorToken != null) result.colorToken = colorToken;
    if (action != null) result.action = action;
    if (reason != null) result.reason = reason;
    return result;
  }

  SessionRecapTagChange._();

  factory SessionRecapTagChange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRecapTagChange()..mergeFromBuffer(data, registry);
  factory SessionRecapTagChange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRecapTagChange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRecapTagChange',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionRecapTagChange.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tagId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..aOS(4, _omitFieldNames ? '' : 'colorToken')
    ..aOS(5, _omitFieldNames ? '' : 'action')
    ..aOS(6, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRecapTagChange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRecapTagChange copyWith(
          void Function(SessionRecapTagChange) updates) =>
      super.copyWith((message) => updates(message as SessionRecapTagChange))
          as SessionRecapTagChange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionRecapTagChange() / SessionRecapTagChange.new instead')
  static SessionRecapTagChange create() => SessionRecapTagChange._();
  static $pb.GeneratedMessage $_createMessage() => SessionRecapTagChange._();
  @$core.override
  SessionRecapTagChange createEmptyInstance() => SessionRecapTagChange._();
  @$core.pragma('dart2js:noInline')
  static SessionRecapTagChange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRecapTagChange>(
          SessionRecapTagChange.$_createMessage);
  static SessionRecapTagChange? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tagId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tagId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTagId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTagId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get colorToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set colorToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasColorToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearColorToken() => $_clearField(4);

  /// 变更动作：仅允许 "add" 或 "remove"。
  @$pb.TagNumber(5)
  $core.String get action => $_getSZ(4);
  @$pb.TagNumber(5)
  set action($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAction() => $_has(4);
  @$pb.TagNumber(5)
  void clearAction() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get reason => $_getSZ(5);
  @$pb.TagNumber(6)
  set reason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearReason() => $_clearField(6);
}

class ClearSessionRecapRequest extends $pb.GeneratedMessage {
  factory ClearSessionRecapRequest({
    $core.String? sessionId,
  }) {
    final result = ClearSessionRecapRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  ClearSessionRecapRequest._();

  factory ClearSessionRecapRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearSessionRecapRequest()..mergeFromBuffer(data, registry);
  factory ClearSessionRecapRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearSessionRecapRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClearSessionRecapRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ClearSessionRecapRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearSessionRecapRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearSessionRecapRequest copyWith(
          void Function(ClearSessionRecapRequest) updates) =>
      super.copyWith((message) => updates(message as ClearSessionRecapRequest))
          as ClearSessionRecapRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ClearSessionRecapRequest() / ClearSessionRecapRequest.new instead')
  static ClearSessionRecapRequest create() => ClearSessionRecapRequest._();
  static $pb.GeneratedMessage $_createMessage() => ClearSessionRecapRequest._();
  @$core.override
  ClearSessionRecapRequest createEmptyInstance() =>
      ClearSessionRecapRequest._();
  @$core.pragma('dart2js:noInline')
  static ClearSessionRecapRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClearSessionRecapRequest>(
          ClearSessionRecapRequest.$_createMessage);
  static ClearSessionRecapRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class ClearSessionRecapResponse extends $pb.GeneratedMessage {
  factory ClearSessionRecapResponse() => ClearSessionRecapResponse._();

  ClearSessionRecapResponse._();

  factory ClearSessionRecapResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearSessionRecapResponse()..mergeFromBuffer(data, registry);
  factory ClearSessionRecapResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearSessionRecapResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClearSessionRecapResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ClearSessionRecapResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearSessionRecapResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearSessionRecapResponse copyWith(
          void Function(ClearSessionRecapResponse) updates) =>
      super.copyWith((message) => updates(message as ClearSessionRecapResponse))
          as ClearSessionRecapResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ClearSessionRecapResponse() / ClearSessionRecapResponse.new instead')
  static ClearSessionRecapResponse create() => ClearSessionRecapResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ClearSessionRecapResponse._();
  @$core.override
  ClearSessionRecapResponse createEmptyInstance() =>
      ClearSessionRecapResponse._();
  @$core.pragma('dart2js:noInline')
  static ClearSessionRecapResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClearSessionRecapResponse>(
          ClearSessionRecapResponse.$_createMessage);
  static ClearSessionRecapResponse? _defaultInstance;
}

class SessionRecapStatus extends $pb.GeneratedMessage {
  factory SessionRecapStatus({
    SessionRecapState? state,
    $fixnum.Int64? updatedUnixMs,
    $core.String? errorCode,
    $core.String? errorMessage,
  }) {
    final result = SessionRecapStatus._();
    if (state != null) result.state = state;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (errorCode != null) result.errorCode = errorCode;
    if (errorMessage != null) result.errorMessage = errorMessage;
    return result;
  }

  SessionRecapStatus._();

  factory SessionRecapStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRecapStatus()..mergeFromBuffer(data, registry);
  factory SessionRecapStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRecapStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRecapStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionRecapStatus.$_createMessage)
    ..aE<SessionRecapState>(1, _omitFieldNames ? '' : 'state',
        enumValues: SessionRecapState.values)
    ..aInt64(2, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aOS(3, _omitFieldNames ? '' : 'errorCode')
    ..aOS(4, _omitFieldNames ? '' : 'errorMessage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRecapStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRecapStatus copyWith(void Function(SessionRecapStatus) updates) =>
      super.copyWith((message) => updates(message as SessionRecapStatus))
          as SessionRecapStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionRecapStatus() / SessionRecapStatus.new instead')
  static SessionRecapStatus create() => SessionRecapStatus._();
  static $pb.GeneratedMessage $_createMessage() => SessionRecapStatus._();
  @$core.override
  SessionRecapStatus createEmptyInstance() => SessionRecapStatus._();
  @$core.pragma('dart2js:noInline')
  static SessionRecapStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRecapStatus>(
          SessionRecapStatus.$_createMessage);
  static SessionRecapStatus? _defaultInstance;

  @$pb.TagNumber(1)
  SessionRecapState get state => $_getN(0);
  @$pb.TagNumber(1)
  set state(SessionRecapState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get updatedUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdatedUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdatedUnixMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get errorCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set errorCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasErrorCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearErrorCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get errorMessage => $_getSZ(3);
  @$pb.TagNumber(4)
  set errorMessage($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasErrorMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearErrorMessage() => $_clearField(4);
}

class RefreshSessionRecapRequest extends $pb.GeneratedMessage {
  factory RefreshSessionRecapRequest({
    $core.String? sessionId,
  }) {
    final result = RefreshSessionRecapRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  RefreshSessionRecapRequest._();

  factory RefreshSessionRecapRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshSessionRecapRequest()..mergeFromBuffer(data, registry);
  factory RefreshSessionRecapRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshSessionRecapRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RefreshSessionRecapRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RefreshSessionRecapRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshSessionRecapRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshSessionRecapRequest copyWith(
          void Function(RefreshSessionRecapRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RefreshSessionRecapRequest))
          as RefreshSessionRecapRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RefreshSessionRecapRequest() / RefreshSessionRecapRequest.new instead')
  static RefreshSessionRecapRequest create() => RefreshSessionRecapRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RefreshSessionRecapRequest._();
  @$core.override
  RefreshSessionRecapRequest createEmptyInstance() =>
      RefreshSessionRecapRequest._();
  @$core.pragma('dart2js:noInline')
  static RefreshSessionRecapRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RefreshSessionRecapRequest>(
          RefreshSessionRecapRequest.$_createMessage);
  static RefreshSessionRecapRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class RefreshSessionRecapResponse extends $pb.GeneratedMessage {
  factory RefreshSessionRecapResponse({
    SessionRecap? recap,
    SessionRecapStatus? status,
  }) {
    final result = RefreshSessionRecapResponse._();
    if (recap != null) result.recap = recap;
    if (status != null) result.status = status;
    return result;
  }

  RefreshSessionRecapResponse._();

  factory RefreshSessionRecapResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshSessionRecapResponse()..mergeFromBuffer(data, registry);
  factory RefreshSessionRecapResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshSessionRecapResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RefreshSessionRecapResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RefreshSessionRecapResponse.$_createMessage)
    ..aOM<SessionRecap>(1, _omitFieldNames ? '' : 'recap',
        subBuilder: SessionRecap.$_createMessage)
    ..aOM<SessionRecapStatus>(2, _omitFieldNames ? '' : 'status',
        subBuilder: SessionRecapStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshSessionRecapResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshSessionRecapResponse copyWith(
          void Function(RefreshSessionRecapResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RefreshSessionRecapResponse))
          as RefreshSessionRecapResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RefreshSessionRecapResponse() / RefreshSessionRecapResponse.new instead')
  static RefreshSessionRecapResponse create() =>
      RefreshSessionRecapResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RefreshSessionRecapResponse._();
  @$core.override
  RefreshSessionRecapResponse createEmptyInstance() =>
      RefreshSessionRecapResponse._();
  @$core.pragma('dart2js:noInline')
  static RefreshSessionRecapResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RefreshSessionRecapResponse>(
          RefreshSessionRecapResponse.$_createMessage);
  static RefreshSessionRecapResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionRecap get recap => $_getN(0);
  @$pb.TagNumber(1)
  set recap(SessionRecap value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRecap() => $_has(0);
  @$pb.TagNumber(1)
  void clearRecap() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionRecap ensureRecap() => $_ensure(0);

  @$pb.TagNumber(2)
  SessionRecapStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(SessionRecapStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);
  @$pb.TagNumber(2)
  SessionRecapStatus ensureStatus() => $_ensure(1);
}

class RegenerateSessionTitleRequest extends $pb.GeneratedMessage {
  factory RegenerateSessionTitleRequest({
    $core.String? sessionId,
  }) {
    final result = RegenerateSessionTitleRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  RegenerateSessionTitleRequest._();

  factory RegenerateSessionTitleRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegenerateSessionTitleRequest()..mergeFromBuffer(data, registry);
  factory RegenerateSessionTitleRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegenerateSessionTitleRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegenerateSessionTitleRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RegenerateSessionTitleRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegenerateSessionTitleRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegenerateSessionTitleRequest copyWith(
          void Function(RegenerateSessionTitleRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RegenerateSessionTitleRequest))
          as RegenerateSessionTitleRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegenerateSessionTitleRequest() / RegenerateSessionTitleRequest.new instead')
  static RegenerateSessionTitleRequest create() =>
      RegenerateSessionTitleRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RegenerateSessionTitleRequest._();
  @$core.override
  RegenerateSessionTitleRequest createEmptyInstance() =>
      RegenerateSessionTitleRequest._();
  @$core.pragma('dart2js:noInline')
  static RegenerateSessionTitleRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegenerateSessionTitleRequest>(
          RegenerateSessionTitleRequest.$_createMessage);
  static RegenerateSessionTitleRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class RegenerateSessionTitleResponse extends $pb.GeneratedMessage {
  factory RegenerateSessionTitleResponse({
    $core.String? suggestedTitle,
  }) {
    final result = RegenerateSessionTitleResponse._();
    if (suggestedTitle != null) result.suggestedTitle = suggestedTitle;
    return result;
  }

  RegenerateSessionTitleResponse._();

  factory RegenerateSessionTitleResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegenerateSessionTitleResponse()..mergeFromBuffer(data, registry);
  factory RegenerateSessionTitleResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegenerateSessionTitleResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegenerateSessionTitleResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RegenerateSessionTitleResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'suggestedTitle')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegenerateSessionTitleResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegenerateSessionTitleResponse copyWith(
          void Function(RegenerateSessionTitleResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RegenerateSessionTitleResponse))
          as RegenerateSessionTitleResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegenerateSessionTitleResponse() / RegenerateSessionTitleResponse.new instead')
  static RegenerateSessionTitleResponse create() =>
      RegenerateSessionTitleResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RegenerateSessionTitleResponse._();
  @$core.override
  RegenerateSessionTitleResponse createEmptyInstance() =>
      RegenerateSessionTitleResponse._();
  @$core.pragma('dart2js:noInline')
  static RegenerateSessionTitleResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegenerateSessionTitleResponse>(
          RegenerateSessionTitleResponse.$_createMessage);
  static RegenerateSessionTitleResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get suggestedTitle => $_getSZ(0);
  @$pb.TagNumber(1)
  set suggestedTitle($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSuggestedTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearSuggestedTitle() => $_clearField(1);
}

class SessionTagSuggestion extends $pb.GeneratedMessage {
  factory SessionTagSuggestion({
    $core.String? existingTagId,
    $core.String? name,
    $core.String? icon,
    $core.String? colorToken,
    $core.String? reason,
    $core.String? action,
  }) {
    final result = SessionTagSuggestion._();
    if (existingTagId != null) result.existingTagId = existingTagId;
    if (name != null) result.name = name;
    if (icon != null) result.icon = icon;
    if (colorToken != null) result.colorToken = colorToken;
    if (reason != null) result.reason = reason;
    if (action != null) result.action = action;
    return result;
  }

  SessionTagSuggestion._();

  factory SessionTagSuggestion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionTagSuggestion()..mergeFromBuffer(data, registry);
  factory SessionTagSuggestion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionTagSuggestion()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionTagSuggestion',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionTagSuggestion.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'existingTagId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..aOS(4, _omitFieldNames ? '' : 'colorToken')
    ..aOS(5, _omitFieldNames ? '' : 'reason')
    ..aOS(6, _omitFieldNames ? '' : 'action')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionTagSuggestion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionTagSuggestion copyWith(void Function(SessionTagSuggestion) updates) =>
      super.copyWith((message) => updates(message as SessionTagSuggestion))
          as SessionTagSuggestion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionTagSuggestion() / SessionTagSuggestion.new instead')
  static SessionTagSuggestion create() => SessionTagSuggestion._();
  static $pb.GeneratedMessage $_createMessage() => SessionTagSuggestion._();
  @$core.override
  SessionTagSuggestion createEmptyInstance() => SessionTagSuggestion._();
  @$core.pragma('dart2js:noInline')
  static SessionTagSuggestion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionTagSuggestion>(
          SessionTagSuggestion.$_createMessage);
  static SessionTagSuggestion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get existingTagId => $_getSZ(0);
  @$pb.TagNumber(1)
  set existingTagId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasExistingTagId() => $_has(0);
  @$pb.TagNumber(1)
  void clearExistingTagId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get colorToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set colorToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasColorToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearColorToken() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get reason => $_getSZ(4);
  @$pb.TagNumber(5)
  set reason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearReason() => $_clearField(5);

  /// 建议动作：仅允许 "add"（绑定已有标签）或 "remove"（解除当前会话绑定）；空串按 "add" 兼容处理（BUG 0157）。
  @$pb.TagNumber(6)
  $core.String get action => $_getSZ(5);
  @$pb.TagNumber(6)
  set action($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAction() => $_has(5);
  @$pb.TagNumber(6)
  void clearAction() => $_clearField(6);
}

class SuggestSessionTagsRequest extends $pb.GeneratedMessage {
  factory SuggestSessionTagsRequest({
    $core.String? sessionId,
  }) {
    final result = SuggestSessionTagsRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  SuggestSessionTagsRequest._();

  factory SuggestSessionTagsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestSessionTagsRequest()..mergeFromBuffer(data, registry);
  factory SuggestSessionTagsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestSessionTagsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestSessionTagsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestSessionTagsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestSessionTagsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestSessionTagsRequest copyWith(
          void Function(SuggestSessionTagsRequest) updates) =>
      super.copyWith((message) => updates(message as SuggestSessionTagsRequest))
          as SuggestSessionTagsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestSessionTagsRequest() / SuggestSessionTagsRequest.new instead')
  static SuggestSessionTagsRequest create() => SuggestSessionTagsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SuggestSessionTagsRequest._();
  @$core.override
  SuggestSessionTagsRequest createEmptyInstance() =>
      SuggestSessionTagsRequest._();
  @$core.pragma('dart2js:noInline')
  static SuggestSessionTagsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestSessionTagsRequest>(
          SuggestSessionTagsRequest.$_createMessage);
  static SuggestSessionTagsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class SuggestSessionTagsResponse extends $pb.GeneratedMessage {
  factory SuggestSessionTagsResponse({
    $core.Iterable<SessionTagSuggestion>? suggestions,
  }) {
    final result = SuggestSessionTagsResponse._();
    if (suggestions != null) result.suggestions.addAll(suggestions);
    return result;
  }

  SuggestSessionTagsResponse._();

  factory SuggestSessionTagsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestSessionTagsResponse()..mergeFromBuffer(data, registry);
  factory SuggestSessionTagsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestSessionTagsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestSessionTagsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestSessionTagsResponse.$_createMessage)
    ..pPM<SessionTagSuggestion>(1, _omitFieldNames ? '' : 'suggestions',
        subBuilder: SessionTagSuggestion.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestSessionTagsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestSessionTagsResponse copyWith(
          void Function(SuggestSessionTagsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SuggestSessionTagsResponse))
          as SuggestSessionTagsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestSessionTagsResponse() / SuggestSessionTagsResponse.new instead')
  static SuggestSessionTagsResponse create() => SuggestSessionTagsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SuggestSessionTagsResponse._();
  @$core.override
  SuggestSessionTagsResponse createEmptyInstance() =>
      SuggestSessionTagsResponse._();
  @$core.pragma('dart2js:noInline')
  static SuggestSessionTagsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestSessionTagsResponse>(
          SuggestSessionTagsResponse.$_createMessage);
  static SuggestSessionTagsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SessionTagSuggestion> get suggestions => $_getList(0);
}

class ListSessionMessagesRequest extends $pb.GeneratedMessage {
  factory ListSessionMessagesRequest({
    $core.String? sessionId,
    $fixnum.Int64? beforeSeq,
    $core.int? limit,
  }) {
    final result = ListSessionMessagesRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (beforeSeq != null) result.beforeSeq = beforeSeq;
    if (limit != null) result.limit = limit;
    return result;
  }

  ListSessionMessagesRequest._();

  factory ListSessionMessagesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionMessagesRequest()..mergeFromBuffer(data, registry);
  factory ListSessionMessagesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionMessagesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSessionMessagesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListSessionMessagesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'beforeSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(3, _omitFieldNames ? '' : 'limit', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionMessagesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionMessagesRequest copyWith(
          void Function(ListSessionMessagesRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListSessionMessagesRequest))
          as ListSessionMessagesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListSessionMessagesRequest() / ListSessionMessagesRequest.new instead')
  static ListSessionMessagesRequest create() => ListSessionMessagesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListSessionMessagesRequest._();
  @$core.override
  ListSessionMessagesRequest createEmptyInstance() =>
      ListSessionMessagesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListSessionMessagesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSessionMessagesRequest>(
          ListSessionMessagesRequest.$_createMessage);
  static ListSessionMessagesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get beforeSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set beforeSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBeforeSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearBeforeSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get limit => $_getIZ(2);
  @$pb.TagNumber(3)
  set limit($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimit() => $_clearField(3);
}

class ListSessionMessagesResponse extends $pb.GeneratedMessage {
  factory ListSessionMessagesResponse({
    $core.Iterable<StoredMessage>? messages,
    $core.bool? hasMore,
    $fixnum.Int64? oldestSeq,
    $core.Iterable<ContinuationMarker>? continuationMarkers,
  }) {
    final result = ListSessionMessagesResponse._();
    if (messages != null) result.messages.addAll(messages);
    if (hasMore != null) result.hasMore = hasMore;
    if (oldestSeq != null) result.oldestSeq = oldestSeq;
    if (continuationMarkers != null)
      result.continuationMarkers.addAll(continuationMarkers);
    return result;
  }

  ListSessionMessagesResponse._();

  factory ListSessionMessagesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionMessagesResponse()..mergeFromBuffer(data, registry);
  factory ListSessionMessagesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionMessagesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSessionMessagesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListSessionMessagesResponse.$_createMessage)
    ..pPM<StoredMessage>(1, _omitFieldNames ? '' : 'messages',
        subBuilder: StoredMessage.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'hasMore')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'oldestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPM<ContinuationMarker>(4, _omitFieldNames ? '' : 'continuationMarkers',
        subBuilder: ContinuationMarker.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionMessagesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionMessagesResponse copyWith(
          void Function(ListSessionMessagesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListSessionMessagesResponse))
          as ListSessionMessagesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListSessionMessagesResponse() / ListSessionMessagesResponse.new instead')
  static ListSessionMessagesResponse create() =>
      ListSessionMessagesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListSessionMessagesResponse._();
  @$core.override
  ListSessionMessagesResponse createEmptyInstance() =>
      ListSessionMessagesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListSessionMessagesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSessionMessagesResponse>(
          ListSessionMessagesResponse.$_createMessage);
  static ListSessionMessagesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<StoredMessage> get messages => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get hasMore => $_getBF(1);
  @$pb.TagNumber(2)
  set hasMore($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHasMore() => $_has(1);
  @$pb.TagNumber(2)
  void clearHasMore() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get oldestSeq => $_getI64(2);
  @$pb.TagNumber(3)
  set oldestSeq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOldestSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearOldestSeq() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<ContinuationMarker> get continuationMarkers => $_getList(3);
}

class DeleteSessionRequest extends $pb.GeneratedMessage {
  factory DeleteSessionRequest({
    $core.String? sessionId,
    $core.bool? cleanupWorktree,
    $core.bool? forceDirtyWorktree,
  }) {
    final result = DeleteSessionRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (cleanupWorktree != null) result.cleanupWorktree = cleanupWorktree;
    if (forceDirtyWorktree != null)
      result.forceDirtyWorktree = forceDirtyWorktree;
    return result;
  }

  DeleteSessionRequest._();

  factory DeleteSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteSessionRequest()..mergeFromBuffer(data, registry);
  factory DeleteSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteSessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOB(2, _omitFieldNames ? '' : 'cleanupWorktree')
    ..aOB(3, _omitFieldNames ? '' : 'forceDirtyWorktree')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSessionRequest copyWith(void Function(DeleteSessionRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteSessionRequest))
          as DeleteSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteSessionRequest() / DeleteSessionRequest.new instead')
  static DeleteSessionRequest create() => DeleteSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteSessionRequest._();
  @$core.override
  DeleteSessionRequest createEmptyInstance() => DeleteSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteSessionRequest>(
          DeleteSessionRequest.$_createMessage);
  static DeleteSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get cleanupWorktree => $_getBF(1);
  @$pb.TagNumber(2)
  set cleanupWorktree($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCleanupWorktree() => $_has(1);
  @$pb.TagNumber(2)
  void clearCleanupWorktree() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get forceDirtyWorktree => $_getBF(2);
  @$pb.TagNumber(3)
  set forceDirtyWorktree($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasForceDirtyWorktree() => $_has(2);
  @$pb.TagNumber(3)
  void clearForceDirtyWorktree() => $_clearField(3);
}

class DeleteSessionResponse extends $pb.GeneratedMessage {
  factory DeleteSessionResponse({
    $core.bool? deleted,
    $core.bool? worktreeRemoved,
    $core.int? killedTaskCount,
    ExternalPurgeStatus? externalPurgeStatus,
    $core.int? purgedExternalCount,
    $core.int? queuedExternalCount,
  }) {
    final result = DeleteSessionResponse._();
    if (deleted != null) result.deleted = deleted;
    if (worktreeRemoved != null) result.worktreeRemoved = worktreeRemoved;
    if (killedTaskCount != null) result.killedTaskCount = killedTaskCount;
    if (externalPurgeStatus != null)
      result.externalPurgeStatus = externalPurgeStatus;
    if (purgedExternalCount != null)
      result.purgedExternalCount = purgedExternalCount;
    if (queuedExternalCount != null)
      result.queuedExternalCount = queuedExternalCount;
    return result;
  }

  DeleteSessionResponse._();

  factory DeleteSessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteSessionResponse()..mergeFromBuffer(data, registry);
  factory DeleteSessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteSessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteSessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteSessionResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..aOB(2, _omitFieldNames ? '' : 'worktreeRemoved')
    ..aI(3, _omitFieldNames ? '' : 'killedTaskCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aE<ExternalPurgeStatus>(4, _omitFieldNames ? '' : 'externalPurgeStatus',
        enumValues: ExternalPurgeStatus.values)
    ..aI(5, _omitFieldNames ? '' : 'purgedExternalCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'queuedExternalCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSessionResponse copyWith(
          void Function(DeleteSessionResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteSessionResponse))
          as DeleteSessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteSessionResponse() / DeleteSessionResponse.new instead')
  static DeleteSessionResponse create() => DeleteSessionResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteSessionResponse._();
  @$core.override
  DeleteSessionResponse createEmptyInstance() => DeleteSessionResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteSessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteSessionResponse>(
          DeleteSessionResponse.$_createMessage);
  static DeleteSessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get worktreeRemoved => $_getBF(1);
  @$pb.TagNumber(2)
  set worktreeRemoved($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorktreeRemoved() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorktreeRemoved() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get killedTaskCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set killedTaskCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasKilledTaskCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearKilledTaskCount() => $_clearField(3);

  @$pb.TagNumber(4)
  ExternalPurgeStatus get externalPurgeStatus => $_getN(3);
  @$pb.TagNumber(4)
  set externalPurgeStatus(ExternalPurgeStatus value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasExternalPurgeStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearExternalPurgeStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get purgedExternalCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set purgedExternalCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPurgedExternalCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearPurgedExternalCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get queuedExternalCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set queuedExternalCount($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQueuedExternalCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearQueuedExternalCount() => $_clearField(6);
}

class WatchSessionRequest extends $pb.GeneratedMessage {
  factory WatchSessionRequest({
    $core.String? sessionId,
    $fixnum.Int64? afterSeq,
  }) {
    final result = WatchSessionRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (afterSeq != null) result.afterSeq = afterSeq;
    return result;
  }

  WatchSessionRequest._();

  factory WatchSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchSessionRequest()..mergeFromBuffer(data, registry);
  factory WatchSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WatchSessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'afterSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchSessionRequest copyWith(void Function(WatchSessionRequest) updates) =>
      super.copyWith((message) => updates(message as WatchSessionRequest))
          as WatchSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use WatchSessionRequest() / WatchSessionRequest.new instead')
  static WatchSessionRequest create() => WatchSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() => WatchSessionRequest._();
  @$core.override
  WatchSessionRequest createEmptyInstance() => WatchSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static WatchSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchSessionRequest>(
          WatchSessionRequest.$_createMessage);
  static WatchSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get afterSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set afterSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAfterSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearAfterSeq() => $_clearField(2);
}

enum SessionServerFrame_Event {
  watchAttached,
  heartbeat,
  streamGap,
  userTurnCommitted,
  steerCommitted,
  followUpCommitted,
  turnAborted,
  textDelta,
  thinkingDelta,
  toolCallStarted,
  toolCallDelta,
  toolCallCompleted,
  approvalRequested,
  approvalResolved,
  usageUpdated,
  turnSettled,
  slashCommandOutput,
  systemNotice,
  configOptionsUpdated,
  queueUpdated,
  subagentUpdated,
  subagentMessage,
  compactionUpdated,
  availableCommandsUpdated,
  sessionRolledBack,
  sessionRedone,
  controlChanged,
  continuationUpdated,
  continuationCommitted,
  approvalExecutionChanged,
  runtimeStateChanged,
  planUpdated,
  backgroundTaskUpdated,
  nativeToolUpdated,
  quickShellUpdated,
  notSet
}

class SessionServerFrame extends $pb.GeneratedMessage {
  factory SessionServerFrame({
    $core.String? sessionId,
    $fixnum.Int64? seq,
    $fixnum.Int64? timestampUnixMs,
    $core.String? turnId,
    WatchAttachedEvent? watchAttached,
    SessionHeartbeatEvent? heartbeat,
    StreamGapEvent? streamGap,
    UserTurnCommittedEvent? userTurnCommitted,
    SteerCommittedEvent? steerCommitted,
    FollowUpCommittedEvent? followUpCommitted,
    TurnAbortedEvent? turnAborted,
    TextDeltaEvent? textDelta,
    ThinkingDeltaEvent? thinkingDelta,
    ToolCallStartedEvent? toolCallStarted,
    ToolCallDeltaEvent? toolCallDelta,
    ToolCallCompletedEvent? toolCallCompleted,
    ApprovalRequestedEvent? approvalRequested,
    ApprovalResolvedEvent? approvalResolved,
    UsageUpdatedEvent? usageUpdated,
    TurnSettledEvent? turnSettled,
    SlashCommandOutputEvent? slashCommandOutput,
    SystemNoticeEvent? systemNotice,
    ConfigOptionsUpdatedEvent? configOptionsUpdated,
    QueueUpdatedEvent? queueUpdated,
    SubagentUpdatedEvent? subagentUpdated,
    SubagentMessageEvent? subagentMessage,
    CompactionUpdatedEvent? compactionUpdated,
    AvailableCommandsUpdatedEvent? availableCommandsUpdated,
    SessionRolledBackEvent? sessionRolledBack,
    SessionRedoneEvent? sessionRedone,
    SessionControlChangedEvent? controlChanged,
    ContinuationUpdatedEvent? continuationUpdated,
    ContinuationCommittedEvent? continuationCommitted,
    ApprovalExecutionChangedEvent? approvalExecutionChanged,
    RuntimeStateChangedEvent? runtimeStateChanged,
    PlanUpdatedEvent? planUpdated,
    $4.BackgroundTaskSummary? backgroundTaskUpdated,
    $1.NativeToolUpdatedEvent? nativeToolUpdated,
    QuickShellUpdatedEvent? quickShellUpdated,
  }) {
    final result = SessionServerFrame._();
    if (sessionId != null) result.sessionId = sessionId;
    if (seq != null) result.seq = seq;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    if (turnId != null) result.turnId = turnId;
    if (watchAttached != null) result.watchAttached = watchAttached;
    if (heartbeat != null) result.heartbeat = heartbeat;
    if (streamGap != null) result.streamGap = streamGap;
    if (userTurnCommitted != null) result.userTurnCommitted = userTurnCommitted;
    if (steerCommitted != null) result.steerCommitted = steerCommitted;
    if (followUpCommitted != null) result.followUpCommitted = followUpCommitted;
    if (turnAborted != null) result.turnAborted = turnAborted;
    if (textDelta != null) result.textDelta = textDelta;
    if (thinkingDelta != null) result.thinkingDelta = thinkingDelta;
    if (toolCallStarted != null) result.toolCallStarted = toolCallStarted;
    if (toolCallDelta != null) result.toolCallDelta = toolCallDelta;
    if (toolCallCompleted != null) result.toolCallCompleted = toolCallCompleted;
    if (approvalRequested != null) result.approvalRequested = approvalRequested;
    if (approvalResolved != null) result.approvalResolved = approvalResolved;
    if (usageUpdated != null) result.usageUpdated = usageUpdated;
    if (turnSettled != null) result.turnSettled = turnSettled;
    if (slashCommandOutput != null)
      result.slashCommandOutput = slashCommandOutput;
    if (systemNotice != null) result.systemNotice = systemNotice;
    if (configOptionsUpdated != null)
      result.configOptionsUpdated = configOptionsUpdated;
    if (queueUpdated != null) result.queueUpdated = queueUpdated;
    if (subagentUpdated != null) result.subagentUpdated = subagentUpdated;
    if (subagentMessage != null) result.subagentMessage = subagentMessage;
    if (compactionUpdated != null) result.compactionUpdated = compactionUpdated;
    if (availableCommandsUpdated != null)
      result.availableCommandsUpdated = availableCommandsUpdated;
    if (sessionRolledBack != null) result.sessionRolledBack = sessionRolledBack;
    if (sessionRedone != null) result.sessionRedone = sessionRedone;
    if (controlChanged != null) result.controlChanged = controlChanged;
    if (continuationUpdated != null)
      result.continuationUpdated = continuationUpdated;
    if (continuationCommitted != null)
      result.continuationCommitted = continuationCommitted;
    if (approvalExecutionChanged != null)
      result.approvalExecutionChanged = approvalExecutionChanged;
    if (runtimeStateChanged != null)
      result.runtimeStateChanged = runtimeStateChanged;
    if (planUpdated != null) result.planUpdated = planUpdated;
    if (backgroundTaskUpdated != null)
      result.backgroundTaskUpdated = backgroundTaskUpdated;
    if (nativeToolUpdated != null) result.nativeToolUpdated = nativeToolUpdated;
    if (quickShellUpdated != null) result.quickShellUpdated = quickShellUpdated;
    return result;
  }

  SessionServerFrame._();

  factory SessionServerFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionServerFrame()..mergeFromBuffer(data, registry);
  factory SessionServerFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionServerFrame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SessionServerFrame_Event>
      _SessionServerFrame_EventByTag = {
    10: SessionServerFrame_Event.watchAttached,
    11: SessionServerFrame_Event.heartbeat,
    12: SessionServerFrame_Event.streamGap,
    13: SessionServerFrame_Event.userTurnCommitted,
    14: SessionServerFrame_Event.steerCommitted,
    15: SessionServerFrame_Event.followUpCommitted,
    16: SessionServerFrame_Event.turnAborted,
    17: SessionServerFrame_Event.textDelta,
    18: SessionServerFrame_Event.thinkingDelta,
    19: SessionServerFrame_Event.toolCallStarted,
    20: SessionServerFrame_Event.toolCallDelta,
    21: SessionServerFrame_Event.toolCallCompleted,
    22: SessionServerFrame_Event.approvalRequested,
    23: SessionServerFrame_Event.approvalResolved,
    24: SessionServerFrame_Event.usageUpdated,
    25: SessionServerFrame_Event.turnSettled,
    26: SessionServerFrame_Event.slashCommandOutput,
    27: SessionServerFrame_Event.systemNotice,
    28: SessionServerFrame_Event.configOptionsUpdated,
    29: SessionServerFrame_Event.queueUpdated,
    30: SessionServerFrame_Event.subagentUpdated,
    31: SessionServerFrame_Event.subagentMessage,
    32: SessionServerFrame_Event.compactionUpdated,
    33: SessionServerFrame_Event.availableCommandsUpdated,
    34: SessionServerFrame_Event.sessionRolledBack,
    35: SessionServerFrame_Event.sessionRedone,
    36: SessionServerFrame_Event.controlChanged,
    37: SessionServerFrame_Event.continuationUpdated,
    38: SessionServerFrame_Event.continuationCommitted,
    39: SessionServerFrame_Event.approvalExecutionChanged,
    40: SessionServerFrame_Event.runtimeStateChanged,
    41: SessionServerFrame_Event.planUpdated,
    42: SessionServerFrame_Event.backgroundTaskUpdated,
    43: SessionServerFrame_Event.nativeToolUpdated,
    44: SessionServerFrame_Event.quickShellUpdated,
    0: SessionServerFrame_Event.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionServerFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionServerFrame.$_createMessage)
    ..oo(0, [
      10,
      11,
      12,
      13,
      14,
      15,
      16,
      17,
      18,
      19,
      20,
      21,
      22,
      23,
      24,
      25,
      26,
      27,
      28,
      29,
      30,
      31,
      32,
      33,
      34,
      35,
      36,
      37,
      38,
      39,
      40,
      41,
      42,
      43,
      44
    ])
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(3, _omitFieldNames ? '' : 'timestampUnixMs')
    ..aOS(4, _omitFieldNames ? '' : 'turnId')
    ..aOM<WatchAttachedEvent>(10, _omitFieldNames ? '' : 'watchAttached',
        subBuilder: WatchAttachedEvent.$_createMessage)
    ..aOM<SessionHeartbeatEvent>(11, _omitFieldNames ? '' : 'heartbeat',
        subBuilder: SessionHeartbeatEvent.$_createMessage)
    ..aOM<StreamGapEvent>(12, _omitFieldNames ? '' : 'streamGap',
        subBuilder: StreamGapEvent.$_createMessage)
    ..aOM<UserTurnCommittedEvent>(
        13, _omitFieldNames ? '' : 'userTurnCommitted',
        subBuilder: UserTurnCommittedEvent.$_createMessage)
    ..aOM<SteerCommittedEvent>(14, _omitFieldNames ? '' : 'steerCommitted',
        subBuilder: SteerCommittedEvent.$_createMessage)
    ..aOM<FollowUpCommittedEvent>(
        15, _omitFieldNames ? '' : 'followUpCommitted',
        subBuilder: FollowUpCommittedEvent.$_createMessage)
    ..aOM<TurnAbortedEvent>(16, _omitFieldNames ? '' : 'turnAborted',
        subBuilder: TurnAbortedEvent.$_createMessage)
    ..aOM<TextDeltaEvent>(17, _omitFieldNames ? '' : 'textDelta',
        subBuilder: TextDeltaEvent.$_createMessage)
    ..aOM<ThinkingDeltaEvent>(18, _omitFieldNames ? '' : 'thinkingDelta',
        subBuilder: ThinkingDeltaEvent.$_createMessage)
    ..aOM<ToolCallStartedEvent>(19, _omitFieldNames ? '' : 'toolCallStarted',
        subBuilder: ToolCallStartedEvent.$_createMessage)
    ..aOM<ToolCallDeltaEvent>(20, _omitFieldNames ? '' : 'toolCallDelta',
        subBuilder: ToolCallDeltaEvent.$_createMessage)
    ..aOM<ToolCallCompletedEvent>(
        21, _omitFieldNames ? '' : 'toolCallCompleted',
        subBuilder: ToolCallCompletedEvent.$_createMessage)
    ..aOM<ApprovalRequestedEvent>(
        22, _omitFieldNames ? '' : 'approvalRequested',
        subBuilder: ApprovalRequestedEvent.$_createMessage)
    ..aOM<ApprovalResolvedEvent>(23, _omitFieldNames ? '' : 'approvalResolved',
        subBuilder: ApprovalResolvedEvent.$_createMessage)
    ..aOM<UsageUpdatedEvent>(24, _omitFieldNames ? '' : 'usageUpdated',
        subBuilder: UsageUpdatedEvent.$_createMessage)
    ..aOM<TurnSettledEvent>(25, _omitFieldNames ? '' : 'turnSettled',
        subBuilder: TurnSettledEvent.$_createMessage)
    ..aOM<SlashCommandOutputEvent>(
        26, _omitFieldNames ? '' : 'slashCommandOutput',
        subBuilder: SlashCommandOutputEvent.$_createMessage)
    ..aOM<SystemNoticeEvent>(27, _omitFieldNames ? '' : 'systemNotice',
        subBuilder: SystemNoticeEvent.$_createMessage)
    ..aOM<ConfigOptionsUpdatedEvent>(
        28, _omitFieldNames ? '' : 'configOptionsUpdated',
        subBuilder: ConfigOptionsUpdatedEvent.$_createMessage)
    ..aOM<QueueUpdatedEvent>(29, _omitFieldNames ? '' : 'queueUpdated',
        subBuilder: QueueUpdatedEvent.$_createMessage)
    ..aOM<SubagentUpdatedEvent>(30, _omitFieldNames ? '' : 'subagentUpdated',
        subBuilder: SubagentUpdatedEvent.$_createMessage)
    ..aOM<SubagentMessageEvent>(31, _omitFieldNames ? '' : 'subagentMessage',
        subBuilder: SubagentMessageEvent.$_createMessage)
    ..aOM<CompactionUpdatedEvent>(
        32, _omitFieldNames ? '' : 'compactionUpdated',
        subBuilder: CompactionUpdatedEvent.$_createMessage)
    ..aOM<AvailableCommandsUpdatedEvent>(
        33, _omitFieldNames ? '' : 'availableCommandsUpdated',
        subBuilder: AvailableCommandsUpdatedEvent.$_createMessage)
    ..aOM<SessionRolledBackEvent>(
        34, _omitFieldNames ? '' : 'sessionRolledBack',
        subBuilder: SessionRolledBackEvent.$_createMessage)
    ..aOM<SessionRedoneEvent>(35, _omitFieldNames ? '' : 'sessionRedone',
        subBuilder: SessionRedoneEvent.$_createMessage)
    ..aOM<SessionControlChangedEvent>(
        36, _omitFieldNames ? '' : 'controlChanged',
        subBuilder: SessionControlChangedEvent.$_createMessage)
    ..aOM<ContinuationUpdatedEvent>(
        37, _omitFieldNames ? '' : 'continuationUpdated',
        subBuilder: ContinuationUpdatedEvent.$_createMessage)
    ..aOM<ContinuationCommittedEvent>(
        38, _omitFieldNames ? '' : 'continuationCommitted',
        subBuilder: ContinuationCommittedEvent.$_createMessage)
    ..aOM<ApprovalExecutionChangedEvent>(
        39, _omitFieldNames ? '' : 'approvalExecutionChanged',
        subBuilder: ApprovalExecutionChangedEvent.$_createMessage)
    ..aOM<RuntimeStateChangedEvent>(
        40, _omitFieldNames ? '' : 'runtimeStateChanged',
        subBuilder: RuntimeStateChangedEvent.$_createMessage)
    ..aOM<PlanUpdatedEvent>(41, _omitFieldNames ? '' : 'planUpdated',
        subBuilder: PlanUpdatedEvent.$_createMessage)
    ..aOM<$4.BackgroundTaskSummary>(
        42, _omitFieldNames ? '' : 'backgroundTaskUpdated',
        subBuilder: $4.BackgroundTaskSummary.$_createMessage)
    ..aOM<$1.NativeToolUpdatedEvent>(
        43, _omitFieldNames ? '' : 'nativeToolUpdated',
        subBuilder: $1.NativeToolUpdatedEvent.$_createMessage)
    ..aOM<QuickShellUpdatedEvent>(
        44, _omitFieldNames ? '' : 'quickShellUpdated',
        subBuilder: QuickShellUpdatedEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionServerFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionServerFrame copyWith(void Function(SessionServerFrame) updates) =>
      super.copyWith((message) => updates(message as SessionServerFrame))
          as SessionServerFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionServerFrame() / SessionServerFrame.new instead')
  static SessionServerFrame create() => SessionServerFrame._();
  static $pb.GeneratedMessage $_createMessage() => SessionServerFrame._();
  @$core.override
  SessionServerFrame createEmptyInstance() => SessionServerFrame._();
  @$core.pragma('dart2js:noInline')
  static SessionServerFrame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionServerFrame>(
          SessionServerFrame.$_createMessage);
  static SessionServerFrame? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(23)
  @$pb.TagNumber(24)
  @$pb.TagNumber(25)
  @$pb.TagNumber(26)
  @$pb.TagNumber(27)
  @$pb.TagNumber(28)
  @$pb.TagNumber(29)
  @$pb.TagNumber(30)
  @$pb.TagNumber(31)
  @$pb.TagNumber(32)
  @$pb.TagNumber(33)
  @$pb.TagNumber(34)
  @$pb.TagNumber(35)
  @$pb.TagNumber(36)
  @$pb.TagNumber(37)
  @$pb.TagNumber(38)
  @$pb.TagNumber(39)
  @$pb.TagNumber(40)
  @$pb.TagNumber(41)
  @$pb.TagNumber(42)
  @$pb.TagNumber(43)
  @$pb.TagNumber(44)
  SessionServerFrame_Event whichEvent() =>
      _SessionServerFrame_EventByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(23)
  @$pb.TagNumber(24)
  @$pb.TagNumber(25)
  @$pb.TagNumber(26)
  @$pb.TagNumber(27)
  @$pb.TagNumber(28)
  @$pb.TagNumber(29)
  @$pb.TagNumber(30)
  @$pb.TagNumber(31)
  @$pb.TagNumber(32)
  @$pb.TagNumber(33)
  @$pb.TagNumber(34)
  @$pb.TagNumber(35)
  @$pb.TagNumber(36)
  @$pb.TagNumber(37)
  @$pb.TagNumber(38)
  @$pb.TagNumber(39)
  @$pb.TagNumber(40)
  @$pb.TagNumber(41)
  @$pb.TagNumber(42)
  @$pb.TagNumber(43)
  @$pb.TagNumber(44)
  void clearEvent() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get timestampUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimestampUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimestampUnixMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get turnId => $_getSZ(3);
  @$pb.TagNumber(4)
  set turnId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTurnId() => $_has(3);
  @$pb.TagNumber(4)
  void clearTurnId() => $_clearField(4);

  @$pb.TagNumber(10)
  WatchAttachedEvent get watchAttached => $_getN(4);
  @$pb.TagNumber(10)
  set watchAttached(WatchAttachedEvent value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasWatchAttached() => $_has(4);
  @$pb.TagNumber(10)
  void clearWatchAttached() => $_clearField(10);
  @$pb.TagNumber(10)
  WatchAttachedEvent ensureWatchAttached() => $_ensure(4);

  @$pb.TagNumber(11)
  SessionHeartbeatEvent get heartbeat => $_getN(5);
  @$pb.TagNumber(11)
  set heartbeat(SessionHeartbeatEvent value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasHeartbeat() => $_has(5);
  @$pb.TagNumber(11)
  void clearHeartbeat() => $_clearField(11);
  @$pb.TagNumber(11)
  SessionHeartbeatEvent ensureHeartbeat() => $_ensure(5);

  @$pb.TagNumber(12)
  StreamGapEvent get streamGap => $_getN(6);
  @$pb.TagNumber(12)
  set streamGap(StreamGapEvent value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasStreamGap() => $_has(6);
  @$pb.TagNumber(12)
  void clearStreamGap() => $_clearField(12);
  @$pb.TagNumber(12)
  StreamGapEvent ensureStreamGap() => $_ensure(6);

  @$pb.TagNumber(13)
  UserTurnCommittedEvent get userTurnCommitted => $_getN(7);
  @$pb.TagNumber(13)
  set userTurnCommitted(UserTurnCommittedEvent value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasUserTurnCommitted() => $_has(7);
  @$pb.TagNumber(13)
  void clearUserTurnCommitted() => $_clearField(13);
  @$pb.TagNumber(13)
  UserTurnCommittedEvent ensureUserTurnCommitted() => $_ensure(7);

  @$pb.TagNumber(14)
  SteerCommittedEvent get steerCommitted => $_getN(8);
  @$pb.TagNumber(14)
  set steerCommitted(SteerCommittedEvent value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasSteerCommitted() => $_has(8);
  @$pb.TagNumber(14)
  void clearSteerCommitted() => $_clearField(14);
  @$pb.TagNumber(14)
  SteerCommittedEvent ensureSteerCommitted() => $_ensure(8);

  @$pb.TagNumber(15)
  FollowUpCommittedEvent get followUpCommitted => $_getN(9);
  @$pb.TagNumber(15)
  set followUpCommitted(FollowUpCommittedEvent value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasFollowUpCommitted() => $_has(9);
  @$pb.TagNumber(15)
  void clearFollowUpCommitted() => $_clearField(15);
  @$pb.TagNumber(15)
  FollowUpCommittedEvent ensureFollowUpCommitted() => $_ensure(9);

  @$pb.TagNumber(16)
  TurnAbortedEvent get turnAborted => $_getN(10);
  @$pb.TagNumber(16)
  set turnAborted(TurnAbortedEvent value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasTurnAborted() => $_has(10);
  @$pb.TagNumber(16)
  void clearTurnAborted() => $_clearField(16);
  @$pb.TagNumber(16)
  TurnAbortedEvent ensureTurnAborted() => $_ensure(10);

  @$pb.TagNumber(17)
  TextDeltaEvent get textDelta => $_getN(11);
  @$pb.TagNumber(17)
  set textDelta(TextDeltaEvent value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasTextDelta() => $_has(11);
  @$pb.TagNumber(17)
  void clearTextDelta() => $_clearField(17);
  @$pb.TagNumber(17)
  TextDeltaEvent ensureTextDelta() => $_ensure(11);

  @$pb.TagNumber(18)
  ThinkingDeltaEvent get thinkingDelta => $_getN(12);
  @$pb.TagNumber(18)
  set thinkingDelta(ThinkingDeltaEvent value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasThinkingDelta() => $_has(12);
  @$pb.TagNumber(18)
  void clearThinkingDelta() => $_clearField(18);
  @$pb.TagNumber(18)
  ThinkingDeltaEvent ensureThinkingDelta() => $_ensure(12);

  @$pb.TagNumber(19)
  ToolCallStartedEvent get toolCallStarted => $_getN(13);
  @$pb.TagNumber(19)
  set toolCallStarted(ToolCallStartedEvent value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasToolCallStarted() => $_has(13);
  @$pb.TagNumber(19)
  void clearToolCallStarted() => $_clearField(19);
  @$pb.TagNumber(19)
  ToolCallStartedEvent ensureToolCallStarted() => $_ensure(13);

  @$pb.TagNumber(20)
  ToolCallDeltaEvent get toolCallDelta => $_getN(14);
  @$pb.TagNumber(20)
  set toolCallDelta(ToolCallDeltaEvent value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasToolCallDelta() => $_has(14);
  @$pb.TagNumber(20)
  void clearToolCallDelta() => $_clearField(20);
  @$pb.TagNumber(20)
  ToolCallDeltaEvent ensureToolCallDelta() => $_ensure(14);

  @$pb.TagNumber(21)
  ToolCallCompletedEvent get toolCallCompleted => $_getN(15);
  @$pb.TagNumber(21)
  set toolCallCompleted(ToolCallCompletedEvent value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasToolCallCompleted() => $_has(15);
  @$pb.TagNumber(21)
  void clearToolCallCompleted() => $_clearField(21);
  @$pb.TagNumber(21)
  ToolCallCompletedEvent ensureToolCallCompleted() => $_ensure(15);

  @$pb.TagNumber(22)
  ApprovalRequestedEvent get approvalRequested => $_getN(16);
  @$pb.TagNumber(22)
  set approvalRequested(ApprovalRequestedEvent value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasApprovalRequested() => $_has(16);
  @$pb.TagNumber(22)
  void clearApprovalRequested() => $_clearField(22);
  @$pb.TagNumber(22)
  ApprovalRequestedEvent ensureApprovalRequested() => $_ensure(16);

  @$pb.TagNumber(23)
  ApprovalResolvedEvent get approvalResolved => $_getN(17);
  @$pb.TagNumber(23)
  set approvalResolved(ApprovalResolvedEvent value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasApprovalResolved() => $_has(17);
  @$pb.TagNumber(23)
  void clearApprovalResolved() => $_clearField(23);
  @$pb.TagNumber(23)
  ApprovalResolvedEvent ensureApprovalResolved() => $_ensure(17);

  @$pb.TagNumber(24)
  UsageUpdatedEvent get usageUpdated => $_getN(18);
  @$pb.TagNumber(24)
  set usageUpdated(UsageUpdatedEvent value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasUsageUpdated() => $_has(18);
  @$pb.TagNumber(24)
  void clearUsageUpdated() => $_clearField(24);
  @$pb.TagNumber(24)
  UsageUpdatedEvent ensureUsageUpdated() => $_ensure(18);

  @$pb.TagNumber(25)
  TurnSettledEvent get turnSettled => $_getN(19);
  @$pb.TagNumber(25)
  set turnSettled(TurnSettledEvent value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasTurnSettled() => $_has(19);
  @$pb.TagNumber(25)
  void clearTurnSettled() => $_clearField(25);
  @$pb.TagNumber(25)
  TurnSettledEvent ensureTurnSettled() => $_ensure(19);

  @$pb.TagNumber(26)
  SlashCommandOutputEvent get slashCommandOutput => $_getN(20);
  @$pb.TagNumber(26)
  set slashCommandOutput(SlashCommandOutputEvent value) =>
      $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasSlashCommandOutput() => $_has(20);
  @$pb.TagNumber(26)
  void clearSlashCommandOutput() => $_clearField(26);
  @$pb.TagNumber(26)
  SlashCommandOutputEvent ensureSlashCommandOutput() => $_ensure(20);

  @$pb.TagNumber(27)
  SystemNoticeEvent get systemNotice => $_getN(21);
  @$pb.TagNumber(27)
  set systemNotice(SystemNoticeEvent value) => $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasSystemNotice() => $_has(21);
  @$pb.TagNumber(27)
  void clearSystemNotice() => $_clearField(27);
  @$pb.TagNumber(27)
  SystemNoticeEvent ensureSystemNotice() => $_ensure(21);

  @$pb.TagNumber(28)
  ConfigOptionsUpdatedEvent get configOptionsUpdated => $_getN(22);
  @$pb.TagNumber(28)
  set configOptionsUpdated(ConfigOptionsUpdatedEvent value) =>
      $_setField(28, value);
  @$pb.TagNumber(28)
  $core.bool hasConfigOptionsUpdated() => $_has(22);
  @$pb.TagNumber(28)
  void clearConfigOptionsUpdated() => $_clearField(28);
  @$pb.TagNumber(28)
  ConfigOptionsUpdatedEvent ensureConfigOptionsUpdated() => $_ensure(22);

  @$pb.TagNumber(29)
  QueueUpdatedEvent get queueUpdated => $_getN(23);
  @$pb.TagNumber(29)
  set queueUpdated(QueueUpdatedEvent value) => $_setField(29, value);
  @$pb.TagNumber(29)
  $core.bool hasQueueUpdated() => $_has(23);
  @$pb.TagNumber(29)
  void clearQueueUpdated() => $_clearField(29);
  @$pb.TagNumber(29)
  QueueUpdatedEvent ensureQueueUpdated() => $_ensure(23);

  @$pb.TagNumber(30)
  SubagentUpdatedEvent get subagentUpdated => $_getN(24);
  @$pb.TagNumber(30)
  set subagentUpdated(SubagentUpdatedEvent value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasSubagentUpdated() => $_has(24);
  @$pb.TagNumber(30)
  void clearSubagentUpdated() => $_clearField(30);
  @$pb.TagNumber(30)
  SubagentUpdatedEvent ensureSubagentUpdated() => $_ensure(24);

  @$pb.TagNumber(31)
  SubagentMessageEvent get subagentMessage => $_getN(25);
  @$pb.TagNumber(31)
  set subagentMessage(SubagentMessageEvent value) => $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasSubagentMessage() => $_has(25);
  @$pb.TagNumber(31)
  void clearSubagentMessage() => $_clearField(31);
  @$pb.TagNumber(31)
  SubagentMessageEvent ensureSubagentMessage() => $_ensure(25);

  @$pb.TagNumber(32)
  CompactionUpdatedEvent get compactionUpdated => $_getN(26);
  @$pb.TagNumber(32)
  set compactionUpdated(CompactionUpdatedEvent value) => $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasCompactionUpdated() => $_has(26);
  @$pb.TagNumber(32)
  void clearCompactionUpdated() => $_clearField(32);
  @$pb.TagNumber(32)
  CompactionUpdatedEvent ensureCompactionUpdated() => $_ensure(26);

  @$pb.TagNumber(33)
  AvailableCommandsUpdatedEvent get availableCommandsUpdated => $_getN(27);
  @$pb.TagNumber(33)
  set availableCommandsUpdated(AvailableCommandsUpdatedEvent value) =>
      $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasAvailableCommandsUpdated() => $_has(27);
  @$pb.TagNumber(33)
  void clearAvailableCommandsUpdated() => $_clearField(33);
  @$pb.TagNumber(33)
  AvailableCommandsUpdatedEvent ensureAvailableCommandsUpdated() =>
      $_ensure(27);

  @$pb.TagNumber(34)
  SessionRolledBackEvent get sessionRolledBack => $_getN(28);
  @$pb.TagNumber(34)
  set sessionRolledBack(SessionRolledBackEvent value) => $_setField(34, value);
  @$pb.TagNumber(34)
  $core.bool hasSessionRolledBack() => $_has(28);
  @$pb.TagNumber(34)
  void clearSessionRolledBack() => $_clearField(34);
  @$pb.TagNumber(34)
  SessionRolledBackEvent ensureSessionRolledBack() => $_ensure(28);

  @$pb.TagNumber(35)
  SessionRedoneEvent get sessionRedone => $_getN(29);
  @$pb.TagNumber(35)
  set sessionRedone(SessionRedoneEvent value) => $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasSessionRedone() => $_has(29);
  @$pb.TagNumber(35)
  void clearSessionRedone() => $_clearField(35);
  @$pb.TagNumber(35)
  SessionRedoneEvent ensureSessionRedone() => $_ensure(29);

  @$pb.TagNumber(36)
  SessionControlChangedEvent get controlChanged => $_getN(30);
  @$pb.TagNumber(36)
  set controlChanged(SessionControlChangedEvent value) => $_setField(36, value);
  @$pb.TagNumber(36)
  $core.bool hasControlChanged() => $_has(30);
  @$pb.TagNumber(36)
  void clearControlChanged() => $_clearField(36);
  @$pb.TagNumber(36)
  SessionControlChangedEvent ensureControlChanged() => $_ensure(30);

  @$pb.TagNumber(37)
  ContinuationUpdatedEvent get continuationUpdated => $_getN(31);
  @$pb.TagNumber(37)
  set continuationUpdated(ContinuationUpdatedEvent value) =>
      $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasContinuationUpdated() => $_has(31);
  @$pb.TagNumber(37)
  void clearContinuationUpdated() => $_clearField(37);
  @$pb.TagNumber(37)
  ContinuationUpdatedEvent ensureContinuationUpdated() => $_ensure(31);

  @$pb.TagNumber(38)
  ContinuationCommittedEvent get continuationCommitted => $_getN(32);
  @$pb.TagNumber(38)
  set continuationCommitted(ContinuationCommittedEvent value) =>
      $_setField(38, value);
  @$pb.TagNumber(38)
  $core.bool hasContinuationCommitted() => $_has(32);
  @$pb.TagNumber(38)
  void clearContinuationCommitted() => $_clearField(38);
  @$pb.TagNumber(38)
  ContinuationCommittedEvent ensureContinuationCommitted() => $_ensure(32);

  @$pb.TagNumber(39)
  ApprovalExecutionChangedEvent get approvalExecutionChanged => $_getN(33);
  @$pb.TagNumber(39)
  set approvalExecutionChanged(ApprovalExecutionChangedEvent value) =>
      $_setField(39, value);
  @$pb.TagNumber(39)
  $core.bool hasApprovalExecutionChanged() => $_has(33);
  @$pb.TagNumber(39)
  void clearApprovalExecutionChanged() => $_clearField(39);
  @$pb.TagNumber(39)
  ApprovalExecutionChangedEvent ensureApprovalExecutionChanged() =>
      $_ensure(33);

  @$pb.TagNumber(40)
  RuntimeStateChangedEvent get runtimeStateChanged => $_getN(34);
  @$pb.TagNumber(40)
  set runtimeStateChanged(RuntimeStateChangedEvent value) =>
      $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasRuntimeStateChanged() => $_has(34);
  @$pb.TagNumber(40)
  void clearRuntimeStateChanged() => $_clearField(40);
  @$pb.TagNumber(40)
  RuntimeStateChangedEvent ensureRuntimeStateChanged() => $_ensure(34);

  @$pb.TagNumber(41)
  PlanUpdatedEvent get planUpdated => $_getN(35);
  @$pb.TagNumber(41)
  set planUpdated(PlanUpdatedEvent value) => $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasPlanUpdated() => $_has(35);
  @$pb.TagNumber(41)
  void clearPlanUpdated() => $_clearField(41);
  @$pb.TagNumber(41)
  PlanUpdatedEvent ensurePlanUpdated() => $_ensure(35);

  @$pb.TagNumber(42)
  $4.BackgroundTaskSummary get backgroundTaskUpdated => $_getN(36);
  @$pb.TagNumber(42)
  set backgroundTaskUpdated($4.BackgroundTaskSummary value) =>
      $_setField(42, value);
  @$pb.TagNumber(42)
  $core.bool hasBackgroundTaskUpdated() => $_has(36);
  @$pb.TagNumber(42)
  void clearBackgroundTaskUpdated() => $_clearField(42);
  @$pb.TagNumber(42)
  $4.BackgroundTaskSummary ensureBackgroundTaskUpdated() => $_ensure(36);

  @$pb.TagNumber(43)
  $1.NativeToolUpdatedEvent get nativeToolUpdated => $_getN(37);
  @$pb.TagNumber(43)
  set nativeToolUpdated($1.NativeToolUpdatedEvent value) =>
      $_setField(43, value);
  @$pb.TagNumber(43)
  $core.bool hasNativeToolUpdated() => $_has(37);
  @$pb.TagNumber(43)
  void clearNativeToolUpdated() => $_clearField(43);
  @$pb.TagNumber(43)
  $1.NativeToolUpdatedEvent ensureNativeToolUpdated() => $_ensure(37);

  @$pb.TagNumber(44)
  QuickShellUpdatedEvent get quickShellUpdated => $_getN(38);
  @$pb.TagNumber(44)
  set quickShellUpdated(QuickShellUpdatedEvent value) => $_setField(44, value);
  @$pb.TagNumber(44)
  $core.bool hasQuickShellUpdated() => $_has(38);
  @$pb.TagNumber(44)
  void clearQuickShellUpdated() => $_clearField(44);
  @$pb.TagNumber(44)
  QuickShellUpdatedEvent ensureQuickShellUpdated() => $_ensure(38);
}

class QuickShellUpdatedEvent extends $pb.GeneratedMessage {
  factory QuickShellUpdatedEvent({
    $core.String? messageId,
    QuickShellContentBlock? block,
  }) {
    final result = QuickShellUpdatedEvent._();
    if (messageId != null) result.messageId = messageId;
    if (block != null) result.block = block;
    return result;
  }

  QuickShellUpdatedEvent._();

  factory QuickShellUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuickShellUpdatedEvent()..mergeFromBuffer(data, registry);
  factory QuickShellUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuickShellUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QuickShellUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: QuickShellUpdatedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'messageId')
    ..aOM<QuickShellContentBlock>(2, _omitFieldNames ? '' : 'block',
        subBuilder: QuickShellContentBlock.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuickShellUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuickShellUpdatedEvent copyWith(
          void Function(QuickShellUpdatedEvent) updates) =>
      super.copyWith((message) => updates(message as QuickShellUpdatedEvent))
          as QuickShellUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QuickShellUpdatedEvent() / QuickShellUpdatedEvent.new instead')
  static QuickShellUpdatedEvent create() => QuickShellUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() => QuickShellUpdatedEvent._();
  @$core.override
  QuickShellUpdatedEvent createEmptyInstance() => QuickShellUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static QuickShellUpdatedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QuickShellUpdatedEvent>(
          QuickShellUpdatedEvent.$_createMessage);
  static QuickShellUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get messageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => $_clearField(1);

  @$pb.TagNumber(2)
  QuickShellContentBlock get block => $_getN(1);
  @$pb.TagNumber(2)
  set block(QuickShellContentBlock value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasBlock() => $_has(1);
  @$pb.TagNumber(2)
  void clearBlock() => $_clearField(2);
  @$pb.TagNumber(2)
  QuickShellContentBlock ensureBlock() => $_ensure(1);
}

/// Authoritative session runtime state projection with monotonic revision (BUG 0112).
class SessionRuntimeState extends $pb.GeneratedMessage {
  factory SessionRuntimeState({
    $fixnum.Int64? revision,
    $core.String? activeTurnId,
    $2.TurnStatus? turnStatus,
    $core.bool? waitingForDecision,
    $core.String? waitingDecisionTurnId,
    HarnessRuntimeState? harnessState,
    $core.bool? modeSwitchPending,
    $core.bool? workspaceSyncPending,
    $core.bool? interruptPending,
    QueueUpdatedEvent? queue,
    $core.Iterable<ApprovalExecution>? approvalExecutions,
    $core.bool? turnEndArchivePending,
    ArchiveWorktreeAction? turnEndArchiveAction,
    $core.String? promptSuggestion,
    $core.String? promptSuggestionTurnId,
    $2.SessionForegroundPhase? foregroundPhase,
    $2.SessionAsyncWaitSummary? asyncWait,
    $fixnum.Int64? lastMainActivityUnixMs,
  }) {
    final result = SessionRuntimeState._();
    if (revision != null) result.revision = revision;
    if (activeTurnId != null) result.activeTurnId = activeTurnId;
    if (turnStatus != null) result.turnStatus = turnStatus;
    if (waitingForDecision != null)
      result.waitingForDecision = waitingForDecision;
    if (waitingDecisionTurnId != null)
      result.waitingDecisionTurnId = waitingDecisionTurnId;
    if (harnessState != null) result.harnessState = harnessState;
    if (modeSwitchPending != null) result.modeSwitchPending = modeSwitchPending;
    if (workspaceSyncPending != null)
      result.workspaceSyncPending = workspaceSyncPending;
    if (interruptPending != null) result.interruptPending = interruptPending;
    if (queue != null) result.queue = queue;
    if (approvalExecutions != null)
      result.approvalExecutions.addAll(approvalExecutions);
    if (turnEndArchivePending != null)
      result.turnEndArchivePending = turnEndArchivePending;
    if (turnEndArchiveAction != null)
      result.turnEndArchiveAction = turnEndArchiveAction;
    if (promptSuggestion != null) result.promptSuggestion = promptSuggestion;
    if (promptSuggestionTurnId != null)
      result.promptSuggestionTurnId = promptSuggestionTurnId;
    if (foregroundPhase != null) result.foregroundPhase = foregroundPhase;
    if (asyncWait != null) result.asyncWait = asyncWait;
    if (lastMainActivityUnixMs != null)
      result.lastMainActivityUnixMs = lastMainActivityUnixMs;
    return result;
  }

  SessionRuntimeState._();

  factory SessionRuntimeState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRuntimeState()..mergeFromBuffer(data, registry);
  factory SessionRuntimeState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRuntimeState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRuntimeState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionRuntimeState.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'activeTurnId')
    ..aE<$2.TurnStatus>(3, _omitFieldNames ? '' : 'turnStatus',
        enumValues: $2.TurnStatus.values)
    ..aOB(4, _omitFieldNames ? '' : 'waitingForDecision')
    ..aOS(5, _omitFieldNames ? '' : 'waitingDecisionTurnId')
    ..aE<HarnessRuntimeState>(6, _omitFieldNames ? '' : 'harnessState',
        enumValues: HarnessRuntimeState.values)
    ..aOB(7, _omitFieldNames ? '' : 'modeSwitchPending')
    ..aOB(8, _omitFieldNames ? '' : 'workspaceSyncPending')
    ..aOB(9, _omitFieldNames ? '' : 'interruptPending')
    ..aOM<QueueUpdatedEvent>(10, _omitFieldNames ? '' : 'queue',
        subBuilder: QueueUpdatedEvent.$_createMessage)
    ..pPM<ApprovalExecution>(11, _omitFieldNames ? '' : 'approvalExecutions',
        subBuilder: ApprovalExecution.$_createMessage)
    ..aOB(12, _omitFieldNames ? '' : 'turnEndArchivePending')
    ..aE<ArchiveWorktreeAction>(
        13, _omitFieldNames ? '' : 'turnEndArchiveAction',
        enumValues: ArchiveWorktreeAction.values)
    ..aOS(14, _omitFieldNames ? '' : 'promptSuggestion')
    ..aOS(15, _omitFieldNames ? '' : 'promptSuggestionTurnId')
    ..aE<$2.SessionForegroundPhase>(
        16, _omitFieldNames ? '' : 'foregroundPhase',
        enumValues: $2.SessionForegroundPhase.values)
    ..aOM<$2.SessionAsyncWaitSummary>(17, _omitFieldNames ? '' : 'asyncWait',
        subBuilder: $2.SessionAsyncWaitSummary.$_createMessage)
    ..aInt64(18, _omitFieldNames ? '' : 'lastMainActivityUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRuntimeState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRuntimeState copyWith(void Function(SessionRuntimeState) updates) =>
      super.copyWith((message) => updates(message as SessionRuntimeState))
          as SessionRuntimeState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SessionRuntimeState() / SessionRuntimeState.new instead')
  static SessionRuntimeState create() => SessionRuntimeState._();
  static $pb.GeneratedMessage $_createMessage() => SessionRuntimeState._();
  @$core.override
  SessionRuntimeState createEmptyInstance() => SessionRuntimeState._();
  @$core.pragma('dart2js:noInline')
  static SessionRuntimeState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRuntimeState>(
          SessionRuntimeState.$_createMessage);
  static SessionRuntimeState? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get revision => $_getI64(0);
  @$pb.TagNumber(1)
  set revision($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRevision() => $_has(0);
  @$pb.TagNumber(1)
  void clearRevision() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get activeTurnId => $_getSZ(1);
  @$pb.TagNumber(2)
  set activeTurnId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActiveTurnId() => $_has(1);
  @$pb.TagNumber(2)
  void clearActiveTurnId() => $_clearField(2);

  @$pb.TagNumber(3)
  $2.TurnStatus get turnStatus => $_getN(2);
  @$pb.TagNumber(3)
  set turnStatus($2.TurnStatus value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnStatus() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnStatus() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get waitingForDecision => $_getBF(3);
  @$pb.TagNumber(4)
  set waitingForDecision($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWaitingForDecision() => $_has(3);
  @$pb.TagNumber(4)
  void clearWaitingForDecision() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get waitingDecisionTurnId => $_getSZ(4);
  @$pb.TagNumber(5)
  set waitingDecisionTurnId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWaitingDecisionTurnId() => $_has(4);
  @$pb.TagNumber(5)
  void clearWaitingDecisionTurnId() => $_clearField(5);

  @$pb.TagNumber(6)
  HarnessRuntimeState get harnessState => $_getN(5);
  @$pb.TagNumber(6)
  set harnessState(HarnessRuntimeState value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasHarnessState() => $_has(5);
  @$pb.TagNumber(6)
  void clearHarnessState() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get modeSwitchPending => $_getBF(6);
  @$pb.TagNumber(7)
  set modeSwitchPending($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasModeSwitchPending() => $_has(6);
  @$pb.TagNumber(7)
  void clearModeSwitchPending() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get workspaceSyncPending => $_getBF(7);
  @$pb.TagNumber(8)
  set workspaceSyncPending($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasWorkspaceSyncPending() => $_has(7);
  @$pb.TagNumber(8)
  void clearWorkspaceSyncPending() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get interruptPending => $_getBF(8);
  @$pb.TagNumber(9)
  set interruptPending($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasInterruptPending() => $_has(8);
  @$pb.TagNumber(9)
  void clearInterruptPending() => $_clearField(9);

  @$pb.TagNumber(10)
  QueueUpdatedEvent get queue => $_getN(9);
  @$pb.TagNumber(10)
  set queue(QueueUpdatedEvent value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasQueue() => $_has(9);
  @$pb.TagNumber(10)
  void clearQueue() => $_clearField(10);
  @$pb.TagNumber(10)
  QueueUpdatedEvent ensureQueue() => $_ensure(9);

  @$pb.TagNumber(11)
  $pb.PbList<ApprovalExecution> get approvalExecutions => $_getList(10);

  @$pb.TagNumber(12)
  $core.bool get turnEndArchivePending => $_getBF(11);
  @$pb.TagNumber(12)
  set turnEndArchivePending($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasTurnEndArchivePending() => $_has(11);
  @$pb.TagNumber(12)
  void clearTurnEndArchivePending() => $_clearField(12);

  @$pb.TagNumber(13)
  ArchiveWorktreeAction get turnEndArchiveAction => $_getN(12);
  @$pb.TagNumber(13)
  set turnEndArchiveAction(ArchiveWorktreeAction value) =>
      $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasTurnEndArchiveAction() => $_has(12);
  @$pb.TagNumber(13)
  void clearTurnEndArchiveAction() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get promptSuggestion => $_getSZ(13);
  @$pb.TagNumber(14)
  set promptSuggestion($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasPromptSuggestion() => $_has(13);
  @$pb.TagNumber(14)
  void clearPromptSuggestion() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get promptSuggestionTurnId => $_getSZ(14);
  @$pb.TagNumber(15)
  set promptSuggestionTurnId($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasPromptSuggestionTurnId() => $_has(14);
  @$pb.TagNumber(15)
  void clearPromptSuggestionTurnId() => $_clearField(15);

  @$pb.TagNumber(16)
  $2.SessionForegroundPhase get foregroundPhase => $_getN(15);
  @$pb.TagNumber(16)
  set foregroundPhase($2.SessionForegroundPhase value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasForegroundPhase() => $_has(15);
  @$pb.TagNumber(16)
  void clearForegroundPhase() => $_clearField(16);

  @$pb.TagNumber(17)
  $2.SessionAsyncWaitSummary get asyncWait => $_getN(16);
  @$pb.TagNumber(17)
  set asyncWait($2.SessionAsyncWaitSummary value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasAsyncWait() => $_has(16);
  @$pb.TagNumber(17)
  void clearAsyncWait() => $_clearField(17);
  @$pb.TagNumber(17)
  $2.SessionAsyncWaitSummary ensureAsyncWait() => $_ensure(16);

  @$pb.TagNumber(18)
  $fixnum.Int64 get lastMainActivityUnixMs => $_getI64(17);
  @$pb.TagNumber(18)
  set lastMainActivityUnixMs($fixnum.Int64 value) => $_setInt64(17, value);
  @$pb.TagNumber(18)
  $core.bool hasLastMainActivityUnixMs() => $_has(17);
  @$pb.TagNumber(18)
  void clearLastMainActivityUnixMs() => $_clearField(18);
}

class RuntimeStateChangedEvent extends $pb.GeneratedMessage {
  factory RuntimeStateChangedEvent({
    SessionRuntimeState? runtimeState,
  }) {
    final result = RuntimeStateChangedEvent._();
    if (runtimeState != null) result.runtimeState = runtimeState;
    return result;
  }

  RuntimeStateChangedEvent._();

  factory RuntimeStateChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RuntimeStateChangedEvent()..mergeFromBuffer(data, registry);
  factory RuntimeStateChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RuntimeStateChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RuntimeStateChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RuntimeStateChangedEvent.$_createMessage)
    ..aOM<SessionRuntimeState>(1, _omitFieldNames ? '' : 'runtimeState',
        subBuilder: SessionRuntimeState.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RuntimeStateChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RuntimeStateChangedEvent copyWith(
          void Function(RuntimeStateChangedEvent) updates) =>
      super.copyWith((message) => updates(message as RuntimeStateChangedEvent))
          as RuntimeStateChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RuntimeStateChangedEvent() / RuntimeStateChangedEvent.new instead')
  static RuntimeStateChangedEvent create() => RuntimeStateChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() => RuntimeStateChangedEvent._();
  @$core.override
  RuntimeStateChangedEvent createEmptyInstance() =>
      RuntimeStateChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static RuntimeStateChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RuntimeStateChangedEvent>(
          RuntimeStateChangedEvent.$_createMessage);
  static RuntimeStateChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  SessionRuntimeState get runtimeState => $_getN(0);
  @$pb.TagNumber(1)
  set runtimeState(SessionRuntimeState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRuntimeState() => $_has(0);
  @$pb.TagNumber(1)
  void clearRuntimeState() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionRuntimeState ensureRuntimeState() => $_ensure(0);
}

class SessionControlChangedEvent extends $pb.GeneratedMessage {
  factory SessionControlChangedEvent({
    $2.SessionControlMode? previousMode,
    $2.SessionControlMode? currentMode,
    $core.String? changedByClientId,
    $core.String? handbackSummary,
  }) {
    final result = SessionControlChangedEvent._();
    if (previousMode != null) result.previousMode = previousMode;
    if (currentMode != null) result.currentMode = currentMode;
    if (changedByClientId != null) result.changedByClientId = changedByClientId;
    if (handbackSummary != null) result.handbackSummary = handbackSummary;
    return result;
  }

  SessionControlChangedEvent._();

  factory SessionControlChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionControlChangedEvent()..mergeFromBuffer(data, registry);
  factory SessionControlChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionControlChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionControlChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionControlChangedEvent.$_createMessage)
    ..aE<$2.SessionControlMode>(1, _omitFieldNames ? '' : 'previousMode',
        enumValues: $2.SessionControlMode.values)
    ..aE<$2.SessionControlMode>(2, _omitFieldNames ? '' : 'currentMode',
        enumValues: $2.SessionControlMode.values)
    ..aOS(3, _omitFieldNames ? '' : 'changedByClientId')
    ..aOS(4, _omitFieldNames ? '' : 'handbackSummary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionControlChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionControlChangedEvent copyWith(
          void Function(SessionControlChangedEvent) updates) =>
      super.copyWith(
              (message) => updates(message as SessionControlChangedEvent))
          as SessionControlChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionControlChangedEvent() / SessionControlChangedEvent.new instead')
  static SessionControlChangedEvent create() => SessionControlChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      SessionControlChangedEvent._();
  @$core.override
  SessionControlChangedEvent createEmptyInstance() =>
      SessionControlChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static SessionControlChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionControlChangedEvent>(
          SessionControlChangedEvent.$_createMessage);
  static SessionControlChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $2.SessionControlMode get previousMode => $_getN(0);
  @$pb.TagNumber(1)
  set previousMode($2.SessionControlMode value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPreviousMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreviousMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.SessionControlMode get currentMode => $_getN(1);
  @$pb.TagNumber(2)
  set currentMode($2.SessionControlMode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCurrentMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCurrentMode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get changedByClientId => $_getSZ(2);
  @$pb.TagNumber(3)
  set changedByClientId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChangedByClientId() => $_has(2);
  @$pb.TagNumber(3)
  void clearChangedByClientId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get handbackSummary => $_getSZ(3);
  @$pb.TagNumber(4)
  set handbackSummary($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHandbackSummary() => $_has(3);
  @$pb.TagNumber(4)
  void clearHandbackSummary() => $_clearField(4);
}

class WatchAttachedEvent extends $pb.GeneratedMessage {
  factory WatchAttachedEvent({
    $core.String? daemonEpoch,
    $fixnum.Int64? latestSeq,
    $fixnum.Int64? replayFromSeq,
    $2.HarnessKind? harnessKind,
    $2.HarnessCapabilities? harnessCapabilities,
    $core.String? activeTurnId,
    $2.TurnStatus? turnStatus,
    $core.Iterable<PendingApproval>? pendingApprovals,
    $core.Iterable<$2.SessionConfigOption>? configOptions,
    $core.Iterable<ExternalSubagentSnapshot>? externalSubagents,
    $core.Iterable<$2.SlashCommandInfo>? availableCommands,
    $2.SessionControlMode? controlMode,
    $core.String? providerId,
    QueueUpdatedEvent? deliveryQueue,
    $2.StreamRecoveryInfo? recovery,
    SessionRuntimeState? runtimeState,
    $core.String? accountId,
    $core.String? accountLabel,
    $core.Iterable<SessionPlanSnapshot>? plans,
    $core.Iterable<$4.BackgroundTaskSummary>? sessionTasks,
    ContextWindowMetrics? latestContextWindow,
  }) {
    final result = WatchAttachedEvent._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (latestSeq != null) result.latestSeq = latestSeq;
    if (replayFromSeq != null) result.replayFromSeq = replayFromSeq;
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (harnessCapabilities != null)
      result.harnessCapabilities = harnessCapabilities;
    if (activeTurnId != null) result.activeTurnId = activeTurnId;
    if (turnStatus != null) result.turnStatus = turnStatus;
    if (pendingApprovals != null)
      result.pendingApprovals.addAll(pendingApprovals);
    if (configOptions != null) result.configOptions.addAll(configOptions);
    if (externalSubagents != null)
      result.externalSubagents.addAll(externalSubagents);
    if (availableCommands != null)
      result.availableCommands.addAll(availableCommands);
    if (controlMode != null) result.controlMode = controlMode;
    if (providerId != null) result.providerId = providerId;
    if (deliveryQueue != null) result.deliveryQueue = deliveryQueue;
    if (recovery != null) result.recovery = recovery;
    if (runtimeState != null) result.runtimeState = runtimeState;
    if (accountId != null) result.accountId = accountId;
    if (accountLabel != null) result.accountLabel = accountLabel;
    if (plans != null) result.plans.addAll(plans);
    if (sessionTasks != null) result.sessionTasks.addAll(sessionTasks);
    if (latestContextWindow != null)
      result.latestContextWindow = latestContextWindow;
    return result;
  }

  WatchAttachedEvent._();

  factory WatchAttachedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchAttachedEvent()..mergeFromBuffer(data, registry);
  factory WatchAttachedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchAttachedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchAttachedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: WatchAttachedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonEpoch')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'latestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'replayFromSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<$2.HarnessKind>(4, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $2.HarnessKind.values)
    ..aOM<$2.HarnessCapabilities>(
        5, _omitFieldNames ? '' : 'harnessCapabilities',
        subBuilder: $2.HarnessCapabilities.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'activeTurnId')
    ..aE<$2.TurnStatus>(7, _omitFieldNames ? '' : 'turnStatus',
        enumValues: $2.TurnStatus.values)
    ..pPM<PendingApproval>(8, _omitFieldNames ? '' : 'pendingApprovals',
        subBuilder: PendingApproval.$_createMessage)
    ..pPM<$2.SessionConfigOption>(9, _omitFieldNames ? '' : 'configOptions',
        subBuilder: $2.SessionConfigOption.$_createMessage)
    ..pPM<ExternalSubagentSnapshot>(
        10, _omitFieldNames ? '' : 'externalSubagents',
        subBuilder: ExternalSubagentSnapshot.$_createMessage)
    ..pPM<$2.SlashCommandInfo>(11, _omitFieldNames ? '' : 'availableCommands',
        subBuilder: $2.SlashCommandInfo.$_createMessage)
    ..aE<$2.SessionControlMode>(12, _omitFieldNames ? '' : 'controlMode',
        enumValues: $2.SessionControlMode.values)
    ..aOS(13, _omitFieldNames ? '' : 'providerId')
    ..aOM<QueueUpdatedEvent>(14, _omitFieldNames ? '' : 'deliveryQueue',
        subBuilder: QueueUpdatedEvent.$_createMessage)
    ..aOM<$2.StreamRecoveryInfo>(15, _omitFieldNames ? '' : 'recovery',
        subBuilder: $2.StreamRecoveryInfo.$_createMessage)
    ..aOM<SessionRuntimeState>(16, _omitFieldNames ? '' : 'runtimeState',
        subBuilder: SessionRuntimeState.$_createMessage)
    ..aOS(17, _omitFieldNames ? '' : 'accountId')
    ..aOS(18, _omitFieldNames ? '' : 'accountLabel')
    ..pPM<SessionPlanSnapshot>(19, _omitFieldNames ? '' : 'plans',
        subBuilder: SessionPlanSnapshot.$_createMessage)
    ..pPM<$4.BackgroundTaskSummary>(20, _omitFieldNames ? '' : 'sessionTasks',
        subBuilder: $4.BackgroundTaskSummary.$_createMessage)
    ..aOM<ContextWindowMetrics>(
        21, _omitFieldNames ? '' : 'latestContextWindow',
        subBuilder: ContextWindowMetrics.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchAttachedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchAttachedEvent copyWith(void Function(WatchAttachedEvent) updates) =>
      super.copyWith((message) => updates(message as WatchAttachedEvent))
          as WatchAttachedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WatchAttachedEvent() / WatchAttachedEvent.new instead')
  static WatchAttachedEvent create() => WatchAttachedEvent._();
  static $pb.GeneratedMessage $_createMessage() => WatchAttachedEvent._();
  @$core.override
  WatchAttachedEvent createEmptyInstance() => WatchAttachedEvent._();
  @$core.pragma('dart2js:noInline')
  static WatchAttachedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchAttachedEvent>(
          WatchAttachedEvent.$_createMessage);
  static WatchAttachedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonEpoch => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonEpoch($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonEpoch() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get latestSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set latestSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatestSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatestSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get replayFromSeq => $_getI64(2);
  @$pb.TagNumber(3)
  set replayFromSeq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReplayFromSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearReplayFromSeq() => $_clearField(3);

  @$pb.TagNumber(4)
  $2.HarnessKind get harnessKind => $_getN(3);
  @$pb.TagNumber(4)
  set harnessKind($2.HarnessKind value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasHarnessKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearHarnessKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $2.HarnessCapabilities get harnessCapabilities => $_getN(4);
  @$pb.TagNumber(5)
  set harnessCapabilities($2.HarnessCapabilities value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasHarnessCapabilities() => $_has(4);
  @$pb.TagNumber(5)
  void clearHarnessCapabilities() => $_clearField(5);
  @$pb.TagNumber(5)
  $2.HarnessCapabilities ensureHarnessCapabilities() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.String get activeTurnId => $_getSZ(5);
  @$pb.TagNumber(6)
  set activeTurnId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasActiveTurnId() => $_has(5);
  @$pb.TagNumber(6)
  void clearActiveTurnId() => $_clearField(6);

  @$pb.TagNumber(7)
  $2.TurnStatus get turnStatus => $_getN(6);
  @$pb.TagNumber(7)
  set turnStatus($2.TurnStatus value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasTurnStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearTurnStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<PendingApproval> get pendingApprovals => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<$2.SessionConfigOption> get configOptions => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<ExternalSubagentSnapshot> get externalSubagents => $_getList(9);

  @$pb.TagNumber(11)
  $pb.PbList<$2.SlashCommandInfo> get availableCommands => $_getList(10);

  @$pb.TagNumber(12)
  $2.SessionControlMode get controlMode => $_getN(11);
  @$pb.TagNumber(12)
  set controlMode($2.SessionControlMode value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasControlMode() => $_has(11);
  @$pb.TagNumber(12)
  void clearControlMode() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get providerId => $_getSZ(12);
  @$pb.TagNumber(13)
  set providerId($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasProviderId() => $_has(12);
  @$pb.TagNumber(13)
  void clearProviderId() => $_clearField(13);

  @$pb.TagNumber(14)
  QueueUpdatedEvent get deliveryQueue => $_getN(13);
  @$pb.TagNumber(14)
  set deliveryQueue(QueueUpdatedEvent value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasDeliveryQueue() => $_has(13);
  @$pb.TagNumber(14)
  void clearDeliveryQueue() => $_clearField(14);
  @$pb.TagNumber(14)
  QueueUpdatedEvent ensureDeliveryQueue() => $_ensure(13);

  @$pb.TagNumber(15)
  $2.StreamRecoveryInfo get recovery => $_getN(14);
  @$pb.TagNumber(15)
  set recovery($2.StreamRecoveryInfo value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasRecovery() => $_has(14);
  @$pb.TagNumber(15)
  void clearRecovery() => $_clearField(15);
  @$pb.TagNumber(15)
  $2.StreamRecoveryInfo ensureRecovery() => $_ensure(14);

  @$pb.TagNumber(16)
  SessionRuntimeState get runtimeState => $_getN(15);
  @$pb.TagNumber(16)
  set runtimeState(SessionRuntimeState value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasRuntimeState() => $_has(15);
  @$pb.TagNumber(16)
  void clearRuntimeState() => $_clearField(16);
  @$pb.TagNumber(16)
  SessionRuntimeState ensureRuntimeState() => $_ensure(15);

  @$pb.TagNumber(17)
  $core.String get accountId => $_getSZ(16);
  @$pb.TagNumber(17)
  set accountId($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasAccountId() => $_has(16);
  @$pb.TagNumber(17)
  void clearAccountId() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get accountLabel => $_getSZ(17);
  @$pb.TagNumber(18)
  set accountLabel($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasAccountLabel() => $_has(17);
  @$pb.TagNumber(18)
  void clearAccountLabel() => $_clearField(18);

  @$pb.TagNumber(19)
  $pb.PbList<SessionPlanSnapshot> get plans => $_getList(18);

  @$pb.TagNumber(20)
  $pb.PbList<$4.BackgroundTaskSummary> get sessionTasks => $_getList(19);

  @$pb.TagNumber(21)
  ContextWindowMetrics get latestContextWindow => $_getN(20);
  @$pb.TagNumber(21)
  set latestContextWindow(ContextWindowMetrics value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasLatestContextWindow() => $_has(20);
  @$pb.TagNumber(21)
  void clearLatestContextWindow() => $_clearField(21);
  @$pb.TagNumber(21)
  ContextWindowMetrics ensureLatestContextWindow() => $_ensure(20);
}

/// 规范化后的单条执行步骤条目（design/0075）。
class SessionPlanEntry extends $pb.GeneratedMessage {
  factory SessionPlanEntry({
    $core.String? id,
    $core.String? content,
    $core.String? activeLabel,
    $core.String? description,
    PlanEntryStatus? status,
    $core.String? priority,
    $core.Iterable<$core.String>? blockedBy,
    $core.String? owner,
  }) {
    final result = SessionPlanEntry._();
    if (id != null) result.id = id;
    if (content != null) result.content = content;
    if (activeLabel != null) result.activeLabel = activeLabel;
    if (description != null) result.description = description;
    if (status != null) result.status = status;
    if (priority != null) result.priority = priority;
    if (blockedBy != null) result.blockedBy.addAll(blockedBy);
    if (owner != null) result.owner = owner;
    return result;
  }

  SessionPlanEntry._();

  factory SessionPlanEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionPlanEntry()..mergeFromBuffer(data, registry);
  factory SessionPlanEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionPlanEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionPlanEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionPlanEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'content')
    ..aOS(3, _omitFieldNames ? '' : 'activeLabel')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aE<PlanEntryStatus>(5, _omitFieldNames ? '' : 'status',
        enumValues: PlanEntryStatus.values)
    ..aOS(6, _omitFieldNames ? '' : 'priority')
    ..pPS(7, _omitFieldNames ? '' : 'blockedBy')
    ..aOS(8, _omitFieldNames ? '' : 'owner')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionPlanEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionPlanEntry copyWith(void Function(SessionPlanEntry) updates) =>
      super.copyWith((message) => updates(message as SessionPlanEntry))
          as SessionPlanEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionPlanEntry() / SessionPlanEntry.new instead')
  static SessionPlanEntry create() => SessionPlanEntry._();
  static $pb.GeneratedMessage $_createMessage() => SessionPlanEntry._();
  @$core.override
  SessionPlanEntry createEmptyInstance() => SessionPlanEntry._();
  @$core.pragma('dart2js:noInline')
  static SessionPlanEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionPlanEntry>(
          SessionPlanEntry.$_createMessage);
  static SessionPlanEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get content => $_getSZ(1);
  @$pb.TagNumber(2)
  set content($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get activeLabel => $_getSZ(2);
  @$pb.TagNumber(3)
  set activeLabel($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActiveLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearActiveLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  PlanEntryStatus get status => $_getN(4);
  @$pb.TagNumber(5)
  set status(PlanEntryStatus value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasStatus() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatus() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get priority => $_getSZ(5);
  @$pb.TagNumber(6)
  set priority($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPriority() => $_has(5);
  @$pb.TagNumber(6)
  void clearPriority() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get blockedBy => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get owner => $_getSZ(7);
  @$pb.TagNumber(8)
  set owner($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOwner() => $_has(7);
  @$pb.TagNumber(8)
  void clearOwner() => $_clearField(8);
}

/// 某个 (subagent_id, plan_id) 槽位的权威执行计划快照（design/0075）。
class SessionPlanSnapshot extends $pb.GeneratedMessage {
  factory SessionPlanSnapshot({
    $core.String? planId,
    $core.String? subagentId,
    PlanKind? kind,
    $core.String? title,
    $core.String? explanation,
    $core.Iterable<SessionPlanEntry>? entries,
    $core.String? markdownContent,
    $core.String? filePath,
    $core.String? turnId,
    $fixnum.Int64? revision,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = SessionPlanSnapshot._();
    if (planId != null) result.planId = planId;
    if (subagentId != null) result.subagentId = subagentId;
    if (kind != null) result.kind = kind;
    if (title != null) result.title = title;
    if (explanation != null) result.explanation = explanation;
    if (entries != null) result.entries.addAll(entries);
    if (markdownContent != null) result.markdownContent = markdownContent;
    if (filePath != null) result.filePath = filePath;
    if (turnId != null) result.turnId = turnId;
    if (revision != null) result.revision = revision;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  SessionPlanSnapshot._();

  factory SessionPlanSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionPlanSnapshot()..mergeFromBuffer(data, registry);
  factory SessionPlanSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionPlanSnapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionPlanSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionPlanSnapshot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'planId')
    ..aOS(2, _omitFieldNames ? '' : 'subagentId')
    ..aE<PlanKind>(3, _omitFieldNames ? '' : 'kind',
        enumValues: PlanKind.values)
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'explanation')
    ..pPM<SessionPlanEntry>(6, _omitFieldNames ? '' : 'entries',
        subBuilder: SessionPlanEntry.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'markdownContent')
    ..aOS(8, _omitFieldNames ? '' : 'filePath')
    ..aOS(9, _omitFieldNames ? '' : 'turnId')
    ..a<$fixnum.Int64>(
        10, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(11, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionPlanSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionPlanSnapshot copyWith(void Function(SessionPlanSnapshot) updates) =>
      super.copyWith((message) => updates(message as SessionPlanSnapshot))
          as SessionPlanSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SessionPlanSnapshot() / SessionPlanSnapshot.new instead')
  static SessionPlanSnapshot create() => SessionPlanSnapshot._();
  static $pb.GeneratedMessage $_createMessage() => SessionPlanSnapshot._();
  @$core.override
  SessionPlanSnapshot createEmptyInstance() => SessionPlanSnapshot._();
  @$core.pragma('dart2js:noInline')
  static SessionPlanSnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionPlanSnapshot>(
          SessionPlanSnapshot.$_createMessage);
  static SessionPlanSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get planId => $_getSZ(0);
  @$pb.TagNumber(1)
  set planId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlanId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlanId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get subagentId => $_getSZ(1);
  @$pb.TagNumber(2)
  set subagentId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSubagentId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubagentId() => $_clearField(2);

  @$pb.TagNumber(3)
  PlanKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind(PlanKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get explanation => $_getSZ(4);
  @$pb.TagNumber(5)
  set explanation($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasExplanation() => $_has(4);
  @$pb.TagNumber(5)
  void clearExplanation() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<SessionPlanEntry> get entries => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get markdownContent => $_getSZ(6);
  @$pb.TagNumber(7)
  set markdownContent($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMarkdownContent() => $_has(6);
  @$pb.TagNumber(7)
  void clearMarkdownContent() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get filePath => $_getSZ(7);
  @$pb.TagNumber(8)
  set filePath($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFilePath() => $_has(7);
  @$pb.TagNumber(8)
  void clearFilePath() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get turnId => $_getSZ(8);
  @$pb.TagNumber(9)
  set turnId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasTurnId() => $_has(8);
  @$pb.TagNumber(9)
  void clearTurnId() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get revision => $_getI64(9);
  @$pb.TagNumber(10)
  set revision($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasRevision() => $_has(9);
  @$pb.TagNumber(10)
  void clearRevision() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get updatedUnixMs => $_getI64(10);
  @$pb.TagNumber(11)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasUpdatedUnixMs() => $_has(10);
  @$pb.TagNumber(11)
  void clearUpdatedUnixMs() => $_clearField(11);
}

/// 会话执行计划增量更新或移除事件（design/0075）。
class PlanUpdatedEvent extends $pb.GeneratedMessage {
  factory PlanUpdatedEvent({
    SessionPlanSnapshot? plan,
    $core.bool? removed,
  }) {
    final result = PlanUpdatedEvent._();
    if (plan != null) result.plan = plan;
    if (removed != null) result.removed = removed;
    return result;
  }

  PlanUpdatedEvent._();

  factory PlanUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlanUpdatedEvent()..mergeFromBuffer(data, registry);
  factory PlanUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlanUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlanUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PlanUpdatedEvent.$_createMessage)
    ..aOM<SessionPlanSnapshot>(1, _omitFieldNames ? '' : 'plan',
        subBuilder: SessionPlanSnapshot.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'removed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlanUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlanUpdatedEvent copyWith(void Function(PlanUpdatedEvent) updates) =>
      super.copyWith((message) => updates(message as PlanUpdatedEvent))
          as PlanUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PlanUpdatedEvent() / PlanUpdatedEvent.new instead')
  static PlanUpdatedEvent create() => PlanUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() => PlanUpdatedEvent._();
  @$core.override
  PlanUpdatedEvent createEmptyInstance() => PlanUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static PlanUpdatedEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PlanUpdatedEvent>(
          PlanUpdatedEvent.$_createMessage);
  static PlanUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  SessionPlanSnapshot get plan => $_getN(0);
  @$pb.TagNumber(1)
  set plan(SessionPlanSnapshot value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPlan() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlan() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionPlanSnapshot ensurePlan() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get removed => $_getBF(1);
  @$pb.TagNumber(2)
  set removed($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemoved() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemoved() => $_clearField(2);
}

class SessionHeartbeatEvent extends $pb.GeneratedMessage {
  factory SessionHeartbeatEvent({
    $core.String? daemonEpoch,
    $fixnum.Int64? latestSeq,
  }) {
    final result = SessionHeartbeatEvent._();
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (latestSeq != null) result.latestSeq = latestSeq;
    return result;
  }

  SessionHeartbeatEvent._();

  factory SessionHeartbeatEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionHeartbeatEvent()..mergeFromBuffer(data, registry);
  factory SessionHeartbeatEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionHeartbeatEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionHeartbeatEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionHeartbeatEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonEpoch')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'latestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionHeartbeatEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionHeartbeatEvent copyWith(
          void Function(SessionHeartbeatEvent) updates) =>
      super.copyWith((message) => updates(message as SessionHeartbeatEvent))
          as SessionHeartbeatEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionHeartbeatEvent() / SessionHeartbeatEvent.new instead')
  static SessionHeartbeatEvent create() => SessionHeartbeatEvent._();
  static $pb.GeneratedMessage $_createMessage() => SessionHeartbeatEvent._();
  @$core.override
  SessionHeartbeatEvent createEmptyInstance() => SessionHeartbeatEvent._();
  @$core.pragma('dart2js:noInline')
  static SessionHeartbeatEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionHeartbeatEvent>(
          SessionHeartbeatEvent.$_createMessage);
  static SessionHeartbeatEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonEpoch => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonEpoch($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonEpoch() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get latestSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set latestSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatestSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatestSeq() => $_clearField(2);
}

class StreamGapEvent extends $pb.GeneratedMessage {
  factory StreamGapEvent({
    $fixnum.Int64? requestedAfterSeq,
    $fixnum.Int64? earliestAvailableSeq,
    $fixnum.Int64? latestSeq,
    $core.String? reason,
    $2.StreamRecoveryInfo? recovery,
  }) {
    final result = StreamGapEvent._();
    if (requestedAfterSeq != null) result.requestedAfterSeq = requestedAfterSeq;
    if (earliestAvailableSeq != null)
      result.earliestAvailableSeq = earliestAvailableSeq;
    if (latestSeq != null) result.latestSeq = latestSeq;
    if (reason != null) result.reason = reason;
    if (recovery != null) result.recovery = recovery;
    return result;
  }

  StreamGapEvent._();

  factory StreamGapEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StreamGapEvent()..mergeFromBuffer(data, registry);
  factory StreamGapEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StreamGapEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StreamGapEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: StreamGapEvent.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'requestedAfterSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'earliestAvailableSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'latestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'reason')
    ..aOM<$2.StreamRecoveryInfo>(5, _omitFieldNames ? '' : 'recovery',
        subBuilder: $2.StreamRecoveryInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StreamGapEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StreamGapEvent copyWith(void Function(StreamGapEvent) updates) =>
      super.copyWith((message) => updates(message as StreamGapEvent))
          as StreamGapEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StreamGapEvent() / StreamGapEvent.new instead')
  static StreamGapEvent create() => StreamGapEvent._();
  static $pb.GeneratedMessage $_createMessage() => StreamGapEvent._();
  @$core.override
  StreamGapEvent createEmptyInstance() => StreamGapEvent._();
  @$core.pragma('dart2js:noInline')
  static StreamGapEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamGapEvent>(
          StreamGapEvent.$_createMessage);
  static StreamGapEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get requestedAfterSeq => $_getI64(0);
  @$pb.TagNumber(1)
  set requestedAfterSeq($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestedAfterSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestedAfterSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get earliestAvailableSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set earliestAvailableSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEarliestAvailableSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearEarliestAvailableSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get latestSeq => $_getI64(2);
  @$pb.TagNumber(3)
  set latestSeq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLatestSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearLatestSeq() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reason => $_getSZ(3);
  @$pb.TagNumber(4)
  set reason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearReason() => $_clearField(4);

  @$pb.TagNumber(5)
  $2.StreamRecoveryInfo get recovery => $_getN(4);
  @$pb.TagNumber(5)
  set recovery($2.StreamRecoveryInfo value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasRecovery() => $_has(4);
  @$pb.TagNumber(5)
  void clearRecovery() => $_clearField(5);
  @$pb.TagNumber(5)
  $2.StreamRecoveryInfo ensureRecovery() => $_ensure(4);
}

class UserTurnCommittedEvent extends $pb.GeneratedMessage {
  factory UserTurnCommittedEvent({
    $core.String? messageId,
    $core.String? clientCmdId,
    $core.String? clientId,
    $core.String? prompt,
    $core.Iterable<$core.String>? mentions,
    $core.Iterable<AttachmentContentBlock>? attachments,
    RequestedModel? requestedModel,
    $core.Iterable<$core.String>? sourceDeliveryIds,
  }) {
    final result = UserTurnCommittedEvent._();
    if (messageId != null) result.messageId = messageId;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (clientId != null) result.clientId = clientId;
    if (prompt != null) result.prompt = prompt;
    if (mentions != null) result.mentions.addAll(mentions);
    if (attachments != null) result.attachments.addAll(attachments);
    if (requestedModel != null) result.requestedModel = requestedModel;
    if (sourceDeliveryIds != null)
      result.sourceDeliveryIds.addAll(sourceDeliveryIds);
    return result;
  }

  UserTurnCommittedEvent._();

  factory UserTurnCommittedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserTurnCommittedEvent()..mergeFromBuffer(data, registry);
  factory UserTurnCommittedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserTurnCommittedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserTurnCommittedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UserTurnCommittedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'messageId')
    ..aOS(2, _omitFieldNames ? '' : 'clientCmdId')
    ..aOS(3, _omitFieldNames ? '' : 'clientId')
    ..aOS(4, _omitFieldNames ? '' : 'prompt')
    ..pPS(5, _omitFieldNames ? '' : 'mentions')
    ..pPM<AttachmentContentBlock>(6, _omitFieldNames ? '' : 'attachments',
        subBuilder: AttachmentContentBlock.$_createMessage)
    ..aOM<RequestedModel>(7, _omitFieldNames ? '' : 'requestedModel',
        subBuilder: RequestedModel.$_createMessage)
    ..pPS(8, _omitFieldNames ? '' : 'sourceDeliveryIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserTurnCommittedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserTurnCommittedEvent copyWith(
          void Function(UserTurnCommittedEvent) updates) =>
      super.copyWith((message) => updates(message as UserTurnCommittedEvent))
          as UserTurnCommittedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UserTurnCommittedEvent() / UserTurnCommittedEvent.new instead')
  static UserTurnCommittedEvent create() => UserTurnCommittedEvent._();
  static $pb.GeneratedMessage $_createMessage() => UserTurnCommittedEvent._();
  @$core.override
  UserTurnCommittedEvent createEmptyInstance() => UserTurnCommittedEvent._();
  @$core.pragma('dart2js:noInline')
  static UserTurnCommittedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UserTurnCommittedEvent>(
          UserTurnCommittedEvent.$_createMessage);
  static UserTurnCommittedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get messageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientCmdId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientCmdId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientCmdId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientCmdId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get clientId => $_getSZ(2);
  @$pb.TagNumber(3)
  set clientId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClientId() => $_has(2);
  @$pb.TagNumber(3)
  void clearClientId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get prompt => $_getSZ(3);
  @$pb.TagNumber(4)
  set prompt($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPrompt() => $_has(3);
  @$pb.TagNumber(4)
  void clearPrompt() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get mentions => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<AttachmentContentBlock> get attachments => $_getList(5);

  @$pb.TagNumber(7)
  RequestedModel get requestedModel => $_getN(6);
  @$pb.TagNumber(7)
  set requestedModel(RequestedModel value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRequestedModel() => $_has(6);
  @$pb.TagNumber(7)
  void clearRequestedModel() => $_clearField(7);
  @$pb.TagNumber(7)
  RequestedModel ensureRequestedModel() => $_ensure(6);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get sourceDeliveryIds => $_getList(7);
}

class SteerCommittedEvent extends $pb.GeneratedMessage {
  factory SteerCommittedEvent({
    $core.String? clientCmdId,
    $core.String? clientId,
    $core.String? text,
    $core.String? messageId,
    $core.Iterable<$core.String>? mentions,
    $core.Iterable<AttachmentContentBlock>? attachments,
  }) {
    final result = SteerCommittedEvent._();
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (clientId != null) result.clientId = clientId;
    if (text != null) result.text = text;
    if (messageId != null) result.messageId = messageId;
    if (mentions != null) result.mentions.addAll(mentions);
    if (attachments != null) result.attachments.addAll(attachments);
    return result;
  }

  SteerCommittedEvent._();

  factory SteerCommittedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SteerCommittedEvent()..mergeFromBuffer(data, registry);
  factory SteerCommittedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SteerCommittedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SteerCommittedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SteerCommittedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'clientCmdId')
    ..aOS(2, _omitFieldNames ? '' : 'clientId')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..aOS(4, _omitFieldNames ? '' : 'messageId')
    ..pPS(5, _omitFieldNames ? '' : 'mentions')
    ..pPM<AttachmentContentBlock>(6, _omitFieldNames ? '' : 'attachments',
        subBuilder: AttachmentContentBlock.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SteerCommittedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SteerCommittedEvent copyWith(void Function(SteerCommittedEvent) updates) =>
      super.copyWith((message) => updates(message as SteerCommittedEvent))
          as SteerCommittedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SteerCommittedEvent() / SteerCommittedEvent.new instead')
  static SteerCommittedEvent create() => SteerCommittedEvent._();
  static $pb.GeneratedMessage $_createMessage() => SteerCommittedEvent._();
  @$core.override
  SteerCommittedEvent createEmptyInstance() => SteerCommittedEvent._();
  @$core.pragma('dart2js:noInline')
  static SteerCommittedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SteerCommittedEvent>(
          SteerCommittedEvent.$_createMessage);
  static SteerCommittedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientCmdId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientCmdId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientCmdId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientCmdId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get messageId => $_getSZ(3);
  @$pb.TagNumber(4)
  set messageId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMessageId() => $_has(3);
  @$pb.TagNumber(4)
  void clearMessageId() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get mentions => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<AttachmentContentBlock> get attachments => $_getList(5);
}

class FollowUpCommittedEvent extends $pb.GeneratedMessage {
  factory FollowUpCommittedEvent({
    $core.String? clientCmdId,
    $core.String? clientId,
    $core.String? text,
  }) {
    final result = FollowUpCommittedEvent._();
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (clientId != null) result.clientId = clientId;
    if (text != null) result.text = text;
    return result;
  }

  FollowUpCommittedEvent._();

  factory FollowUpCommittedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FollowUpCommittedEvent()..mergeFromBuffer(data, registry);
  factory FollowUpCommittedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FollowUpCommittedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FollowUpCommittedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: FollowUpCommittedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'clientCmdId')
    ..aOS(2, _omitFieldNames ? '' : 'clientId')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FollowUpCommittedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FollowUpCommittedEvent copyWith(
          void Function(FollowUpCommittedEvent) updates) =>
      super.copyWith((message) => updates(message as FollowUpCommittedEvent))
          as FollowUpCommittedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FollowUpCommittedEvent() / FollowUpCommittedEvent.new instead')
  static FollowUpCommittedEvent create() => FollowUpCommittedEvent._();
  static $pb.GeneratedMessage $_createMessage() => FollowUpCommittedEvent._();
  @$core.override
  FollowUpCommittedEvent createEmptyInstance() => FollowUpCommittedEvent._();
  @$core.pragma('dart2js:noInline')
  static FollowUpCommittedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FollowUpCommittedEvent>(
          FollowUpCommittedEvent.$_createMessage);
  static FollowUpCommittedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientCmdId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientCmdId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientCmdId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientCmdId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);
}

class TurnAbortedEvent extends $pb.GeneratedMessage {
  factory TurnAbortedEvent({
    $core.String? clientCmdId,
    $core.String? clientId,
    $core.String? reason,
  }) {
    final result = TurnAbortedEvent._();
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (clientId != null) result.clientId = clientId;
    if (reason != null) result.reason = reason;
    return result;
  }

  TurnAbortedEvent._();

  factory TurnAbortedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TurnAbortedEvent()..mergeFromBuffer(data, registry);
  factory TurnAbortedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TurnAbortedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TurnAbortedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TurnAbortedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'clientCmdId')
    ..aOS(2, _omitFieldNames ? '' : 'clientId')
    ..aOS(3, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TurnAbortedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TurnAbortedEvent copyWith(void Function(TurnAbortedEvent) updates) =>
      super.copyWith((message) => updates(message as TurnAbortedEvent))
          as TurnAbortedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TurnAbortedEvent() / TurnAbortedEvent.new instead')
  static TurnAbortedEvent create() => TurnAbortedEvent._();
  static $pb.GeneratedMessage $_createMessage() => TurnAbortedEvent._();
  @$core.override
  TurnAbortedEvent createEmptyInstance() => TurnAbortedEvent._();
  @$core.pragma('dart2js:noInline')
  static TurnAbortedEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TurnAbortedEvent>(
          TurnAbortedEvent.$_createMessage);
  static TurnAbortedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientCmdId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientCmdId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientCmdId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientCmdId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get reason => $_getSZ(2);
  @$pb.TagNumber(3)
  set reason($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearReason() => $_clearField(3);
}

class TextDeltaEvent extends $pb.GeneratedMessage {
  factory TextDeltaEvent({
    $core.String? itemId,
    $core.String? delta,
    $core.String? subagentId,
  }) {
    final result = TextDeltaEvent._();
    if (itemId != null) result.itemId = itemId;
    if (delta != null) result.delta = delta;
    if (subagentId != null) result.subagentId = subagentId;
    return result;
  }

  TextDeltaEvent._();

  factory TextDeltaEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TextDeltaEvent()..mergeFromBuffer(data, registry);
  factory TextDeltaEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TextDeltaEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TextDeltaEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TextDeltaEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'itemId')
    ..aOS(2, _omitFieldNames ? '' : 'delta')
    ..aOS(3, _omitFieldNames ? '' : 'subagentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TextDeltaEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TextDeltaEvent copyWith(void Function(TextDeltaEvent) updates) =>
      super.copyWith((message) => updates(message as TextDeltaEvent))
          as TextDeltaEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TextDeltaEvent() / TextDeltaEvent.new instead')
  static TextDeltaEvent create() => TextDeltaEvent._();
  static $pb.GeneratedMessage $_createMessage() => TextDeltaEvent._();
  @$core.override
  TextDeltaEvent createEmptyInstance() => TextDeltaEvent._();
  @$core.pragma('dart2js:noInline')
  static TextDeltaEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TextDeltaEvent>(
          TextDeltaEvent.$_createMessage);
  static TextDeltaEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemId => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get delta => $_getSZ(1);
  @$pb.TagNumber(2)
  set delta($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDelta() => $_has(1);
  @$pb.TagNumber(2)
  void clearDelta() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get subagentId => $_getSZ(2);
  @$pb.TagNumber(3)
  set subagentId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubagentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubagentId() => $_clearField(3);
}

class ThinkingDeltaEvent extends $pb.GeneratedMessage {
  factory ThinkingDeltaEvent({
    $core.String? itemId,
    $core.String? delta,
    $core.String? subagentId,
  }) {
    final result = ThinkingDeltaEvent._();
    if (itemId != null) result.itemId = itemId;
    if (delta != null) result.delta = delta;
    if (subagentId != null) result.subagentId = subagentId;
    return result;
  }

  ThinkingDeltaEvent._();

  factory ThinkingDeltaEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ThinkingDeltaEvent()..mergeFromBuffer(data, registry);
  factory ThinkingDeltaEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ThinkingDeltaEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ThinkingDeltaEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ThinkingDeltaEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'itemId')
    ..aOS(2, _omitFieldNames ? '' : 'delta')
    ..aOS(3, _omitFieldNames ? '' : 'subagentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ThinkingDeltaEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ThinkingDeltaEvent copyWith(void Function(ThinkingDeltaEvent) updates) =>
      super.copyWith((message) => updates(message as ThinkingDeltaEvent))
          as ThinkingDeltaEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ThinkingDeltaEvent() / ThinkingDeltaEvent.new instead')
  static ThinkingDeltaEvent create() => ThinkingDeltaEvent._();
  static $pb.GeneratedMessage $_createMessage() => ThinkingDeltaEvent._();
  @$core.override
  ThinkingDeltaEvent createEmptyInstance() => ThinkingDeltaEvent._();
  @$core.pragma('dart2js:noInline')
  static ThinkingDeltaEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ThinkingDeltaEvent>(
          ThinkingDeltaEvent.$_createMessage);
  static ThinkingDeltaEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemId => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get delta => $_getSZ(1);
  @$pb.TagNumber(2)
  set delta($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDelta() => $_has(1);
  @$pb.TagNumber(2)
  void clearDelta() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get subagentId => $_getSZ(2);
  @$pb.TagNumber(3)
  set subagentId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubagentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubagentId() => $_clearField(3);
}

class ToolCallStartedEvent extends $pb.GeneratedMessage {
  factory ToolCallStartedEvent({
    $core.String? toolCallId,
    $core.String? toolName,
    $core.String? inputJson,
    $core.String? subagentId,
    $core.String? parentToolCallId,
    $core.String? linkedSubagentId,
    $core.String? recognitionTier,
    $1.ToolInvocationMeta? toolMeta,
  }) {
    final result = ToolCallStartedEvent._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (inputJson != null) result.inputJson = inputJson;
    if (subagentId != null) result.subagentId = subagentId;
    if (parentToolCallId != null) result.parentToolCallId = parentToolCallId;
    if (linkedSubagentId != null) result.linkedSubagentId = linkedSubagentId;
    if (recognitionTier != null) result.recognitionTier = recognitionTier;
    if (toolMeta != null) result.toolMeta = toolMeta;
    return result;
  }

  ToolCallStartedEvent._();

  factory ToolCallStartedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolCallStartedEvent()..mergeFromBuffer(data, registry);
  factory ToolCallStartedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolCallStartedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ToolCallStartedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ToolCallStartedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(2, _omitFieldNames ? '' : 'toolName')
    ..aOS(3, _omitFieldNames ? '' : 'inputJson')
    ..aOS(4, _omitFieldNames ? '' : 'subagentId')
    ..aOS(5, _omitFieldNames ? '' : 'parentToolCallId')
    ..aOS(6, _omitFieldNames ? '' : 'linkedSubagentId')
    ..aOS(7, _omitFieldNames ? '' : 'recognitionTier')
    ..aOM<$1.ToolInvocationMeta>(8, _omitFieldNames ? '' : 'toolMeta',
        subBuilder: $1.ToolInvocationMeta.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolCallStartedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolCallStartedEvent copyWith(void Function(ToolCallStartedEvent) updates) =>
      super.copyWith((message) => updates(message as ToolCallStartedEvent))
          as ToolCallStartedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ToolCallStartedEvent() / ToolCallStartedEvent.new instead')
  static ToolCallStartedEvent create() => ToolCallStartedEvent._();
  static $pb.GeneratedMessage $_createMessage() => ToolCallStartedEvent._();
  @$core.override
  ToolCallStartedEvent createEmptyInstance() => ToolCallStartedEvent._();
  @$core.pragma('dart2js:noInline')
  static ToolCallStartedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ToolCallStartedEvent>(
          ToolCallStartedEvent.$_createMessage);
  static ToolCallStartedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get toolCallId => $_getSZ(0);
  @$pb.TagNumber(1)
  set toolCallId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToolCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearToolCallId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get toolName => $_getSZ(1);
  @$pb.TagNumber(2)
  set toolName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToolName() => $_has(1);
  @$pb.TagNumber(2)
  void clearToolName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get inputJson => $_getSZ(2);
  @$pb.TagNumber(3)
  set inputJson($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasInputJson() => $_has(2);
  @$pb.TagNumber(3)
  void clearInputJson() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get subagentId => $_getSZ(3);
  @$pb.TagNumber(4)
  set subagentId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSubagentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSubagentId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get parentToolCallId => $_getSZ(4);
  @$pb.TagNumber(5)
  set parentToolCallId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasParentToolCallId() => $_has(4);
  @$pb.TagNumber(5)
  void clearParentToolCallId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get linkedSubagentId => $_getSZ(5);
  @$pb.TagNumber(6)
  set linkedSubagentId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLinkedSubagentId() => $_has(5);
  @$pb.TagNumber(6)
  void clearLinkedSubagentId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get recognitionTier => $_getSZ(6);
  @$pb.TagNumber(7)
  set recognitionTier($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRecognitionTier() => $_has(6);
  @$pb.TagNumber(7)
  void clearRecognitionTier() => $_clearField(7);

  @$pb.TagNumber(8)
  $1.ToolInvocationMeta get toolMeta => $_getN(7);
  @$pb.TagNumber(8)
  set toolMeta($1.ToolInvocationMeta value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasToolMeta() => $_has(7);
  @$pb.TagNumber(8)
  void clearToolMeta() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.ToolInvocationMeta ensureToolMeta() => $_ensure(7);
}

class ToolCallDeltaEvent extends $pb.GeneratedMessage {
  factory ToolCallDeltaEvent({
    $core.String? toolCallId,
    $core.String? toolName,
    $core.String? outputDelta,
    $core.bool? isStderr,
    $core.String? subagentId,
  }) {
    final result = ToolCallDeltaEvent._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (outputDelta != null) result.outputDelta = outputDelta;
    if (isStderr != null) result.isStderr = isStderr;
    if (subagentId != null) result.subagentId = subagentId;
    return result;
  }

  ToolCallDeltaEvent._();

  factory ToolCallDeltaEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolCallDeltaEvent()..mergeFromBuffer(data, registry);
  factory ToolCallDeltaEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolCallDeltaEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ToolCallDeltaEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ToolCallDeltaEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(2, _omitFieldNames ? '' : 'toolName')
    ..aOS(3, _omitFieldNames ? '' : 'outputDelta')
    ..aOB(4, _omitFieldNames ? '' : 'isStderr')
    ..aOS(5, _omitFieldNames ? '' : 'subagentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolCallDeltaEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolCallDeltaEvent copyWith(void Function(ToolCallDeltaEvent) updates) =>
      super.copyWith((message) => updates(message as ToolCallDeltaEvent))
          as ToolCallDeltaEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ToolCallDeltaEvent() / ToolCallDeltaEvent.new instead')
  static ToolCallDeltaEvent create() => ToolCallDeltaEvent._();
  static $pb.GeneratedMessage $_createMessage() => ToolCallDeltaEvent._();
  @$core.override
  ToolCallDeltaEvent createEmptyInstance() => ToolCallDeltaEvent._();
  @$core.pragma('dart2js:noInline')
  static ToolCallDeltaEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ToolCallDeltaEvent>(
          ToolCallDeltaEvent.$_createMessage);
  static ToolCallDeltaEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get toolCallId => $_getSZ(0);
  @$pb.TagNumber(1)
  set toolCallId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToolCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearToolCallId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get toolName => $_getSZ(1);
  @$pb.TagNumber(2)
  set toolName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToolName() => $_has(1);
  @$pb.TagNumber(2)
  void clearToolName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get outputDelta => $_getSZ(2);
  @$pb.TagNumber(3)
  set outputDelta($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOutputDelta() => $_has(2);
  @$pb.TagNumber(3)
  void clearOutputDelta() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isStderr => $_getBF(3);
  @$pb.TagNumber(4)
  set isStderr($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsStderr() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsStderr() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get subagentId => $_getSZ(4);
  @$pb.TagNumber(5)
  set subagentId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubagentId() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubagentId() => $_clearField(5);
}

class ToolCallCompletedEvent extends $pb.GeneratedMessage {
  factory ToolCallCompletedEvent({
    $core.String? toolCallId,
    $core.String? toolName,
    $core.String? output,
    $core.bool? isError,
    $fixnum.Int64? durationMs,
    $core.String? subagentId,
    $core.String? linkedSubagentId,
    $1.ToolInvocationMeta? toolMeta,
  }) {
    final result = ToolCallCompletedEvent._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (output != null) result.output = output;
    if (isError != null) result.isError = isError;
    if (durationMs != null) result.durationMs = durationMs;
    if (subagentId != null) result.subagentId = subagentId;
    if (linkedSubagentId != null) result.linkedSubagentId = linkedSubagentId;
    if (toolMeta != null) result.toolMeta = toolMeta;
    return result;
  }

  ToolCallCompletedEvent._();

  factory ToolCallCompletedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolCallCompletedEvent()..mergeFromBuffer(data, registry);
  factory ToolCallCompletedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToolCallCompletedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ToolCallCompletedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ToolCallCompletedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(2, _omitFieldNames ? '' : 'toolName')
    ..aOS(3, _omitFieldNames ? '' : 'output')
    ..aOB(4, _omitFieldNames ? '' : 'isError')
    ..aInt64(5, _omitFieldNames ? '' : 'durationMs')
    ..aOS(6, _omitFieldNames ? '' : 'subagentId')
    ..aOS(7, _omitFieldNames ? '' : 'linkedSubagentId')
    ..aOM<$1.ToolInvocationMeta>(8, _omitFieldNames ? '' : 'toolMeta',
        subBuilder: $1.ToolInvocationMeta.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolCallCompletedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToolCallCompletedEvent copyWith(
          void Function(ToolCallCompletedEvent) updates) =>
      super.copyWith((message) => updates(message as ToolCallCompletedEvent))
          as ToolCallCompletedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ToolCallCompletedEvent() / ToolCallCompletedEvent.new instead')
  static ToolCallCompletedEvent create() => ToolCallCompletedEvent._();
  static $pb.GeneratedMessage $_createMessage() => ToolCallCompletedEvent._();
  @$core.override
  ToolCallCompletedEvent createEmptyInstance() => ToolCallCompletedEvent._();
  @$core.pragma('dart2js:noInline')
  static ToolCallCompletedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ToolCallCompletedEvent>(
          ToolCallCompletedEvent.$_createMessage);
  static ToolCallCompletedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get toolCallId => $_getSZ(0);
  @$pb.TagNumber(1)
  set toolCallId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToolCallId() => $_has(0);
  @$pb.TagNumber(1)
  void clearToolCallId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get toolName => $_getSZ(1);
  @$pb.TagNumber(2)
  set toolName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToolName() => $_has(1);
  @$pb.TagNumber(2)
  void clearToolName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get output => $_getSZ(2);
  @$pb.TagNumber(3)
  set output($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOutput() => $_has(2);
  @$pb.TagNumber(3)
  void clearOutput() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isError => $_getBF(3);
  @$pb.TagNumber(4)
  set isError($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsError() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsError() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get durationMs => $_getI64(4);
  @$pb.TagNumber(5)
  set durationMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDurationMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearDurationMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get subagentId => $_getSZ(5);
  @$pb.TagNumber(6)
  set subagentId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSubagentId() => $_has(5);
  @$pb.TagNumber(6)
  void clearSubagentId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get linkedSubagentId => $_getSZ(6);
  @$pb.TagNumber(7)
  set linkedSubagentId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLinkedSubagentId() => $_has(6);
  @$pb.TagNumber(7)
  void clearLinkedSubagentId() => $_clearField(7);

  @$pb.TagNumber(8)
  $1.ToolInvocationMeta get toolMeta => $_getN(7);
  @$pb.TagNumber(8)
  set toolMeta($1.ToolInvocationMeta value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasToolMeta() => $_has(7);
  @$pb.TagNumber(8)
  void clearToolMeta() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.ToolInvocationMeta ensureToolMeta() => $_ensure(7);
}

class ApprovalRequestedEvent extends $pb.GeneratedMessage {
  factory ApprovalRequestedEvent({
    PendingApproval? approval,
  }) {
    final result = ApprovalRequestedEvent._();
    if (approval != null) result.approval = approval;
    return result;
  }

  ApprovalRequestedEvent._();

  factory ApprovalRequestedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalRequestedEvent()..mergeFromBuffer(data, registry);
  factory ApprovalRequestedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalRequestedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalRequestedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ApprovalRequestedEvent.$_createMessage)
    ..aOM<PendingApproval>(1, _omitFieldNames ? '' : 'approval',
        subBuilder: PendingApproval.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalRequestedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalRequestedEvent copyWith(
          void Function(ApprovalRequestedEvent) updates) =>
      super.copyWith((message) => updates(message as ApprovalRequestedEvent))
          as ApprovalRequestedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ApprovalRequestedEvent() / ApprovalRequestedEvent.new instead')
  static ApprovalRequestedEvent create() => ApprovalRequestedEvent._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalRequestedEvent._();
  @$core.override
  ApprovalRequestedEvent createEmptyInstance() => ApprovalRequestedEvent._();
  @$core.pragma('dart2js:noInline')
  static ApprovalRequestedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApprovalRequestedEvent>(
          ApprovalRequestedEvent.$_createMessage);
  static ApprovalRequestedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  PendingApproval get approval => $_getN(0);
  @$pb.TagNumber(1)
  set approval(PendingApproval value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasApproval() => $_has(0);
  @$pb.TagNumber(1)
  void clearApproval() => $_clearField(1);
  @$pb.TagNumber(1)
  PendingApproval ensureApproval() => $_ensure(0);
}

class ApprovalResolvedEvent extends $pb.GeneratedMessage {
  factory ApprovalResolvedEvent({
    $core.String? approvalId,
    $core.String? toolCallId,
    $2.ApprovalDecisionKind? decision,
    $core.String? updatedInputJson,
    $core.String? reason,
    $core.String? resolvedByClientId,
    $core.String? toolName,
  }) {
    final result = ApprovalResolvedEvent._();
    if (approvalId != null) result.approvalId = approvalId;
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (decision != null) result.decision = decision;
    if (updatedInputJson != null) result.updatedInputJson = updatedInputJson;
    if (reason != null) result.reason = reason;
    if (resolvedByClientId != null)
      result.resolvedByClientId = resolvedByClientId;
    if (toolName != null) result.toolName = toolName;
    return result;
  }

  ApprovalResolvedEvent._();

  factory ApprovalResolvedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalResolvedEvent()..mergeFromBuffer(data, registry);
  factory ApprovalResolvedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalResolvedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalResolvedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ApprovalResolvedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'approvalId')
    ..aOS(2, _omitFieldNames ? '' : 'toolCallId')
    ..aE<$2.ApprovalDecisionKind>(3, _omitFieldNames ? '' : 'decision',
        enumValues: $2.ApprovalDecisionKind.values)
    ..aOS(4, _omitFieldNames ? '' : 'updatedInputJson')
    ..aOS(5, _omitFieldNames ? '' : 'reason')
    ..aOS(6, _omitFieldNames ? '' : 'resolvedByClientId')
    ..aOS(7, _omitFieldNames ? '' : 'toolName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalResolvedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalResolvedEvent copyWith(
          void Function(ApprovalResolvedEvent) updates) =>
      super.copyWith((message) => updates(message as ApprovalResolvedEvent))
          as ApprovalResolvedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ApprovalResolvedEvent() / ApprovalResolvedEvent.new instead')
  static ApprovalResolvedEvent create() => ApprovalResolvedEvent._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalResolvedEvent._();
  @$core.override
  ApprovalResolvedEvent createEmptyInstance() => ApprovalResolvedEvent._();
  @$core.pragma('dart2js:noInline')
  static ApprovalResolvedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApprovalResolvedEvent>(
          ApprovalResolvedEvent.$_createMessage);
  static ApprovalResolvedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get approvalId => $_getSZ(0);
  @$pb.TagNumber(1)
  set approvalId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApprovalId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApprovalId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get toolCallId => $_getSZ(1);
  @$pb.TagNumber(2)
  set toolCallId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToolCallId() => $_has(1);
  @$pb.TagNumber(2)
  void clearToolCallId() => $_clearField(2);

  @$pb.TagNumber(3)
  $2.ApprovalDecisionKind get decision => $_getN(2);
  @$pb.TagNumber(3)
  set decision($2.ApprovalDecisionKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDecision() => $_has(2);
  @$pb.TagNumber(3)
  void clearDecision() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get updatedInputJson => $_getSZ(3);
  @$pb.TagNumber(4)
  set updatedInputJson($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUpdatedInputJson() => $_has(3);
  @$pb.TagNumber(4)
  void clearUpdatedInputJson() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get reason => $_getSZ(4);
  @$pb.TagNumber(5)
  set reason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearReason() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get resolvedByClientId => $_getSZ(5);
  @$pb.TagNumber(6)
  set resolvedByClientId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasResolvedByClientId() => $_has(5);
  @$pb.TagNumber(6)
  void clearResolvedByClientId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get toolName => $_getSZ(6);
  @$pb.TagNumber(7)
  set toolName($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasToolName() => $_has(6);
  @$pb.TagNumber(7)
  void clearToolName() => $_clearField(7);
}

class ApprovalExecution extends $pb.GeneratedMessage {
  factory ApprovalExecution({
    $core.String? approvalId,
    $core.String? operationId,
    ApprovalExecutionState? state,
    $core.String? failureReason,
    $fixnum.Int64? revision,
    $fixnum.Int64? updatedUnixMs,
    $core.String? toolCallId,
    $core.String? toolName,
  }) {
    final result = ApprovalExecution._();
    if (approvalId != null) result.approvalId = approvalId;
    if (operationId != null) result.operationId = operationId;
    if (state != null) result.state = state;
    if (failureReason != null) result.failureReason = failureReason;
    if (revision != null) result.revision = revision;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    return result;
  }

  ApprovalExecution._();

  factory ApprovalExecution.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalExecution()..mergeFromBuffer(data, registry);
  factory ApprovalExecution.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalExecution()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalExecution',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ApprovalExecution.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'approvalId')
    ..aOS(2, _omitFieldNames ? '' : 'operationId')
    ..aE<ApprovalExecutionState>(3, _omitFieldNames ? '' : 'state',
        enumValues: ApprovalExecutionState.values)
    ..aOS(4, _omitFieldNames ? '' : 'failureReason')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(6, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aOS(7, _omitFieldNames ? '' : 'toolCallId')
    ..aOS(8, _omitFieldNames ? '' : 'toolName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalExecution clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalExecution copyWith(void Function(ApprovalExecution) updates) =>
      super.copyWith((message) => updates(message as ApprovalExecution))
          as ApprovalExecution;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ApprovalExecution() / ApprovalExecution.new instead')
  static ApprovalExecution create() => ApprovalExecution._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalExecution._();
  @$core.override
  ApprovalExecution createEmptyInstance() => ApprovalExecution._();
  @$core.pragma('dart2js:noInline')
  static ApprovalExecution getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ApprovalExecution>(
          ApprovalExecution.$_createMessage);
  static ApprovalExecution? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get approvalId => $_getSZ(0);
  @$pb.TagNumber(1)
  set approvalId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApprovalId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApprovalId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get operationId => $_getSZ(1);
  @$pb.TagNumber(2)
  set operationId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOperationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOperationId() => $_clearField(2);

  @$pb.TagNumber(3)
  ApprovalExecutionState get state => $_getN(2);
  @$pb.TagNumber(3)
  set state(ApprovalExecutionState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get failureReason => $_getSZ(3);
  @$pb.TagNumber(4)
  set failureReason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFailureReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearFailureReason() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get revision => $_getI64(4);
  @$pb.TagNumber(5)
  set revision($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRevision() => $_has(4);
  @$pb.TagNumber(5)
  void clearRevision() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get updatedUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUpdatedUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearUpdatedUnixMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get toolCallId => $_getSZ(6);
  @$pb.TagNumber(7)
  set toolCallId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasToolCallId() => $_has(6);
  @$pb.TagNumber(7)
  void clearToolCallId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get toolName => $_getSZ(7);
  @$pb.TagNumber(8)
  set toolName($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasToolName() => $_has(7);
  @$pb.TagNumber(8)
  void clearToolName() => $_clearField(8);
}

class ApprovalExecutionChangedEvent extends $pb.GeneratedMessage {
  factory ApprovalExecutionChangedEvent({
    ApprovalExecution? execution,
  }) {
    final result = ApprovalExecutionChangedEvent._();
    if (execution != null) result.execution = execution;
    return result;
  }

  ApprovalExecutionChangedEvent._();

  factory ApprovalExecutionChangedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalExecutionChangedEvent()..mergeFromBuffer(data, registry);
  factory ApprovalExecutionChangedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalExecutionChangedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalExecutionChangedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ApprovalExecutionChangedEvent.$_createMessage)
    ..aOM<ApprovalExecution>(1, _omitFieldNames ? '' : 'execution',
        subBuilder: ApprovalExecution.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalExecutionChangedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalExecutionChangedEvent copyWith(
          void Function(ApprovalExecutionChangedEvent) updates) =>
      super.copyWith(
              (message) => updates(message as ApprovalExecutionChangedEvent))
          as ApprovalExecutionChangedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ApprovalExecutionChangedEvent() / ApprovalExecutionChangedEvent.new instead')
  static ApprovalExecutionChangedEvent create() =>
      ApprovalExecutionChangedEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      ApprovalExecutionChangedEvent._();
  @$core.override
  ApprovalExecutionChangedEvent createEmptyInstance() =>
      ApprovalExecutionChangedEvent._();
  @$core.pragma('dart2js:noInline')
  static ApprovalExecutionChangedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApprovalExecutionChangedEvent>(
          ApprovalExecutionChangedEvent.$_createMessage);
  static ApprovalExecutionChangedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  ApprovalExecution get execution => $_getN(0);
  @$pb.TagNumber(1)
  set execution(ApprovalExecution value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasExecution() => $_has(0);
  @$pb.TagNumber(1)
  void clearExecution() => $_clearField(1);
  @$pb.TagNumber(1)
  ApprovalExecution ensureExecution() => $_ensure(0);
}

class ContextBreakdownSubItem extends $pb.GeneratedMessage {
  factory ContextBreakdownSubItem({
    $core.String? key,
    $core.String? label,
    $core.String? kind,
    $fixnum.Int64? tokens,
    $core.int? itemCount,
    $core.int? activeCount,
  }) {
    final result = ContextBreakdownSubItem._();
    if (key != null) result.key = key;
    if (label != null) result.label = label;
    if (kind != null) result.kind = kind;
    if (tokens != null) result.tokens = tokens;
    if (itemCount != null) result.itemCount = itemCount;
    if (activeCount != null) result.activeCount = activeCount;
    return result;
  }

  ContextBreakdownSubItem._();

  factory ContextBreakdownSubItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContextBreakdownSubItem()..mergeFromBuffer(data, registry);
  factory ContextBreakdownSubItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContextBreakdownSubItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContextBreakdownSubItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContextBreakdownSubItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'kind')
    ..a<$fixnum.Int64>(4, _omitFieldNames ? '' : 'tokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(5, _omitFieldNames ? '' : 'itemCount', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'activeCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContextBreakdownSubItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContextBreakdownSubItem copyWith(
          void Function(ContextBreakdownSubItem) updates) =>
      super.copyWith((message) => updates(message as ContextBreakdownSubItem))
          as ContextBreakdownSubItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContextBreakdownSubItem() / ContextBreakdownSubItem.new instead')
  static ContextBreakdownSubItem create() => ContextBreakdownSubItem._();
  static $pb.GeneratedMessage $_createMessage() => ContextBreakdownSubItem._();
  @$core.override
  ContextBreakdownSubItem createEmptyInstance() => ContextBreakdownSubItem._();
  @$core.pragma('dart2js:noInline')
  static ContextBreakdownSubItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContextBreakdownSubItem>(
          ContextBreakdownSubItem.$_createMessage);
  static ContextBreakdownSubItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get kind => $_getSZ(2);
  @$pb.TagNumber(3)
  set kind($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get tokens => $_getI64(3);
  @$pb.TagNumber(4)
  set tokens($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTokens() => $_has(3);
  @$pb.TagNumber(4)
  void clearTokens() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get itemCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set itemCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasItemCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearItemCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get activeCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set activeCount($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasActiveCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearActiveCount() => $_clearField(6);
}

class ContextCategoryBreakdown extends $pb.GeneratedMessage {
  factory ContextCategoryBreakdown({
    ContextCategory? category,
    $fixnum.Int64? tokens,
    $core.bool? estimated,
    ToolSchemaLoadMode? toolLoadMode,
    $core.int? itemCount,
    $core.int? activeCount,
    $core.Iterable<ContextBreakdownSubItem>? subItems,
  }) {
    final result = ContextCategoryBreakdown._();
    if (category != null) result.category = category;
    if (tokens != null) result.tokens = tokens;
    if (estimated != null) result.estimated = estimated;
    if (toolLoadMode != null) result.toolLoadMode = toolLoadMode;
    if (itemCount != null) result.itemCount = itemCount;
    if (activeCount != null) result.activeCount = activeCount;
    if (subItems != null) result.subItems.addAll(subItems);
    return result;
  }

  ContextCategoryBreakdown._();

  factory ContextCategoryBreakdown.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContextCategoryBreakdown()..mergeFromBuffer(data, registry);
  factory ContextCategoryBreakdown.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContextCategoryBreakdown()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContextCategoryBreakdown',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContextCategoryBreakdown.$_createMessage)
    ..aE<ContextCategory>(1, _omitFieldNames ? '' : 'category',
        enumValues: ContextCategory.values)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'tokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'estimated')
    ..aE<ToolSchemaLoadMode>(4, _omitFieldNames ? '' : 'toolLoadMode',
        enumValues: ToolSchemaLoadMode.values)
    ..aI(5, _omitFieldNames ? '' : 'itemCount', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'activeCount',
        fieldType: $pb.PbFieldType.OU3)
    ..pPM<ContextBreakdownSubItem>(7, _omitFieldNames ? '' : 'subItems',
        subBuilder: ContextBreakdownSubItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContextCategoryBreakdown clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContextCategoryBreakdown copyWith(
          void Function(ContextCategoryBreakdown) updates) =>
      super.copyWith((message) => updates(message as ContextCategoryBreakdown))
          as ContextCategoryBreakdown;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContextCategoryBreakdown() / ContextCategoryBreakdown.new instead')
  static ContextCategoryBreakdown create() => ContextCategoryBreakdown._();
  static $pb.GeneratedMessage $_createMessage() => ContextCategoryBreakdown._();
  @$core.override
  ContextCategoryBreakdown createEmptyInstance() =>
      ContextCategoryBreakdown._();
  @$core.pragma('dart2js:noInline')
  static ContextCategoryBreakdown getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContextCategoryBreakdown>(
          ContextCategoryBreakdown.$_createMessage);
  static ContextCategoryBreakdown? _defaultInstance;

  @$pb.TagNumber(1)
  ContextCategory get category => $_getN(0);
  @$pb.TagNumber(1)
  set category(ContextCategory value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCategory() => $_has(0);
  @$pb.TagNumber(1)
  void clearCategory() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get tokens => $_getI64(1);
  @$pb.TagNumber(2)
  set tokens($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTokens() => $_has(1);
  @$pb.TagNumber(2)
  void clearTokens() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get estimated => $_getBF(2);
  @$pb.TagNumber(3)
  set estimated($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEstimated() => $_has(2);
  @$pb.TagNumber(3)
  void clearEstimated() => $_clearField(3);

  @$pb.TagNumber(4)
  ToolSchemaLoadMode get toolLoadMode => $_getN(3);
  @$pb.TagNumber(4)
  set toolLoadMode(ToolSchemaLoadMode value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasToolLoadMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearToolLoadMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get itemCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set itemCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasItemCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearItemCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get activeCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set activeCount($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasActiveCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearActiveCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<ContextBreakdownSubItem> get subItems => $_getList(6);
}

class ContextCompositionBreakdown extends $pb.GeneratedMessage {
  factory ContextCompositionBreakdown({
    ContextBreakdownMode? mode,
    $fixnum.Int64? anchoredTotalTokens,
    $fixnum.Int64? rawEstimatedTokens,
    $core.Iterable<ContextCategoryBreakdown>? categories,
  }) {
    final result = ContextCompositionBreakdown._();
    if (mode != null) result.mode = mode;
    if (anchoredTotalTokens != null)
      result.anchoredTotalTokens = anchoredTotalTokens;
    if (rawEstimatedTokens != null)
      result.rawEstimatedTokens = rawEstimatedTokens;
    if (categories != null) result.categories.addAll(categories);
    return result;
  }

  ContextCompositionBreakdown._();

  factory ContextCompositionBreakdown.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContextCompositionBreakdown()..mergeFromBuffer(data, registry);
  factory ContextCompositionBreakdown.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContextCompositionBreakdown()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContextCompositionBreakdown',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContextCompositionBreakdown.$_createMessage)
    ..aE<ContextBreakdownMode>(1, _omitFieldNames ? '' : 'mode',
        enumValues: ContextBreakdownMode.values)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'anchoredTotalTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'rawEstimatedTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPM<ContextCategoryBreakdown>(4, _omitFieldNames ? '' : 'categories',
        subBuilder: ContextCategoryBreakdown.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContextCompositionBreakdown clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContextCompositionBreakdown copyWith(
          void Function(ContextCompositionBreakdown) updates) =>
      super.copyWith(
              (message) => updates(message as ContextCompositionBreakdown))
          as ContextCompositionBreakdown;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContextCompositionBreakdown() / ContextCompositionBreakdown.new instead')
  static ContextCompositionBreakdown create() =>
      ContextCompositionBreakdown._();
  static $pb.GeneratedMessage $_createMessage() =>
      ContextCompositionBreakdown._();
  @$core.override
  ContextCompositionBreakdown createEmptyInstance() =>
      ContextCompositionBreakdown._();
  @$core.pragma('dart2js:noInline')
  static ContextCompositionBreakdown getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContextCompositionBreakdown>(
          ContextCompositionBreakdown.$_createMessage);
  static ContextCompositionBreakdown? _defaultInstance;

  @$pb.TagNumber(1)
  ContextBreakdownMode get mode => $_getN(0);
  @$pb.TagNumber(1)
  set mode(ContextBreakdownMode value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get anchoredTotalTokens => $_getI64(1);
  @$pb.TagNumber(2)
  set anchoredTotalTokens($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAnchoredTotalTokens() => $_has(1);
  @$pb.TagNumber(2)
  void clearAnchoredTotalTokens() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get rawEstimatedTokens => $_getI64(2);
  @$pb.TagNumber(3)
  set rawEstimatedTokens($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRawEstimatedTokens() => $_has(2);
  @$pb.TagNumber(3)
  void clearRawEstimatedTokens() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<ContextCategoryBreakdown> get categories => $_getList(3);
}

class ContextWindowMetrics extends $pb.GeneratedMessage {
  factory ContextWindowMetrics({
    $fixnum.Int64? usedTokens,
    $fixnum.Int64? maxTokens,
    $fixnum.Int64? inputTokens,
    $fixnum.Int64? outputTokens,
    $fixnum.Int64? thoughtTokens,
    $fixnum.Int64? cacheReadTokens,
    $fixnum.Int64? cacheWriteTokens,
    $core.bool? compacted,
    ContextCompositionBreakdown? composition,
  }) {
    final result = ContextWindowMetrics._();
    if (usedTokens != null) result.usedTokens = usedTokens;
    if (maxTokens != null) result.maxTokens = maxTokens;
    if (inputTokens != null) result.inputTokens = inputTokens;
    if (outputTokens != null) result.outputTokens = outputTokens;
    if (thoughtTokens != null) result.thoughtTokens = thoughtTokens;
    if (cacheReadTokens != null) result.cacheReadTokens = cacheReadTokens;
    if (cacheWriteTokens != null) result.cacheWriteTokens = cacheWriteTokens;
    if (compacted != null) result.compacted = compacted;
    if (composition != null) result.composition = composition;
    return result;
  }

  ContextWindowMetrics._();

  factory ContextWindowMetrics.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContextWindowMetrics()..mergeFromBuffer(data, registry);
  factory ContextWindowMetrics.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContextWindowMetrics()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContextWindowMetrics',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContextWindowMetrics.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'usedTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'maxTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'inputTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'outputTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'thoughtTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'cacheReadTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'cacheWriteTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(8, _omitFieldNames ? '' : 'compacted')
    ..aOM<ContextCompositionBreakdown>(9, _omitFieldNames ? '' : 'composition',
        subBuilder: ContextCompositionBreakdown.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContextWindowMetrics clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContextWindowMetrics copyWith(void Function(ContextWindowMetrics) updates) =>
      super.copyWith((message) => updates(message as ContextWindowMetrics))
          as ContextWindowMetrics;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContextWindowMetrics() / ContextWindowMetrics.new instead')
  static ContextWindowMetrics create() => ContextWindowMetrics._();
  static $pb.GeneratedMessage $_createMessage() => ContextWindowMetrics._();
  @$core.override
  ContextWindowMetrics createEmptyInstance() => ContextWindowMetrics._();
  @$core.pragma('dart2js:noInline')
  static ContextWindowMetrics getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContextWindowMetrics>(
          ContextWindowMetrics.$_createMessage);
  static ContextWindowMetrics? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get usedTokens => $_getI64(0);
  @$pb.TagNumber(1)
  set usedTokens($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUsedTokens() => $_has(0);
  @$pb.TagNumber(1)
  void clearUsedTokens() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get maxTokens => $_getI64(1);
  @$pb.TagNumber(2)
  set maxTokens($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxTokens() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxTokens() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get inputTokens => $_getI64(2);
  @$pb.TagNumber(3)
  set inputTokens($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasInputTokens() => $_has(2);
  @$pb.TagNumber(3)
  void clearInputTokens() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get outputTokens => $_getI64(3);
  @$pb.TagNumber(4)
  set outputTokens($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOutputTokens() => $_has(3);
  @$pb.TagNumber(4)
  void clearOutputTokens() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get thoughtTokens => $_getI64(4);
  @$pb.TagNumber(5)
  set thoughtTokens($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasThoughtTokens() => $_has(4);
  @$pb.TagNumber(5)
  void clearThoughtTokens() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get cacheReadTokens => $_getI64(5);
  @$pb.TagNumber(6)
  set cacheReadTokens($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCacheReadTokens() => $_has(5);
  @$pb.TagNumber(6)
  void clearCacheReadTokens() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get cacheWriteTokens => $_getI64(6);
  @$pb.TagNumber(7)
  set cacheWriteTokens($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCacheWriteTokens() => $_has(6);
  @$pb.TagNumber(7)
  void clearCacheWriteTokens() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get compacted => $_getBF(7);
  @$pb.TagNumber(8)
  set compacted($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCompacted() => $_has(7);
  @$pb.TagNumber(8)
  void clearCompacted() => $_clearField(8);

  @$pb.TagNumber(9)
  ContextCompositionBreakdown get composition => $_getN(8);
  @$pb.TagNumber(9)
  set composition(ContextCompositionBreakdown value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasComposition() => $_has(8);
  @$pb.TagNumber(9)
  void clearComposition() => $_clearField(9);
  @$pb.TagNumber(9)
  ContextCompositionBreakdown ensureComposition() => $_ensure(8);
}

class UsageUpdatedEvent extends $pb.GeneratedMessage {
  factory UsageUpdatedEvent({
    $2.UsageMetrics? turnUsage,
    $2.UsageMetrics? sessionTotal,
    ContextWindowMetrics? contextWindow,
  }) {
    final result = UsageUpdatedEvent._();
    if (turnUsage != null) result.turnUsage = turnUsage;
    if (sessionTotal != null) result.sessionTotal = sessionTotal;
    if (contextWindow != null) result.contextWindow = contextWindow;
    return result;
  }

  UsageUpdatedEvent._();

  factory UsageUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageUpdatedEvent()..mergeFromBuffer(data, registry);
  factory UsageUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UsageUpdatedEvent.$_createMessage)
    ..aOM<$2.UsageMetrics>(1, _omitFieldNames ? '' : 'turnUsage',
        subBuilder: $2.UsageMetrics.$_createMessage)
    ..aOM<$2.UsageMetrics>(2, _omitFieldNames ? '' : 'sessionTotal',
        subBuilder: $2.UsageMetrics.$_createMessage)
    ..aOM<ContextWindowMetrics>(3, _omitFieldNames ? '' : 'contextWindow',
        subBuilder: ContextWindowMetrics.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageUpdatedEvent copyWith(void Function(UsageUpdatedEvent) updates) =>
      super.copyWith((message) => updates(message as UsageUpdatedEvent))
          as UsageUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageUpdatedEvent() / UsageUpdatedEvent.new instead')
  static UsageUpdatedEvent create() => UsageUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() => UsageUpdatedEvent._();
  @$core.override
  UsageUpdatedEvent createEmptyInstance() => UsageUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static UsageUpdatedEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UsageUpdatedEvent>(
          UsageUpdatedEvent.$_createMessage);
  static UsageUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $2.UsageMetrics get turnUsage => $_getN(0);
  @$pb.TagNumber(1)
  set turnUsage($2.UsageMetrics value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTurnUsage() => $_has(0);
  @$pb.TagNumber(1)
  void clearTurnUsage() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.UsageMetrics ensureTurnUsage() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.UsageMetrics get sessionTotal => $_getN(1);
  @$pb.TagNumber(2)
  set sessionTotal($2.UsageMetrics value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionTotal() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionTotal() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.UsageMetrics ensureSessionTotal() => $_ensure(1);

  @$pb.TagNumber(3)
  ContextWindowMetrics get contextWindow => $_getN(2);
  @$pb.TagNumber(3)
  set contextWindow(ContextWindowMetrics value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasContextWindow() => $_has(2);
  @$pb.TagNumber(3)
  void clearContextWindow() => $_clearField(3);
  @$pb.TagNumber(3)
  ContextWindowMetrics ensureContextWindow() => $_ensure(2);
}

class TurnSettledEvent extends $pb.GeneratedMessage {
  factory TurnSettledEvent({
    $2.TurnStatus? status,
    $core.String? errorMessage,
    $2.UsageMetrics? turnUsage,
    $core.int? undoCount,
    ContextWindowMetrics? contextWindow,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = TurnSettledEvent._();
    if (status != null) result.status = status;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (turnUsage != null) result.turnUsage = turnUsage;
    if (undoCount != null) result.undoCount = undoCount;
    if (contextWindow != null) result.contextWindow = contextWindow;
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    return result;
  }

  TurnSettledEvent._();

  factory TurnSettledEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TurnSettledEvent()..mergeFromBuffer(data, registry);
  factory TurnSettledEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TurnSettledEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TurnSettledEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TurnSettledEvent.$_createMessage)
    ..aE<$2.TurnStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $2.TurnStatus.values)
    ..aOS(2, _omitFieldNames ? '' : 'errorMessage')
    ..aOM<$2.UsageMetrics>(3, _omitFieldNames ? '' : 'turnUsage',
        subBuilder: $2.UsageMetrics.$_createMessage)
    ..aI(4, _omitFieldNames ? '' : 'undoCount', fieldType: $pb.PbFieldType.OU3)
    ..aOM<ContextWindowMetrics>(5, _omitFieldNames ? '' : 'contextWindow',
        subBuilder: ContextWindowMetrics.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(7, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'TurnSettledEvent.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TurnSettledEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TurnSettledEvent copyWith(void Function(TurnSettledEvent) updates) =>
      super.copyWith((message) => updates(message as TurnSettledEvent))
          as TurnSettledEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TurnSettledEvent() / TurnSettledEvent.new instead')
  static TurnSettledEvent create() => TurnSettledEvent._();
  static $pb.GeneratedMessage $_createMessage() => TurnSettledEvent._();
  @$core.override
  TurnSettledEvent createEmptyInstance() => TurnSettledEvent._();
  @$core.pragma('dart2js:noInline')
  static TurnSettledEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TurnSettledEvent>(
          TurnSettledEvent.$_createMessage);
  static TurnSettledEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $2.TurnStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status($2.TurnStatus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get errorMessage => $_getSZ(1);
  @$pb.TagNumber(2)
  set errorMessage($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasErrorMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearErrorMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  $2.UsageMetrics get turnUsage => $_getN(2);
  @$pb.TagNumber(3)
  set turnUsage($2.UsageMetrics value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnUsage() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnUsage() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.UsageMetrics ensureTurnUsage() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.int get undoCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set undoCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUndoCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearUndoCount() => $_clearField(4);

  @$pb.TagNumber(5)
  ContextWindowMetrics get contextWindow => $_getN(4);
  @$pb.TagNumber(5)
  set contextWindow(ContextWindowMetrics value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasContextWindow() => $_has(4);
  @$pb.TagNumber(5)
  void clearContextWindow() => $_clearField(5);
  @$pb.TagNumber(5)
  ContextWindowMetrics ensureContextWindow() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.String get errorReason => $_getSZ(5);
  @$pb.TagNumber(6)
  set errorReason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasErrorReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearErrorReason() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbMap<$core.String, $core.String> get errorMetadata => $_getMap(6);
}

class SlashCommandOutputEvent extends $pb.GeneratedMessage {
  factory SlashCommandOutputEvent({
    $core.String? command,
    $core.String? output,
    $core.bool? isError,
    $core.int? undoCount,
  }) {
    final result = SlashCommandOutputEvent._();
    if (command != null) result.command = command;
    if (output != null) result.output = output;
    if (isError != null) result.isError = isError;
    if (undoCount != null) result.undoCount = undoCount;
    return result;
  }

  SlashCommandOutputEvent._();

  factory SlashCommandOutputEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SlashCommandOutputEvent()..mergeFromBuffer(data, registry);
  factory SlashCommandOutputEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SlashCommandOutputEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SlashCommandOutputEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SlashCommandOutputEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'command')
    ..aOS(2, _omitFieldNames ? '' : 'output')
    ..aOB(3, _omitFieldNames ? '' : 'isError')
    ..aI(4, _omitFieldNames ? '' : 'undoCount', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SlashCommandOutputEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SlashCommandOutputEvent copyWith(
          void Function(SlashCommandOutputEvent) updates) =>
      super.copyWith((message) => updates(message as SlashCommandOutputEvent))
          as SlashCommandOutputEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SlashCommandOutputEvent() / SlashCommandOutputEvent.new instead')
  static SlashCommandOutputEvent create() => SlashCommandOutputEvent._();
  static $pb.GeneratedMessage $_createMessage() => SlashCommandOutputEvent._();
  @$core.override
  SlashCommandOutputEvent createEmptyInstance() => SlashCommandOutputEvent._();
  @$core.pragma('dart2js:noInline')
  static SlashCommandOutputEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SlashCommandOutputEvent>(
          SlashCommandOutputEvent.$_createMessage);
  static SlashCommandOutputEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get command => $_getSZ(0);
  @$pb.TagNumber(1)
  set command($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommand() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommand() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get output => $_getSZ(1);
  @$pb.TagNumber(2)
  set output($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOutput() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutput() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isError => $_getBF(2);
  @$pb.TagNumber(3)
  set isError($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsError() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsError() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get undoCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set undoCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUndoCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearUndoCount() => $_clearField(4);
}

class SystemNoticeEvent extends $pb.GeneratedMessage {
  factory SystemNoticeEvent({
    $core.String? level,
    $core.String? code,
    $core.String? message,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? params,
  }) {
    final result = SystemNoticeEvent._();
    if (level != null) result.level = level;
    if (code != null) result.code = code;
    if (message != null) result.message = message;
    if (params != null) result.params.addEntries(params);
    return result;
  }

  SystemNoticeEvent._();

  factory SystemNoticeEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SystemNoticeEvent()..mergeFromBuffer(data, registry);
  factory SystemNoticeEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SystemNoticeEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SystemNoticeEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SystemNoticeEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'level')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'params',
        entryClassName: 'SystemNoticeEvent.ParamsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SystemNoticeEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SystemNoticeEvent copyWith(void Function(SystemNoticeEvent) updates) =>
      super.copyWith((message) => updates(message as SystemNoticeEvent))
          as SystemNoticeEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SystemNoticeEvent() / SystemNoticeEvent.new instead')
  static SystemNoticeEvent create() => SystemNoticeEvent._();
  static $pb.GeneratedMessage $_createMessage() => SystemNoticeEvent._();
  @$core.override
  SystemNoticeEvent createEmptyInstance() => SystemNoticeEvent._();
  @$core.pragma('dart2js:noInline')
  static SystemNoticeEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SystemNoticeEvent>(
          SystemNoticeEvent.$_createMessage);
  static SystemNoticeEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get level => $_getSZ(0);
  @$pb.TagNumber(1)
  set level($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLevel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLevel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get code => $_getSZ(1);
  @$pb.TagNumber(2)
  set code($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get params => $_getMap(3);
}

class ConfigOptionsUpdatedEvent extends $pb.GeneratedMessage {
  factory ConfigOptionsUpdatedEvent({
    $core.Iterable<$2.SessionConfigOption>? configOptions,
  }) {
    final result = ConfigOptionsUpdatedEvent._();
    if (configOptions != null) result.configOptions.addAll(configOptions);
    return result;
  }

  ConfigOptionsUpdatedEvent._();

  factory ConfigOptionsUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConfigOptionsUpdatedEvent()..mergeFromBuffer(data, registry);
  factory ConfigOptionsUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConfigOptionsUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConfigOptionsUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ConfigOptionsUpdatedEvent.$_createMessage)
    ..pPM<$2.SessionConfigOption>(1, _omitFieldNames ? '' : 'configOptions',
        subBuilder: $2.SessionConfigOption.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfigOptionsUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfigOptionsUpdatedEvent copyWith(
          void Function(ConfigOptionsUpdatedEvent) updates) =>
      super.copyWith((message) => updates(message as ConfigOptionsUpdatedEvent))
          as ConfigOptionsUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ConfigOptionsUpdatedEvent() / ConfigOptionsUpdatedEvent.new instead')
  static ConfigOptionsUpdatedEvent create() => ConfigOptionsUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      ConfigOptionsUpdatedEvent._();
  @$core.override
  ConfigOptionsUpdatedEvent createEmptyInstance() =>
      ConfigOptionsUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static ConfigOptionsUpdatedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConfigOptionsUpdatedEvent>(
          ConfigOptionsUpdatedEvent.$_createMessage);
  static ConfigOptionsUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$2.SessionConfigOption> get configOptions => $_getList(0);
}

class DeliveryIssue extends $pb.GeneratedMessage {
  factory DeliveryIssue({
    $core.String? deliveryId,
    $core.String? text,
    $core.String? state,
  }) {
    final result = DeliveryIssue._();
    if (deliveryId != null) result.deliveryId = deliveryId;
    if (text != null) result.text = text;
    if (state != null) result.state = state;
    return result;
  }

  DeliveryIssue._();

  factory DeliveryIssue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeliveryIssue()..mergeFromBuffer(data, registry);
  factory DeliveryIssue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeliveryIssue()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeliveryIssue',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeliveryIssue.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deliveryId')
    ..aOS(2, _omitFieldNames ? '' : 'text')
    ..aOS(3, _omitFieldNames ? '' : 'state')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeliveryIssue clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeliveryIssue copyWith(void Function(DeliveryIssue) updates) =>
      super.copyWith((message) => updates(message as DeliveryIssue))
          as DeliveryIssue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeliveryIssue() / DeliveryIssue.new instead')
  static DeliveryIssue create() => DeliveryIssue._();
  static $pb.GeneratedMessage $_createMessage() => DeliveryIssue._();
  @$core.override
  DeliveryIssue createEmptyInstance() => DeliveryIssue._();
  @$core.pragma('dart2js:noInline')
  static DeliveryIssue getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeliveryIssue>(
          DeliveryIssue.$_createMessage);
  static DeliveryIssue? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deliveryId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deliveryId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeliveryId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeliveryId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get text => $_getSZ(1);
  @$pb.TagNumber(2)
  set text($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasText() => $_has(1);
  @$pb.TagNumber(2)
  void clearText() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get state => $_getSZ(2);
  @$pb.TagNumber(3)
  set state($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);
}

class QueueUpdatedEvent extends $pb.GeneratedMessage {
  factory QueueUpdatedEvent({
    $core.Iterable<$core.String>? steering,
    $core.Iterable<$core.String>? followUp,
    $core.bool? paused,
    $core.String? deliveryId,
    $core.String? deliveryState,
    $core.String? reason,
    $core.Iterable<$core.String>? followUpIds,
    $core.Iterable<DeliveryIssue>? issues,
    $core.bool? issuesComplete,
    $core.Iterable<$core.String>? steeringIds,
    $fixnum.Int64? queueRevision,
  }) {
    final result = QueueUpdatedEvent._();
    if (steering != null) result.steering.addAll(steering);
    if (followUp != null) result.followUp.addAll(followUp);
    if (paused != null) result.paused = paused;
    if (deliveryId != null) result.deliveryId = deliveryId;
    if (deliveryState != null) result.deliveryState = deliveryState;
    if (reason != null) result.reason = reason;
    if (followUpIds != null) result.followUpIds.addAll(followUpIds);
    if (issues != null) result.issues.addAll(issues);
    if (issuesComplete != null) result.issuesComplete = issuesComplete;
    if (steeringIds != null) result.steeringIds.addAll(steeringIds);
    if (queueRevision != null) result.queueRevision = queueRevision;
    return result;
  }

  QueueUpdatedEvent._();

  factory QueueUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueueUpdatedEvent()..mergeFromBuffer(data, registry);
  factory QueueUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueueUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QueueUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: QueueUpdatedEvent.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'steering')
    ..pPS(2, _omitFieldNames ? '' : 'followUp')
    ..aOB(3, _omitFieldNames ? '' : 'paused')
    ..aOS(4, _omitFieldNames ? '' : 'deliveryId')
    ..aOS(5, _omitFieldNames ? '' : 'deliveryState')
    ..aOS(6, _omitFieldNames ? '' : 'reason')
    ..pPS(7, _omitFieldNames ? '' : 'followUpIds')
    ..pPM<DeliveryIssue>(8, _omitFieldNames ? '' : 'issues',
        subBuilder: DeliveryIssue.$_createMessage)
    ..aOB(9, _omitFieldNames ? '' : 'issuesComplete')
    ..pPS(10, _omitFieldNames ? '' : 'steeringIds')
    ..a<$fixnum.Int64>(
        11, _omitFieldNames ? '' : 'queueRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueueUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueueUpdatedEvent copyWith(void Function(QueueUpdatedEvent) updates) =>
      super.copyWith((message) => updates(message as QueueUpdatedEvent))
          as QueueUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use QueueUpdatedEvent() / QueueUpdatedEvent.new instead')
  static QueueUpdatedEvent create() => QueueUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() => QueueUpdatedEvent._();
  @$core.override
  QueueUpdatedEvent createEmptyInstance() => QueueUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static QueueUpdatedEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QueueUpdatedEvent>(
          QueueUpdatedEvent.$_createMessage);
  static QueueUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get steering => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get followUp => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get paused => $_getBF(2);
  @$pb.TagNumber(3)
  set paused($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPaused() => $_has(2);
  @$pb.TagNumber(3)
  void clearPaused() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get deliveryId => $_getSZ(3);
  @$pb.TagNumber(4)
  set deliveryId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDeliveryId() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeliveryId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get deliveryState => $_getSZ(4);
  @$pb.TagNumber(5)
  set deliveryState($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDeliveryState() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeliveryState() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get reason => $_getSZ(5);
  @$pb.TagNumber(6)
  set reason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearReason() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get followUpIds => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<DeliveryIssue> get issues => $_getList(7);

  /// Only a complete projection can replace previously observed unresolved results.
  @$pb.TagNumber(9)
  $core.bool get issuesComplete => $_getBF(8);
  @$pb.TagNumber(9)
  set issuesComplete($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIssuesComplete() => $_has(8);
  @$pb.TagNumber(9)
  void clearIssuesComplete() => $_clearField(9);

  /// Aligned with the host-owned prefix of steering. Engine entries cannot be withdrawn by ID.
  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get steeringIds => $_getList(9);

  /// Monotonic queue revision incremented on each authoritative queue mutation for CAS control.
  @$pb.TagNumber(11)
  $fixnum.Int64 get queueRevision => $_getI64(10);
  @$pb.TagNumber(11)
  set queueRevision($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasQueueRevision() => $_has(10);
  @$pb.TagNumber(11)
  void clearQueueRevision() => $_clearField(11);
}

class ExternalSubagentSnapshot extends $pb.GeneratedMessage {
  factory ExternalSubagentSnapshot({
    $core.String? subagentId,
    $core.String? parentSubagentId,
    $core.String? parentToolCallId,
    $core.String? recognitionTier,
    $core.String? title,
    $core.String? description,
    $core.String? state,
    $core.bool? canCancel,
    $core.String? cwd,
    $fixnum.Int64? updatedUnixMs,
    $core.String? modelId,
    $core.String? modelProvider,
  }) {
    final result = ExternalSubagentSnapshot._();
    if (subagentId != null) result.subagentId = subagentId;
    if (parentSubagentId != null) result.parentSubagentId = parentSubagentId;
    if (parentToolCallId != null) result.parentToolCallId = parentToolCallId;
    if (recognitionTier != null) result.recognitionTier = recognitionTier;
    if (title != null) result.title = title;
    if (description != null) result.description = description;
    if (state != null) result.state = state;
    if (canCancel != null) result.canCancel = canCancel;
    if (cwd != null) result.cwd = cwd;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (modelId != null) result.modelId = modelId;
    if (modelProvider != null) result.modelProvider = modelProvider;
    return result;
  }

  ExternalSubagentSnapshot._();

  factory ExternalSubagentSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalSubagentSnapshot()..mergeFromBuffer(data, registry);
  factory ExternalSubagentSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalSubagentSnapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExternalSubagentSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ExternalSubagentSnapshot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'subagentId')
    ..aOS(2, _omitFieldNames ? '' : 'parentSubagentId')
    ..aOS(3, _omitFieldNames ? '' : 'parentToolCallId')
    ..aOS(4, _omitFieldNames ? '' : 'recognitionTier')
    ..aOS(5, _omitFieldNames ? '' : 'title')
    ..aOS(6, _omitFieldNames ? '' : 'description')
    ..aOS(7, _omitFieldNames ? '' : 'state')
    ..aOB(8, _omitFieldNames ? '' : 'canCancel')
    ..aOS(9, _omitFieldNames ? '' : 'cwd')
    ..aInt64(10, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aOS(11, _omitFieldNames ? '' : 'modelId')
    ..aOS(12, _omitFieldNames ? '' : 'modelProvider')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalSubagentSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalSubagentSnapshot copyWith(
          void Function(ExternalSubagentSnapshot) updates) =>
      super.copyWith((message) => updates(message as ExternalSubagentSnapshot))
          as ExternalSubagentSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExternalSubagentSnapshot() / ExternalSubagentSnapshot.new instead')
  static ExternalSubagentSnapshot create() => ExternalSubagentSnapshot._();
  static $pb.GeneratedMessage $_createMessage() => ExternalSubagentSnapshot._();
  @$core.override
  ExternalSubagentSnapshot createEmptyInstance() =>
      ExternalSubagentSnapshot._();
  @$core.pragma('dart2js:noInline')
  static ExternalSubagentSnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExternalSubagentSnapshot>(
          ExternalSubagentSnapshot.$_createMessage);
  static ExternalSubagentSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get subagentId => $_getSZ(0);
  @$pb.TagNumber(1)
  set subagentId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSubagentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSubagentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get parentSubagentId => $_getSZ(1);
  @$pb.TagNumber(2)
  set parentSubagentId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasParentSubagentId() => $_has(1);
  @$pb.TagNumber(2)
  void clearParentSubagentId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get parentToolCallId => $_getSZ(2);
  @$pb.TagNumber(3)
  set parentToolCallId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasParentToolCallId() => $_has(2);
  @$pb.TagNumber(3)
  void clearParentToolCallId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get recognitionTier => $_getSZ(3);
  @$pb.TagNumber(4)
  set recognitionTier($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRecognitionTier() => $_has(3);
  @$pb.TagNumber(4)
  void clearRecognitionTier() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get title => $_getSZ(4);
  @$pb.TagNumber(5)
  set title($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearTitle() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get description => $_getSZ(5);
  @$pb.TagNumber(6)
  set description($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDescription() => $_has(5);
  @$pb.TagNumber(6)
  void clearDescription() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get state => $_getSZ(6);
  @$pb.TagNumber(7)
  set state($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasState() => $_has(6);
  @$pb.TagNumber(7)
  void clearState() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get canCancel => $_getBF(7);
  @$pb.TagNumber(8)
  set canCancel($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCanCancel() => $_has(7);
  @$pb.TagNumber(8)
  void clearCanCancel() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get cwd => $_getSZ(8);
  @$pb.TagNumber(9)
  set cwd($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCwd() => $_has(8);
  @$pb.TagNumber(9)
  void clearCwd() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get updatedUnixMs => $_getI64(9);
  @$pb.TagNumber(10)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdatedUnixMs() => $_has(9);
  @$pb.TagNumber(10)
  void clearUpdatedUnixMs() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get modelId => $_getSZ(10);
  @$pb.TagNumber(11)
  set modelId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasModelId() => $_has(10);
  @$pb.TagNumber(11)
  void clearModelId() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get modelProvider => $_getSZ(11);
  @$pb.TagNumber(12)
  set modelProvider($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasModelProvider() => $_has(11);
  @$pb.TagNumber(12)
  void clearModelProvider() => $_clearField(12);
}

class SubagentUpdatedEvent extends $pb.GeneratedMessage {
  factory SubagentUpdatedEvent({
    ExternalSubagentSnapshot? subagent,
  }) {
    final result = SubagentUpdatedEvent._();
    if (subagent != null) result.subagent = subagent;
    return result;
  }

  SubagentUpdatedEvent._();

  factory SubagentUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubagentUpdatedEvent()..mergeFromBuffer(data, registry);
  factory SubagentUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubagentUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubagentUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SubagentUpdatedEvent.$_createMessage)
    ..aOM<ExternalSubagentSnapshot>(1, _omitFieldNames ? '' : 'subagent',
        subBuilder: ExternalSubagentSnapshot.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubagentUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubagentUpdatedEvent copyWith(void Function(SubagentUpdatedEvent) updates) =>
      super.copyWith((message) => updates(message as SubagentUpdatedEvent))
          as SubagentUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubagentUpdatedEvent() / SubagentUpdatedEvent.new instead')
  static SubagentUpdatedEvent create() => SubagentUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() => SubagentUpdatedEvent._();
  @$core.override
  SubagentUpdatedEvent createEmptyInstance() => SubagentUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static SubagentUpdatedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubagentUpdatedEvent>(
          SubagentUpdatedEvent.$_createMessage);
  static SubagentUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  ExternalSubagentSnapshot get subagent => $_getN(0);
  @$pb.TagNumber(1)
  set subagent(ExternalSubagentSnapshot value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSubagent() => $_has(0);
  @$pb.TagNumber(1)
  void clearSubagent() => $_clearField(1);
  @$pb.TagNumber(1)
  ExternalSubagentSnapshot ensureSubagent() => $_ensure(0);
}

class SubagentMessageEvent extends $pb.GeneratedMessage {
  factory SubagentMessageEvent({
    $core.String? messageId,
    $core.String? senderSubagentId,
    $core.String? recipientSubagentId,
    $core.String? content,
    $core.bool? isChunk,
  }) {
    final result = SubagentMessageEvent._();
    if (messageId != null) result.messageId = messageId;
    if (senderSubagentId != null) result.senderSubagentId = senderSubagentId;
    if (recipientSubagentId != null)
      result.recipientSubagentId = recipientSubagentId;
    if (content != null) result.content = content;
    if (isChunk != null) result.isChunk = isChunk;
    return result;
  }

  SubagentMessageEvent._();

  factory SubagentMessageEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubagentMessageEvent()..mergeFromBuffer(data, registry);
  factory SubagentMessageEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubagentMessageEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubagentMessageEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SubagentMessageEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'messageId')
    ..aOS(2, _omitFieldNames ? '' : 'senderSubagentId')
    ..aOS(3, _omitFieldNames ? '' : 'recipientSubagentId')
    ..aOS(4, _omitFieldNames ? '' : 'content')
    ..aOB(5, _omitFieldNames ? '' : 'isChunk')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubagentMessageEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubagentMessageEvent copyWith(void Function(SubagentMessageEvent) updates) =>
      super.copyWith((message) => updates(message as SubagentMessageEvent))
          as SubagentMessageEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubagentMessageEvent() / SubagentMessageEvent.new instead')
  static SubagentMessageEvent create() => SubagentMessageEvent._();
  static $pb.GeneratedMessage $_createMessage() => SubagentMessageEvent._();
  @$core.override
  SubagentMessageEvent createEmptyInstance() => SubagentMessageEvent._();
  @$core.pragma('dart2js:noInline')
  static SubagentMessageEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubagentMessageEvent>(
          SubagentMessageEvent.$_createMessage);
  static SubagentMessageEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get messageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get senderSubagentId => $_getSZ(1);
  @$pb.TagNumber(2)
  set senderSubagentId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSenderSubagentId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSenderSubagentId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get recipientSubagentId => $_getSZ(2);
  @$pb.TagNumber(3)
  set recipientSubagentId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRecipientSubagentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRecipientSubagentId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get content => $_getSZ(3);
  @$pb.TagNumber(4)
  set content($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearContent() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isChunk => $_getBF(4);
  @$pb.TagNumber(5)
  set isChunk($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsChunk() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsChunk() => $_clearField(5);
}

class CompactionUpdatedEvent extends $pb.GeneratedMessage {
  factory CompactionUpdatedEvent({
    $core.String? compactionId,
    $core.String? status,
    $core.String? summary,
    $core.String? errorMessage,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = CompactionUpdatedEvent._();
    if (compactionId != null) result.compactionId = compactionId;
    if (status != null) result.status = status;
    if (summary != null) result.summary = summary;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    return result;
  }

  CompactionUpdatedEvent._();

  factory CompactionUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompactionUpdatedEvent()..mergeFromBuffer(data, registry);
  factory CompactionUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompactionUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CompactionUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CompactionUpdatedEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'compactionId')
    ..aOS(2, _omitFieldNames ? '' : 'status')
    ..aOS(3, _omitFieldNames ? '' : 'summary')
    ..aOS(4, _omitFieldNames ? '' : 'errorMessage')
    ..aOS(5, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'CompactionUpdatedEvent.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompactionUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompactionUpdatedEvent copyWith(
          void Function(CompactionUpdatedEvent) updates) =>
      super.copyWith((message) => updates(message as CompactionUpdatedEvent))
          as CompactionUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CompactionUpdatedEvent() / CompactionUpdatedEvent.new instead')
  static CompactionUpdatedEvent create() => CompactionUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() => CompactionUpdatedEvent._();
  @$core.override
  CompactionUpdatedEvent createEmptyInstance() => CompactionUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static CompactionUpdatedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CompactionUpdatedEvent>(
          CompactionUpdatedEvent.$_createMessage);
  static CompactionUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get compactionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set compactionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCompactionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCompactionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get status => $_getSZ(1);
  @$pb.TagNumber(2)
  set status($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get summary => $_getSZ(2);
  @$pb.TagNumber(3)
  set summary($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSummary() => $_has(2);
  @$pb.TagNumber(3)
  void clearSummary() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get errorMessage => $_getSZ(3);
  @$pb.TagNumber(4)
  set errorMessage($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasErrorMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearErrorMessage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get errorReason => $_getSZ(4);
  @$pb.TagNumber(5)
  set errorReason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasErrorReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearErrorReason() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbMap<$core.String, $core.String> get errorMetadata => $_getMap(5);
}

class AvailableCommandsUpdatedEvent extends $pb.GeneratedMessage {
  factory AvailableCommandsUpdatedEvent({
    $core.Iterable<$2.SlashCommandInfo>? commands,
  }) {
    final result = AvailableCommandsUpdatedEvent._();
    if (commands != null) result.commands.addAll(commands);
    return result;
  }

  AvailableCommandsUpdatedEvent._();

  factory AvailableCommandsUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AvailableCommandsUpdatedEvent()..mergeFromBuffer(data, registry);
  factory AvailableCommandsUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AvailableCommandsUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AvailableCommandsUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: AvailableCommandsUpdatedEvent.$_createMessage)
    ..pPM<$2.SlashCommandInfo>(1, _omitFieldNames ? '' : 'commands',
        subBuilder: $2.SlashCommandInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvailableCommandsUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvailableCommandsUpdatedEvent copyWith(
          void Function(AvailableCommandsUpdatedEvent) updates) =>
      super.copyWith(
              (message) => updates(message as AvailableCommandsUpdatedEvent))
          as AvailableCommandsUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AvailableCommandsUpdatedEvent() / AvailableCommandsUpdatedEvent.new instead')
  static AvailableCommandsUpdatedEvent create() =>
      AvailableCommandsUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      AvailableCommandsUpdatedEvent._();
  @$core.override
  AvailableCommandsUpdatedEvent createEmptyInstance() =>
      AvailableCommandsUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static AvailableCommandsUpdatedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AvailableCommandsUpdatedEvent>(
          AvailableCommandsUpdatedEvent.$_createMessage);
  static AvailableCommandsUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$2.SlashCommandInfo> get commands => $_getList(0);
}

enum SendSessionCommandRequest_Command {
  submitTurn,
  steer,
  followUp,
  interrupt,
  resolveApproval,
  slashCommand,
  setConfigOption,
  clearQueue,
  cancelSubagent,
  manageDelivery,
  takeoverSession,
  releaseSessionControl,
  deliverTurn,
  cancelPendingArchive,
  runQuickShell,
  continueQuickShell,
  notSet
}

class SendSessionCommandRequest extends $pb.GeneratedMessage {
  factory SendSessionCommandRequest({
    $core.String? sessionId,
    $core.String? clientCmdId,
    $fixnum.Int64? expectedSegmentId,
    SubmitTurnCommand? submitTurn,
    SteerCommand? steer,
    FollowUpCommand? followUp,
    InterruptCommand? interrupt,
    ResolveApprovalCommand? resolveApproval,
    SlashCommand? slashCommand,
    SetSessionConfigOptionCommand? setConfigOption,
    ClearQueueCommand? clearQueue,
    CancelSubagentCommand? cancelSubagent,
    ManageDeliveryCommand? manageDelivery,
    TakeoverSessionCommand? takeoverSession,
    ReleaseSessionControlCommand? releaseSessionControl,
    DeliverTurnCommand? deliverTurn,
    CancelPendingArchiveCommand? cancelPendingArchive,
    RunQuickShellCommand? runQuickShell,
    ContinueQuickShellCommand? continueQuickShell,
  }) {
    final result = SendSessionCommandRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (expectedSegmentId != null) result.expectedSegmentId = expectedSegmentId;
    if (submitTurn != null) result.submitTurn = submitTurn;
    if (steer != null) result.steer = steer;
    if (followUp != null) result.followUp = followUp;
    if (interrupt != null) result.interrupt = interrupt;
    if (resolveApproval != null) result.resolveApproval = resolveApproval;
    if (slashCommand != null) result.slashCommand = slashCommand;
    if (setConfigOption != null) result.setConfigOption = setConfigOption;
    if (clearQueue != null) result.clearQueue = clearQueue;
    if (cancelSubagent != null) result.cancelSubagent = cancelSubagent;
    if (manageDelivery != null) result.manageDelivery = manageDelivery;
    if (takeoverSession != null) result.takeoverSession = takeoverSession;
    if (releaseSessionControl != null)
      result.releaseSessionControl = releaseSessionControl;
    if (deliverTurn != null) result.deliverTurn = deliverTurn;
    if (cancelPendingArchive != null)
      result.cancelPendingArchive = cancelPendingArchive;
    if (runQuickShell != null) result.runQuickShell = runQuickShell;
    if (continueQuickShell != null)
      result.continueQuickShell = continueQuickShell;
    return result;
  }

  SendSessionCommandRequest._();

  factory SendSessionCommandRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSessionCommandRequest()..mergeFromBuffer(data, registry);
  factory SendSessionCommandRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSessionCommandRequest()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SendSessionCommandRequest_Command>
      _SendSessionCommandRequest_CommandByTag = {
    10: SendSessionCommandRequest_Command.submitTurn,
    11: SendSessionCommandRequest_Command.steer,
    12: SendSessionCommandRequest_Command.followUp,
    13: SendSessionCommandRequest_Command.interrupt,
    14: SendSessionCommandRequest_Command.resolveApproval,
    15: SendSessionCommandRequest_Command.slashCommand,
    16: SendSessionCommandRequest_Command.setConfigOption,
    17: SendSessionCommandRequest_Command.clearQueue,
    18: SendSessionCommandRequest_Command.cancelSubagent,
    19: SendSessionCommandRequest_Command.manageDelivery,
    20: SendSessionCommandRequest_Command.takeoverSession,
    21: SendSessionCommandRequest_Command.releaseSessionControl,
    22: SendSessionCommandRequest_Command.deliverTurn,
    23: SendSessionCommandRequest_Command.cancelPendingArchive,
    24: SendSessionCommandRequest_Command.runQuickShell,
    25: SendSessionCommandRequest_Command.continueQuickShell,
    0: SendSessionCommandRequest_Command.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendSessionCommandRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SendSessionCommandRequest.$_createMessage)
    ..oo(0, [10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25])
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'clientCmdId')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'expectedSegmentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<SubmitTurnCommand>(10, _omitFieldNames ? '' : 'submitTurn',
        subBuilder: SubmitTurnCommand.$_createMessage)
    ..aOM<SteerCommand>(11, _omitFieldNames ? '' : 'steer',
        subBuilder: SteerCommand.$_createMessage)
    ..aOM<FollowUpCommand>(12, _omitFieldNames ? '' : 'followUp',
        subBuilder: FollowUpCommand.$_createMessage)
    ..aOM<InterruptCommand>(13, _omitFieldNames ? '' : 'interrupt',
        subBuilder: InterruptCommand.$_createMessage)
    ..aOM<ResolveApprovalCommand>(14, _omitFieldNames ? '' : 'resolveApproval',
        subBuilder: ResolveApprovalCommand.$_createMessage)
    ..aOM<SlashCommand>(15, _omitFieldNames ? '' : 'slashCommand',
        subBuilder: SlashCommand.$_createMessage)
    ..aOM<SetSessionConfigOptionCommand>(
        16, _omitFieldNames ? '' : 'setConfigOption',
        subBuilder: SetSessionConfigOptionCommand.$_createMessage)
    ..aOM<ClearQueueCommand>(17, _omitFieldNames ? '' : 'clearQueue',
        subBuilder: ClearQueueCommand.$_createMessage)
    ..aOM<CancelSubagentCommand>(18, _omitFieldNames ? '' : 'cancelSubagent',
        subBuilder: CancelSubagentCommand.$_createMessage)
    ..aOM<ManageDeliveryCommand>(19, _omitFieldNames ? '' : 'manageDelivery',
        subBuilder: ManageDeliveryCommand.$_createMessage)
    ..aOM<TakeoverSessionCommand>(20, _omitFieldNames ? '' : 'takeoverSession',
        subBuilder: TakeoverSessionCommand.$_createMessage)
    ..aOM<ReleaseSessionControlCommand>(
        21, _omitFieldNames ? '' : 'releaseSessionControl',
        subBuilder: ReleaseSessionControlCommand.$_createMessage)
    ..aOM<DeliverTurnCommand>(22, _omitFieldNames ? '' : 'deliverTurn',
        subBuilder: DeliverTurnCommand.$_createMessage)
    ..aOM<CancelPendingArchiveCommand>(
        23, _omitFieldNames ? '' : 'cancelPendingArchive',
        subBuilder: CancelPendingArchiveCommand.$_createMessage)
    ..aOM<RunQuickShellCommand>(24, _omitFieldNames ? '' : 'runQuickShell',
        subBuilder: RunQuickShellCommand.$_createMessage)
    ..aOM<ContinueQuickShellCommand>(
        25, _omitFieldNames ? '' : 'continueQuickShell',
        subBuilder: ContinueQuickShellCommand.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSessionCommandRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSessionCommandRequest copyWith(
          void Function(SendSessionCommandRequest) updates) =>
      super.copyWith((message) => updates(message as SendSessionCommandRequest))
          as SendSessionCommandRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SendSessionCommandRequest() / SendSessionCommandRequest.new instead')
  static SendSessionCommandRequest create() => SendSessionCommandRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SendSessionCommandRequest._();
  @$core.override
  SendSessionCommandRequest createEmptyInstance() =>
      SendSessionCommandRequest._();
  @$core.pragma('dart2js:noInline')
  static SendSessionCommandRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendSessionCommandRequest>(
          SendSessionCommandRequest.$_createMessage);
  static SendSessionCommandRequest? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(23)
  @$pb.TagNumber(24)
  @$pb.TagNumber(25)
  SendSessionCommandRequest_Command whichCommand() =>
      _SendSessionCommandRequest_CommandByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(23)
  @$pb.TagNumber(24)
  @$pb.TagNumber(25)
  void clearCommand() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientCmdId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientCmdId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientCmdId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientCmdId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get expectedSegmentId => $_getI64(2);
  @$pb.TagNumber(3)
  set expectedSegmentId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpectedSegmentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedSegmentId() => $_clearField(3);

  @$pb.TagNumber(10)
  SubmitTurnCommand get submitTurn => $_getN(3);
  @$pb.TagNumber(10)
  set submitTurn(SubmitTurnCommand value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasSubmitTurn() => $_has(3);
  @$pb.TagNumber(10)
  void clearSubmitTurn() => $_clearField(10);
  @$pb.TagNumber(10)
  SubmitTurnCommand ensureSubmitTurn() => $_ensure(3);

  @$pb.TagNumber(11)
  SteerCommand get steer => $_getN(4);
  @$pb.TagNumber(11)
  set steer(SteerCommand value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasSteer() => $_has(4);
  @$pb.TagNumber(11)
  void clearSteer() => $_clearField(11);
  @$pb.TagNumber(11)
  SteerCommand ensureSteer() => $_ensure(4);

  @$pb.TagNumber(12)
  FollowUpCommand get followUp => $_getN(5);
  @$pb.TagNumber(12)
  set followUp(FollowUpCommand value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasFollowUp() => $_has(5);
  @$pb.TagNumber(12)
  void clearFollowUp() => $_clearField(12);
  @$pb.TagNumber(12)
  FollowUpCommand ensureFollowUp() => $_ensure(5);

  @$pb.TagNumber(13)
  InterruptCommand get interrupt => $_getN(6);
  @$pb.TagNumber(13)
  set interrupt(InterruptCommand value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasInterrupt() => $_has(6);
  @$pb.TagNumber(13)
  void clearInterrupt() => $_clearField(13);
  @$pb.TagNumber(13)
  InterruptCommand ensureInterrupt() => $_ensure(6);

  @$pb.TagNumber(14)
  ResolveApprovalCommand get resolveApproval => $_getN(7);
  @$pb.TagNumber(14)
  set resolveApproval(ResolveApprovalCommand value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasResolveApproval() => $_has(7);
  @$pb.TagNumber(14)
  void clearResolveApproval() => $_clearField(14);
  @$pb.TagNumber(14)
  ResolveApprovalCommand ensureResolveApproval() => $_ensure(7);

  @$pb.TagNumber(15)
  SlashCommand get slashCommand => $_getN(8);
  @$pb.TagNumber(15)
  set slashCommand(SlashCommand value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasSlashCommand() => $_has(8);
  @$pb.TagNumber(15)
  void clearSlashCommand() => $_clearField(15);
  @$pb.TagNumber(15)
  SlashCommand ensureSlashCommand() => $_ensure(8);

  @$pb.TagNumber(16)
  SetSessionConfigOptionCommand get setConfigOption => $_getN(9);
  @$pb.TagNumber(16)
  set setConfigOption(SetSessionConfigOptionCommand value) =>
      $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasSetConfigOption() => $_has(9);
  @$pb.TagNumber(16)
  void clearSetConfigOption() => $_clearField(16);
  @$pb.TagNumber(16)
  SetSessionConfigOptionCommand ensureSetConfigOption() => $_ensure(9);

  @$pb.TagNumber(17)
  ClearQueueCommand get clearQueue => $_getN(10);
  @$pb.TagNumber(17)
  set clearQueue(ClearQueueCommand value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasClearQueue() => $_has(10);
  @$pb.TagNumber(17)
  void clearClearQueue() => $_clearField(17);
  @$pb.TagNumber(17)
  ClearQueueCommand ensureClearQueue() => $_ensure(10);

  @$pb.TagNumber(18)
  CancelSubagentCommand get cancelSubagent => $_getN(11);
  @$pb.TagNumber(18)
  set cancelSubagent(CancelSubagentCommand value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasCancelSubagent() => $_has(11);
  @$pb.TagNumber(18)
  void clearCancelSubagent() => $_clearField(18);
  @$pb.TagNumber(18)
  CancelSubagentCommand ensureCancelSubagent() => $_ensure(11);

  @$pb.TagNumber(19)
  ManageDeliveryCommand get manageDelivery => $_getN(12);
  @$pb.TagNumber(19)
  set manageDelivery(ManageDeliveryCommand value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasManageDelivery() => $_has(12);
  @$pb.TagNumber(19)
  void clearManageDelivery() => $_clearField(19);
  @$pb.TagNumber(19)
  ManageDeliveryCommand ensureManageDelivery() => $_ensure(12);

  @$pb.TagNumber(20)
  TakeoverSessionCommand get takeoverSession => $_getN(13);
  @$pb.TagNumber(20)
  set takeoverSession(TakeoverSessionCommand value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasTakeoverSession() => $_has(13);
  @$pb.TagNumber(20)
  void clearTakeoverSession() => $_clearField(20);
  @$pb.TagNumber(20)
  TakeoverSessionCommand ensureTakeoverSession() => $_ensure(13);

  @$pb.TagNumber(21)
  ReleaseSessionControlCommand get releaseSessionControl => $_getN(14);
  @$pb.TagNumber(21)
  set releaseSessionControl(ReleaseSessionControlCommand value) =>
      $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasReleaseSessionControl() => $_has(14);
  @$pb.TagNumber(21)
  void clearReleaseSessionControl() => $_clearField(21);
  @$pb.TagNumber(21)
  ReleaseSessionControlCommand ensureReleaseSessionControl() => $_ensure(14);

  @$pb.TagNumber(22)
  DeliverTurnCommand get deliverTurn => $_getN(15);
  @$pb.TagNumber(22)
  set deliverTurn(DeliverTurnCommand value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasDeliverTurn() => $_has(15);
  @$pb.TagNumber(22)
  void clearDeliverTurn() => $_clearField(22);
  @$pb.TagNumber(22)
  DeliverTurnCommand ensureDeliverTurn() => $_ensure(15);

  @$pb.TagNumber(23)
  CancelPendingArchiveCommand get cancelPendingArchive => $_getN(16);
  @$pb.TagNumber(23)
  set cancelPendingArchive(CancelPendingArchiveCommand value) =>
      $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasCancelPendingArchive() => $_has(16);
  @$pb.TagNumber(23)
  void clearCancelPendingArchive() => $_clearField(23);
  @$pb.TagNumber(23)
  CancelPendingArchiveCommand ensureCancelPendingArchive() => $_ensure(16);

  @$pb.TagNumber(24)
  RunQuickShellCommand get runQuickShell => $_getN(17);
  @$pb.TagNumber(24)
  set runQuickShell(RunQuickShellCommand value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasRunQuickShell() => $_has(17);
  @$pb.TagNumber(24)
  void clearRunQuickShell() => $_clearField(24);
  @$pb.TagNumber(24)
  RunQuickShellCommand ensureRunQuickShell() => $_ensure(17);

  @$pb.TagNumber(25)
  ContinueQuickShellCommand get continueQuickShell => $_getN(18);
  @$pb.TagNumber(25)
  set continueQuickShell(ContinueQuickShellCommand value) =>
      $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasContinueQuickShell() => $_has(18);
  @$pb.TagNumber(25)
  void clearContinueQuickShell() => $_clearField(25);
  @$pb.TagNumber(25)
  ContinueQuickShellCommand ensureContinueQuickShell() => $_ensure(18);
}

class RunQuickShellCommand extends $pb.GeneratedMessage {
  factory RunQuickShellCommand({
    $core.String? command,
    $core.String? workingDir,
    $core.String? shellHint,
    $4.QuickShellSource? source,
    $core.bool? autoContinueAi,
    $core.int? cols,
    $core.int? rows,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.String? workspaceRoot,
  }) {
    final result = RunQuickShellCommand._();
    if (command != null) result.command = command;
    if (workingDir != null) result.workingDir = workingDir;
    if (shellHint != null) result.shellHint = shellHint;
    if (source != null) result.source = source;
    if (autoContinueAi != null) result.autoContinueAi = autoContinueAi;
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  RunQuickShellCommand._();

  factory RunQuickShellCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunQuickShellCommand()..mergeFromBuffer(data, registry);
  factory RunQuickShellCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RunQuickShellCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RunQuickShellCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RunQuickShellCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'command')
    ..aOS(2, _omitFieldNames ? '' : 'workingDir')
    ..aOS(3, _omitFieldNames ? '' : 'shellHint')
    ..aE<$4.QuickShellSource>(4, _omitFieldNames ? '' : 'source',
        enumValues: $4.QuickShellSource.values)
    ..aOB(5, _omitFieldNames ? '' : 'autoContinueAi')
    ..aI(6, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..aOS(8, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(9, _omitFieldNames ? '' : 'modelId')
    ..aOS(10, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunQuickShellCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunQuickShellCommand copyWith(void Function(RunQuickShellCommand) updates) =>
      super.copyWith((message) => updates(message as RunQuickShellCommand))
          as RunQuickShellCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RunQuickShellCommand() / RunQuickShellCommand.new instead')
  static RunQuickShellCommand create() => RunQuickShellCommand._();
  static $pb.GeneratedMessage $_createMessage() => RunQuickShellCommand._();
  @$core.override
  RunQuickShellCommand createEmptyInstance() => RunQuickShellCommand._();
  @$core.pragma('dart2js:noInline')
  static RunQuickShellCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RunQuickShellCommand>(
          RunQuickShellCommand.$_createMessage);
  static RunQuickShellCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get command => $_getSZ(0);
  @$pb.TagNumber(1)
  set command($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommand() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommand() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workingDir => $_getSZ(1);
  @$pb.TagNumber(2)
  set workingDir($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkingDir() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkingDir() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get shellHint => $_getSZ(2);
  @$pb.TagNumber(3)
  set shellHint($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasShellHint() => $_has(2);
  @$pb.TagNumber(3)
  void clearShellHint() => $_clearField(3);

  @$pb.TagNumber(4)
  $4.QuickShellSource get source => $_getN(3);
  @$pb.TagNumber(4)
  set source($4.QuickShellSource value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSource() => $_has(3);
  @$pb.TagNumber(4)
  void clearSource() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get autoContinueAi => $_getBF(4);
  @$pb.TagNumber(5)
  set autoContinueAi($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAutoContinueAi() => $_has(4);
  @$pb.TagNumber(5)
  void clearAutoContinueAi() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get cols => $_getIZ(5);
  @$pb.TagNumber(6)
  set cols($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCols() => $_has(5);
  @$pb.TagNumber(6)
  void clearCols() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get rows => $_getIZ(6);
  @$pb.TagNumber(7)
  set rows($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRows() => $_has(6);
  @$pb.TagNumber(7)
  void clearRows() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get modelProvider => $_getSZ(7);
  @$pb.TagNumber(8)
  set modelProvider($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasModelProvider() => $_has(7);
  @$pb.TagNumber(8)
  void clearModelProvider() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get modelId => $_getSZ(8);
  @$pb.TagNumber(9)
  set modelId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasModelId() => $_has(8);
  @$pb.TagNumber(9)
  void clearModelId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get workspaceRoot => $_getSZ(9);
  @$pb.TagNumber(10)
  set workspaceRoot($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasWorkspaceRoot() => $_has(9);
  @$pb.TagNumber(10)
  void clearWorkspaceRoot() => $_clearField(10);
}

class ContinueQuickShellCommand extends $pb.GeneratedMessage {
  factory ContinueQuickShellCommand({
    $core.String? taskId,
    $core.String? userNote,
    $core.bool? detachIfRunning,
    $core.String? modelProvider,
    $core.String? modelId,
  }) {
    final result = ContinueQuickShellCommand._();
    if (taskId != null) result.taskId = taskId;
    if (userNote != null) result.userNote = userNote;
    if (detachIfRunning != null) result.detachIfRunning = detachIfRunning;
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    return result;
  }

  ContinueQuickShellCommand._();

  factory ContinueQuickShellCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinueQuickShellCommand()..mergeFromBuffer(data, registry);
  factory ContinueQuickShellCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinueQuickShellCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinueQuickShellCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinueQuickShellCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'taskId')
    ..aOS(2, _omitFieldNames ? '' : 'userNote')
    ..aOB(3, _omitFieldNames ? '' : 'detachIfRunning')
    ..aOS(4, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(5, _omitFieldNames ? '' : 'modelId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinueQuickShellCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinueQuickShellCommand copyWith(
          void Function(ContinueQuickShellCommand) updates) =>
      super.copyWith((message) => updates(message as ContinueQuickShellCommand))
          as ContinueQuickShellCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinueQuickShellCommand() / ContinueQuickShellCommand.new instead')
  static ContinueQuickShellCommand create() => ContinueQuickShellCommand._();
  static $pb.GeneratedMessage $_createMessage() =>
      ContinueQuickShellCommand._();
  @$core.override
  ContinueQuickShellCommand createEmptyInstance() =>
      ContinueQuickShellCommand._();
  @$core.pragma('dart2js:noInline')
  static ContinueQuickShellCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinueQuickShellCommand>(
          ContinueQuickShellCommand.$_createMessage);
  static ContinueQuickShellCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get taskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set taskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userNote => $_getSZ(1);
  @$pb.TagNumber(2)
  set userNote($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserNote() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserNote() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get detachIfRunning => $_getBF(2);
  @$pb.TagNumber(3)
  set detachIfRunning($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDetachIfRunning() => $_has(2);
  @$pb.TagNumber(3)
  void clearDetachIfRunning() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get modelProvider => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelProvider($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelProvider() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelProvider() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get modelId => $_getSZ(4);
  @$pb.TagNumber(5)
  set modelId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasModelId() => $_has(4);
  @$pb.TagNumber(5)
  void clearModelId() => $_clearField(5);
}

class CancelPendingArchiveCommand extends $pb.GeneratedMessage {
  factory CancelPendingArchiveCommand() => CancelPendingArchiveCommand._();

  CancelPendingArchiveCommand._();

  factory CancelPendingArchiveCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelPendingArchiveCommand()..mergeFromBuffer(data, registry);
  factory CancelPendingArchiveCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelPendingArchiveCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CancelPendingArchiveCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CancelPendingArchiveCommand.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelPendingArchiveCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelPendingArchiveCommand copyWith(
          void Function(CancelPendingArchiveCommand) updates) =>
      super.copyWith(
              (message) => updates(message as CancelPendingArchiveCommand))
          as CancelPendingArchiveCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CancelPendingArchiveCommand() / CancelPendingArchiveCommand.new instead')
  static CancelPendingArchiveCommand create() =>
      CancelPendingArchiveCommand._();
  static $pb.GeneratedMessage $_createMessage() =>
      CancelPendingArchiveCommand._();
  @$core.override
  CancelPendingArchiveCommand createEmptyInstance() =>
      CancelPendingArchiveCommand._();
  @$core.pragma('dart2js:noInline')
  static CancelPendingArchiveCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CancelPendingArchiveCommand>(
          CancelPendingArchiveCommand.$_createMessage);
  static CancelPendingArchiveCommand? _defaultInstance;
}

class DeliverTurnCommand extends $pb.GeneratedMessage {
  factory DeliverTurnCommand({
    SubmitTurnCommand? content,
    DeliveryIntent? intent,
    $core.String? replyToQuestionId,
    $core.String? expectedTurnId,
  }) {
    final result = DeliverTurnCommand._();
    if (content != null) result.content = content;
    if (intent != null) result.intent = intent;
    if (replyToQuestionId != null) result.replyToQuestionId = replyToQuestionId;
    if (expectedTurnId != null) result.expectedTurnId = expectedTurnId;
    return result;
  }

  DeliverTurnCommand._();

  factory DeliverTurnCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeliverTurnCommand()..mergeFromBuffer(data, registry);
  factory DeliverTurnCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeliverTurnCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeliverTurnCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeliverTurnCommand.$_createMessage)
    ..aOM<SubmitTurnCommand>(1, _omitFieldNames ? '' : 'content',
        subBuilder: SubmitTurnCommand.$_createMessage)
    ..aE<DeliveryIntent>(2, _omitFieldNames ? '' : 'intent',
        enumValues: DeliveryIntent.values)
    ..aOS(3, _omitFieldNames ? '' : 'replyToQuestionId')
    ..aOS(4, _omitFieldNames ? '' : 'expectedTurnId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeliverTurnCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeliverTurnCommand copyWith(void Function(DeliverTurnCommand) updates) =>
      super.copyWith((message) => updates(message as DeliverTurnCommand))
          as DeliverTurnCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeliverTurnCommand() / DeliverTurnCommand.new instead')
  static DeliverTurnCommand create() => DeliverTurnCommand._();
  static $pb.GeneratedMessage $_createMessage() => DeliverTurnCommand._();
  @$core.override
  DeliverTurnCommand createEmptyInstance() => DeliverTurnCommand._();
  @$core.pragma('dart2js:noInline')
  static DeliverTurnCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeliverTurnCommand>(
          DeliverTurnCommand.$_createMessage);
  static DeliverTurnCommand? _defaultInstance;

  @$pb.TagNumber(1)
  SubmitTurnCommand get content => $_getN(0);
  @$pb.TagNumber(1)
  set content(SubmitTurnCommand value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasContent() => $_has(0);
  @$pb.TagNumber(1)
  void clearContent() => $_clearField(1);
  @$pb.TagNumber(1)
  SubmitTurnCommand ensureContent() => $_ensure(0);

  @$pb.TagNumber(2)
  DeliveryIntent get intent => $_getN(1);
  @$pb.TagNumber(2)
  set intent(DeliveryIntent value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasIntent() => $_has(1);
  @$pb.TagNumber(2)
  void clearIntent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get replyToQuestionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set replyToQuestionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReplyToQuestionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearReplyToQuestionId() => $_clearField(3);

  /// Optional CAS guard; ordinary insert/enqueue does not require client-known active_turn_id.
  @$pb.TagNumber(4)
  $core.String get expectedTurnId => $_getSZ(3);
  @$pb.TagNumber(4)
  set expectedTurnId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExpectedTurnId() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpectedTurnId() => $_clearField(4);
}

class TakeoverSessionCommand extends $pb.GeneratedMessage {
  factory TakeoverSessionCommand({
    $core.bool? interruptActiveTurn,
    $core.String? reason,
  }) {
    final result = TakeoverSessionCommand._();
    if (interruptActiveTurn != null)
      result.interruptActiveTurn = interruptActiveTurn;
    if (reason != null) result.reason = reason;
    return result;
  }

  TakeoverSessionCommand._();

  factory TakeoverSessionCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TakeoverSessionCommand()..mergeFromBuffer(data, registry);
  factory TakeoverSessionCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TakeoverSessionCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TakeoverSessionCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TakeoverSessionCommand.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'interruptActiveTurn')
    ..aOS(2, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TakeoverSessionCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TakeoverSessionCommand copyWith(
          void Function(TakeoverSessionCommand) updates) =>
      super.copyWith((message) => updates(message as TakeoverSessionCommand))
          as TakeoverSessionCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TakeoverSessionCommand() / TakeoverSessionCommand.new instead')
  static TakeoverSessionCommand create() => TakeoverSessionCommand._();
  static $pb.GeneratedMessage $_createMessage() => TakeoverSessionCommand._();
  @$core.override
  TakeoverSessionCommand createEmptyInstance() => TakeoverSessionCommand._();
  @$core.pragma('dart2js:noInline')
  static TakeoverSessionCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TakeoverSessionCommand>(
          TakeoverSessionCommand.$_createMessage);
  static TakeoverSessionCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get interruptActiveTurn => $_getBF(0);
  @$pb.TagNumber(1)
  set interruptActiveTurn($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInterruptActiveTurn() => $_has(0);
  @$pb.TagNumber(1)
  void clearInterruptActiveTurn() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reason => $_getSZ(1);
  @$pb.TagNumber(2)
  set reason($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);
}

class ReleaseSessionControlCommand extends $pb.GeneratedMessage {
  factory ReleaseSessionControlCommand({
    $core.bool? interruptIfRunning,
    $core.String? handbackNote,
  }) {
    final result = ReleaseSessionControlCommand._();
    if (interruptIfRunning != null)
      result.interruptIfRunning = interruptIfRunning;
    if (handbackNote != null) result.handbackNote = handbackNote;
    return result;
  }

  ReleaseSessionControlCommand._();

  factory ReleaseSessionControlCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseSessionControlCommand()..mergeFromBuffer(data, registry);
  factory ReleaseSessionControlCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseSessionControlCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReleaseSessionControlCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReleaseSessionControlCommand.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'interruptIfRunning')
    ..aOS(2, _omitFieldNames ? '' : 'handbackNote')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseSessionControlCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseSessionControlCommand copyWith(
          void Function(ReleaseSessionControlCommand) updates) =>
      super.copyWith(
              (message) => updates(message as ReleaseSessionControlCommand))
          as ReleaseSessionControlCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReleaseSessionControlCommand() / ReleaseSessionControlCommand.new instead')
  static ReleaseSessionControlCommand create() =>
      ReleaseSessionControlCommand._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReleaseSessionControlCommand._();
  @$core.override
  ReleaseSessionControlCommand createEmptyInstance() =>
      ReleaseSessionControlCommand._();
  @$core.pragma('dart2js:noInline')
  static ReleaseSessionControlCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReleaseSessionControlCommand>(
          ReleaseSessionControlCommand.$_createMessage);
  static ReleaseSessionControlCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get interruptIfRunning => $_getBF(0);
  @$pb.TagNumber(1)
  set interruptIfRunning($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInterruptIfRunning() => $_has(0);
  @$pb.TagNumber(1)
  void clearInterruptIfRunning() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get handbackNote => $_getSZ(1);
  @$pb.TagNumber(2)
  set handbackNote($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHandbackNote() => $_has(1);
  @$pb.TagNumber(2)
  void clearHandbackNote() => $_clearField(2);
}

class SubmitTurnCommand extends $pb.GeneratedMessage {
  factory SubmitTurnCommand({
    $core.String? prompt,
    $core.Iterable<$core.String>? mentions,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.Iterable<TurnAttachment>? attachments,
    $core.bool? isDecisionReply,
  }) {
    final result = SubmitTurnCommand._();
    if (prompt != null) result.prompt = prompt;
    if (mentions != null) result.mentions.addAll(mentions);
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (attachments != null) result.attachments.addAll(attachments);
    if (isDecisionReply != null) result.isDecisionReply = isDecisionReply;
    return result;
  }

  SubmitTurnCommand._();

  factory SubmitTurnCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitTurnCommand()..mergeFromBuffer(data, registry);
  factory SubmitTurnCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitTurnCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitTurnCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SubmitTurnCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'prompt')
    ..pPS(2, _omitFieldNames ? '' : 'mentions')
    ..aOS(3, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(4, _omitFieldNames ? '' : 'modelId')
    ..pPM<TurnAttachment>(5, _omitFieldNames ? '' : 'attachments',
        subBuilder: TurnAttachment.$_createMessage)
    ..aOB(6, _omitFieldNames ? '' : 'isDecisionReply')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTurnCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTurnCommand copyWith(void Function(SubmitTurnCommand) updates) =>
      super.copyWith((message) => updates(message as SubmitTurnCommand))
          as SubmitTurnCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SubmitTurnCommand() / SubmitTurnCommand.new instead')
  static SubmitTurnCommand create() => SubmitTurnCommand._();
  static $pb.GeneratedMessage $_createMessage() => SubmitTurnCommand._();
  @$core.override
  SubmitTurnCommand createEmptyInstance() => SubmitTurnCommand._();
  @$core.pragma('dart2js:noInline')
  static SubmitTurnCommand getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SubmitTurnCommand>(
          SubmitTurnCommand.$_createMessage);
  static SubmitTurnCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get prompt => $_getSZ(0);
  @$pb.TagNumber(1)
  set prompt($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPrompt() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrompt() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get mentions => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get modelProvider => $_getSZ(2);
  @$pb.TagNumber(3)
  set modelProvider($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasModelProvider() => $_has(2);
  @$pb.TagNumber(3)
  void clearModelProvider() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get modelId => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelId() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelId() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<TurnAttachment> get attachments => $_getList(4);

  @$pb.TagNumber(6)
  $core.bool get isDecisionReply => $_getBF(5);
  @$pb.TagNumber(6)
  set isDecisionReply($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsDecisionReply() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsDecisionReply() => $_clearField(6);
}

class SteerCommand extends $pb.GeneratedMessage {
  factory SteerCommand({
    $core.String? text,
    $core.String? expectedTurnId,
    $core.Iterable<$core.String>? mentions,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.Iterable<TurnAttachment>? attachments,
  }) {
    final result = SteerCommand._();
    if (text != null) result.text = text;
    if (expectedTurnId != null) result.expectedTurnId = expectedTurnId;
    if (mentions != null) result.mentions.addAll(mentions);
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (attachments != null) result.attachments.addAll(attachments);
    return result;
  }

  SteerCommand._();

  factory SteerCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SteerCommand()..mergeFromBuffer(data, registry);
  factory SteerCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SteerCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SteerCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SteerCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..aOS(2, _omitFieldNames ? '' : 'expectedTurnId')
    ..pPS(3, _omitFieldNames ? '' : 'mentions')
    ..aOS(4, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(5, _omitFieldNames ? '' : 'modelId')
    ..pPM<TurnAttachment>(6, _omitFieldNames ? '' : 'attachments',
        subBuilder: TurnAttachment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SteerCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SteerCommand copyWith(void Function(SteerCommand) updates) =>
      super.copyWith((message) => updates(message as SteerCommand))
          as SteerCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SteerCommand() / SteerCommand.new instead')
  static SteerCommand create() => SteerCommand._();
  static $pb.GeneratedMessage $_createMessage() => SteerCommand._();
  @$core.override
  SteerCommand createEmptyInstance() => SteerCommand._();
  @$core.pragma('dart2js:noInline')
  static SteerCommand getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SteerCommand>(
          SteerCommand.$_createMessage);
  static SteerCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get expectedTurnId => $_getSZ(1);
  @$pb.TagNumber(2)
  set expectedTurnId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedTurnId() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedTurnId() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get mentions => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get modelProvider => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelProvider($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelProvider() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelProvider() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get modelId => $_getSZ(4);
  @$pb.TagNumber(5)
  set modelId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasModelId() => $_has(4);
  @$pb.TagNumber(5)
  void clearModelId() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<TurnAttachment> get attachments => $_getList(5);
}

class FollowUpCommand extends $pb.GeneratedMessage {
  factory FollowUpCommand({
    $core.String? text,
    $core.String? expectedTurnId,
    $core.Iterable<$core.String>? mentions,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.Iterable<TurnAttachment>? attachments,
    $core.bool? isDecisionReply,
  }) {
    final result = FollowUpCommand._();
    if (text != null) result.text = text;
    if (expectedTurnId != null) result.expectedTurnId = expectedTurnId;
    if (mentions != null) result.mentions.addAll(mentions);
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (attachments != null) result.attachments.addAll(attachments);
    if (isDecisionReply != null) result.isDecisionReply = isDecisionReply;
    return result;
  }

  FollowUpCommand._();

  factory FollowUpCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FollowUpCommand()..mergeFromBuffer(data, registry);
  factory FollowUpCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FollowUpCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FollowUpCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: FollowUpCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..aOS(2, _omitFieldNames ? '' : 'expectedTurnId')
    ..pPS(3, _omitFieldNames ? '' : 'mentions')
    ..aOS(4, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(5, _omitFieldNames ? '' : 'modelId')
    ..pPM<TurnAttachment>(6, _omitFieldNames ? '' : 'attachments',
        subBuilder: TurnAttachment.$_createMessage)
    ..aOB(7, _omitFieldNames ? '' : 'isDecisionReply')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FollowUpCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FollowUpCommand copyWith(void Function(FollowUpCommand) updates) =>
      super.copyWith((message) => updates(message as FollowUpCommand))
          as FollowUpCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FollowUpCommand() / FollowUpCommand.new instead')
  static FollowUpCommand create() => FollowUpCommand._();
  static $pb.GeneratedMessage $_createMessage() => FollowUpCommand._();
  @$core.override
  FollowUpCommand createEmptyInstance() => FollowUpCommand._();
  @$core.pragma('dart2js:noInline')
  static FollowUpCommand getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FollowUpCommand>(
          FollowUpCommand.$_createMessage);
  static FollowUpCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get expectedTurnId => $_getSZ(1);
  @$pb.TagNumber(2)
  set expectedTurnId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedTurnId() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedTurnId() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get mentions => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get modelProvider => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelProvider($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelProvider() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelProvider() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get modelId => $_getSZ(4);
  @$pb.TagNumber(5)
  set modelId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasModelId() => $_has(4);
  @$pb.TagNumber(5)
  void clearModelId() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<TurnAttachment> get attachments => $_getList(5);

  @$pb.TagNumber(7)
  $core.bool get isDecisionReply => $_getBF(6);
  @$pb.TagNumber(7)
  set isDecisionReply($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsDecisionReply() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsDecisionReply() => $_clearField(7);
}

class InterruptCommand extends $pb.GeneratedMessage {
  factory InterruptCommand({
    $core.String? turnId,
    $core.String? reason,
  }) {
    final result = InterruptCommand._();
    if (turnId != null) result.turnId = turnId;
    if (reason != null) result.reason = reason;
    return result;
  }

  InterruptCommand._();

  factory InterruptCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InterruptCommand()..mergeFromBuffer(data, registry);
  factory InterruptCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InterruptCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InterruptCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InterruptCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'turnId')
    ..aOS(2, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InterruptCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InterruptCommand copyWith(void Function(InterruptCommand) updates) =>
      super.copyWith((message) => updates(message as InterruptCommand))
          as InterruptCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use InterruptCommand() / InterruptCommand.new instead')
  static InterruptCommand create() => InterruptCommand._();
  static $pb.GeneratedMessage $_createMessage() => InterruptCommand._();
  @$core.override
  InterruptCommand createEmptyInstance() => InterruptCommand._();
  @$core.pragma('dart2js:noInline')
  static InterruptCommand getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<InterruptCommand>(
          InterruptCommand.$_createMessage);
  static InterruptCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get turnId => $_getSZ(0);
  @$pb.TagNumber(1)
  set turnId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTurnId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTurnId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reason => $_getSZ(1);
  @$pb.TagNumber(2)
  set reason($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);
}

class ResolveApprovalCommand extends $pb.GeneratedMessage {
  factory ResolveApprovalCommand({
    $core.String? approvalId,
    $2.ApprovalDecisionKind? decision,
    $core.String? updatedInputJson,
    $core.String? reason,
    $core.String? selectedValue,
  }) {
    final result = ResolveApprovalCommand._();
    if (approvalId != null) result.approvalId = approvalId;
    if (decision != null) result.decision = decision;
    if (updatedInputJson != null) result.updatedInputJson = updatedInputJson;
    if (reason != null) result.reason = reason;
    if (selectedValue != null) result.selectedValue = selectedValue;
    return result;
  }

  ResolveApprovalCommand._();

  factory ResolveApprovalCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveApprovalCommand()..mergeFromBuffer(data, registry);
  factory ResolveApprovalCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveApprovalCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveApprovalCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResolveApprovalCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'approvalId')
    ..aE<$2.ApprovalDecisionKind>(2, _omitFieldNames ? '' : 'decision',
        enumValues: $2.ApprovalDecisionKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'updatedInputJson')
    ..aOS(4, _omitFieldNames ? '' : 'reason')
    ..aOS(5, _omitFieldNames ? '' : 'selectedValue')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveApprovalCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveApprovalCommand copyWith(
          void Function(ResolveApprovalCommand) updates) =>
      super.copyWith((message) => updates(message as ResolveApprovalCommand))
          as ResolveApprovalCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolveApprovalCommand() / ResolveApprovalCommand.new instead')
  static ResolveApprovalCommand create() => ResolveApprovalCommand._();
  static $pb.GeneratedMessage $_createMessage() => ResolveApprovalCommand._();
  @$core.override
  ResolveApprovalCommand createEmptyInstance() => ResolveApprovalCommand._();
  @$core.pragma('dart2js:noInline')
  static ResolveApprovalCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolveApprovalCommand>(
          ResolveApprovalCommand.$_createMessage);
  static ResolveApprovalCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get approvalId => $_getSZ(0);
  @$pb.TagNumber(1)
  set approvalId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApprovalId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApprovalId() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.ApprovalDecisionKind get decision => $_getN(1);
  @$pb.TagNumber(2)
  set decision($2.ApprovalDecisionKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDecision() => $_has(1);
  @$pb.TagNumber(2)
  void clearDecision() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get updatedInputJson => $_getSZ(2);
  @$pb.TagNumber(3)
  set updatedInputJson($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUpdatedInputJson() => $_has(2);
  @$pb.TagNumber(3)
  void clearUpdatedInputJson() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reason => $_getSZ(3);
  @$pb.TagNumber(4)
  set reason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearReason() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get selectedValue => $_getSZ(4);
  @$pb.TagNumber(5)
  set selectedValue($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSelectedValue() => $_has(4);
  @$pb.TagNumber(5)
  void clearSelectedValue() => $_clearField(5);
}

class ClearQueueCommand extends $pb.GeneratedMessage {
  factory ClearQueueCommand() => ClearQueueCommand._();

  ClearQueueCommand._();

  factory ClearQueueCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearQueueCommand()..mergeFromBuffer(data, registry);
  factory ClearQueueCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearQueueCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClearQueueCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ClearQueueCommand.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearQueueCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearQueueCommand copyWith(void Function(ClearQueueCommand) updates) =>
      super.copyWith((message) => updates(message as ClearQueueCommand))
          as ClearQueueCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ClearQueueCommand() / ClearQueueCommand.new instead')
  static ClearQueueCommand create() => ClearQueueCommand._();
  static $pb.GeneratedMessage $_createMessage() => ClearQueueCommand._();
  @$core.override
  ClearQueueCommand createEmptyInstance() => ClearQueueCommand._();
  @$core.pragma('dart2js:noInline')
  static ClearQueueCommand getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ClearQueueCommand>(
          ClearQueueCommand.$_createMessage);
  static ClearQueueCommand? _defaultInstance;
}

/// A distinct command prevents older servers interpreting a single withdrawal as clear-all.
class ManageDeliveryCommand extends $pb.GeneratedMessage {
  factory ManageDeliveryCommand({
    $core.String? acknowledgeDeliveryId,
    $core.String? withdrawDeliveryId,
    $core.bool? resumeQueue,
    $core.String? promoteDeliveryId,
    $core.String? dispatchNowDeliveryId,
    $core.bool? pauseQueue,
    $core.Iterable<$core.String>? reorderDeliveryIds,
    $fixnum.Int64? expectedQueueRevision,
    $core.String? insertNowDeliveryId,
  }) {
    final result = ManageDeliveryCommand._();
    if (acknowledgeDeliveryId != null)
      result.acknowledgeDeliveryId = acknowledgeDeliveryId;
    if (withdrawDeliveryId != null)
      result.withdrawDeliveryId = withdrawDeliveryId;
    if (resumeQueue != null) result.resumeQueue = resumeQueue;
    if (promoteDeliveryId != null) result.promoteDeliveryId = promoteDeliveryId;
    if (dispatchNowDeliveryId != null)
      result.dispatchNowDeliveryId = dispatchNowDeliveryId;
    if (pauseQueue != null) result.pauseQueue = pauseQueue;
    if (reorderDeliveryIds != null)
      result.reorderDeliveryIds.addAll(reorderDeliveryIds);
    if (expectedQueueRevision != null)
      result.expectedQueueRevision = expectedQueueRevision;
    if (insertNowDeliveryId != null)
      result.insertNowDeliveryId = insertNowDeliveryId;
    return result;
  }

  ManageDeliveryCommand._();

  factory ManageDeliveryCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ManageDeliveryCommand()..mergeFromBuffer(data, registry);
  factory ManageDeliveryCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ManageDeliveryCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ManageDeliveryCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ManageDeliveryCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'acknowledgeDeliveryId')
    ..aOS(2, _omitFieldNames ? '' : 'withdrawDeliveryId')
    ..aOB(3, _omitFieldNames ? '' : 'resumeQueue')
    ..aOS(4, _omitFieldNames ? '' : 'promoteDeliveryId')
    ..aOS(5, _omitFieldNames ? '' : 'dispatchNowDeliveryId')
    ..aOB(6, _omitFieldNames ? '' : 'pauseQueue')
    ..pPS(7, _omitFieldNames ? '' : 'reorderDeliveryIds')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'expectedQueueRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(9, _omitFieldNames ? '' : 'insertNowDeliveryId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ManageDeliveryCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ManageDeliveryCommand copyWith(
          void Function(ManageDeliveryCommand) updates) =>
      super.copyWith((message) => updates(message as ManageDeliveryCommand))
          as ManageDeliveryCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ManageDeliveryCommand() / ManageDeliveryCommand.new instead')
  static ManageDeliveryCommand create() => ManageDeliveryCommand._();
  static $pb.GeneratedMessage $_createMessage() => ManageDeliveryCommand._();
  @$core.override
  ManageDeliveryCommand createEmptyInstance() => ManageDeliveryCommand._();
  @$core.pragma('dart2js:noInline')
  static ManageDeliveryCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ManageDeliveryCommand>(
          ManageDeliveryCommand.$_createMessage);
  static ManageDeliveryCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get acknowledgeDeliveryId => $_getSZ(0);
  @$pb.TagNumber(1)
  set acknowledgeDeliveryId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAcknowledgeDeliveryId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAcknowledgeDeliveryId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get withdrawDeliveryId => $_getSZ(1);
  @$pb.TagNumber(2)
  set withdrawDeliveryId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWithdrawDeliveryId() => $_has(1);
  @$pb.TagNumber(2)
  void clearWithdrawDeliveryId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get resumeQueue => $_getBF(2);
  @$pb.TagNumber(3)
  set resumeQueue($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasResumeQueue() => $_has(2);
  @$pb.TagNumber(3)
  void clearResumeQueue() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get promoteDeliveryId => $_getSZ(3);
  @$pb.TagNumber(4)
  set promoteDeliveryId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPromoteDeliveryId() => $_has(3);
  @$pb.TagNumber(4)
  void clearPromoteDeliveryId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get dispatchNowDeliveryId => $_getSZ(4);
  @$pb.TagNumber(5)
  set dispatchNowDeliveryId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDispatchNowDeliveryId() => $_has(4);
  @$pb.TagNumber(5)
  void clearDispatchNowDeliveryId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get pauseQueue => $_getBF(5);
  @$pb.TagNumber(6)
  set pauseQueue($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPauseQueue() => $_has(5);
  @$pb.TagNumber(6)
  void clearPauseQueue() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get reorderDeliveryIds => $_getList(6);

  @$pb.TagNumber(8)
  $fixnum.Int64 get expectedQueueRevision => $_getI64(7);
  @$pb.TagNumber(8)
  set expectedQueueRevision($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasExpectedQueueRevision() => $_has(7);
  @$pb.TagNumber(8)
  void clearExpectedQueueRevision() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get insertNowDeliveryId => $_getSZ(8);
  @$pb.TagNumber(9)
  set insertNowDeliveryId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasInsertNowDeliveryId() => $_has(8);
  @$pb.TagNumber(9)
  void clearInsertNowDeliveryId() => $_clearField(9);
}

class CancelSubagentCommand extends $pb.GeneratedMessage {
  factory CancelSubagentCommand({
    $core.String? subagentId,
  }) {
    final result = CancelSubagentCommand._();
    if (subagentId != null) result.subagentId = subagentId;
    return result;
  }

  CancelSubagentCommand._();

  factory CancelSubagentCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelSubagentCommand()..mergeFromBuffer(data, registry);
  factory CancelSubagentCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelSubagentCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CancelSubagentCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CancelSubagentCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'subagentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelSubagentCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelSubagentCommand copyWith(
          void Function(CancelSubagentCommand) updates) =>
      super.copyWith((message) => updates(message as CancelSubagentCommand))
          as CancelSubagentCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CancelSubagentCommand() / CancelSubagentCommand.new instead')
  static CancelSubagentCommand create() => CancelSubagentCommand._();
  static $pb.GeneratedMessage $_createMessage() => CancelSubagentCommand._();
  @$core.override
  CancelSubagentCommand createEmptyInstance() => CancelSubagentCommand._();
  @$core.pragma('dart2js:noInline')
  static CancelSubagentCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CancelSubagentCommand>(
          CancelSubagentCommand.$_createMessage);
  static CancelSubagentCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get subagentId => $_getSZ(0);
  @$pb.TagNumber(1)
  set subagentId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSubagentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSubagentId() => $_clearField(1);
}

class SlashCommand extends $pb.GeneratedMessage {
  factory SlashCommand({
    $core.String? name,
    $core.Iterable<$core.String>? args,
    $core.String? rawInput,
  }) {
    final result = SlashCommand._();
    if (name != null) result.name = name;
    if (args != null) result.args.addAll(args);
    if (rawInput != null) result.rawInput = rawInput;
    return result;
  }

  SlashCommand._();

  factory SlashCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SlashCommand()..mergeFromBuffer(data, registry);
  factory SlashCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SlashCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SlashCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SlashCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..pPS(2, _omitFieldNames ? '' : 'args')
    ..aOS(3, _omitFieldNames ? '' : 'rawInput')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SlashCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SlashCommand copyWith(void Function(SlashCommand) updates) =>
      super.copyWith((message) => updates(message as SlashCommand))
          as SlashCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SlashCommand() / SlashCommand.new instead')
  static SlashCommand create() => SlashCommand._();
  static $pb.GeneratedMessage $_createMessage() => SlashCommand._();
  @$core.override
  SlashCommand createEmptyInstance() => SlashCommand._();
  @$core.pragma('dart2js:noInline')
  static SlashCommand getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SlashCommand>(
          SlashCommand.$_createMessage);
  static SlashCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get args => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get rawInput => $_getSZ(2);
  @$pb.TagNumber(3)
  set rawInput($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRawInput() => $_has(2);
  @$pb.TagNumber(3)
  void clearRawInput() => $_clearField(3);
}

class SetSessionConfigOptionCommand extends $pb.GeneratedMessage {
  factory SetSessionConfigOptionCommand({
    $core.String? optionId,
    $core.String? value,
    $core.bool? boolValue,
    $core.bool? isBool,
  }) {
    final result = SetSessionConfigOptionCommand._();
    if (optionId != null) result.optionId = optionId;
    if (value != null) result.value = value;
    if (boolValue != null) result.boolValue = boolValue;
    if (isBool != null) result.isBool = isBool;
    return result;
  }

  SetSessionConfigOptionCommand._();

  factory SetSessionConfigOptionCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetSessionConfigOptionCommand()..mergeFromBuffer(data, registry);
  factory SetSessionConfigOptionCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetSessionConfigOptionCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetSessionConfigOptionCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetSessionConfigOptionCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'optionId')
    ..aOS(2, _omitFieldNames ? '' : 'value')
    ..aOB(3, _omitFieldNames ? '' : 'boolValue')
    ..aOB(4, _omitFieldNames ? '' : 'isBool')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetSessionConfigOptionCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetSessionConfigOptionCommand copyWith(
          void Function(SetSessionConfigOptionCommand) updates) =>
      super.copyWith(
              (message) => updates(message as SetSessionConfigOptionCommand))
          as SetSessionConfigOptionCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetSessionConfigOptionCommand() / SetSessionConfigOptionCommand.new instead')
  static SetSessionConfigOptionCommand create() =>
      SetSessionConfigOptionCommand._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetSessionConfigOptionCommand._();
  @$core.override
  SetSessionConfigOptionCommand createEmptyInstance() =>
      SetSessionConfigOptionCommand._();
  @$core.pragma('dart2js:noInline')
  static SetSessionConfigOptionCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetSessionConfigOptionCommand>(
          SetSessionConfigOptionCommand.$_createMessage);
  static SetSessionConfigOptionCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get optionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set optionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOptionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearOptionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get value => $_getSZ(1);
  @$pb.TagNumber(2)
  set value($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get boolValue => $_getBF(2);
  @$pb.TagNumber(3)
  set boolValue($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBoolValue() => $_has(2);
  @$pb.TagNumber(3)
  void clearBoolValue() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isBool => $_getBF(3);
  @$pb.TagNumber(4)
  set isBool($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsBool() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsBool() => $_clearField(4);
}

class SendSessionCommandResponse extends $pb.GeneratedMessage {
  factory SendSessionCommandResponse({
    $2.CommandAckStatus? status,
    $fixnum.Int64? seq,
    $core.String? turnId,
    $core.String? message,
    $core.String? resolvedByClientId,
    $core.Iterable<$core.String>? clearedSteering,
    $core.Iterable<$core.String>? clearedFollowUp,
    $core.String? operationId,
    $core.String? deliveryId,
    DeliveryDisposition? disposition,
    CommandOperationState? operationState,
    $fixnum.Int64? stateRevision,
    $core.String? clientCmdId,
    ApprovalExecution? approvalExecution,
    $core.Iterable<TurnAttachment>? restoredAttachments,
  }) {
    final result = SendSessionCommandResponse._();
    if (status != null) result.status = status;
    if (seq != null) result.seq = seq;
    if (turnId != null) result.turnId = turnId;
    if (message != null) result.message = message;
    if (resolvedByClientId != null)
      result.resolvedByClientId = resolvedByClientId;
    if (clearedSteering != null) result.clearedSteering.addAll(clearedSteering);
    if (clearedFollowUp != null) result.clearedFollowUp.addAll(clearedFollowUp);
    if (operationId != null) result.operationId = operationId;
    if (deliveryId != null) result.deliveryId = deliveryId;
    if (disposition != null) result.disposition = disposition;
    if (operationState != null) result.operationState = operationState;
    if (stateRevision != null) result.stateRevision = stateRevision;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (approvalExecution != null) result.approvalExecution = approvalExecution;
    if (restoredAttachments != null)
      result.restoredAttachments.addAll(restoredAttachments);
    return result;
  }

  SendSessionCommandResponse._();

  factory SendSessionCommandResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSessionCommandResponse()..mergeFromBuffer(data, registry);
  factory SendSessionCommandResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSessionCommandResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendSessionCommandResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SendSessionCommandResponse.$_createMessage)
    ..aE<$2.CommandAckStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $2.CommandAckStatus.values)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'turnId')
    ..aOS(4, _omitFieldNames ? '' : 'message')
    ..aOS(5, _omitFieldNames ? '' : 'resolvedByClientId')
    ..pPS(6, _omitFieldNames ? '' : 'clearedSteering')
    ..pPS(7, _omitFieldNames ? '' : 'clearedFollowUp')
    ..aOS(8, _omitFieldNames ? '' : 'operationId')
    ..aOS(9, _omitFieldNames ? '' : 'deliveryId')
    ..aE<DeliveryDisposition>(10, _omitFieldNames ? '' : 'disposition',
        enumValues: DeliveryDisposition.values)
    ..aE<CommandOperationState>(11, _omitFieldNames ? '' : 'operationState',
        enumValues: CommandOperationState.values)
    ..a<$fixnum.Int64>(
        12, _omitFieldNames ? '' : 'stateRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(13, _omitFieldNames ? '' : 'clientCmdId')
    ..aOM<ApprovalExecution>(14, _omitFieldNames ? '' : 'approvalExecution',
        subBuilder: ApprovalExecution.$_createMessage)
    ..pPM<TurnAttachment>(15, _omitFieldNames ? '' : 'restoredAttachments',
        subBuilder: TurnAttachment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSessionCommandResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSessionCommandResponse copyWith(
          void Function(SendSessionCommandResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SendSessionCommandResponse))
          as SendSessionCommandResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SendSessionCommandResponse() / SendSessionCommandResponse.new instead')
  static SendSessionCommandResponse create() => SendSessionCommandResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SendSessionCommandResponse._();
  @$core.override
  SendSessionCommandResponse createEmptyInstance() =>
      SendSessionCommandResponse._();
  @$core.pragma('dart2js:noInline')
  static SendSessionCommandResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendSessionCommandResponse>(
          SendSessionCommandResponse.$_createMessage);
  static SendSessionCommandResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $2.CommandAckStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status($2.CommandAckStatus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get turnId => $_getSZ(2);
  @$pb.TagNumber(3)
  set turnId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get message => $_getSZ(3);
  @$pb.TagNumber(4)
  set message($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearMessage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get resolvedByClientId => $_getSZ(4);
  @$pb.TagNumber(5)
  set resolvedByClientId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasResolvedByClientId() => $_has(4);
  @$pb.TagNumber(5)
  void clearResolvedByClientId() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get clearedSteering => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get clearedFollowUp => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get operationId => $_getSZ(7);
  @$pb.TagNumber(8)
  set operationId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOperationId() => $_has(7);
  @$pb.TagNumber(8)
  void clearOperationId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get deliveryId => $_getSZ(8);
  @$pb.TagNumber(9)
  set deliveryId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDeliveryId() => $_has(8);
  @$pb.TagNumber(9)
  void clearDeliveryId() => $_clearField(9);

  @$pb.TagNumber(10)
  DeliveryDisposition get disposition => $_getN(9);
  @$pb.TagNumber(10)
  set disposition(DeliveryDisposition value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasDisposition() => $_has(9);
  @$pb.TagNumber(10)
  void clearDisposition() => $_clearField(10);

  @$pb.TagNumber(11)
  CommandOperationState get operationState => $_getN(10);
  @$pb.TagNumber(11)
  set operationState(CommandOperationState value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasOperationState() => $_has(10);
  @$pb.TagNumber(11)
  void clearOperationState() => $_clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get stateRevision => $_getI64(11);
  @$pb.TagNumber(12)
  set stateRevision($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasStateRevision() => $_has(11);
  @$pb.TagNumber(12)
  void clearStateRevision() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get clientCmdId => $_getSZ(12);
  @$pb.TagNumber(13)
  set clientCmdId($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasClientCmdId() => $_has(12);
  @$pb.TagNumber(13)
  void clearClientCmdId() => $_clearField(13);

  @$pb.TagNumber(14)
  ApprovalExecution get approvalExecution => $_getN(13);
  @$pb.TagNumber(14)
  set approvalExecution(ApprovalExecution value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasApprovalExecution() => $_has(13);
  @$pb.TagNumber(14)
  void clearApprovalExecution() => $_clearField(14);
  @$pb.TagNumber(14)
  ApprovalExecution ensureApprovalExecution() => $_ensure(13);

  /// 撤回单条待发消息或清空待发队列时随响应一并返还的原始附件载荷（如图片），
  /// 确保跨会话切换、刷新重载或多端编辑时附件无损回填至输入框。
  @$pb.TagNumber(15)
  $pb.PbList<TurnAttachment> get restoredAttachments => $_getList(14);
}

class GetSessionCommandResultRequest extends $pb.GeneratedMessage {
  factory GetSessionCommandResultRequest({
    $core.String? sessionId,
    $core.String? clientCmdId,
  }) {
    final result = GetSessionCommandResultRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    return result;
  }

  GetSessionCommandResultRequest._();

  factory GetSessionCommandResultRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionCommandResultRequest()..mergeFromBuffer(data, registry);
  factory GetSessionCommandResultRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionCommandResultRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSessionCommandResultRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetSessionCommandResultRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'clientCmdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionCommandResultRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionCommandResultRequest copyWith(
          void Function(GetSessionCommandResultRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetSessionCommandResultRequest))
          as GetSessionCommandResultRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSessionCommandResultRequest() / GetSessionCommandResultRequest.new instead')
  static GetSessionCommandResultRequest create() =>
      GetSessionCommandResultRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSessionCommandResultRequest._();
  @$core.override
  GetSessionCommandResultRequest createEmptyInstance() =>
      GetSessionCommandResultRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSessionCommandResultRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSessionCommandResultRequest>(
          GetSessionCommandResultRequest.$_createMessage);
  static GetSessionCommandResultRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientCmdId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientCmdId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientCmdId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientCmdId() => $_clearField(2);
}

class GetSessionCommandResultResponse extends $pb.GeneratedMessage {
  factory GetSessionCommandResultResponse({
    $core.bool? found,
    $2.CommandAckStatus? status,
    $fixnum.Int64? seq,
    $core.String? turnId,
    $core.String? message,
    $core.String? operationId,
    $core.String? deliveryId,
    DeliveryDisposition? disposition,
    CommandOperationState? operationState,
    $fixnum.Int64? stateRevision,
    $core.String? clientCmdId,
    ApprovalExecution? approvalExecution,
  }) {
    final result = GetSessionCommandResultResponse._();
    if (found != null) result.found = found;
    if (status != null) result.status = status;
    if (seq != null) result.seq = seq;
    if (turnId != null) result.turnId = turnId;
    if (message != null) result.message = message;
    if (operationId != null) result.operationId = operationId;
    if (deliveryId != null) result.deliveryId = deliveryId;
    if (disposition != null) result.disposition = disposition;
    if (operationState != null) result.operationState = operationState;
    if (stateRevision != null) result.stateRevision = stateRevision;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (approvalExecution != null) result.approvalExecution = approvalExecution;
    return result;
  }

  GetSessionCommandResultResponse._();

  factory GetSessionCommandResultResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionCommandResultResponse()..mergeFromBuffer(data, registry);
  factory GetSessionCommandResultResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionCommandResultResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSessionCommandResultResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetSessionCommandResultResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'found')
    ..aE<$2.CommandAckStatus>(2, _omitFieldNames ? '' : 'status',
        enumValues: $2.CommandAckStatus.values)
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'turnId')
    ..aOS(5, _omitFieldNames ? '' : 'message')
    ..aOS(6, _omitFieldNames ? '' : 'operationId')
    ..aOS(7, _omitFieldNames ? '' : 'deliveryId')
    ..aE<DeliveryDisposition>(8, _omitFieldNames ? '' : 'disposition',
        enumValues: DeliveryDisposition.values)
    ..aE<CommandOperationState>(9, _omitFieldNames ? '' : 'operationState',
        enumValues: CommandOperationState.values)
    ..a<$fixnum.Int64>(
        10, _omitFieldNames ? '' : 'stateRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(11, _omitFieldNames ? '' : 'clientCmdId')
    ..aOM<ApprovalExecution>(12, _omitFieldNames ? '' : 'approvalExecution',
        subBuilder: ApprovalExecution.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionCommandResultResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionCommandResultResponse copyWith(
          void Function(GetSessionCommandResultResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetSessionCommandResultResponse))
          as GetSessionCommandResultResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSessionCommandResultResponse() / GetSessionCommandResultResponse.new instead')
  static GetSessionCommandResultResponse create() =>
      GetSessionCommandResultResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSessionCommandResultResponse._();
  @$core.override
  GetSessionCommandResultResponse createEmptyInstance() =>
      GetSessionCommandResultResponse._();
  @$core.pragma('dart2js:noInline')
  static GetSessionCommandResultResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSessionCommandResultResponse>(
          GetSessionCommandResultResponse.$_createMessage);
  static GetSessionCommandResultResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get found => $_getBF(0);
  @$pb.TagNumber(1)
  set found($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFound() => $_has(0);
  @$pb.TagNumber(1)
  void clearFound() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.CommandAckStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status($2.CommandAckStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get seq => $_getI64(2);
  @$pb.TagNumber(3)
  set seq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearSeq() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get turnId => $_getSZ(3);
  @$pb.TagNumber(4)
  set turnId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTurnId() => $_has(3);
  @$pb.TagNumber(4)
  void clearTurnId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get message => $_getSZ(4);
  @$pb.TagNumber(5)
  set message($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMessage() => $_has(4);
  @$pb.TagNumber(5)
  void clearMessage() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get operationId => $_getSZ(5);
  @$pb.TagNumber(6)
  set operationId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOperationId() => $_has(5);
  @$pb.TagNumber(6)
  void clearOperationId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get deliveryId => $_getSZ(6);
  @$pb.TagNumber(7)
  set deliveryId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDeliveryId() => $_has(6);
  @$pb.TagNumber(7)
  void clearDeliveryId() => $_clearField(7);

  @$pb.TagNumber(8)
  DeliveryDisposition get disposition => $_getN(7);
  @$pb.TagNumber(8)
  set disposition(DeliveryDisposition value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasDisposition() => $_has(7);
  @$pb.TagNumber(8)
  void clearDisposition() => $_clearField(8);

  @$pb.TagNumber(9)
  CommandOperationState get operationState => $_getN(8);
  @$pb.TagNumber(9)
  set operationState(CommandOperationState value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasOperationState() => $_has(8);
  @$pb.TagNumber(9)
  void clearOperationState() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get stateRevision => $_getI64(9);
  @$pb.TagNumber(10)
  set stateRevision($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasStateRevision() => $_has(9);
  @$pb.TagNumber(10)
  void clearStateRevision() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get clientCmdId => $_getSZ(10);
  @$pb.TagNumber(11)
  set clientCmdId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasClientCmdId() => $_has(10);
  @$pb.TagNumber(11)
  void clearClientCmdId() => $_clearField(11);

  @$pb.TagNumber(12)
  ApprovalExecution get approvalExecution => $_getN(11);
  @$pb.TagNumber(12)
  set approvalExecution(ApprovalExecution value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasApprovalExecution() => $_has(11);
  @$pb.TagNumber(12)
  void clearApprovalExecution() => $_clearField(12);
  @$pb.TagNumber(12)
  ApprovalExecution ensureApprovalExecution() => $_ensure(11);
}

class SessionTagDefinition extends $pb.GeneratedMessage {
  factory SessionTagDefinition({
    $core.String? tagId,
    $core.String? name,
    $core.String? icon,
    $core.String? colorToken,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    $core.int? sessionCount,
    $core.int? repoCount,
  }) {
    final result = SessionTagDefinition._();
    if (tagId != null) result.tagId = tagId;
    if (name != null) result.name = name;
    if (icon != null) result.icon = icon;
    if (colorToken != null) result.colorToken = colorToken;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (sessionCount != null) result.sessionCount = sessionCount;
    if (repoCount != null) result.repoCount = repoCount;
    return result;
  }

  SessionTagDefinition._();

  factory SessionTagDefinition.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionTagDefinition()..mergeFromBuffer(data, registry);
  factory SessionTagDefinition.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionTagDefinition()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionTagDefinition',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionTagDefinition.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tagId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..aOS(4, _omitFieldNames ? '' : 'colorToken')
    ..aInt64(5, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(6, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aI(7, _omitFieldNames ? '' : 'sessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'repoCount', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionTagDefinition clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionTagDefinition copyWith(void Function(SessionTagDefinition) updates) =>
      super.copyWith((message) => updates(message as SessionTagDefinition))
          as SessionTagDefinition;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionTagDefinition() / SessionTagDefinition.new instead')
  static SessionTagDefinition create() => SessionTagDefinition._();
  static $pb.GeneratedMessage $_createMessage() => SessionTagDefinition._();
  @$core.override
  SessionTagDefinition createEmptyInstance() => SessionTagDefinition._();
  @$core.pragma('dart2js:noInline')
  static SessionTagDefinition getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionTagDefinition>(
          SessionTagDefinition.$_createMessage);
  static SessionTagDefinition? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tagId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tagId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTagId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTagId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get colorToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set colorToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasColorToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearColorToken() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get createdUnixMs => $_getI64(4);
  @$pb.TagNumber(5)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCreatedUnixMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreatedUnixMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get updatedUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUpdatedUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearUpdatedUnixMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get sessionCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set sessionCount($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSessionCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearSessionCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get repoCount => $_getIZ(7);
  @$pb.TagNumber(8)
  set repoCount($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRepoCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearRepoCount() => $_clearField(8);
}

class SessionTagBinding extends $pb.GeneratedMessage {
  factory SessionTagBinding({
    $core.String? tagId,
    $core.String? name,
    $core.String? icon,
    $core.String? colorToken,
    TagOrigin? origin,
    $core.String? taggedByModel,
    $core.String? reason,
    $fixnum.Int64? createdUnixMs,
  }) {
    final result = SessionTagBinding._();
    if (tagId != null) result.tagId = tagId;
    if (name != null) result.name = name;
    if (icon != null) result.icon = icon;
    if (colorToken != null) result.colorToken = colorToken;
    if (origin != null) result.origin = origin;
    if (taggedByModel != null) result.taggedByModel = taggedByModel;
    if (reason != null) result.reason = reason;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    return result;
  }

  SessionTagBinding._();

  factory SessionTagBinding.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionTagBinding()..mergeFromBuffer(data, registry);
  factory SessionTagBinding.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionTagBinding()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionTagBinding',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionTagBinding.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tagId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..aOS(4, _omitFieldNames ? '' : 'colorToken')
    ..aE<TagOrigin>(5, _omitFieldNames ? '' : 'origin',
        enumValues: TagOrigin.values)
    ..aOS(6, _omitFieldNames ? '' : 'taggedByModel')
    ..aOS(7, _omitFieldNames ? '' : 'reason')
    ..aInt64(8, _omitFieldNames ? '' : 'createdUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionTagBinding clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionTagBinding copyWith(void Function(SessionTagBinding) updates) =>
      super.copyWith((message) => updates(message as SessionTagBinding))
          as SessionTagBinding;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionTagBinding() / SessionTagBinding.new instead')
  static SessionTagBinding create() => SessionTagBinding._();
  static $pb.GeneratedMessage $_createMessage() => SessionTagBinding._();
  @$core.override
  SessionTagBinding createEmptyInstance() => SessionTagBinding._();
  @$core.pragma('dart2js:noInline')
  static SessionTagBinding getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionTagBinding>(
          SessionTagBinding.$_createMessage);
  static SessionTagBinding? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tagId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tagId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTagId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTagId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get colorToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set colorToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasColorToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearColorToken() => $_clearField(4);

  @$pb.TagNumber(5)
  TagOrigin get origin => $_getN(4);
  @$pb.TagNumber(5)
  set origin(TagOrigin value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasOrigin() => $_has(4);
  @$pb.TagNumber(5)
  void clearOrigin() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get taggedByModel => $_getSZ(5);
  @$pb.TagNumber(6)
  set taggedByModel($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTaggedByModel() => $_has(5);
  @$pb.TagNumber(6)
  void clearTaggedByModel() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get reason => $_getSZ(6);
  @$pb.TagNumber(7)
  set reason($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReason() => $_has(6);
  @$pb.TagNumber(7)
  void clearReason() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get createdUnixMs => $_getI64(7);
  @$pb.TagNumber(8)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCreatedUnixMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreatedUnixMs() => $_clearField(8);
}

class UpdateSessionMetadataRequest extends $pb.GeneratedMessage {
  factory UpdateSessionMetadataRequest({
    $core.String? sessionId,
    $core.String? title,
    $core.bool? updateMountedRepos,
    $core.Iterable<$core.String>? repoIds,
    $core.bool? updateTags,
    $core.Iterable<$core.String>? tagIds,
    $core.bool? pinned,
    $fixnum.Int64? lastReadSeq,
  }) {
    final result = UpdateSessionMetadataRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (title != null) result.title = title;
    if (updateMountedRepos != null)
      result.updateMountedRepos = updateMountedRepos;
    if (repoIds != null) result.repoIds.addAll(repoIds);
    if (updateTags != null) result.updateTags = updateTags;
    if (tagIds != null) result.tagIds.addAll(tagIds);
    if (pinned != null) result.pinned = pinned;
    if (lastReadSeq != null) result.lastReadSeq = lastReadSeq;
    return result;
  }

  UpdateSessionMetadataRequest._();

  factory UpdateSessionMetadataRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSessionMetadataRequest()..mergeFromBuffer(data, registry);
  factory UpdateSessionMetadataRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSessionMetadataRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateSessionMetadataRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateSessionMetadataRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOB(3, _omitFieldNames ? '' : 'updateMountedRepos')
    ..pPS(4, _omitFieldNames ? '' : 'repoIds')
    ..aOB(5, _omitFieldNames ? '' : 'updateTags')
    ..pPS(6, _omitFieldNames ? '' : 'tagIds')
    ..aOB(7, _omitFieldNames ? '' : 'pinned')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'lastReadSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSessionMetadataRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSessionMetadataRequest copyWith(
          void Function(UpdateSessionMetadataRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateSessionMetadataRequest))
          as UpdateSessionMetadataRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateSessionMetadataRequest() / UpdateSessionMetadataRequest.new instead')
  static UpdateSessionMetadataRequest create() =>
      UpdateSessionMetadataRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateSessionMetadataRequest._();
  @$core.override
  UpdateSessionMetadataRequest createEmptyInstance() =>
      UpdateSessionMetadataRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateSessionMetadataRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateSessionMetadataRequest>(
          UpdateSessionMetadataRequest.$_createMessage);
  static UpdateSessionMetadataRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get updateMountedRepos => $_getBF(2);
  @$pb.TagNumber(3)
  set updateMountedRepos($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUpdateMountedRepos() => $_has(2);
  @$pb.TagNumber(3)
  void clearUpdateMountedRepos() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get repoIds => $_getList(3);

  @$pb.TagNumber(5)
  $core.bool get updateTags => $_getBF(4);
  @$pb.TagNumber(5)
  set updateTags($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUpdateTags() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpdateTags() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get tagIds => $_getList(5);

  @$pb.TagNumber(7)
  $core.bool get pinned => $_getBF(6);
  @$pb.TagNumber(7)
  set pinned($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPinned() => $_has(6);
  @$pb.TagNumber(7)
  void clearPinned() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get lastReadSeq => $_getI64(7);
  @$pb.TagNumber(8)
  set lastReadSeq($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLastReadSeq() => $_has(7);
  @$pb.TagNumber(8)
  void clearLastReadSeq() => $_clearField(8);
}

class UpdateSessionMetadataResponse extends $pb.GeneratedMessage {
  factory UpdateSessionMetadataResponse({
    SessionSummary? session,
  }) {
    final result = UpdateSessionMetadataResponse._();
    if (session != null) result.session = session;
    return result;
  }

  UpdateSessionMetadataResponse._();

  factory UpdateSessionMetadataResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSessionMetadataResponse()..mergeFromBuffer(data, registry);
  factory UpdateSessionMetadataResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSessionMetadataResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateSessionMetadataResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateSessionMetadataResponse.$_createMessage)
    ..aOM<SessionSummary>(1, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSessionMetadataResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSessionMetadataResponse copyWith(
          void Function(UpdateSessionMetadataResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateSessionMetadataResponse))
          as UpdateSessionMetadataResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateSessionMetadataResponse() / UpdateSessionMetadataResponse.new instead')
  static UpdateSessionMetadataResponse create() =>
      UpdateSessionMetadataResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateSessionMetadataResponse._();
  @$core.override
  UpdateSessionMetadataResponse createEmptyInstance() =>
      UpdateSessionMetadataResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateSessionMetadataResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateSessionMetadataResponse>(
          UpdateSessionMetadataResponse.$_createMessage);
  static UpdateSessionMetadataResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionSummary get session => $_getN(0);
  @$pb.TagNumber(1)
  set session(SessionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionSummary ensureSession() => $_ensure(0);
}

class ListTagDefinitionsRequest extends $pb.GeneratedMessage {
  factory ListTagDefinitionsRequest() => ListTagDefinitionsRequest._();

  ListTagDefinitionsRequest._();

  factory ListTagDefinitionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTagDefinitionsRequest()..mergeFromBuffer(data, registry);
  factory ListTagDefinitionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTagDefinitionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTagDefinitionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListTagDefinitionsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTagDefinitionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTagDefinitionsRequest copyWith(
          void Function(ListTagDefinitionsRequest) updates) =>
      super.copyWith((message) => updates(message as ListTagDefinitionsRequest))
          as ListTagDefinitionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListTagDefinitionsRequest() / ListTagDefinitionsRequest.new instead')
  static ListTagDefinitionsRequest create() => ListTagDefinitionsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListTagDefinitionsRequest._();
  @$core.override
  ListTagDefinitionsRequest createEmptyInstance() =>
      ListTagDefinitionsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListTagDefinitionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTagDefinitionsRequest>(
          ListTagDefinitionsRequest.$_createMessage);
  static ListTagDefinitionsRequest? _defaultInstance;
}

class ListTagDefinitionsResponse extends $pb.GeneratedMessage {
  factory ListTagDefinitionsResponse({
    $core.Iterable<SessionTagDefinition>? tags,
  }) {
    final result = ListTagDefinitionsResponse._();
    if (tags != null) result.tags.addAll(tags);
    return result;
  }

  ListTagDefinitionsResponse._();

  factory ListTagDefinitionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTagDefinitionsResponse()..mergeFromBuffer(data, registry);
  factory ListTagDefinitionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTagDefinitionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTagDefinitionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListTagDefinitionsResponse.$_createMessage)
    ..pPM<SessionTagDefinition>(1, _omitFieldNames ? '' : 'tags',
        subBuilder: SessionTagDefinition.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTagDefinitionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTagDefinitionsResponse copyWith(
          void Function(ListTagDefinitionsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListTagDefinitionsResponse))
          as ListTagDefinitionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListTagDefinitionsResponse() / ListTagDefinitionsResponse.new instead')
  static ListTagDefinitionsResponse create() => ListTagDefinitionsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListTagDefinitionsResponse._();
  @$core.override
  ListTagDefinitionsResponse createEmptyInstance() =>
      ListTagDefinitionsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListTagDefinitionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTagDefinitionsResponse>(
          ListTagDefinitionsResponse.$_createMessage);
  static ListTagDefinitionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SessionTagDefinition> get tags => $_getList(0);
}

class UpsertTagDefinitionRequest extends $pb.GeneratedMessage {
  factory UpsertTagDefinitionRequest({
    $core.String? tagId,
    $core.String? name,
    $core.String? icon,
    $core.String? colorToken,
  }) {
    final result = UpsertTagDefinitionRequest._();
    if (tagId != null) result.tagId = tagId;
    if (name != null) result.name = name;
    if (icon != null) result.icon = icon;
    if (colorToken != null) result.colorToken = colorToken;
    return result;
  }

  UpsertTagDefinitionRequest._();

  factory UpsertTagDefinitionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertTagDefinitionRequest()..mergeFromBuffer(data, registry);
  factory UpsertTagDefinitionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertTagDefinitionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertTagDefinitionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertTagDefinitionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tagId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..aOS(4, _omitFieldNames ? '' : 'colorToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertTagDefinitionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertTagDefinitionRequest copyWith(
          void Function(UpsertTagDefinitionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertTagDefinitionRequest))
          as UpsertTagDefinitionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertTagDefinitionRequest() / UpsertTagDefinitionRequest.new instead')
  static UpsertTagDefinitionRequest create() => UpsertTagDefinitionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertTagDefinitionRequest._();
  @$core.override
  UpsertTagDefinitionRequest createEmptyInstance() =>
      UpsertTagDefinitionRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertTagDefinitionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertTagDefinitionRequest>(
          UpsertTagDefinitionRequest.$_createMessage);
  static UpsertTagDefinitionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tagId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tagId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTagId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTagId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get colorToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set colorToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasColorToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearColorToken() => $_clearField(4);
}

class UpsertTagDefinitionResponse extends $pb.GeneratedMessage {
  factory UpsertTagDefinitionResponse({
    SessionTagDefinition? tag,
  }) {
    final result = UpsertTagDefinitionResponse._();
    if (tag != null) result.tag = tag;
    return result;
  }

  UpsertTagDefinitionResponse._();

  factory UpsertTagDefinitionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertTagDefinitionResponse()..mergeFromBuffer(data, registry);
  factory UpsertTagDefinitionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertTagDefinitionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertTagDefinitionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertTagDefinitionResponse.$_createMessage)
    ..aOM<SessionTagDefinition>(1, _omitFieldNames ? '' : 'tag',
        subBuilder: SessionTagDefinition.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertTagDefinitionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertTagDefinitionResponse copyWith(
          void Function(UpsertTagDefinitionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertTagDefinitionResponse))
          as UpsertTagDefinitionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertTagDefinitionResponse() / UpsertTagDefinitionResponse.new instead')
  static UpsertTagDefinitionResponse create() =>
      UpsertTagDefinitionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertTagDefinitionResponse._();
  @$core.override
  UpsertTagDefinitionResponse createEmptyInstance() =>
      UpsertTagDefinitionResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertTagDefinitionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertTagDefinitionResponse>(
          UpsertTagDefinitionResponse.$_createMessage);
  static UpsertTagDefinitionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionTagDefinition get tag => $_getN(0);
  @$pb.TagNumber(1)
  set tag(SessionTagDefinition value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTag() => $_has(0);
  @$pb.TagNumber(1)
  void clearTag() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionTagDefinition ensureTag() => $_ensure(0);
}

class DeleteTagDefinitionRequest extends $pb.GeneratedMessage {
  factory DeleteTagDefinitionRequest({
    $core.String? tagId,
  }) {
    final result = DeleteTagDefinitionRequest._();
    if (tagId != null) result.tagId = tagId;
    return result;
  }

  DeleteTagDefinitionRequest._();

  factory DeleteTagDefinitionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteTagDefinitionRequest()..mergeFromBuffer(data, registry);
  factory DeleteTagDefinitionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteTagDefinitionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTagDefinitionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteTagDefinitionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tagId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTagDefinitionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTagDefinitionRequest copyWith(
          void Function(DeleteTagDefinitionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteTagDefinitionRequest))
          as DeleteTagDefinitionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteTagDefinitionRequest() / DeleteTagDefinitionRequest.new instead')
  static DeleteTagDefinitionRequest create() => DeleteTagDefinitionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteTagDefinitionRequest._();
  @$core.override
  DeleteTagDefinitionRequest createEmptyInstance() =>
      DeleteTagDefinitionRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteTagDefinitionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteTagDefinitionRequest>(
          DeleteTagDefinitionRequest.$_createMessage);
  static DeleteTagDefinitionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tagId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tagId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTagId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTagId() => $_clearField(1);
}

class DeleteTagDefinitionResponse extends $pb.GeneratedMessage {
  factory DeleteTagDefinitionResponse() => DeleteTagDefinitionResponse._();

  DeleteTagDefinitionResponse._();

  factory DeleteTagDefinitionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteTagDefinitionResponse()..mergeFromBuffer(data, registry);
  factory DeleteTagDefinitionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteTagDefinitionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTagDefinitionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteTagDefinitionResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTagDefinitionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTagDefinitionResponse copyWith(
          void Function(DeleteTagDefinitionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteTagDefinitionResponse))
          as DeleteTagDefinitionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteTagDefinitionResponse() / DeleteTagDefinitionResponse.new instead')
  static DeleteTagDefinitionResponse create() =>
      DeleteTagDefinitionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteTagDefinitionResponse._();
  @$core.override
  DeleteTagDefinitionResponse createEmptyInstance() =>
      DeleteTagDefinitionResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteTagDefinitionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteTagDefinitionResponse>(
          DeleteTagDefinitionResponse.$_createMessage);
  static DeleteTagDefinitionResponse? _defaultInstance;
}

class BatchDeleteTagDefinitionsRequest extends $pb.GeneratedMessage {
  factory BatchDeleteTagDefinitionsRequest({
    $core.Iterable<$core.String>? tagIds,
  }) {
    final result = BatchDeleteTagDefinitionsRequest._();
    if (tagIds != null) result.tagIds.addAll(tagIds);
    return result;
  }

  BatchDeleteTagDefinitionsRequest._();

  factory BatchDeleteTagDefinitionsRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchDeleteTagDefinitionsRequest()..mergeFromBuffer(data, registry);
  factory BatchDeleteTagDefinitionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchDeleteTagDefinitionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchDeleteTagDefinitionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BatchDeleteTagDefinitionsRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'tagIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchDeleteTagDefinitionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchDeleteTagDefinitionsRequest copyWith(
          void Function(BatchDeleteTagDefinitionsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as BatchDeleteTagDefinitionsRequest))
          as BatchDeleteTagDefinitionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BatchDeleteTagDefinitionsRequest() / BatchDeleteTagDefinitionsRequest.new instead')
  static BatchDeleteTagDefinitionsRequest create() =>
      BatchDeleteTagDefinitionsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      BatchDeleteTagDefinitionsRequest._();
  @$core.override
  BatchDeleteTagDefinitionsRequest createEmptyInstance() =>
      BatchDeleteTagDefinitionsRequest._();
  @$core.pragma('dart2js:noInline')
  static BatchDeleteTagDefinitionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchDeleteTagDefinitionsRequest>(
          BatchDeleteTagDefinitionsRequest.$_createMessage);
  static BatchDeleteTagDefinitionsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get tagIds => $_getList(0);
}

class BatchDeleteTagDefinitionsResponse extends $pb.GeneratedMessage {
  factory BatchDeleteTagDefinitionsResponse({
    $core.int? deletedCount,
    $core.int? affectedSessionCount,
    $core.int? affectedRepoCount,
  }) {
    final result = BatchDeleteTagDefinitionsResponse._();
    if (deletedCount != null) result.deletedCount = deletedCount;
    if (affectedSessionCount != null)
      result.affectedSessionCount = affectedSessionCount;
    if (affectedRepoCount != null) result.affectedRepoCount = affectedRepoCount;
    return result;
  }

  BatchDeleteTagDefinitionsResponse._();

  factory BatchDeleteTagDefinitionsResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchDeleteTagDefinitionsResponse()..mergeFromBuffer(data, registry);
  factory BatchDeleteTagDefinitionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchDeleteTagDefinitionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchDeleteTagDefinitionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BatchDeleteTagDefinitionsResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'deletedCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'affectedSessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'affectedRepoCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchDeleteTagDefinitionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchDeleteTagDefinitionsResponse copyWith(
          void Function(BatchDeleteTagDefinitionsResponse) updates) =>
      super.copyWith((message) =>
              updates(message as BatchDeleteTagDefinitionsResponse))
          as BatchDeleteTagDefinitionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BatchDeleteTagDefinitionsResponse() / BatchDeleteTagDefinitionsResponse.new instead')
  static BatchDeleteTagDefinitionsResponse create() =>
      BatchDeleteTagDefinitionsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      BatchDeleteTagDefinitionsResponse._();
  @$core.override
  BatchDeleteTagDefinitionsResponse createEmptyInstance() =>
      BatchDeleteTagDefinitionsResponse._();
  @$core.pragma('dart2js:noInline')
  static BatchDeleteTagDefinitionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchDeleteTagDefinitionsResponse>(
          BatchDeleteTagDefinitionsResponse.$_createMessage);
  static BatchDeleteTagDefinitionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get deletedCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set deletedCount($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeletedCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeletedCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get affectedSessionCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set affectedSessionCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAffectedSessionCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearAffectedSessionCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get affectedRepoCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set affectedRepoCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAffectedRepoCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAffectedRepoCount() => $_clearField(3);
}

class MergeTagDefinitionsRequest extends $pb.GeneratedMessage {
  factory MergeTagDefinitionsRequest({
    $core.Iterable<$core.String>? sourceTagIds,
    $core.String? targetTagId,
  }) {
    final result = MergeTagDefinitionsRequest._();
    if (sourceTagIds != null) result.sourceTagIds.addAll(sourceTagIds);
    if (targetTagId != null) result.targetTagId = targetTagId;
    return result;
  }

  MergeTagDefinitionsRequest._();

  factory MergeTagDefinitionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MergeTagDefinitionsRequest()..mergeFromBuffer(data, registry);
  factory MergeTagDefinitionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MergeTagDefinitionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MergeTagDefinitionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MergeTagDefinitionsRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'sourceTagIds')
    ..aOS(2, _omitFieldNames ? '' : 'targetTagId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeTagDefinitionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeTagDefinitionsRequest copyWith(
          void Function(MergeTagDefinitionsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as MergeTagDefinitionsRequest))
          as MergeTagDefinitionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MergeTagDefinitionsRequest() / MergeTagDefinitionsRequest.new instead')
  static MergeTagDefinitionsRequest create() => MergeTagDefinitionsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      MergeTagDefinitionsRequest._();
  @$core.override
  MergeTagDefinitionsRequest createEmptyInstance() =>
      MergeTagDefinitionsRequest._();
  @$core.pragma('dart2js:noInline')
  static MergeTagDefinitionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MergeTagDefinitionsRequest>(
          MergeTagDefinitionsRequest.$_createMessage);
  static MergeTagDefinitionsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get sourceTagIds => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get targetTagId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetTagId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetTagId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetTagId() => $_clearField(2);
}

class MergeTagDefinitionsResponse extends $pb.GeneratedMessage {
  factory MergeTagDefinitionsResponse({
    SessionTagDefinition? targetTag,
    $core.int? mergedTagCount,
    $core.int? affectedSessionCount,
    $core.int? affectedRepoCount,
  }) {
    final result = MergeTagDefinitionsResponse._();
    if (targetTag != null) result.targetTag = targetTag;
    if (mergedTagCount != null) result.mergedTagCount = mergedTagCount;
    if (affectedSessionCount != null)
      result.affectedSessionCount = affectedSessionCount;
    if (affectedRepoCount != null) result.affectedRepoCount = affectedRepoCount;
    return result;
  }

  MergeTagDefinitionsResponse._();

  factory MergeTagDefinitionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MergeTagDefinitionsResponse()..mergeFromBuffer(data, registry);
  factory MergeTagDefinitionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MergeTagDefinitionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MergeTagDefinitionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MergeTagDefinitionsResponse.$_createMessage)
    ..aOM<SessionTagDefinition>(1, _omitFieldNames ? '' : 'targetTag',
        subBuilder: SessionTagDefinition.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'mergedTagCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'affectedSessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'affectedRepoCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeTagDefinitionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeTagDefinitionsResponse copyWith(
          void Function(MergeTagDefinitionsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as MergeTagDefinitionsResponse))
          as MergeTagDefinitionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MergeTagDefinitionsResponse() / MergeTagDefinitionsResponse.new instead')
  static MergeTagDefinitionsResponse create() =>
      MergeTagDefinitionsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      MergeTagDefinitionsResponse._();
  @$core.override
  MergeTagDefinitionsResponse createEmptyInstance() =>
      MergeTagDefinitionsResponse._();
  @$core.pragma('dart2js:noInline')
  static MergeTagDefinitionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MergeTagDefinitionsResponse>(
          MergeTagDefinitionsResponse.$_createMessage);
  static MergeTagDefinitionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionTagDefinition get targetTag => $_getN(0);
  @$pb.TagNumber(1)
  set targetTag(SessionTagDefinition value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTargetTag() => $_has(0);
  @$pb.TagNumber(1)
  void clearTargetTag() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionTagDefinition ensureTargetTag() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get mergedTagCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set mergedTagCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMergedTagCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearMergedTagCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get affectedSessionCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set affectedSessionCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAffectedSessionCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAffectedSessionCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get affectedRepoCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set affectedRepoCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAffectedRepoCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearAffectedRepoCount() => $_clearField(4);
}

class BatchUpdateSessionTagsRequest extends $pb.GeneratedMessage {
  factory BatchUpdateSessionTagsRequest({
    $core.Iterable<$core.String>? sessionIds,
    $core.Iterable<$core.String>? addTagIds,
    $core.Iterable<$core.String>? removeTagIds,
  }) {
    final result = BatchUpdateSessionTagsRequest._();
    if (sessionIds != null) result.sessionIds.addAll(sessionIds);
    if (addTagIds != null) result.addTagIds.addAll(addTagIds);
    if (removeTagIds != null) result.removeTagIds.addAll(removeTagIds);
    return result;
  }

  BatchUpdateSessionTagsRequest._();

  factory BatchUpdateSessionTagsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchUpdateSessionTagsRequest()..mergeFromBuffer(data, registry);
  factory BatchUpdateSessionTagsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchUpdateSessionTagsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchUpdateSessionTagsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BatchUpdateSessionTagsRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'sessionIds')
    ..pPS(2, _omitFieldNames ? '' : 'addTagIds')
    ..pPS(3, _omitFieldNames ? '' : 'removeTagIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchUpdateSessionTagsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchUpdateSessionTagsRequest copyWith(
          void Function(BatchUpdateSessionTagsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as BatchUpdateSessionTagsRequest))
          as BatchUpdateSessionTagsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BatchUpdateSessionTagsRequest() / BatchUpdateSessionTagsRequest.new instead')
  static BatchUpdateSessionTagsRequest create() =>
      BatchUpdateSessionTagsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      BatchUpdateSessionTagsRequest._();
  @$core.override
  BatchUpdateSessionTagsRequest createEmptyInstance() =>
      BatchUpdateSessionTagsRequest._();
  @$core.pragma('dart2js:noInline')
  static BatchUpdateSessionTagsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchUpdateSessionTagsRequest>(
          BatchUpdateSessionTagsRequest.$_createMessage);
  static BatchUpdateSessionTagsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get sessionIds => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get addTagIds => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get removeTagIds => $_getList(2);
}

class BatchUpdateSessionTagsResponse extends $pb.GeneratedMessage {
  factory BatchUpdateSessionTagsResponse({
    $core.int? updatedCount,
    $core.int? skippedArchivedCount,
    $core.int? skippedLimitCount,
  }) {
    final result = BatchUpdateSessionTagsResponse._();
    if (updatedCount != null) result.updatedCount = updatedCount;
    if (skippedArchivedCount != null)
      result.skippedArchivedCount = skippedArchivedCount;
    if (skippedLimitCount != null) result.skippedLimitCount = skippedLimitCount;
    return result;
  }

  BatchUpdateSessionTagsResponse._();

  factory BatchUpdateSessionTagsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchUpdateSessionTagsResponse()..mergeFromBuffer(data, registry);
  factory BatchUpdateSessionTagsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BatchUpdateSessionTagsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchUpdateSessionTagsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BatchUpdateSessionTagsResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'updatedCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'skippedArchivedCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'skippedLimitCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchUpdateSessionTagsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchUpdateSessionTagsResponse copyWith(
          void Function(BatchUpdateSessionTagsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as BatchUpdateSessionTagsResponse))
          as BatchUpdateSessionTagsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BatchUpdateSessionTagsResponse() / BatchUpdateSessionTagsResponse.new instead')
  static BatchUpdateSessionTagsResponse create() =>
      BatchUpdateSessionTagsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      BatchUpdateSessionTagsResponse._();
  @$core.override
  BatchUpdateSessionTagsResponse createEmptyInstance() =>
      BatchUpdateSessionTagsResponse._();
  @$core.pragma('dart2js:noInline')
  static BatchUpdateSessionTagsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchUpdateSessionTagsResponse>(
          BatchUpdateSessionTagsResponse.$_createMessage);
  static BatchUpdateSessionTagsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get updatedCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set updatedCount($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUpdatedCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearUpdatedCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get skippedArchivedCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set skippedArchivedCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSkippedArchivedCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearSkippedArchivedCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get skippedLimitCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set skippedLimitCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSkippedLimitCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearSkippedLimitCount() => $_clearField(3);
}

class SessionForkPoint extends $pb.GeneratedMessage {
  factory SessionForkPoint({
    $core.String? entryId,
    $core.String? parentId,
    $core.String? text,
    $fixnum.Int64? timestampUnixMs,
    $core.bool? isActiveLeaf,
  }) {
    final result = SessionForkPoint._();
    if (entryId != null) result.entryId = entryId;
    if (parentId != null) result.parentId = parentId;
    if (text != null) result.text = text;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    if (isActiveLeaf != null) result.isActiveLeaf = isActiveLeaf;
    return result;
  }

  SessionForkPoint._();

  factory SessionForkPoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionForkPoint()..mergeFromBuffer(data, registry);
  factory SessionForkPoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionForkPoint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionForkPoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionForkPoint.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'entryId')
    ..aOS(2, _omitFieldNames ? '' : 'parentId')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..aInt64(4, _omitFieldNames ? '' : 'timestampUnixMs')
    ..aOB(5, _omitFieldNames ? '' : 'isActiveLeaf')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionForkPoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionForkPoint copyWith(void Function(SessionForkPoint) updates) =>
      super.copyWith((message) => updates(message as SessionForkPoint))
          as SessionForkPoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionForkPoint() / SessionForkPoint.new instead')
  static SessionForkPoint create() => SessionForkPoint._();
  static $pb.GeneratedMessage $_createMessage() => SessionForkPoint._();
  @$core.override
  SessionForkPoint createEmptyInstance() => SessionForkPoint._();
  @$core.pragma('dart2js:noInline')
  static SessionForkPoint getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionForkPoint>(
          SessionForkPoint.$_createMessage);
  static SessionForkPoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get entryId => $_getSZ(0);
  @$pb.TagNumber(1)
  set entryId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEntryId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEntryId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get parentId => $_getSZ(1);
  @$pb.TagNumber(2)
  set parentId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasParentId() => $_has(1);
  @$pb.TagNumber(2)
  void clearParentId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get timestampUnixMs => $_getI64(3);
  @$pb.TagNumber(4)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTimestampUnixMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearTimestampUnixMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isActiveLeaf => $_getBF(4);
  @$pb.TagNumber(5)
  set isActiveLeaf($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsActiveLeaf() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsActiveLeaf() => $_clearField(5);
}

class ListSessionForkPointsRequest extends $pb.GeneratedMessage {
  factory ListSessionForkPointsRequest({
    $core.String? sessionId,
  }) {
    final result = ListSessionForkPointsRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  ListSessionForkPointsRequest._();

  factory ListSessionForkPointsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionForkPointsRequest()..mergeFromBuffer(data, registry);
  factory ListSessionForkPointsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionForkPointsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSessionForkPointsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListSessionForkPointsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionForkPointsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionForkPointsRequest copyWith(
          void Function(ListSessionForkPointsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListSessionForkPointsRequest))
          as ListSessionForkPointsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListSessionForkPointsRequest() / ListSessionForkPointsRequest.new instead')
  static ListSessionForkPointsRequest create() =>
      ListSessionForkPointsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListSessionForkPointsRequest._();
  @$core.override
  ListSessionForkPointsRequest createEmptyInstance() =>
      ListSessionForkPointsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListSessionForkPointsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSessionForkPointsRequest>(
          ListSessionForkPointsRequest.$_createMessage);
  static ListSessionForkPointsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class ListSessionForkPointsResponse extends $pb.GeneratedMessage {
  factory ListSessionForkPointsResponse({
    $core.Iterable<SessionForkPoint>? points,
    $core.String? activeLeafId,
  }) {
    final result = ListSessionForkPointsResponse._();
    if (points != null) result.points.addAll(points);
    if (activeLeafId != null) result.activeLeafId = activeLeafId;
    return result;
  }

  ListSessionForkPointsResponse._();

  factory ListSessionForkPointsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionForkPointsResponse()..mergeFromBuffer(data, registry);
  factory ListSessionForkPointsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSessionForkPointsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSessionForkPointsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListSessionForkPointsResponse.$_createMessage)
    ..pPM<SessionForkPoint>(1, _omitFieldNames ? '' : 'points',
        subBuilder: SessionForkPoint.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'activeLeafId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionForkPointsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSessionForkPointsResponse copyWith(
          void Function(ListSessionForkPointsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListSessionForkPointsResponse))
          as ListSessionForkPointsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListSessionForkPointsResponse() / ListSessionForkPointsResponse.new instead')
  static ListSessionForkPointsResponse create() =>
      ListSessionForkPointsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListSessionForkPointsResponse._();
  @$core.override
  ListSessionForkPointsResponse createEmptyInstance() =>
      ListSessionForkPointsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListSessionForkPointsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSessionForkPointsResponse>(
          ListSessionForkPointsResponse.$_createMessage);
  static ListSessionForkPointsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SessionForkPoint> get points => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get activeLeafId => $_getSZ(1);
  @$pb.TagNumber(2)
  set activeLeafId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActiveLeafId() => $_has(1);
  @$pb.TagNumber(2)
  void clearActiveLeafId() => $_clearField(2);
}

class ForkSessionRequest extends $pb.GeneratedMessage {
  factory ForkSessionRequest({
    $core.String? sessionId,
    $core.String? entryId,
    $core.String? title,
  }) {
    final result = ForkSessionRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (entryId != null) result.entryId = entryId;
    if (title != null) result.title = title;
    return result;
  }

  ForkSessionRequest._();

  factory ForkSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForkSessionRequest()..mergeFromBuffer(data, registry);
  factory ForkSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForkSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ForkSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ForkSessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'entryId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForkSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForkSessionRequest copyWith(void Function(ForkSessionRequest) updates) =>
      super.copyWith((message) => updates(message as ForkSessionRequest))
          as ForkSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ForkSessionRequest() / ForkSessionRequest.new instead')
  static ForkSessionRequest create() => ForkSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() => ForkSessionRequest._();
  @$core.override
  ForkSessionRequest createEmptyInstance() => ForkSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static ForkSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ForkSessionRequest>(
          ForkSessionRequest.$_createMessage);
  static ForkSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get entryId => $_getSZ(1);
  @$pb.TagNumber(2)
  set entryId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEntryId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEntryId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);
}

class ForkSessionResponse extends $pb.GeneratedMessage {
  factory ForkSessionResponse({
    SessionSummary? session,
    $core.String? forkedPromptText,
  }) {
    final result = ForkSessionResponse._();
    if (session != null) result.session = session;
    if (forkedPromptText != null) result.forkedPromptText = forkedPromptText;
    return result;
  }

  ForkSessionResponse._();

  factory ForkSessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForkSessionResponse()..mergeFromBuffer(data, registry);
  factory ForkSessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForkSessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ForkSessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ForkSessionResponse.$_createMessage)
    ..aOM<SessionSummary>(1, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'forkedPromptText')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForkSessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForkSessionResponse copyWith(void Function(ForkSessionResponse) updates) =>
      super.copyWith((message) => updates(message as ForkSessionResponse))
          as ForkSessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ForkSessionResponse() / ForkSessionResponse.new instead')
  static ForkSessionResponse create() => ForkSessionResponse._();
  static $pb.GeneratedMessage $_createMessage() => ForkSessionResponse._();
  @$core.override
  ForkSessionResponse createEmptyInstance() => ForkSessionResponse._();
  @$core.pragma('dart2js:noInline')
  static ForkSessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ForkSessionResponse>(
          ForkSessionResponse.$_createMessage);
  static ForkSessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionSummary get session => $_getN(0);
  @$pb.TagNumber(1)
  set session(SessionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionSummary ensureSession() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get forkedPromptText => $_getSZ(1);
  @$pb.TagNumber(2)
  set forkedPromptText($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasForkedPromptText() => $_has(1);
  @$pb.TagNumber(2)
  void clearForkedPromptText() => $_clearField(2);
}

class RollbackSessionRequest extends $pb.GeneratedMessage {
  factory RollbackSessionRequest({
    $core.String? sessionId,
    $core.String? targetTurnId,
    $core.int? steps,
    RollbackMode? mode,
    $core.bool? force,
  }) {
    final result = RollbackSessionRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (targetTurnId != null) result.targetTurnId = targetTurnId;
    if (steps != null) result.steps = steps;
    if (mode != null) result.mode = mode;
    if (force != null) result.force = force;
    return result;
  }

  RollbackSessionRequest._();

  factory RollbackSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RollbackSessionRequest()..mergeFromBuffer(data, registry);
  factory RollbackSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RollbackSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RollbackSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RollbackSessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'targetTurnId')
    ..aI(3, _omitFieldNames ? '' : 'steps', fieldType: $pb.PbFieldType.OU3)
    ..aE<RollbackMode>(4, _omitFieldNames ? '' : 'mode',
        enumValues: RollbackMode.values)
    ..aOB(5, _omitFieldNames ? '' : 'force')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RollbackSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RollbackSessionRequest copyWith(
          void Function(RollbackSessionRequest) updates) =>
      super.copyWith((message) => updates(message as RollbackSessionRequest))
          as RollbackSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RollbackSessionRequest() / RollbackSessionRequest.new instead')
  static RollbackSessionRequest create() => RollbackSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() => RollbackSessionRequest._();
  @$core.override
  RollbackSessionRequest createEmptyInstance() => RollbackSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static RollbackSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RollbackSessionRequest>(
          RollbackSessionRequest.$_createMessage);
  static RollbackSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetTurnId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetTurnId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetTurnId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetTurnId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get steps => $_getIZ(2);
  @$pb.TagNumber(3)
  set steps($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSteps() => $_has(2);
  @$pb.TagNumber(3)
  void clearSteps() => $_clearField(3);

  @$pb.TagNumber(4)
  RollbackMode get mode => $_getN(3);
  @$pb.TagNumber(4)
  set mode(RollbackMode value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get force => $_getBF(4);
  @$pb.TagNumber(5)
  set force($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasForce() => $_has(4);
  @$pb.TagNumber(5)
  void clearForce() => $_clearField(5);
}

class RollbackSessionResponse extends $pb.GeneratedMessage {
  factory RollbackSessionResponse({
    SessionSummary? session,
    $fixnum.Int64? seq,
    $core.int? rolledBackTurns,
    $core.String? restoredPrompt,
    $core.Iterable<$core.String>? restoredMentions,
    $core.Iterable<AttachmentContentBlock>? restoredAttachments,
    $core.int? restoredFilesCount,
    $core.Iterable<$core.String>? skippedLargeFiles,
  }) {
    final result = RollbackSessionResponse._();
    if (session != null) result.session = session;
    if (seq != null) result.seq = seq;
    if (rolledBackTurns != null) result.rolledBackTurns = rolledBackTurns;
    if (restoredPrompt != null) result.restoredPrompt = restoredPrompt;
    if (restoredMentions != null)
      result.restoredMentions.addAll(restoredMentions);
    if (restoredAttachments != null)
      result.restoredAttachments.addAll(restoredAttachments);
    if (restoredFilesCount != null)
      result.restoredFilesCount = restoredFilesCount;
    if (skippedLargeFiles != null)
      result.skippedLargeFiles.addAll(skippedLargeFiles);
    return result;
  }

  RollbackSessionResponse._();

  factory RollbackSessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RollbackSessionResponse()..mergeFromBuffer(data, registry);
  factory RollbackSessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RollbackSessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RollbackSessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RollbackSessionResponse.$_createMessage)
    ..aOM<SessionSummary>(1, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(3, _omitFieldNames ? '' : 'rolledBackTurns',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'restoredPrompt')
    ..pPS(5, _omitFieldNames ? '' : 'restoredMentions')
    ..pPM<AttachmentContentBlock>(
        6, _omitFieldNames ? '' : 'restoredAttachments',
        subBuilder: AttachmentContentBlock.$_createMessage)
    ..aI(7, _omitFieldNames ? '' : 'restoredFilesCount',
        fieldType: $pb.PbFieldType.OU3)
    ..pPS(8, _omitFieldNames ? '' : 'skippedLargeFiles')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RollbackSessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RollbackSessionResponse copyWith(
          void Function(RollbackSessionResponse) updates) =>
      super.copyWith((message) => updates(message as RollbackSessionResponse))
          as RollbackSessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RollbackSessionResponse() / RollbackSessionResponse.new instead')
  static RollbackSessionResponse create() => RollbackSessionResponse._();
  static $pb.GeneratedMessage $_createMessage() => RollbackSessionResponse._();
  @$core.override
  RollbackSessionResponse createEmptyInstance() => RollbackSessionResponse._();
  @$core.pragma('dart2js:noInline')
  static RollbackSessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RollbackSessionResponse>(
          RollbackSessionResponse.$_createMessage);
  static RollbackSessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionSummary get session => $_getN(0);
  @$pb.TagNumber(1)
  set session(SessionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionSummary ensureSession() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get rolledBackTurns => $_getIZ(2);
  @$pb.TagNumber(3)
  set rolledBackTurns($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRolledBackTurns() => $_has(2);
  @$pb.TagNumber(3)
  void clearRolledBackTurns() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get restoredPrompt => $_getSZ(3);
  @$pb.TagNumber(4)
  set restoredPrompt($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRestoredPrompt() => $_has(3);
  @$pb.TagNumber(4)
  void clearRestoredPrompt() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get restoredMentions => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<AttachmentContentBlock> get restoredAttachments => $_getList(5);

  @$pb.TagNumber(7)
  $core.int get restoredFilesCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set restoredFilesCount($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRestoredFilesCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearRestoredFilesCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get skippedLargeFiles => $_getList(7);
}

class RedoSessionRequest extends $pb.GeneratedMessage {
  factory RedoSessionRequest({
    $core.String? sessionId,
    $core.int? steps,
  }) {
    final result = RedoSessionRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (steps != null) result.steps = steps;
    return result;
  }

  RedoSessionRequest._();

  factory RedoSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RedoSessionRequest()..mergeFromBuffer(data, registry);
  factory RedoSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RedoSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RedoSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RedoSessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aI(2, _omitFieldNames ? '' : 'steps', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RedoSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RedoSessionRequest copyWith(void Function(RedoSessionRequest) updates) =>
      super.copyWith((message) => updates(message as RedoSessionRequest))
          as RedoSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RedoSessionRequest() / RedoSessionRequest.new instead')
  static RedoSessionRequest create() => RedoSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() => RedoSessionRequest._();
  @$core.override
  RedoSessionRequest createEmptyInstance() => RedoSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static RedoSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RedoSessionRequest>(
          RedoSessionRequest.$_createMessage);
  static RedoSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get steps => $_getIZ(1);
  @$pb.TagNumber(2)
  set steps($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSteps() => $_has(1);
  @$pb.TagNumber(2)
  void clearSteps() => $_clearField(2);
}

class RedoSessionResponse extends $pb.GeneratedMessage {
  factory RedoSessionResponse({
    SessionSummary? session,
    $fixnum.Int64? seq,
    $core.int? redoneTurns,
    $core.int? restoredFilesCount,
    RollbackMode? redoneMode,
  }) {
    final result = RedoSessionResponse._();
    if (session != null) result.session = session;
    if (seq != null) result.seq = seq;
    if (redoneTurns != null) result.redoneTurns = redoneTurns;
    if (restoredFilesCount != null)
      result.restoredFilesCount = restoredFilesCount;
    if (redoneMode != null) result.redoneMode = redoneMode;
    return result;
  }

  RedoSessionResponse._();

  factory RedoSessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RedoSessionResponse()..mergeFromBuffer(data, registry);
  factory RedoSessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RedoSessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RedoSessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RedoSessionResponse.$_createMessage)
    ..aOM<SessionSummary>(1, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(3, _omitFieldNames ? '' : 'redoneTurns',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'restoredFilesCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aE<RollbackMode>(5, _omitFieldNames ? '' : 'redoneMode',
        enumValues: RollbackMode.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RedoSessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RedoSessionResponse copyWith(void Function(RedoSessionResponse) updates) =>
      super.copyWith((message) => updates(message as RedoSessionResponse))
          as RedoSessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use RedoSessionResponse() / RedoSessionResponse.new instead')
  static RedoSessionResponse create() => RedoSessionResponse._();
  static $pb.GeneratedMessage $_createMessage() => RedoSessionResponse._();
  @$core.override
  RedoSessionResponse createEmptyInstance() => RedoSessionResponse._();
  @$core.pragma('dart2js:noInline')
  static RedoSessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RedoSessionResponse>(
          RedoSessionResponse.$_createMessage);
  static RedoSessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionSummary get session => $_getN(0);
  @$pb.TagNumber(1)
  set session(SessionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionSummary ensureSession() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get redoneTurns => $_getIZ(2);
  @$pb.TagNumber(3)
  set redoneTurns($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRedoneTurns() => $_has(2);
  @$pb.TagNumber(3)
  void clearRedoneTurns() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get restoredFilesCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set restoredFilesCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRestoredFilesCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearRestoredFilesCount() => $_clearField(4);

  @$pb.TagNumber(5)
  RollbackMode get redoneMode => $_getN(4);
  @$pb.TagNumber(5)
  set redoneMode(RollbackMode value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasRedoneMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearRedoneMode() => $_clearField(5);
}

class SessionRolledBackEvent extends $pb.GeneratedMessage {
  factory SessionRolledBackEvent({
    RollbackMode? mode,
    $core.String? targetTurnId,
    $core.Iterable<$core.String>? rolledBackTurnIds,
    $core.int? undoCount,
    $core.int? redoCount,
    $core.String? restoredPrompt,
    $core.Iterable<$core.String>? restoredMentions,
    $core.Iterable<AttachmentContentBlock>? restoredAttachments,
    $core.int? restoredFilesCount,
    $core.Iterable<$core.String>? skippedLargeFiles,
  }) {
    final result = SessionRolledBackEvent._();
    if (mode != null) result.mode = mode;
    if (targetTurnId != null) result.targetTurnId = targetTurnId;
    if (rolledBackTurnIds != null)
      result.rolledBackTurnIds.addAll(rolledBackTurnIds);
    if (undoCount != null) result.undoCount = undoCount;
    if (redoCount != null) result.redoCount = redoCount;
    if (restoredPrompt != null) result.restoredPrompt = restoredPrompt;
    if (restoredMentions != null)
      result.restoredMentions.addAll(restoredMentions);
    if (restoredAttachments != null)
      result.restoredAttachments.addAll(restoredAttachments);
    if (restoredFilesCount != null)
      result.restoredFilesCount = restoredFilesCount;
    if (skippedLargeFiles != null)
      result.skippedLargeFiles.addAll(skippedLargeFiles);
    return result;
  }

  SessionRolledBackEvent._();

  factory SessionRolledBackEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRolledBackEvent()..mergeFromBuffer(data, registry);
  factory SessionRolledBackEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRolledBackEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRolledBackEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionRolledBackEvent.$_createMessage)
    ..aE<RollbackMode>(1, _omitFieldNames ? '' : 'mode',
        enumValues: RollbackMode.values)
    ..aOS(2, _omitFieldNames ? '' : 'targetTurnId')
    ..pPS(3, _omitFieldNames ? '' : 'rolledBackTurnIds')
    ..aI(4, _omitFieldNames ? '' : 'undoCount', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'redoCount', fieldType: $pb.PbFieldType.OU3)
    ..aOS(6, _omitFieldNames ? '' : 'restoredPrompt')
    ..pPS(7, _omitFieldNames ? '' : 'restoredMentions')
    ..pPM<AttachmentContentBlock>(
        8, _omitFieldNames ? '' : 'restoredAttachments',
        subBuilder: AttachmentContentBlock.$_createMessage)
    ..aI(9, _omitFieldNames ? '' : 'restoredFilesCount',
        fieldType: $pb.PbFieldType.OU3)
    ..pPS(10, _omitFieldNames ? '' : 'skippedLargeFiles')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRolledBackEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRolledBackEvent copyWith(
          void Function(SessionRolledBackEvent) updates) =>
      super.copyWith((message) => updates(message as SessionRolledBackEvent))
          as SessionRolledBackEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionRolledBackEvent() / SessionRolledBackEvent.new instead')
  static SessionRolledBackEvent create() => SessionRolledBackEvent._();
  static $pb.GeneratedMessage $_createMessage() => SessionRolledBackEvent._();
  @$core.override
  SessionRolledBackEvent createEmptyInstance() => SessionRolledBackEvent._();
  @$core.pragma('dart2js:noInline')
  static SessionRolledBackEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRolledBackEvent>(
          SessionRolledBackEvent.$_createMessage);
  static SessionRolledBackEvent? _defaultInstance;

  @$pb.TagNumber(1)
  RollbackMode get mode => $_getN(0);
  @$pb.TagNumber(1)
  set mode(RollbackMode value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetTurnId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetTurnId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetTurnId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetTurnId() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get rolledBackTurnIds => $_getList(2);

  @$pb.TagNumber(4)
  $core.int get undoCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set undoCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUndoCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearUndoCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get redoCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set redoCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRedoCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearRedoCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get restoredPrompt => $_getSZ(5);
  @$pb.TagNumber(6)
  set restoredPrompt($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRestoredPrompt() => $_has(5);
  @$pb.TagNumber(6)
  void clearRestoredPrompt() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get restoredMentions => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<AttachmentContentBlock> get restoredAttachments => $_getList(7);

  @$pb.TagNumber(9)
  $core.int get restoredFilesCount => $_getIZ(8);
  @$pb.TagNumber(9)
  set restoredFilesCount($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasRestoredFilesCount() => $_has(8);
  @$pb.TagNumber(9)
  void clearRestoredFilesCount() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get skippedLargeFiles => $_getList(9);
}

class SessionRedoneEvent extends $pb.GeneratedMessage {
  factory SessionRedoneEvent({
    $core.Iterable<StoredMessage>? restoredMessages,
    $core.int? undoCount,
    $core.int? redoCount,
    RollbackMode? mode,
    $core.int? restoredFilesCount,
  }) {
    final result = SessionRedoneEvent._();
    if (restoredMessages != null)
      result.restoredMessages.addAll(restoredMessages);
    if (undoCount != null) result.undoCount = undoCount;
    if (redoCount != null) result.redoCount = redoCount;
    if (mode != null) result.mode = mode;
    if (restoredFilesCount != null)
      result.restoredFilesCount = restoredFilesCount;
    return result;
  }

  SessionRedoneEvent._();

  factory SessionRedoneEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRedoneEvent()..mergeFromBuffer(data, registry);
  factory SessionRedoneEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRedoneEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRedoneEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionRedoneEvent.$_createMessage)
    ..pPM<StoredMessage>(1, _omitFieldNames ? '' : 'restoredMessages',
        subBuilder: StoredMessage.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'undoCount', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'redoCount', fieldType: $pb.PbFieldType.OU3)
    ..aE<RollbackMode>(4, _omitFieldNames ? '' : 'mode',
        enumValues: RollbackMode.values)
    ..aI(5, _omitFieldNames ? '' : 'restoredFilesCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRedoneEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRedoneEvent copyWith(void Function(SessionRedoneEvent) updates) =>
      super.copyWith((message) => updates(message as SessionRedoneEvent))
          as SessionRedoneEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionRedoneEvent() / SessionRedoneEvent.new instead')
  static SessionRedoneEvent create() => SessionRedoneEvent._();
  static $pb.GeneratedMessage $_createMessage() => SessionRedoneEvent._();
  @$core.override
  SessionRedoneEvent createEmptyInstance() => SessionRedoneEvent._();
  @$core.pragma('dart2js:noInline')
  static SessionRedoneEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRedoneEvent>(
          SessionRedoneEvent.$_createMessage);
  static SessionRedoneEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<StoredMessage> get restoredMessages => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get undoCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set undoCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUndoCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearUndoCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get redoCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set redoCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRedoCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearRedoCount() => $_clearField(3);

  @$pb.TagNumber(4)
  RollbackMode get mode => $_getN(3);
  @$pb.TagNumber(4)
  set mode(RollbackMode value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get restoredFilesCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set restoredFilesCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRestoredFilesCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearRestoredFilesCount() => $_clearField(5);
}

class CheckpointFileChange extends $pb.GeneratedMessage {
  factory CheckpointFileChange({
    $core.String? mountKey,
    $core.String? mountAlias,
    $core.String? path,
    $core.String? oldPath,
    $core.String? status,
    $core.int? additions,
    $core.int? deletions,
    $core.bool? isBinary,
  }) {
    final result = CheckpointFileChange._();
    if (mountKey != null) result.mountKey = mountKey;
    if (mountAlias != null) result.mountAlias = mountAlias;
    if (path != null) result.path = path;
    if (oldPath != null) result.oldPath = oldPath;
    if (status != null) result.status = status;
    if (additions != null) result.additions = additions;
    if (deletions != null) result.deletions = deletions;
    if (isBinary != null) result.isBinary = isBinary;
    return result;
  }

  CheckpointFileChange._();

  factory CheckpointFileChange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckpointFileChange()..mergeFromBuffer(data, registry);
  factory CheckpointFileChange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckpointFileChange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckpointFileChange',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CheckpointFileChange.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'mountKey')
    ..aOS(2, _omitFieldNames ? '' : 'mountAlias')
    ..aOS(3, _omitFieldNames ? '' : 'path')
    ..aOS(4, _omitFieldNames ? '' : 'oldPath')
    ..aOS(5, _omitFieldNames ? '' : 'status')
    ..aI(6, _omitFieldNames ? '' : 'additions', fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'deletions', fieldType: $pb.PbFieldType.OU3)
    ..aOB(8, _omitFieldNames ? '' : 'isBinary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckpointFileChange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckpointFileChange copyWith(void Function(CheckpointFileChange) updates) =>
      super.copyWith((message) => updates(message as CheckpointFileChange))
          as CheckpointFileChange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CheckpointFileChange() / CheckpointFileChange.new instead')
  static CheckpointFileChange create() => CheckpointFileChange._();
  static $pb.GeneratedMessage $_createMessage() => CheckpointFileChange._();
  @$core.override
  CheckpointFileChange createEmptyInstance() => CheckpointFileChange._();
  @$core.pragma('dart2js:noInline')
  static CheckpointFileChange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckpointFileChange>(
          CheckpointFileChange.$_createMessage);
  static CheckpointFileChange? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mountKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set mountKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMountKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMountKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mountAlias => $_getSZ(1);
  @$pb.TagNumber(2)
  set mountAlias($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMountAlias() => $_has(1);
  @$pb.TagNumber(2)
  void clearMountAlias() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get path => $_getSZ(2);
  @$pb.TagNumber(3)
  set path($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get oldPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set oldPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOldPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearOldPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get status => $_getSZ(4);
  @$pb.TagNumber(5)
  set status($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStatus() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatus() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get additions => $_getIZ(5);
  @$pb.TagNumber(6)
  set additions($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAdditions() => $_has(5);
  @$pb.TagNumber(6)
  void clearAdditions() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get deletions => $_getIZ(6);
  @$pb.TagNumber(7)
  set deletions($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDeletions() => $_has(6);
  @$pb.TagNumber(7)
  void clearDeletions() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isBinary => $_getBF(7);
  @$pb.TagNumber(8)
  set isBinary($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsBinary() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsBinary() => $_clearField(8);
}

class TurnCheckpointSummary extends $pb.GeneratedMessage {
  factory TurnCheckpointSummary({
    $core.String? turnId,
    $fixnum.Int64? turnSeq,
    $fixnum.Int64? createdUnixMs,
    $core.bool? canRollbackConversation,
    $core.bool? canRollbackFiles,
    $core.int? cumulativeFilesChanged,
    $core.int? cumulativeAdditions,
    $core.int? cumulativeDeletions,
    $core.Iterable<CheckpointFileChange>? files,
    $core.Iterable<$core.String>? skippedLargeFiles,
  }) {
    final result = TurnCheckpointSummary._();
    if (turnId != null) result.turnId = turnId;
    if (turnSeq != null) result.turnSeq = turnSeq;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (canRollbackConversation != null)
      result.canRollbackConversation = canRollbackConversation;
    if (canRollbackFiles != null) result.canRollbackFiles = canRollbackFiles;
    if (cumulativeFilesChanged != null)
      result.cumulativeFilesChanged = cumulativeFilesChanged;
    if (cumulativeAdditions != null)
      result.cumulativeAdditions = cumulativeAdditions;
    if (cumulativeDeletions != null)
      result.cumulativeDeletions = cumulativeDeletions;
    if (files != null) result.files.addAll(files);
    if (skippedLargeFiles != null)
      result.skippedLargeFiles.addAll(skippedLargeFiles);
    return result;
  }

  TurnCheckpointSummary._();

  factory TurnCheckpointSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TurnCheckpointSummary()..mergeFromBuffer(data, registry);
  factory TurnCheckpointSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TurnCheckpointSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TurnCheckpointSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TurnCheckpointSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'turnId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'turnSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(3, _omitFieldNames ? '' : 'createdUnixMs')
    ..aOB(4, _omitFieldNames ? '' : 'canRollbackConversation')
    ..aOB(5, _omitFieldNames ? '' : 'canRollbackFiles')
    ..aI(6, _omitFieldNames ? '' : 'cumulativeFilesChanged',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'cumulativeAdditions',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'cumulativeDeletions',
        fieldType: $pb.PbFieldType.OU3)
    ..pPM<CheckpointFileChange>(9, _omitFieldNames ? '' : 'files',
        subBuilder: CheckpointFileChange.$_createMessage)
    ..pPS(10, _omitFieldNames ? '' : 'skippedLargeFiles')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TurnCheckpointSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TurnCheckpointSummary copyWith(
          void Function(TurnCheckpointSummary) updates) =>
      super.copyWith((message) => updates(message as TurnCheckpointSummary))
          as TurnCheckpointSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TurnCheckpointSummary() / TurnCheckpointSummary.new instead')
  static TurnCheckpointSummary create() => TurnCheckpointSummary._();
  static $pb.GeneratedMessage $_createMessage() => TurnCheckpointSummary._();
  @$core.override
  TurnCheckpointSummary createEmptyInstance() => TurnCheckpointSummary._();
  @$core.pragma('dart2js:noInline')
  static TurnCheckpointSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TurnCheckpointSummary>(
          TurnCheckpointSummary.$_createMessage);
  static TurnCheckpointSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get turnId => $_getSZ(0);
  @$pb.TagNumber(1)
  set turnId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTurnId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTurnId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get turnSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set turnSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTurnSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearTurnSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get createdUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreatedUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreatedUnixMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get canRollbackConversation => $_getBF(3);
  @$pb.TagNumber(4)
  set canRollbackConversation($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCanRollbackConversation() => $_has(3);
  @$pb.TagNumber(4)
  void clearCanRollbackConversation() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get canRollbackFiles => $_getBF(4);
  @$pb.TagNumber(5)
  set canRollbackFiles($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCanRollbackFiles() => $_has(4);
  @$pb.TagNumber(5)
  void clearCanRollbackFiles() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get cumulativeFilesChanged => $_getIZ(5);
  @$pb.TagNumber(6)
  set cumulativeFilesChanged($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCumulativeFilesChanged() => $_has(5);
  @$pb.TagNumber(6)
  void clearCumulativeFilesChanged() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get cumulativeAdditions => $_getIZ(6);
  @$pb.TagNumber(7)
  set cumulativeAdditions($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCumulativeAdditions() => $_has(6);
  @$pb.TagNumber(7)
  void clearCumulativeAdditions() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get cumulativeDeletions => $_getIZ(7);
  @$pb.TagNumber(8)
  set cumulativeDeletions($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCumulativeDeletions() => $_has(7);
  @$pb.TagNumber(8)
  void clearCumulativeDeletions() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<CheckpointFileChange> get files => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get skippedLargeFiles => $_getList(9);
}

class ListTurnCheckpointsRequest extends $pb.GeneratedMessage {
  factory ListTurnCheckpointsRequest({
    $core.String? sessionId,
    $core.bool? includeFileList,
  }) {
    final result = ListTurnCheckpointsRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (includeFileList != null) result.includeFileList = includeFileList;
    return result;
  }

  ListTurnCheckpointsRequest._();

  factory ListTurnCheckpointsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTurnCheckpointsRequest()..mergeFromBuffer(data, registry);
  factory ListTurnCheckpointsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTurnCheckpointsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTurnCheckpointsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListTurnCheckpointsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOB(2, _omitFieldNames ? '' : 'includeFileList')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTurnCheckpointsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTurnCheckpointsRequest copyWith(
          void Function(ListTurnCheckpointsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListTurnCheckpointsRequest))
          as ListTurnCheckpointsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListTurnCheckpointsRequest() / ListTurnCheckpointsRequest.new instead')
  static ListTurnCheckpointsRequest create() => ListTurnCheckpointsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListTurnCheckpointsRequest._();
  @$core.override
  ListTurnCheckpointsRequest createEmptyInstance() =>
      ListTurnCheckpointsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListTurnCheckpointsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTurnCheckpointsRequest>(
          ListTurnCheckpointsRequest.$_createMessage);
  static ListTurnCheckpointsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeFileList => $_getBF(1);
  @$pb.TagNumber(2)
  set includeFileList($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeFileList() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeFileList() => $_clearField(2);
}

class ListTurnCheckpointsResponse extends $pb.GeneratedMessage {
  factory ListTurnCheckpointsResponse({
    $core.Iterable<TurnCheckpointSummary>? checkpoints,
    $core.bool? hasExternalUncommittedDrift,
    $core.Iterable<$core.String>? externalDriftFiles,
  }) {
    final result = ListTurnCheckpointsResponse._();
    if (checkpoints != null) result.checkpoints.addAll(checkpoints);
    if (hasExternalUncommittedDrift != null)
      result.hasExternalUncommittedDrift = hasExternalUncommittedDrift;
    if (externalDriftFiles != null)
      result.externalDriftFiles.addAll(externalDriftFiles);
    return result;
  }

  ListTurnCheckpointsResponse._();

  factory ListTurnCheckpointsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTurnCheckpointsResponse()..mergeFromBuffer(data, registry);
  factory ListTurnCheckpointsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTurnCheckpointsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTurnCheckpointsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListTurnCheckpointsResponse.$_createMessage)
    ..pPM<TurnCheckpointSummary>(1, _omitFieldNames ? '' : 'checkpoints',
        subBuilder: TurnCheckpointSummary.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'hasExternalUncommittedDrift')
    ..pPS(3, _omitFieldNames ? '' : 'externalDriftFiles')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTurnCheckpointsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTurnCheckpointsResponse copyWith(
          void Function(ListTurnCheckpointsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListTurnCheckpointsResponse))
          as ListTurnCheckpointsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListTurnCheckpointsResponse() / ListTurnCheckpointsResponse.new instead')
  static ListTurnCheckpointsResponse create() =>
      ListTurnCheckpointsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListTurnCheckpointsResponse._();
  @$core.override
  ListTurnCheckpointsResponse createEmptyInstance() =>
      ListTurnCheckpointsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListTurnCheckpointsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTurnCheckpointsResponse>(
          ListTurnCheckpointsResponse.$_createMessage);
  static ListTurnCheckpointsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TurnCheckpointSummary> get checkpoints => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get hasExternalUncommittedDrift => $_getBF(1);
  @$pb.TagNumber(2)
  set hasExternalUncommittedDrift($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHasExternalUncommittedDrift() => $_has(1);
  @$pb.TagNumber(2)
  void clearHasExternalUncommittedDrift() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get externalDriftFiles => $_getList(2);
}

class GetTurnCheckpointDiffRequest extends $pb.GeneratedMessage {
  factory GetTurnCheckpointDiffRequest({
    $core.String? sessionId,
    $core.String? turnId,
    $core.String? mountKey,
    $core.String? relativePath,
    $core.int? contextLines,
    $core.int? maxBytes,
  }) {
    final result = GetTurnCheckpointDiffRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (turnId != null) result.turnId = turnId;
    if (mountKey != null) result.mountKey = mountKey;
    if (relativePath != null) result.relativePath = relativePath;
    if (contextLines != null) result.contextLines = contextLines;
    if (maxBytes != null) result.maxBytes = maxBytes;
    return result;
  }

  GetTurnCheckpointDiffRequest._();

  factory GetTurnCheckpointDiffRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTurnCheckpointDiffRequest()..mergeFromBuffer(data, registry);
  factory GetTurnCheckpointDiffRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTurnCheckpointDiffRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTurnCheckpointDiffRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetTurnCheckpointDiffRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'turnId')
    ..aOS(3, _omitFieldNames ? '' : 'mountKey')
    ..aOS(4, _omitFieldNames ? '' : 'relativePath')
    ..aI(5, _omitFieldNames ? '' : 'contextLines',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'maxBytes', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTurnCheckpointDiffRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTurnCheckpointDiffRequest copyWith(
          void Function(GetTurnCheckpointDiffRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetTurnCheckpointDiffRequest))
          as GetTurnCheckpointDiffRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetTurnCheckpointDiffRequest() / GetTurnCheckpointDiffRequest.new instead')
  static GetTurnCheckpointDiffRequest create() =>
      GetTurnCheckpointDiffRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetTurnCheckpointDiffRequest._();
  @$core.override
  GetTurnCheckpointDiffRequest createEmptyInstance() =>
      GetTurnCheckpointDiffRequest._();
  @$core.pragma('dart2js:noInline')
  static GetTurnCheckpointDiffRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTurnCheckpointDiffRequest>(
          GetTurnCheckpointDiffRequest.$_createMessage);
  static GetTurnCheckpointDiffRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get turnId => $_getSZ(1);
  @$pb.TagNumber(2)
  set turnId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTurnId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTurnId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get mountKey => $_getSZ(2);
  @$pb.TagNumber(3)
  set mountKey($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMountKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearMountKey() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get relativePath => $_getSZ(3);
  @$pb.TagNumber(4)
  set relativePath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRelativePath() => $_has(3);
  @$pb.TagNumber(4)
  void clearRelativePath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get contextLines => $_getIZ(4);
  @$pb.TagNumber(5)
  set contextLines($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasContextLines() => $_has(4);
  @$pb.TagNumber(5)
  void clearContextLines() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get maxBytes => $_getIZ(5);
  @$pb.TagNumber(6)
  set maxBytes($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMaxBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearMaxBytes() => $_clearField(6);
}

class GetTurnCheckpointDiffResponse extends $pb.GeneratedMessage {
  factory GetTurnCheckpointDiffResponse({
    $core.String? unifiedDiff,
    $core.bool? truncated,
    $core.bool? isBinary,
    $core.String? oldContent,
    $core.String? newContent,
  }) {
    final result = GetTurnCheckpointDiffResponse._();
    if (unifiedDiff != null) result.unifiedDiff = unifiedDiff;
    if (truncated != null) result.truncated = truncated;
    if (isBinary != null) result.isBinary = isBinary;
    if (oldContent != null) result.oldContent = oldContent;
    if (newContent != null) result.newContent = newContent;
    return result;
  }

  GetTurnCheckpointDiffResponse._();

  factory GetTurnCheckpointDiffResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTurnCheckpointDiffResponse()..mergeFromBuffer(data, registry);
  factory GetTurnCheckpointDiffResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTurnCheckpointDiffResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTurnCheckpointDiffResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetTurnCheckpointDiffResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'unifiedDiff')
    ..aOB(2, _omitFieldNames ? '' : 'truncated')
    ..aOB(3, _omitFieldNames ? '' : 'isBinary')
    ..aOS(4, _omitFieldNames ? '' : 'oldContent')
    ..aOS(5, _omitFieldNames ? '' : 'newContent')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTurnCheckpointDiffResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTurnCheckpointDiffResponse copyWith(
          void Function(GetTurnCheckpointDiffResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetTurnCheckpointDiffResponse))
          as GetTurnCheckpointDiffResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetTurnCheckpointDiffResponse() / GetTurnCheckpointDiffResponse.new instead')
  static GetTurnCheckpointDiffResponse create() =>
      GetTurnCheckpointDiffResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetTurnCheckpointDiffResponse._();
  @$core.override
  GetTurnCheckpointDiffResponse createEmptyInstance() =>
      GetTurnCheckpointDiffResponse._();
  @$core.pragma('dart2js:noInline')
  static GetTurnCheckpointDiffResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTurnCheckpointDiffResponse>(
          GetTurnCheckpointDiffResponse.$_createMessage);
  static GetTurnCheckpointDiffResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unifiedDiff => $_getSZ(0);
  @$pb.TagNumber(1)
  set unifiedDiff($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnifiedDiff() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnifiedDiff() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get truncated => $_getBF(1);
  @$pb.TagNumber(2)
  set truncated($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTruncated() => $_has(1);
  @$pb.TagNumber(2)
  void clearTruncated() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isBinary => $_getBF(2);
  @$pb.TagNumber(3)
  set isBinary($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsBinary() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsBinary() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get oldContent => $_getSZ(3);
  @$pb.TagNumber(4)
  set oldContent($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOldContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearOldContent() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get newContent => $_getSZ(4);
  @$pb.TagNumber(5)
  set newContent($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNewContent() => $_has(4);
  @$pb.TagNumber(5)
  void clearNewContent() => $_clearField(5);
}

class ArchiveGitFileStat extends $pb.GeneratedMessage {
  factory ArchiveGitFileStat({
    $core.String? path,
    $core.String? oldPath,
    $core.String? status,
    $core.bool? staged,
    $core.int? additions,
    $core.int? deletions,
    $core.bool? isBinary,
  }) {
    final result = ArchiveGitFileStat._();
    if (path != null) result.path = path;
    if (oldPath != null) result.oldPath = oldPath;
    if (status != null) result.status = status;
    if (staged != null) result.staged = staged;
    if (additions != null) result.additions = additions;
    if (deletions != null) result.deletions = deletions;
    if (isBinary != null) result.isBinary = isBinary;
    return result;
  }

  ArchiveGitFileStat._();

  factory ArchiveGitFileStat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveGitFileStat()..mergeFromBuffer(data, registry);
  factory ArchiveGitFileStat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveGitFileStat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArchiveGitFileStat',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArchiveGitFileStat.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'oldPath')
    ..aOS(3, _omitFieldNames ? '' : 'status')
    ..aOB(4, _omitFieldNames ? '' : 'staged')
    ..aI(5, _omitFieldNames ? '' : 'additions', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'deletions', fieldType: $pb.PbFieldType.OU3)
    ..aOB(7, _omitFieldNames ? '' : 'isBinary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveGitFileStat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveGitFileStat copyWith(void Function(ArchiveGitFileStat) updates) =>
      super.copyWith((message) => updates(message as ArchiveGitFileStat))
          as ArchiveGitFileStat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArchiveGitFileStat() / ArchiveGitFileStat.new instead')
  static ArchiveGitFileStat create() => ArchiveGitFileStat._();
  static $pb.GeneratedMessage $_createMessage() => ArchiveGitFileStat._();
  @$core.override
  ArchiveGitFileStat createEmptyInstance() => ArchiveGitFileStat._();
  @$core.pragma('dart2js:noInline')
  static ArchiveGitFileStat getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArchiveGitFileStat>(
          ArchiveGitFileStat.$_createMessage);
  static ArchiveGitFileStat? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get oldPath => $_getSZ(1);
  @$pb.TagNumber(2)
  set oldPath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOldPath() => $_has(1);
  @$pb.TagNumber(2)
  void clearOldPath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get status => $_getSZ(2);
  @$pb.TagNumber(3)
  set status($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStatus() => $_has(2);
  @$pb.TagNumber(3)
  void clearStatus() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get staged => $_getBF(3);
  @$pb.TagNumber(4)
  set staged($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStaged() => $_has(3);
  @$pb.TagNumber(4)
  void clearStaged() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get additions => $_getIZ(4);
  @$pb.TagNumber(5)
  set additions($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAdditions() => $_has(4);
  @$pb.TagNumber(5)
  void clearAdditions() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get deletions => $_getIZ(5);
  @$pb.TagNumber(6)
  set deletions($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDeletions() => $_has(5);
  @$pb.TagNumber(6)
  void clearDeletions() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isBinary => $_getBF(6);
  @$pb.TagNumber(7)
  set isBinary($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsBinary() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsBinary() => $_clearField(7);
}

class ArchiveGitMountSnapshot extends $pb.GeneratedMessage {
  factory ArchiveGitMountSnapshot({
    $core.String? mountKey,
    $core.String? repoId,
    $core.String? mountAlias,
    $core.String? originRootPath,
    $core.String? capturedTargetPath,
    $core.bool? isWorktree,
    $core.String? mainBranch,
    $core.String? mainHeadCommit,
    $core.String? mergeBaseCommit,
    $core.String? worktreeBranch,
    $core.String? headCommit,
    $core.String? headCommitSubject,
    $core.int? aheadCount,
    $core.int? behindCount,
    $core.bool? wasDirty,
    $core.String? pinnedHeadRef,
    $core.String? pinnedWorktreeRef,
    $core.bool? hasCommittedPatch,
    $core.bool? hasUncommittedPatch,
    $fixnum.Int64? patchBundleBytes,
    $core.Iterable<ArchiveGitFileStat>? changedFiles,
    $core.Iterable<$core.String>? skippedLargeFiles,
    ArchiveWorktreeState? currentWorktreeState,
    $fixnum.Int64? snapshotExpiresUnixMs,
    $fixnum.Int64? snapshotPurgedUnixMs,
    $core.String? snapshotSkipReason,
  }) {
    final result = ArchiveGitMountSnapshot._();
    if (mountKey != null) result.mountKey = mountKey;
    if (repoId != null) result.repoId = repoId;
    if (mountAlias != null) result.mountAlias = mountAlias;
    if (originRootPath != null) result.originRootPath = originRootPath;
    if (capturedTargetPath != null)
      result.capturedTargetPath = capturedTargetPath;
    if (isWorktree != null) result.isWorktree = isWorktree;
    if (mainBranch != null) result.mainBranch = mainBranch;
    if (mainHeadCommit != null) result.mainHeadCommit = mainHeadCommit;
    if (mergeBaseCommit != null) result.mergeBaseCommit = mergeBaseCommit;
    if (worktreeBranch != null) result.worktreeBranch = worktreeBranch;
    if (headCommit != null) result.headCommit = headCommit;
    if (headCommitSubject != null) result.headCommitSubject = headCommitSubject;
    if (aheadCount != null) result.aheadCount = aheadCount;
    if (behindCount != null) result.behindCount = behindCount;
    if (wasDirty != null) result.wasDirty = wasDirty;
    if (pinnedHeadRef != null) result.pinnedHeadRef = pinnedHeadRef;
    if (pinnedWorktreeRef != null) result.pinnedWorktreeRef = pinnedWorktreeRef;
    if (hasCommittedPatch != null) result.hasCommittedPatch = hasCommittedPatch;
    if (hasUncommittedPatch != null)
      result.hasUncommittedPatch = hasUncommittedPatch;
    if (patchBundleBytes != null) result.patchBundleBytes = patchBundleBytes;
    if (changedFiles != null) result.changedFiles.addAll(changedFiles);
    if (skippedLargeFiles != null)
      result.skippedLargeFiles.addAll(skippedLargeFiles);
    if (currentWorktreeState != null)
      result.currentWorktreeState = currentWorktreeState;
    if (snapshotExpiresUnixMs != null)
      result.snapshotExpiresUnixMs = snapshotExpiresUnixMs;
    if (snapshotPurgedUnixMs != null)
      result.snapshotPurgedUnixMs = snapshotPurgedUnixMs;
    if (snapshotSkipReason != null)
      result.snapshotSkipReason = snapshotSkipReason;
    return result;
  }

  ArchiveGitMountSnapshot._();

  factory ArchiveGitMountSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveGitMountSnapshot()..mergeFromBuffer(data, registry);
  factory ArchiveGitMountSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveGitMountSnapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArchiveGitMountSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArchiveGitMountSnapshot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'mountKey')
    ..aOS(2, _omitFieldNames ? '' : 'repoId')
    ..aOS(3, _omitFieldNames ? '' : 'mountAlias')
    ..aOS(4, _omitFieldNames ? '' : 'originRootPath')
    ..aOS(5, _omitFieldNames ? '' : 'capturedTargetPath')
    ..aOB(6, _omitFieldNames ? '' : 'isWorktree')
    ..aOS(7, _omitFieldNames ? '' : 'mainBranch')
    ..aOS(8, _omitFieldNames ? '' : 'mainHeadCommit')
    ..aOS(9, _omitFieldNames ? '' : 'mergeBaseCommit')
    ..aOS(10, _omitFieldNames ? '' : 'worktreeBranch')
    ..aOS(11, _omitFieldNames ? '' : 'headCommit')
    ..aOS(12, _omitFieldNames ? '' : 'headCommitSubject')
    ..aI(13, _omitFieldNames ? '' : 'aheadCount')
    ..aI(14, _omitFieldNames ? '' : 'behindCount')
    ..aOB(15, _omitFieldNames ? '' : 'wasDirty')
    ..aOS(16, _omitFieldNames ? '' : 'pinnedHeadRef')
    ..aOS(17, _omitFieldNames ? '' : 'pinnedWorktreeRef')
    ..aOB(18, _omitFieldNames ? '' : 'hasCommittedPatch')
    ..aOB(19, _omitFieldNames ? '' : 'hasUncommittedPatch')
    ..a<$fixnum.Int64>(
        20, _omitFieldNames ? '' : 'patchBundleBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPM<ArchiveGitFileStat>(21, _omitFieldNames ? '' : 'changedFiles',
        subBuilder: ArchiveGitFileStat.$_createMessage)
    ..pPS(22, _omitFieldNames ? '' : 'skippedLargeFiles')
    ..aE<ArchiveWorktreeState>(
        23, _omitFieldNames ? '' : 'currentWorktreeState',
        enumValues: ArchiveWorktreeState.values)
    ..aInt64(24, _omitFieldNames ? '' : 'snapshotExpiresUnixMs')
    ..aInt64(25, _omitFieldNames ? '' : 'snapshotPurgedUnixMs')
    ..aOS(26, _omitFieldNames ? '' : 'snapshotSkipReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveGitMountSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveGitMountSnapshot copyWith(
          void Function(ArchiveGitMountSnapshot) updates) =>
      super.copyWith((message) => updates(message as ArchiveGitMountSnapshot))
          as ArchiveGitMountSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArchiveGitMountSnapshot() / ArchiveGitMountSnapshot.new instead')
  static ArchiveGitMountSnapshot create() => ArchiveGitMountSnapshot._();
  static $pb.GeneratedMessage $_createMessage() => ArchiveGitMountSnapshot._();
  @$core.override
  ArchiveGitMountSnapshot createEmptyInstance() => ArchiveGitMountSnapshot._();
  @$core.pragma('dart2js:noInline')
  static ArchiveGitMountSnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArchiveGitMountSnapshot>(
          ArchiveGitMountSnapshot.$_createMessage);
  static ArchiveGitMountSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mountKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set mountKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMountKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMountKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get repoId => $_getSZ(1);
  @$pb.TagNumber(2)
  set repoId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRepoId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRepoId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get mountAlias => $_getSZ(2);
  @$pb.TagNumber(3)
  set mountAlias($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMountAlias() => $_has(2);
  @$pb.TagNumber(3)
  void clearMountAlias() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get originRootPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set originRootPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOriginRootPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearOriginRootPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get capturedTargetPath => $_getSZ(4);
  @$pb.TagNumber(5)
  set capturedTargetPath($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCapturedTargetPath() => $_has(4);
  @$pb.TagNumber(5)
  void clearCapturedTargetPath() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isWorktree => $_getBF(5);
  @$pb.TagNumber(6)
  set isWorktree($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsWorktree() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsWorktree() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get mainBranch => $_getSZ(6);
  @$pb.TagNumber(7)
  set mainBranch($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMainBranch() => $_has(6);
  @$pb.TagNumber(7)
  void clearMainBranch() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get mainHeadCommit => $_getSZ(7);
  @$pb.TagNumber(8)
  set mainHeadCommit($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasMainHeadCommit() => $_has(7);
  @$pb.TagNumber(8)
  void clearMainHeadCommit() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get mergeBaseCommit => $_getSZ(8);
  @$pb.TagNumber(9)
  set mergeBaseCommit($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMergeBaseCommit() => $_has(8);
  @$pb.TagNumber(9)
  void clearMergeBaseCommit() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get worktreeBranch => $_getSZ(9);
  @$pb.TagNumber(10)
  set worktreeBranch($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasWorktreeBranch() => $_has(9);
  @$pb.TagNumber(10)
  void clearWorktreeBranch() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get headCommit => $_getSZ(10);
  @$pb.TagNumber(11)
  set headCommit($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasHeadCommit() => $_has(10);
  @$pb.TagNumber(11)
  void clearHeadCommit() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get headCommitSubject => $_getSZ(11);
  @$pb.TagNumber(12)
  set headCommitSubject($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasHeadCommitSubject() => $_has(11);
  @$pb.TagNumber(12)
  void clearHeadCommitSubject() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get aheadCount => $_getIZ(12);
  @$pb.TagNumber(13)
  set aheadCount($core.int value) => $_setSignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasAheadCount() => $_has(12);
  @$pb.TagNumber(13)
  void clearAheadCount() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get behindCount => $_getIZ(13);
  @$pb.TagNumber(14)
  set behindCount($core.int value) => $_setSignedInt32(13, value);
  @$pb.TagNumber(14)
  $core.bool hasBehindCount() => $_has(13);
  @$pb.TagNumber(14)
  void clearBehindCount() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get wasDirty => $_getBF(14);
  @$pb.TagNumber(15)
  set wasDirty($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasWasDirty() => $_has(14);
  @$pb.TagNumber(15)
  void clearWasDirty() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get pinnedHeadRef => $_getSZ(15);
  @$pb.TagNumber(16)
  set pinnedHeadRef($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasPinnedHeadRef() => $_has(15);
  @$pb.TagNumber(16)
  void clearPinnedHeadRef() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get pinnedWorktreeRef => $_getSZ(16);
  @$pb.TagNumber(17)
  set pinnedWorktreeRef($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasPinnedWorktreeRef() => $_has(16);
  @$pb.TagNumber(17)
  void clearPinnedWorktreeRef() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.bool get hasCommittedPatch => $_getBF(17);
  @$pb.TagNumber(18)
  set hasCommittedPatch($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(18)
  $core.bool hasHasCommittedPatch() => $_has(17);
  @$pb.TagNumber(18)
  void clearHasCommittedPatch() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.bool get hasUncommittedPatch => $_getBF(18);
  @$pb.TagNumber(19)
  set hasUncommittedPatch($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasHasUncommittedPatch() => $_has(18);
  @$pb.TagNumber(19)
  void clearHasUncommittedPatch() => $_clearField(19);

  @$pb.TagNumber(20)
  $fixnum.Int64 get patchBundleBytes => $_getI64(19);
  @$pb.TagNumber(20)
  set patchBundleBytes($fixnum.Int64 value) => $_setInt64(19, value);
  @$pb.TagNumber(20)
  $core.bool hasPatchBundleBytes() => $_has(19);
  @$pb.TagNumber(20)
  void clearPatchBundleBytes() => $_clearField(20);

  @$pb.TagNumber(21)
  $pb.PbList<ArchiveGitFileStat> get changedFiles => $_getList(20);

  @$pb.TagNumber(22)
  $pb.PbList<$core.String> get skippedLargeFiles => $_getList(21);

  @$pb.TagNumber(23)
  ArchiveWorktreeState get currentWorktreeState => $_getN(22);
  @$pb.TagNumber(23)
  set currentWorktreeState(ArchiveWorktreeState value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasCurrentWorktreeState() => $_has(22);
  @$pb.TagNumber(23)
  void clearCurrentWorktreeState() => $_clearField(23);

  @$pb.TagNumber(24)
  $fixnum.Int64 get snapshotExpiresUnixMs => $_getI64(23);
  @$pb.TagNumber(24)
  set snapshotExpiresUnixMs($fixnum.Int64 value) => $_setInt64(23, value);
  @$pb.TagNumber(24)
  $core.bool hasSnapshotExpiresUnixMs() => $_has(23);
  @$pb.TagNumber(24)
  void clearSnapshotExpiresUnixMs() => $_clearField(24);

  @$pb.TagNumber(25)
  $fixnum.Int64 get snapshotPurgedUnixMs => $_getI64(24);
  @$pb.TagNumber(25)
  set snapshotPurgedUnixMs($fixnum.Int64 value) => $_setInt64(24, value);
  @$pb.TagNumber(25)
  $core.bool hasSnapshotPurgedUnixMs() => $_has(24);
  @$pb.TagNumber(25)
  void clearSnapshotPurgedUnixMs() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.String get snapshotSkipReason => $_getSZ(25);
  @$pb.TagNumber(26)
  set snapshotSkipReason($core.String value) => $_setString(25, value);
  @$pb.TagNumber(26)
  $core.bool hasSnapshotSkipReason() => $_has(25);
  @$pb.TagNumber(26)
  void clearSnapshotSkipReason() => $_clearField(26);
}

class PreviewArchiveSessionRequest extends $pb.GeneratedMessage {
  factory PreviewArchiveSessionRequest({
    $core.Iterable<$core.String>? sessionIds,
  }) {
    final result = PreviewArchiveSessionRequest._();
    if (sessionIds != null) result.sessionIds.addAll(sessionIds);
    return result;
  }

  PreviewArchiveSessionRequest._();

  factory PreviewArchiveSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewArchiveSessionRequest()..mergeFromBuffer(data, registry);
  factory PreviewArchiveSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewArchiveSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PreviewArchiveSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PreviewArchiveSessionRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'sessionIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewArchiveSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewArchiveSessionRequest copyWith(
          void Function(PreviewArchiveSessionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as PreviewArchiveSessionRequest))
          as PreviewArchiveSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PreviewArchiveSessionRequest() / PreviewArchiveSessionRequest.new instead')
  static PreviewArchiveSessionRequest create() =>
      PreviewArchiveSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      PreviewArchiveSessionRequest._();
  @$core.override
  PreviewArchiveSessionRequest createEmptyInstance() =>
      PreviewArchiveSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static PreviewArchiveSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PreviewArchiveSessionRequest>(
          PreviewArchiveSessionRequest.$_createMessage);
  static PreviewArchiveSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get sessionIds => $_getList(0);
}

class ArchiveMainRepoNotice extends $pb.GeneratedMessage {
  factory ArchiveMainRepoNotice({
    $core.String? mountKey,
    $core.String? repoId,
    $core.String? mountAlias,
    $core.String? originRootPath,
    $core.String? currentBranch,
    $core.bool? isDirty,
    $core.int? changedFileCount,
    $core.int? untrackedFileCount,
    $core.bool? statusUnavailable,
  }) {
    final result = ArchiveMainRepoNotice._();
    if (mountKey != null) result.mountKey = mountKey;
    if (repoId != null) result.repoId = repoId;
    if (mountAlias != null) result.mountAlias = mountAlias;
    if (originRootPath != null) result.originRootPath = originRootPath;
    if (currentBranch != null) result.currentBranch = currentBranch;
    if (isDirty != null) result.isDirty = isDirty;
    if (changedFileCount != null) result.changedFileCount = changedFileCount;
    if (untrackedFileCount != null)
      result.untrackedFileCount = untrackedFileCount;
    if (statusUnavailable != null) result.statusUnavailable = statusUnavailable;
    return result;
  }

  ArchiveMainRepoNotice._();

  factory ArchiveMainRepoNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveMainRepoNotice()..mergeFromBuffer(data, registry);
  factory ArchiveMainRepoNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveMainRepoNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArchiveMainRepoNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArchiveMainRepoNotice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'mountKey')
    ..aOS(2, _omitFieldNames ? '' : 'repoId')
    ..aOS(3, _omitFieldNames ? '' : 'mountAlias')
    ..aOS(4, _omitFieldNames ? '' : 'originRootPath')
    ..aOS(5, _omitFieldNames ? '' : 'currentBranch')
    ..aOB(6, _omitFieldNames ? '' : 'isDirty')
    ..aI(7, _omitFieldNames ? '' : 'changedFileCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'untrackedFileCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(9, _omitFieldNames ? '' : 'statusUnavailable')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveMainRepoNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveMainRepoNotice copyWith(
          void Function(ArchiveMainRepoNotice) updates) =>
      super.copyWith((message) => updates(message as ArchiveMainRepoNotice))
          as ArchiveMainRepoNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArchiveMainRepoNotice() / ArchiveMainRepoNotice.new instead')
  static ArchiveMainRepoNotice create() => ArchiveMainRepoNotice._();
  static $pb.GeneratedMessage $_createMessage() => ArchiveMainRepoNotice._();
  @$core.override
  ArchiveMainRepoNotice createEmptyInstance() => ArchiveMainRepoNotice._();
  @$core.pragma('dart2js:noInline')
  static ArchiveMainRepoNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArchiveMainRepoNotice>(
          ArchiveMainRepoNotice.$_createMessage);
  static ArchiveMainRepoNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mountKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set mountKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMountKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMountKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get repoId => $_getSZ(1);
  @$pb.TagNumber(2)
  set repoId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRepoId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRepoId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get mountAlias => $_getSZ(2);
  @$pb.TagNumber(3)
  set mountAlias($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMountAlias() => $_has(2);
  @$pb.TagNumber(3)
  void clearMountAlias() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get originRootPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set originRootPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOriginRootPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearOriginRootPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get currentBranch => $_getSZ(4);
  @$pb.TagNumber(5)
  set currentBranch($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCurrentBranch() => $_has(4);
  @$pb.TagNumber(5)
  void clearCurrentBranch() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isDirty => $_getBF(5);
  @$pb.TagNumber(6)
  set isDirty($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsDirty() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsDirty() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get changedFileCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set changedFileCount($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasChangedFileCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearChangedFileCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get untrackedFileCount => $_getIZ(7);
  @$pb.TagNumber(8)
  set untrackedFileCount($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasUntrackedFileCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearUntrackedFileCount() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get statusUnavailable => $_getBF(8);
  @$pb.TagNumber(9)
  set statusUnavailable($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStatusUnavailable() => $_has(8);
  @$pb.TagNumber(9)
  void clearStatusUnavailable() => $_clearField(9);
}

class ArchiveWorktreePreview extends $pb.GeneratedMessage {
  factory ArchiveWorktreePreview({
    $core.String? mountKey,
    $core.String? repoId,
    $core.String? mountAlias,
    $core.String? originRootPath,
    $core.String? worktreePath,
    $core.String? worktreeBranch,
    $core.String? mainBranch,
    $core.int? aheadCount,
    $core.int? behindCount,
    $core.bool? isDirty,
    $core.int? changedFileCount,
    $core.int? untrackedFileCount,
    $core.bool? isShared,
    $core.bool? dirMissing,
    $core.bool? canSnapshot,
    $core.bool? canForceRemove,
    ArchiveRiskLevel? riskLevel,
    $core.String? riskReasonCode,
    $core.String? riskDetail,
    $core.Iterable<$core.String>? skippedEntries,
    ArchiveWorktreeAction? recommendedAction,
  }) {
    final result = ArchiveWorktreePreview._();
    if (mountKey != null) result.mountKey = mountKey;
    if (repoId != null) result.repoId = repoId;
    if (mountAlias != null) result.mountAlias = mountAlias;
    if (originRootPath != null) result.originRootPath = originRootPath;
    if (worktreePath != null) result.worktreePath = worktreePath;
    if (worktreeBranch != null) result.worktreeBranch = worktreeBranch;
    if (mainBranch != null) result.mainBranch = mainBranch;
    if (aheadCount != null) result.aheadCount = aheadCount;
    if (behindCount != null) result.behindCount = behindCount;
    if (isDirty != null) result.isDirty = isDirty;
    if (changedFileCount != null) result.changedFileCount = changedFileCount;
    if (untrackedFileCount != null)
      result.untrackedFileCount = untrackedFileCount;
    if (isShared != null) result.isShared = isShared;
    if (dirMissing != null) result.dirMissing = dirMissing;
    if (canSnapshot != null) result.canSnapshot = canSnapshot;
    if (canForceRemove != null) result.canForceRemove = canForceRemove;
    if (riskLevel != null) result.riskLevel = riskLevel;
    if (riskReasonCode != null) result.riskReasonCode = riskReasonCode;
    if (riskDetail != null) result.riskDetail = riskDetail;
    if (skippedEntries != null) result.skippedEntries.addAll(skippedEntries);
    if (recommendedAction != null) result.recommendedAction = recommendedAction;
    return result;
  }

  ArchiveWorktreePreview._();

  factory ArchiveWorktreePreview.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveWorktreePreview()..mergeFromBuffer(data, registry);
  factory ArchiveWorktreePreview.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveWorktreePreview()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArchiveWorktreePreview',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArchiveWorktreePreview.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'mountKey')
    ..aOS(2, _omitFieldNames ? '' : 'repoId')
    ..aOS(3, _omitFieldNames ? '' : 'mountAlias')
    ..aOS(4, _omitFieldNames ? '' : 'originRootPath')
    ..aOS(5, _omitFieldNames ? '' : 'worktreePath')
    ..aOS(6, _omitFieldNames ? '' : 'worktreeBranch')
    ..aOS(7, _omitFieldNames ? '' : 'mainBranch')
    ..aI(8, _omitFieldNames ? '' : 'aheadCount')
    ..aI(9, _omitFieldNames ? '' : 'behindCount')
    ..aOB(10, _omitFieldNames ? '' : 'isDirty')
    ..aI(11, _omitFieldNames ? '' : 'changedFileCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(12, _omitFieldNames ? '' : 'untrackedFileCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(13, _omitFieldNames ? '' : 'isShared')
    ..aOB(14, _omitFieldNames ? '' : 'dirMissing')
    ..aOB(15, _omitFieldNames ? '' : 'canSnapshot')
    ..aOB(16, _omitFieldNames ? '' : 'canForceRemove')
    ..aE<ArchiveRiskLevel>(17, _omitFieldNames ? '' : 'riskLevel',
        enumValues: ArchiveRiskLevel.values)
    ..aOS(18, _omitFieldNames ? '' : 'riskReasonCode')
    ..aOS(19, _omitFieldNames ? '' : 'riskDetail')
    ..pPS(20, _omitFieldNames ? '' : 'skippedEntries')
    ..aE<ArchiveWorktreeAction>(21, _omitFieldNames ? '' : 'recommendedAction',
        enumValues: ArchiveWorktreeAction.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveWorktreePreview clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveWorktreePreview copyWith(
          void Function(ArchiveWorktreePreview) updates) =>
      super.copyWith((message) => updates(message as ArchiveWorktreePreview))
          as ArchiveWorktreePreview;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArchiveWorktreePreview() / ArchiveWorktreePreview.new instead')
  static ArchiveWorktreePreview create() => ArchiveWorktreePreview._();
  static $pb.GeneratedMessage $_createMessage() => ArchiveWorktreePreview._();
  @$core.override
  ArchiveWorktreePreview createEmptyInstance() => ArchiveWorktreePreview._();
  @$core.pragma('dart2js:noInline')
  static ArchiveWorktreePreview getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArchiveWorktreePreview>(
          ArchiveWorktreePreview.$_createMessage);
  static ArchiveWorktreePreview? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mountKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set mountKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMountKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMountKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get repoId => $_getSZ(1);
  @$pb.TagNumber(2)
  set repoId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRepoId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRepoId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get mountAlias => $_getSZ(2);
  @$pb.TagNumber(3)
  set mountAlias($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMountAlias() => $_has(2);
  @$pb.TagNumber(3)
  void clearMountAlias() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get originRootPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set originRootPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOriginRootPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearOriginRootPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get worktreePath => $_getSZ(4);
  @$pb.TagNumber(5)
  set worktreePath($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWorktreePath() => $_has(4);
  @$pb.TagNumber(5)
  void clearWorktreePath() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get worktreeBranch => $_getSZ(5);
  @$pb.TagNumber(6)
  set worktreeBranch($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasWorktreeBranch() => $_has(5);
  @$pb.TagNumber(6)
  void clearWorktreeBranch() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get mainBranch => $_getSZ(6);
  @$pb.TagNumber(7)
  set mainBranch($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMainBranch() => $_has(6);
  @$pb.TagNumber(7)
  void clearMainBranch() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get aheadCount => $_getIZ(7);
  @$pb.TagNumber(8)
  set aheadCount($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAheadCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearAheadCount() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get behindCount => $_getIZ(8);
  @$pb.TagNumber(9)
  set behindCount($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasBehindCount() => $_has(8);
  @$pb.TagNumber(9)
  void clearBehindCount() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get isDirty => $_getBF(9);
  @$pb.TagNumber(10)
  set isDirty($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasIsDirty() => $_has(9);
  @$pb.TagNumber(10)
  void clearIsDirty() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get changedFileCount => $_getIZ(10);
  @$pb.TagNumber(11)
  set changedFileCount($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasChangedFileCount() => $_has(10);
  @$pb.TagNumber(11)
  void clearChangedFileCount() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get untrackedFileCount => $_getIZ(11);
  @$pb.TagNumber(12)
  set untrackedFileCount($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasUntrackedFileCount() => $_has(11);
  @$pb.TagNumber(12)
  void clearUntrackedFileCount() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get isShared => $_getBF(12);
  @$pb.TagNumber(13)
  set isShared($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasIsShared() => $_has(12);
  @$pb.TagNumber(13)
  void clearIsShared() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get dirMissing => $_getBF(13);
  @$pb.TagNumber(14)
  set dirMissing($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasDirMissing() => $_has(13);
  @$pb.TagNumber(14)
  void clearDirMissing() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get canSnapshot => $_getBF(14);
  @$pb.TagNumber(15)
  set canSnapshot($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasCanSnapshot() => $_has(14);
  @$pb.TagNumber(15)
  void clearCanSnapshot() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get canForceRemove => $_getBF(15);
  @$pb.TagNumber(16)
  set canForceRemove($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasCanForceRemove() => $_has(15);
  @$pb.TagNumber(16)
  void clearCanForceRemove() => $_clearField(16);

  @$pb.TagNumber(17)
  ArchiveRiskLevel get riskLevel => $_getN(16);
  @$pb.TagNumber(17)
  set riskLevel(ArchiveRiskLevel value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasRiskLevel() => $_has(16);
  @$pb.TagNumber(17)
  void clearRiskLevel() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get riskReasonCode => $_getSZ(17);
  @$pb.TagNumber(18)
  set riskReasonCode($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasRiskReasonCode() => $_has(17);
  @$pb.TagNumber(18)
  void clearRiskReasonCode() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get riskDetail => $_getSZ(18);
  @$pb.TagNumber(19)
  set riskDetail($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasRiskDetail() => $_has(18);
  @$pb.TagNumber(19)
  void clearRiskDetail() => $_clearField(19);

  @$pb.TagNumber(20)
  $pb.PbList<$core.String> get skippedEntries => $_getList(19);

  @$pb.TagNumber(21)
  ArchiveWorktreeAction get recommendedAction => $_getN(20);
  @$pb.TagNumber(21)
  set recommendedAction(ArchiveWorktreeAction value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasRecommendedAction() => $_has(20);
  @$pb.TagNumber(21)
  void clearRecommendedAction() => $_clearField(21);
}

class ArchiveSessionPreviewItem extends $pb.GeneratedMessage {
  factory ArchiveSessionPreviewItem({
    $core.String? sessionId,
    $core.String? title,
    $core.bool? pinned,
    $core.bool? alreadyArchived,
    ArchiveRiskLevel? highestRisk,
    $core.bool? isRunning,
    $core.int? activeSubsessionCount,
    $core.int? pendingApprovalCount,
    $core.int? pendingDeliveryCount,
    $core.int? sessionBackgroundTaskCount,
    $core.int? totalSubsessionCount,
    $core.bool? hasBrowserSession,
    $core.Iterable<ArchiveMainRepoNotice>? mainRepos,
    $core.Iterable<ArchiveWorktreePreview>? worktrees,
  }) {
    final result = ArchiveSessionPreviewItem._();
    if (sessionId != null) result.sessionId = sessionId;
    if (title != null) result.title = title;
    if (pinned != null) result.pinned = pinned;
    if (alreadyArchived != null) result.alreadyArchived = alreadyArchived;
    if (highestRisk != null) result.highestRisk = highestRisk;
    if (isRunning != null) result.isRunning = isRunning;
    if (activeSubsessionCount != null)
      result.activeSubsessionCount = activeSubsessionCount;
    if (pendingApprovalCount != null)
      result.pendingApprovalCount = pendingApprovalCount;
    if (pendingDeliveryCount != null)
      result.pendingDeliveryCount = pendingDeliveryCount;
    if (sessionBackgroundTaskCount != null)
      result.sessionBackgroundTaskCount = sessionBackgroundTaskCount;
    if (totalSubsessionCount != null)
      result.totalSubsessionCount = totalSubsessionCount;
    if (hasBrowserSession != null) result.hasBrowserSession = hasBrowserSession;
    if (mainRepos != null) result.mainRepos.addAll(mainRepos);
    if (worktrees != null) result.worktrees.addAll(worktrees);
    return result;
  }

  ArchiveSessionPreviewItem._();

  factory ArchiveSessionPreviewItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveSessionPreviewItem()..mergeFromBuffer(data, registry);
  factory ArchiveSessionPreviewItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveSessionPreviewItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArchiveSessionPreviewItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArchiveSessionPreviewItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOB(3, _omitFieldNames ? '' : 'pinned')
    ..aOB(4, _omitFieldNames ? '' : 'alreadyArchived')
    ..aE<ArchiveRiskLevel>(5, _omitFieldNames ? '' : 'highestRisk',
        enumValues: ArchiveRiskLevel.values)
    ..aOB(6, _omitFieldNames ? '' : 'isRunning')
    ..aI(7, _omitFieldNames ? '' : 'activeSubsessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'pendingApprovalCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(9, _omitFieldNames ? '' : 'pendingDeliveryCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(10, _omitFieldNames ? '' : 'sessionBackgroundTaskCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(11, _omitFieldNames ? '' : 'totalSubsessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(12, _omitFieldNames ? '' : 'hasBrowserSession')
    ..pPM<ArchiveMainRepoNotice>(13, _omitFieldNames ? '' : 'mainRepos',
        subBuilder: ArchiveMainRepoNotice.$_createMessage)
    ..pPM<ArchiveWorktreePreview>(14, _omitFieldNames ? '' : 'worktrees',
        subBuilder: ArchiveWorktreePreview.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveSessionPreviewItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveSessionPreviewItem copyWith(
          void Function(ArchiveSessionPreviewItem) updates) =>
      super.copyWith((message) => updates(message as ArchiveSessionPreviewItem))
          as ArchiveSessionPreviewItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArchiveSessionPreviewItem() / ArchiveSessionPreviewItem.new instead')
  static ArchiveSessionPreviewItem create() => ArchiveSessionPreviewItem._();
  static $pb.GeneratedMessage $_createMessage() =>
      ArchiveSessionPreviewItem._();
  @$core.override
  ArchiveSessionPreviewItem createEmptyInstance() =>
      ArchiveSessionPreviewItem._();
  @$core.pragma('dart2js:noInline')
  static ArchiveSessionPreviewItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArchiveSessionPreviewItem>(
          ArchiveSessionPreviewItem.$_createMessage);
  static ArchiveSessionPreviewItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get pinned => $_getBF(2);
  @$pb.TagNumber(3)
  set pinned($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPinned() => $_has(2);
  @$pb.TagNumber(3)
  void clearPinned() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get alreadyArchived => $_getBF(3);
  @$pb.TagNumber(4)
  set alreadyArchived($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAlreadyArchived() => $_has(3);
  @$pb.TagNumber(4)
  void clearAlreadyArchived() => $_clearField(4);

  @$pb.TagNumber(5)
  ArchiveRiskLevel get highestRisk => $_getN(4);
  @$pb.TagNumber(5)
  set highestRisk(ArchiveRiskLevel value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasHighestRisk() => $_has(4);
  @$pb.TagNumber(5)
  void clearHighestRisk() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isRunning => $_getBF(5);
  @$pb.TagNumber(6)
  set isRunning($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsRunning() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsRunning() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get activeSubsessionCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set activeSubsessionCount($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasActiveSubsessionCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearActiveSubsessionCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get pendingApprovalCount => $_getIZ(7);
  @$pb.TagNumber(8)
  set pendingApprovalCount($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPendingApprovalCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearPendingApprovalCount() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get pendingDeliveryCount => $_getIZ(8);
  @$pb.TagNumber(9)
  set pendingDeliveryCount($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPendingDeliveryCount() => $_has(8);
  @$pb.TagNumber(9)
  void clearPendingDeliveryCount() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get sessionBackgroundTaskCount => $_getIZ(9);
  @$pb.TagNumber(10)
  set sessionBackgroundTaskCount($core.int value) =>
      $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSessionBackgroundTaskCount() => $_has(9);
  @$pb.TagNumber(10)
  void clearSessionBackgroundTaskCount() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get totalSubsessionCount => $_getIZ(10);
  @$pb.TagNumber(11)
  set totalSubsessionCount($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasTotalSubsessionCount() => $_has(10);
  @$pb.TagNumber(11)
  void clearTotalSubsessionCount() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get hasBrowserSession => $_getBF(11);
  @$pb.TagNumber(12)
  set hasBrowserSession($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasHasBrowserSession() => $_has(11);
  @$pb.TagNumber(12)
  void clearHasBrowserSession() => $_clearField(12);

  @$pb.TagNumber(13)
  $pb.PbList<ArchiveMainRepoNotice> get mainRepos => $_getList(12);

  @$pb.TagNumber(14)
  $pb.PbList<ArchiveWorktreePreview> get worktrees => $_getList(13);
}

class PreviewArchiveSessionResponse extends $pb.GeneratedMessage {
  factory PreviewArchiveSessionResponse({
    $core.Iterable<ArchiveSessionPreviewItem>? items,
    $core.int? snapshotRetentionDays,
  }) {
    final result = PreviewArchiveSessionResponse._();
    if (items != null) result.items.addAll(items);
    if (snapshotRetentionDays != null)
      result.snapshotRetentionDays = snapshotRetentionDays;
    return result;
  }

  PreviewArchiveSessionResponse._();

  factory PreviewArchiveSessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewArchiveSessionResponse()..mergeFromBuffer(data, registry);
  factory PreviewArchiveSessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewArchiveSessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PreviewArchiveSessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PreviewArchiveSessionResponse.$_createMessage)
    ..pPM<ArchiveSessionPreviewItem>(1, _omitFieldNames ? '' : 'items',
        subBuilder: ArchiveSessionPreviewItem.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'snapshotRetentionDays',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewArchiveSessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewArchiveSessionResponse copyWith(
          void Function(PreviewArchiveSessionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as PreviewArchiveSessionResponse))
          as PreviewArchiveSessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PreviewArchiveSessionResponse() / PreviewArchiveSessionResponse.new instead')
  static PreviewArchiveSessionResponse create() =>
      PreviewArchiveSessionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      PreviewArchiveSessionResponse._();
  @$core.override
  PreviewArchiveSessionResponse createEmptyInstance() =>
      PreviewArchiveSessionResponse._();
  @$core.pragma('dart2js:noInline')
  static PreviewArchiveSessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PreviewArchiveSessionResponse>(
          PreviewArchiveSessionResponse.$_createMessage);
  static PreviewArchiveSessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ArchiveSessionPreviewItem> get items => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get snapshotRetentionDays => $_getIZ(1);
  @$pb.TagNumber(2)
  set snapshotRetentionDays($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSnapshotRetentionDays() => $_has(1);
  @$pb.TagNumber(2)
  void clearSnapshotRetentionDays() => $_clearField(2);
}

class SessionArchiveSnapshot extends $pb.GeneratedMessage {
  factory SessionArchiveSnapshot({
    $core.String? sessionId,
    $fixnum.Int64? archivedUnixMs,
    $core.String? archiveReason,
    $core.String? frozenTitle,
    $core.int? turnCount,
    $core.int? messageCount,
    $fixnum.Int64? frozenLatestSeq,
    $core.String? lastAssistantExcerpt,
    $core.Iterable<SessionTagBinding>? frozenTags,
    $core.Iterable<ArchiveGitMountSnapshot>? gitMounts,
    $core.int? archivedSubsessionCount,
    $fixnum.Int64? snapshotExpiresUnixMs,
    $fixnum.Int64? snapshotPurgedUnixMs,
    $core.Iterable<ArchiveMainRepoNotice>? mainRepoNotices,
  }) {
    final result = SessionArchiveSnapshot._();
    if (sessionId != null) result.sessionId = sessionId;
    if (archivedUnixMs != null) result.archivedUnixMs = archivedUnixMs;
    if (archiveReason != null) result.archiveReason = archiveReason;
    if (frozenTitle != null) result.frozenTitle = frozenTitle;
    if (turnCount != null) result.turnCount = turnCount;
    if (messageCount != null) result.messageCount = messageCount;
    if (frozenLatestSeq != null) result.frozenLatestSeq = frozenLatestSeq;
    if (lastAssistantExcerpt != null)
      result.lastAssistantExcerpt = lastAssistantExcerpt;
    if (frozenTags != null) result.frozenTags.addAll(frozenTags);
    if (gitMounts != null) result.gitMounts.addAll(gitMounts);
    if (archivedSubsessionCount != null)
      result.archivedSubsessionCount = archivedSubsessionCount;
    if (snapshotExpiresUnixMs != null)
      result.snapshotExpiresUnixMs = snapshotExpiresUnixMs;
    if (snapshotPurgedUnixMs != null)
      result.snapshotPurgedUnixMs = snapshotPurgedUnixMs;
    if (mainRepoNotices != null) result.mainRepoNotices.addAll(mainRepoNotices);
    return result;
  }

  SessionArchiveSnapshot._();

  factory SessionArchiveSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionArchiveSnapshot()..mergeFromBuffer(data, registry);
  factory SessionArchiveSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionArchiveSnapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionArchiveSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionArchiveSnapshot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aInt64(2, _omitFieldNames ? '' : 'archivedUnixMs')
    ..aOS(3, _omitFieldNames ? '' : 'archiveReason')
    ..aOS(4, _omitFieldNames ? '' : 'frozenTitle')
    ..aI(5, _omitFieldNames ? '' : 'turnCount', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'messageCount',
        fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'frozenLatestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(8, _omitFieldNames ? '' : 'lastAssistantExcerpt')
    ..pPM<SessionTagBinding>(9, _omitFieldNames ? '' : 'frozenTags',
        subBuilder: SessionTagBinding.$_createMessage)
    ..pPM<ArchiveGitMountSnapshot>(10, _omitFieldNames ? '' : 'gitMounts',
        subBuilder: ArchiveGitMountSnapshot.$_createMessage)
    ..aI(11, _omitFieldNames ? '' : 'archivedSubsessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aInt64(12, _omitFieldNames ? '' : 'snapshotExpiresUnixMs')
    ..aInt64(13, _omitFieldNames ? '' : 'snapshotPurgedUnixMs')
    ..pPM<ArchiveMainRepoNotice>(14, _omitFieldNames ? '' : 'mainRepoNotices',
        subBuilder: ArchiveMainRepoNotice.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionArchiveSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionArchiveSnapshot copyWith(
          void Function(SessionArchiveSnapshot) updates) =>
      super.copyWith((message) => updates(message as SessionArchiveSnapshot))
          as SessionArchiveSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionArchiveSnapshot() / SessionArchiveSnapshot.new instead')
  static SessionArchiveSnapshot create() => SessionArchiveSnapshot._();
  static $pb.GeneratedMessage $_createMessage() => SessionArchiveSnapshot._();
  @$core.override
  SessionArchiveSnapshot createEmptyInstance() => SessionArchiveSnapshot._();
  @$core.pragma('dart2js:noInline')
  static SessionArchiveSnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionArchiveSnapshot>(
          SessionArchiveSnapshot.$_createMessage);
  static SessionArchiveSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get archivedUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set archivedUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasArchivedUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearArchivedUnixMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get archiveReason => $_getSZ(2);
  @$pb.TagNumber(3)
  set archiveReason($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasArchiveReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearArchiveReason() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get frozenTitle => $_getSZ(3);
  @$pb.TagNumber(4)
  set frozenTitle($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFrozenTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearFrozenTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get turnCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set turnCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTurnCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearTurnCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get messageCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set messageCount($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMessageCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearMessageCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get frozenLatestSeq => $_getI64(6);
  @$pb.TagNumber(7)
  set frozenLatestSeq($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFrozenLatestSeq() => $_has(6);
  @$pb.TagNumber(7)
  void clearFrozenLatestSeq() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get lastAssistantExcerpt => $_getSZ(7);
  @$pb.TagNumber(8)
  set lastAssistantExcerpt($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLastAssistantExcerpt() => $_has(7);
  @$pb.TagNumber(8)
  void clearLastAssistantExcerpt() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<SessionTagBinding> get frozenTags => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<ArchiveGitMountSnapshot> get gitMounts => $_getList(9);

  @$pb.TagNumber(11)
  $core.int get archivedSubsessionCount => $_getIZ(10);
  @$pb.TagNumber(11)
  set archivedSubsessionCount($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasArchivedSubsessionCount() => $_has(10);
  @$pb.TagNumber(11)
  void clearArchivedSubsessionCount() => $_clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get snapshotExpiresUnixMs => $_getI64(11);
  @$pb.TagNumber(12)
  set snapshotExpiresUnixMs($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSnapshotExpiresUnixMs() => $_has(11);
  @$pb.TagNumber(12)
  void clearSnapshotExpiresUnixMs() => $_clearField(12);

  @$pb.TagNumber(13)
  $fixnum.Int64 get snapshotPurgedUnixMs => $_getI64(12);
  @$pb.TagNumber(13)
  set snapshotPurgedUnixMs($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSnapshotPurgedUnixMs() => $_has(12);
  @$pb.TagNumber(13)
  void clearSnapshotPurgedUnixMs() => $_clearField(13);

  @$pb.TagNumber(14)
  $pb.PbList<ArchiveMainRepoNotice> get mainRepoNotices => $_getList(13);
}

class ArchiveSessionRequest extends $pb.GeneratedMessage {
  factory ArchiveSessionRequest({
    $core.String? sessionId,
    $core.bool? force,
    $core.bool? reclaimWorktree,
    ArchiveWorktreeAction? worktreeAction,
    $core.bool? confirmDiscardUntrackedOrUnsnapshotable,
    $core.Iterable<$core.MapEntry<$core.String, ArchiveWorktreeAction>>?
        mountWorktreeActions,
    $core.bool? clearPendingDeliveries,
  }) {
    final result = ArchiveSessionRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (force != null) result.force = force;
    if (reclaimWorktree != null) result.reclaimWorktree = reclaimWorktree;
    if (worktreeAction != null) result.worktreeAction = worktreeAction;
    if (confirmDiscardUntrackedOrUnsnapshotable != null)
      result.confirmDiscardUntrackedOrUnsnapshotable =
          confirmDiscardUntrackedOrUnsnapshotable;
    if (mountWorktreeActions != null)
      result.mountWorktreeActions.addEntries(mountWorktreeActions);
    if (clearPendingDeliveries != null)
      result.clearPendingDeliveries = clearPendingDeliveries;
    return result;
  }

  ArchiveSessionRequest._();

  factory ArchiveSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveSessionRequest()..mergeFromBuffer(data, registry);
  factory ArchiveSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArchiveSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArchiveSessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOB(2, _omitFieldNames ? '' : 'force')
    ..aOB(3, _omitFieldNames ? '' : 'reclaimWorktree')
    ..aE<ArchiveWorktreeAction>(4, _omitFieldNames ? '' : 'worktreeAction',
        enumValues: ArchiveWorktreeAction.values)
    ..aOB(5, _omitFieldNames ? '' : 'confirmDiscardUntrackedOrUnsnapshotable')
    ..m<$core.String, ArchiveWorktreeAction>(
        6, _omitFieldNames ? '' : 'mountWorktreeActions',
        entryClassName: 'ArchiveSessionRequest.MountWorktreeActionsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OE,
        valueOf: ArchiveWorktreeAction.valueOf,
        enumValues: ArchiveWorktreeAction.values,
        valueDefaultOrMaker:
            ArchiveWorktreeAction.ARCHIVE_WORKTREE_ACTION_UNSPECIFIED,
        defaultEnumValue:
            ArchiveWorktreeAction.ARCHIVE_WORKTREE_ACTION_UNSPECIFIED,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOB(7, _omitFieldNames ? '' : 'clearPendingDeliveries')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveSessionRequest copyWith(
          void Function(ArchiveSessionRequest) updates) =>
      super.copyWith((message) => updates(message as ArchiveSessionRequest))
          as ArchiveSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArchiveSessionRequest() / ArchiveSessionRequest.new instead')
  static ArchiveSessionRequest create() => ArchiveSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() => ArchiveSessionRequest._();
  @$core.override
  ArchiveSessionRequest createEmptyInstance() => ArchiveSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static ArchiveSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArchiveSessionRequest>(
          ArchiveSessionRequest.$_createMessage);
  static ArchiveSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get force => $_getBF(1);
  @$pb.TagNumber(2)
  set force($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasForce() => $_has(1);
  @$pb.TagNumber(2)
  void clearForce() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get reclaimWorktree => $_getBF(2);
  @$pb.TagNumber(3)
  set reclaimWorktree($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReclaimWorktree() => $_has(2);
  @$pb.TagNumber(3)
  void clearReclaimWorktree() => $_clearField(3);

  @$pb.TagNumber(4)
  ArchiveWorktreeAction get worktreeAction => $_getN(3);
  @$pb.TagNumber(4)
  set worktreeAction(ArchiveWorktreeAction value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasWorktreeAction() => $_has(3);
  @$pb.TagNumber(4)
  void clearWorktreeAction() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get confirmDiscardUntrackedOrUnsnapshotable => $_getBF(4);
  @$pb.TagNumber(5)
  set confirmDiscardUntrackedOrUnsnapshotable($core.bool value) =>
      $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasConfirmDiscardUntrackedOrUnsnapshotable() => $_has(4);
  @$pb.TagNumber(5)
  void clearConfirmDiscardUntrackedOrUnsnapshotable() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbMap<$core.String, ArchiveWorktreeAction> get mountWorktreeActions =>
      $_getMap(5);

  @$pb.TagNumber(7)
  $core.bool get clearPendingDeliveries => $_getBF(6);
  @$pb.TagNumber(7)
  set clearPendingDeliveries($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasClearPendingDeliveries() => $_has(6);
  @$pb.TagNumber(7)
  void clearClearPendingDeliveries() => $_clearField(7);
}

class ArchiveSessionResponse extends $pb.GeneratedMessage {
  factory ArchiveSessionResponse({
    SessionSummary? session,
    SessionArchiveSnapshot? snapshot,
    $core.bool? worktreeReclaimed,
    $core.int? archivedSubsessionCount,
  }) {
    final result = ArchiveSessionResponse._();
    if (session != null) result.session = session;
    if (snapshot != null) result.snapshot = snapshot;
    if (worktreeReclaimed != null) result.worktreeReclaimed = worktreeReclaimed;
    if (archivedSubsessionCount != null)
      result.archivedSubsessionCount = archivedSubsessionCount;
    return result;
  }

  ArchiveSessionResponse._();

  factory ArchiveSessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveSessionResponse()..mergeFromBuffer(data, registry);
  factory ArchiveSessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveSessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArchiveSessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ArchiveSessionResponse.$_createMessage)
    ..aOM<SessionSummary>(1, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..aOM<SessionArchiveSnapshot>(2, _omitFieldNames ? '' : 'snapshot',
        subBuilder: SessionArchiveSnapshot.$_createMessage)
    ..aOB(3, _omitFieldNames ? '' : 'worktreeReclaimed')
    ..aI(4, _omitFieldNames ? '' : 'archivedSubsessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveSessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveSessionResponse copyWith(
          void Function(ArchiveSessionResponse) updates) =>
      super.copyWith((message) => updates(message as ArchiveSessionResponse))
          as ArchiveSessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArchiveSessionResponse() / ArchiveSessionResponse.new instead')
  static ArchiveSessionResponse create() => ArchiveSessionResponse._();
  static $pb.GeneratedMessage $_createMessage() => ArchiveSessionResponse._();
  @$core.override
  ArchiveSessionResponse createEmptyInstance() => ArchiveSessionResponse._();
  @$core.pragma('dart2js:noInline')
  static ArchiveSessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArchiveSessionResponse>(
          ArchiveSessionResponse.$_createMessage);
  static ArchiveSessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionSummary get session => $_getN(0);
  @$pb.TagNumber(1)
  set session(SessionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionSummary ensureSession() => $_ensure(0);

  @$pb.TagNumber(2)
  SessionArchiveSnapshot get snapshot => $_getN(1);
  @$pb.TagNumber(2)
  set snapshot(SessionArchiveSnapshot value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSnapshot() => $_has(1);
  @$pb.TagNumber(2)
  void clearSnapshot() => $_clearField(2);
  @$pb.TagNumber(2)
  SessionArchiveSnapshot ensureSnapshot() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.bool get worktreeReclaimed => $_getBF(2);
  @$pb.TagNumber(3)
  set worktreeReclaimed($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorktreeReclaimed() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorktreeReclaimed() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get archivedSubsessionCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set archivedSubsessionCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasArchivedSubsessionCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearArchivedSubsessionCount() => $_clearField(4);
}

class UnarchiveSessionRequest extends $pb.GeneratedMessage {
  factory UnarchiveSessionRequest({
    $core.String? sessionId,
    ArchiveRecoveryMode? recoveryMode,
    $core.String? targetBranch,
  }) {
    final result = UnarchiveSessionRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (recoveryMode != null) result.recoveryMode = recoveryMode;
    if (targetBranch != null) result.targetBranch = targetBranch;
    return result;
  }

  UnarchiveSessionRequest._();

  factory UnarchiveSessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveSessionRequest()..mergeFromBuffer(data, registry);
  factory UnarchiveSessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveSessionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnarchiveSessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UnarchiveSessionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aE<ArchiveRecoveryMode>(2, _omitFieldNames ? '' : 'recoveryMode',
        enumValues: ArchiveRecoveryMode.values)
    ..aOS(3, _omitFieldNames ? '' : 'targetBranch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveSessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveSessionRequest copyWith(
          void Function(UnarchiveSessionRequest) updates) =>
      super.copyWith((message) => updates(message as UnarchiveSessionRequest))
          as UnarchiveSessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UnarchiveSessionRequest() / UnarchiveSessionRequest.new instead')
  static UnarchiveSessionRequest create() => UnarchiveSessionRequest._();
  static $pb.GeneratedMessage $_createMessage() => UnarchiveSessionRequest._();
  @$core.override
  UnarchiveSessionRequest createEmptyInstance() => UnarchiveSessionRequest._();
  @$core.pragma('dart2js:noInline')
  static UnarchiveSessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnarchiveSessionRequest>(
          UnarchiveSessionRequest.$_createMessage);
  static UnarchiveSessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  ArchiveRecoveryMode get recoveryMode => $_getN(1);
  @$pb.TagNumber(2)
  set recoveryMode(ArchiveRecoveryMode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRecoveryMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearRecoveryMode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get targetBranch => $_getSZ(2);
  @$pb.TagNumber(3)
  set targetBranch($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetBranch() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetBranch() => $_clearField(3);
}

class UnarchiveSessionResponse extends $pb.GeneratedMessage {
  factory UnarchiveSessionResponse({
    SessionSummary? session,
    ArchiveRecoveryMode? appliedRecoveryMode,
    $core.String? recoveredWorktreePath,
    $core.Iterable<$core.String>? conflictFiles,
  }) {
    final result = UnarchiveSessionResponse._();
    if (session != null) result.session = session;
    if (appliedRecoveryMode != null)
      result.appliedRecoveryMode = appliedRecoveryMode;
    if (recoveredWorktreePath != null)
      result.recoveredWorktreePath = recoveredWorktreePath;
    if (conflictFiles != null) result.conflictFiles.addAll(conflictFiles);
    return result;
  }

  UnarchiveSessionResponse._();

  factory UnarchiveSessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveSessionResponse()..mergeFromBuffer(data, registry);
  factory UnarchiveSessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveSessionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnarchiveSessionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UnarchiveSessionResponse.$_createMessage)
    ..aOM<SessionSummary>(1, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..aE<ArchiveRecoveryMode>(2, _omitFieldNames ? '' : 'appliedRecoveryMode',
        enumValues: ArchiveRecoveryMode.values)
    ..aOS(3, _omitFieldNames ? '' : 'recoveredWorktreePath')
    ..pPS(4, _omitFieldNames ? '' : 'conflictFiles')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveSessionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveSessionResponse copyWith(
          void Function(UnarchiveSessionResponse) updates) =>
      super.copyWith((message) => updates(message as UnarchiveSessionResponse))
          as UnarchiveSessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UnarchiveSessionResponse() / UnarchiveSessionResponse.new instead')
  static UnarchiveSessionResponse create() => UnarchiveSessionResponse._();
  static $pb.GeneratedMessage $_createMessage() => UnarchiveSessionResponse._();
  @$core.override
  UnarchiveSessionResponse createEmptyInstance() =>
      UnarchiveSessionResponse._();
  @$core.pragma('dart2js:noInline')
  static UnarchiveSessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnarchiveSessionResponse>(
          UnarchiveSessionResponse.$_createMessage);
  static UnarchiveSessionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionSummary get session => $_getN(0);
  @$pb.TagNumber(1)
  set session(SessionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionSummary ensureSession() => $_ensure(0);

  @$pb.TagNumber(2)
  ArchiveRecoveryMode get appliedRecoveryMode => $_getN(1);
  @$pb.TagNumber(2)
  set appliedRecoveryMode(ArchiveRecoveryMode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAppliedRecoveryMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppliedRecoveryMode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get recoveredWorktreePath => $_getSZ(2);
  @$pb.TagNumber(3)
  set recoveredWorktreePath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRecoveredWorktreePath() => $_has(2);
  @$pb.TagNumber(3)
  void clearRecoveredWorktreePath() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get conflictFiles => $_getList(3);
}

class GetSessionArchiveSnapshotRequest extends $pb.GeneratedMessage {
  factory GetSessionArchiveSnapshotRequest({
    $core.String? sessionId,
    $core.bool? includePatches,
    $core.String? mountKey,
  }) {
    final result = GetSessionArchiveSnapshotRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (includePatches != null) result.includePatches = includePatches;
    if (mountKey != null) result.mountKey = mountKey;
    return result;
  }

  GetSessionArchiveSnapshotRequest._();

  factory GetSessionArchiveSnapshotRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionArchiveSnapshotRequest()..mergeFromBuffer(data, registry);
  factory GetSessionArchiveSnapshotRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionArchiveSnapshotRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSessionArchiveSnapshotRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetSessionArchiveSnapshotRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOB(2, _omitFieldNames ? '' : 'includePatches')
    ..aOS(3, _omitFieldNames ? '' : 'mountKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionArchiveSnapshotRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionArchiveSnapshotRequest copyWith(
          void Function(GetSessionArchiveSnapshotRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetSessionArchiveSnapshotRequest))
          as GetSessionArchiveSnapshotRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSessionArchiveSnapshotRequest() / GetSessionArchiveSnapshotRequest.new instead')
  static GetSessionArchiveSnapshotRequest create() =>
      GetSessionArchiveSnapshotRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSessionArchiveSnapshotRequest._();
  @$core.override
  GetSessionArchiveSnapshotRequest createEmptyInstance() =>
      GetSessionArchiveSnapshotRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSessionArchiveSnapshotRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSessionArchiveSnapshotRequest>(
          GetSessionArchiveSnapshotRequest.$_createMessage);
  static GetSessionArchiveSnapshotRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includePatches => $_getBF(1);
  @$pb.TagNumber(2)
  set includePatches($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludePatches() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludePatches() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get mountKey => $_getSZ(2);
  @$pb.TagNumber(3)
  set mountKey($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMountKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearMountKey() => $_clearField(3);
}

class GetSessionArchiveSnapshotResponse extends $pb.GeneratedMessage {
  factory GetSessionArchiveSnapshotResponse({
    SessionArchiveSnapshot? snapshot,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>?
        committedPatches,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>?
        uncommittedPatches,
    $core.bool? reclaimSupported,
  }) {
    final result = GetSessionArchiveSnapshotResponse._();
    if (snapshot != null) result.snapshot = snapshot;
    if (committedPatches != null)
      result.committedPatches.addEntries(committedPatches);
    if (uncommittedPatches != null)
      result.uncommittedPatches.addEntries(uncommittedPatches);
    if (reclaimSupported != null) result.reclaimSupported = reclaimSupported;
    return result;
  }

  GetSessionArchiveSnapshotResponse._();

  factory GetSessionArchiveSnapshotResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionArchiveSnapshotResponse()..mergeFromBuffer(data, registry);
  factory GetSessionArchiveSnapshotResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionArchiveSnapshotResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSessionArchiveSnapshotResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetSessionArchiveSnapshotResponse.$_createMessage)
    ..aOM<SessionArchiveSnapshot>(1, _omitFieldNames ? '' : 'snapshot',
        subBuilder: SessionArchiveSnapshot.$_createMessage)
    ..m<$core.String, $core.String>(
        2, _omitFieldNames ? '' : 'committedPatches',
        entryClassName:
            'GetSessionArchiveSnapshotResponse.CommittedPatchesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..m<$core.String, $core.String>(
        3, _omitFieldNames ? '' : 'uncommittedPatches',
        entryClassName:
            'GetSessionArchiveSnapshotResponse.UncommittedPatchesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOB(4, _omitFieldNames ? '' : 'reclaimSupported')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionArchiveSnapshotResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionArchiveSnapshotResponse copyWith(
          void Function(GetSessionArchiveSnapshotResponse) updates) =>
      super.copyWith((message) =>
              updates(message as GetSessionArchiveSnapshotResponse))
          as GetSessionArchiveSnapshotResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSessionArchiveSnapshotResponse() / GetSessionArchiveSnapshotResponse.new instead')
  static GetSessionArchiveSnapshotResponse create() =>
      GetSessionArchiveSnapshotResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSessionArchiveSnapshotResponse._();
  @$core.override
  GetSessionArchiveSnapshotResponse createEmptyInstance() =>
      GetSessionArchiveSnapshotResponse._();
  @$core.pragma('dart2js:noInline')
  static GetSessionArchiveSnapshotResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSessionArchiveSnapshotResponse>(
          GetSessionArchiveSnapshotResponse.$_createMessage);
  static GetSessionArchiveSnapshotResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionArchiveSnapshot get snapshot => $_getN(0);
  @$pb.TagNumber(1)
  set snapshot(SessionArchiveSnapshot value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSnapshot() => $_has(0);
  @$pb.TagNumber(1)
  void clearSnapshot() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionArchiveSnapshot ensureSnapshot() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbMap<$core.String, $core.String> get committedPatches => $_getMap(1);

  @$pb.TagNumber(3)
  $pb.PbMap<$core.String, $core.String> get uncommittedPatches => $_getMap(2);

  @$pb.TagNumber(4)
  $core.bool get reclaimSupported => $_getBF(3);
  @$pb.TagNumber(4)
  set reclaimSupported($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReclaimSupported() => $_has(3);
  @$pb.TagNumber(4)
  void clearReclaimSupported() => $_clearField(4);
}

class ReclaimArchivedWorktreeRequest extends $pb.GeneratedMessage {
  factory ReclaimArchivedWorktreeRequest({
    $core.String? sessionId,
    $core.bool? forceDiscardSkippedLargeFiles,
  }) {
    final result = ReclaimArchivedWorktreeRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (forceDiscardSkippedLargeFiles != null)
      result.forceDiscardSkippedLargeFiles = forceDiscardSkippedLargeFiles;
    return result;
  }

  ReclaimArchivedWorktreeRequest._();

  factory ReclaimArchivedWorktreeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReclaimArchivedWorktreeRequest()..mergeFromBuffer(data, registry);
  factory ReclaimArchivedWorktreeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReclaimArchivedWorktreeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReclaimArchivedWorktreeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReclaimArchivedWorktreeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOB(2, _omitFieldNames ? '' : 'forceDiscardSkippedLargeFiles')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReclaimArchivedWorktreeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReclaimArchivedWorktreeRequest copyWith(
          void Function(ReclaimArchivedWorktreeRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ReclaimArchivedWorktreeRequest))
          as ReclaimArchivedWorktreeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReclaimArchivedWorktreeRequest() / ReclaimArchivedWorktreeRequest.new instead')
  static ReclaimArchivedWorktreeRequest create() =>
      ReclaimArchivedWorktreeRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReclaimArchivedWorktreeRequest._();
  @$core.override
  ReclaimArchivedWorktreeRequest createEmptyInstance() =>
      ReclaimArchivedWorktreeRequest._();
  @$core.pragma('dart2js:noInline')
  static ReclaimArchivedWorktreeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReclaimArchivedWorktreeRequest>(
          ReclaimArchivedWorktreeRequest.$_createMessage);
  static ReclaimArchivedWorktreeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get forceDiscardSkippedLargeFiles => $_getBF(1);
  @$pb.TagNumber(2)
  set forceDiscardSkippedLargeFiles($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasForceDiscardSkippedLargeFiles() => $_has(1);
  @$pb.TagNumber(2)
  void clearForceDiscardSkippedLargeFiles() => $_clearField(2);
}

class ReclaimArchivedWorktreeResponse extends $pb.GeneratedMessage {
  factory ReclaimArchivedWorktreeResponse({
    $core.bool? reclaimed,
    $fixnum.Int64? freedWorktreeCount,
    SessionSummary? session,
  }) {
    final result = ReclaimArchivedWorktreeResponse._();
    if (reclaimed != null) result.reclaimed = reclaimed;
    if (freedWorktreeCount != null)
      result.freedWorktreeCount = freedWorktreeCount;
    if (session != null) result.session = session;
    return result;
  }

  ReclaimArchivedWorktreeResponse._();

  factory ReclaimArchivedWorktreeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReclaimArchivedWorktreeResponse()..mergeFromBuffer(data, registry);
  factory ReclaimArchivedWorktreeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReclaimArchivedWorktreeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReclaimArchivedWorktreeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReclaimArchivedWorktreeResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'reclaimed')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'freedWorktreeCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<SessionSummary>(3, _omitFieldNames ? '' : 'session',
        subBuilder: SessionSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReclaimArchivedWorktreeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReclaimArchivedWorktreeResponse copyWith(
          void Function(ReclaimArchivedWorktreeResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ReclaimArchivedWorktreeResponse))
          as ReclaimArchivedWorktreeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReclaimArchivedWorktreeResponse() / ReclaimArchivedWorktreeResponse.new instead')
  static ReclaimArchivedWorktreeResponse create() =>
      ReclaimArchivedWorktreeResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReclaimArchivedWorktreeResponse._();
  @$core.override
  ReclaimArchivedWorktreeResponse createEmptyInstance() =>
      ReclaimArchivedWorktreeResponse._();
  @$core.pragma('dart2js:noInline')
  static ReclaimArchivedWorktreeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReclaimArchivedWorktreeResponse>(
          ReclaimArchivedWorktreeResponse.$_createMessage);
  static ReclaimArchivedWorktreeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get reclaimed => $_getBF(0);
  @$pb.TagNumber(1)
  set reclaimed($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReclaimed() => $_has(0);
  @$pb.TagNumber(1)
  void clearReclaimed() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get freedWorktreeCount => $_getI64(1);
  @$pb.TagNumber(2)
  set freedWorktreeCount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFreedWorktreeCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearFreedWorktreeCount() => $_clearField(2);

  @$pb.TagNumber(3)
  SessionSummary get session => $_getN(2);
  @$pb.TagNumber(3)
  set session(SessionSummary value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSession() => $_has(2);
  @$pb.TagNumber(3)
  void clearSession() => $_clearField(3);
  @$pb.TagNumber(3)
  SessionSummary ensureSession() => $_ensure(2);
}

class ContinuationTargetRef extends $pb.GeneratedMessage {
  factory ContinuationTargetRef({
    $core.String? providerId,
    $2.HarnessKind? harnessKind,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? harnessOptions,
    $core.String? accountId,
  }) {
    final result = ContinuationTargetRef._();
    if (providerId != null) result.providerId = providerId;
    if (harnessKind != null) result.harnessKind = harnessKind;
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (harnessOptions != null)
      result.harnessOptions.addEntries(harnessOptions);
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  ContinuationTargetRef._();

  factory ContinuationTargetRef.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationTargetRef()..mergeFromBuffer(data, registry);
  factory ContinuationTargetRef.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationTargetRef()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationTargetRef',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationTargetRef.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aE<$2.HarnessKind>(2, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $2.HarnessKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(4, _omitFieldNames ? '' : 'modelId')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'harnessOptions',
        entryClassName: 'ContinuationTargetRef.HarnessOptionsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOS(6, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationTargetRef clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationTargetRef copyWith(
          void Function(ContinuationTargetRef) updates) =>
      super.copyWith((message) => updates(message as ContinuationTargetRef))
          as ContinuationTargetRef;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinuationTargetRef() / ContinuationTargetRef.new instead')
  static ContinuationTargetRef create() => ContinuationTargetRef._();
  static $pb.GeneratedMessage $_createMessage() => ContinuationTargetRef._();
  @$core.override
  ContinuationTargetRef createEmptyInstance() => ContinuationTargetRef._();
  @$core.pragma('dart2js:noInline')
  static ContinuationTargetRef getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationTargetRef>(
          ContinuationTargetRef.$_createMessage);
  static ContinuationTargetRef? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.HarnessKind get harnessKind => $_getN(1);
  @$pb.TagNumber(2)
  set harnessKind($2.HarnessKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHarnessKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearHarnessKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get modelProvider => $_getSZ(2);
  @$pb.TagNumber(3)
  set modelProvider($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasModelProvider() => $_has(2);
  @$pb.TagNumber(3)
  void clearModelProvider() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get modelId => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelId() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelId() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get harnessOptions => $_getMap(4);

  @$pb.TagNumber(6)
  $core.String get accountId => $_getSZ(5);
  @$pb.TagNumber(6)
  set accountId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAccountId() => $_has(5);
  @$pb.TagNumber(6)
  void clearAccountId() => $_clearField(6);
}

class ContinuationRecipient extends $pb.GeneratedMessage {
  factory ContinuationRecipient({
    $core.String? displayLabel,
    $core.String? providerLabel,
    $core.String? accountAlias,
    $core.String? recipientFingerprint,
  }) {
    final result = ContinuationRecipient._();
    if (displayLabel != null) result.displayLabel = displayLabel;
    if (providerLabel != null) result.providerLabel = providerLabel;
    if (accountAlias != null) result.accountAlias = accountAlias;
    if (recipientFingerprint != null)
      result.recipientFingerprint = recipientFingerprint;
    return result;
  }

  ContinuationRecipient._();

  factory ContinuationRecipient.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationRecipient()..mergeFromBuffer(data, registry);
  factory ContinuationRecipient.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationRecipient()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationRecipient',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationRecipient.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'displayLabel')
    ..aOS(2, _omitFieldNames ? '' : 'providerLabel')
    ..aOS(3, _omitFieldNames ? '' : 'accountAlias')
    ..aOS(4, _omitFieldNames ? '' : 'recipientFingerprint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationRecipient clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationRecipient copyWith(
          void Function(ContinuationRecipient) updates) =>
      super.copyWith((message) => updates(message as ContinuationRecipient))
          as ContinuationRecipient;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinuationRecipient() / ContinuationRecipient.new instead')
  static ContinuationRecipient create() => ContinuationRecipient._();
  static $pb.GeneratedMessage $_createMessage() => ContinuationRecipient._();
  @$core.override
  ContinuationRecipient createEmptyInstance() => ContinuationRecipient._();
  @$core.pragma('dart2js:noInline')
  static ContinuationRecipient getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationRecipient>(
          ContinuationRecipient.$_createMessage);
  static ContinuationRecipient? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get displayLabel => $_getSZ(0);
  @$pb.TagNumber(1)
  set displayLabel($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDisplayLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearDisplayLabel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get providerLabel => $_getSZ(1);
  @$pb.TagNumber(2)
  set providerLabel($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProviderLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearProviderLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get accountAlias => $_getSZ(2);
  @$pb.TagNumber(3)
  set accountAlias($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountAlias() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountAlias() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get recipientFingerprint => $_getSZ(3);
  @$pb.TagNumber(4)
  set recipientFingerprint($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRecipientFingerprint() => $_has(3);
  @$pb.TagNumber(4)
  void clearRecipientFingerprint() => $_clearField(4);
}

class ContinuationBudget extends $pb.GeneratedMessage {
  factory ContinuationBudget({
    $core.bool? known,
    $fixnum.Int64? contextWindowTokens,
    $fixnum.Int64? availableInputTokens,
    $fixnum.Int64? estimatedFullTokens,
    $fixnum.Int64? estimatedDraftTokens,
    $core.bool? fitsFullTranscript,
    $fixnum.Int64? overflowTokens,
  }) {
    final result = ContinuationBudget._();
    if (known != null) result.known = known;
    if (contextWindowTokens != null)
      result.contextWindowTokens = contextWindowTokens;
    if (availableInputTokens != null)
      result.availableInputTokens = availableInputTokens;
    if (estimatedFullTokens != null)
      result.estimatedFullTokens = estimatedFullTokens;
    if (estimatedDraftTokens != null)
      result.estimatedDraftTokens = estimatedDraftTokens;
    if (fitsFullTranscript != null)
      result.fitsFullTranscript = fitsFullTranscript;
    if (overflowTokens != null) result.overflowTokens = overflowTokens;
    return result;
  }

  ContinuationBudget._();

  factory ContinuationBudget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationBudget()..mergeFromBuffer(data, registry);
  factory ContinuationBudget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationBudget()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationBudget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationBudget.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'known')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'contextWindowTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'availableInputTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'estimatedFullTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'estimatedDraftTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(6, _omitFieldNames ? '' : 'fitsFullTranscript')
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'overflowTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationBudget clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationBudget copyWith(void Function(ContinuationBudget) updates) =>
      super.copyWith((message) => updates(message as ContinuationBudget))
          as ContinuationBudget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ContinuationBudget() / ContinuationBudget.new instead')
  static ContinuationBudget create() => ContinuationBudget._();
  static $pb.GeneratedMessage $_createMessage() => ContinuationBudget._();
  @$core.override
  ContinuationBudget createEmptyInstance() => ContinuationBudget._();
  @$core.pragma('dart2js:noInline')
  static ContinuationBudget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationBudget>(
          ContinuationBudget.$_createMessage);
  static ContinuationBudget? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get known => $_getBF(0);
  @$pb.TagNumber(1)
  set known($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKnown() => $_has(0);
  @$pb.TagNumber(1)
  void clearKnown() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get contextWindowTokens => $_getI64(1);
  @$pb.TagNumber(2)
  set contextWindowTokens($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContextWindowTokens() => $_has(1);
  @$pb.TagNumber(2)
  void clearContextWindowTokens() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get availableInputTokens => $_getI64(2);
  @$pb.TagNumber(3)
  set availableInputTokens($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAvailableInputTokens() => $_has(2);
  @$pb.TagNumber(3)
  void clearAvailableInputTokens() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get estimatedFullTokens => $_getI64(3);
  @$pb.TagNumber(4)
  set estimatedFullTokens($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEstimatedFullTokens() => $_has(3);
  @$pb.TagNumber(4)
  void clearEstimatedFullTokens() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get estimatedDraftTokens => $_getI64(4);
  @$pb.TagNumber(5)
  set estimatedDraftTokens($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEstimatedDraftTokens() => $_has(4);
  @$pb.TagNumber(5)
  void clearEstimatedDraftTokens() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get fitsFullTranscript => $_getBF(5);
  @$pb.TagNumber(6)
  set fitsFullTranscript($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFitsFullTranscript() => $_has(5);
  @$pb.TagNumber(6)
  void clearFitsFullTranscript() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get overflowTokens => $_getI64(6);
  @$pb.TagNumber(7)
  set overflowTokens($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOverflowTokens() => $_has(6);
  @$pb.TagNumber(7)
  void clearOverflowTokens() => $_clearField(7);
}

class ContinuationAttachmentCandidate extends $pb.GeneratedMessage {
  factory ContinuationAttachmentCandidate({
    $core.String? attachmentKey,
    $core.String? messageId,
    $core.int? turnNumber,
    $core.String? name,
    $core.String? mimeType,
    AttachmentKind? kind,
    $fixnum.Int64? sizeBytes,
    $core.bool? availableLocally,
    $core.bool? supportedByTarget,
    $core.String? unavailableReason,
  }) {
    final result = ContinuationAttachmentCandidate._();
    if (attachmentKey != null) result.attachmentKey = attachmentKey;
    if (messageId != null) result.messageId = messageId;
    if (turnNumber != null) result.turnNumber = turnNumber;
    if (name != null) result.name = name;
    if (mimeType != null) result.mimeType = mimeType;
    if (kind != null) result.kind = kind;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    if (availableLocally != null) result.availableLocally = availableLocally;
    if (supportedByTarget != null) result.supportedByTarget = supportedByTarget;
    if (unavailableReason != null) result.unavailableReason = unavailableReason;
    return result;
  }

  ContinuationAttachmentCandidate._();

  factory ContinuationAttachmentCandidate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationAttachmentCandidate()..mergeFromBuffer(data, registry);
  factory ContinuationAttachmentCandidate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationAttachmentCandidate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationAttachmentCandidate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationAttachmentCandidate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'attachmentKey')
    ..aOS(2, _omitFieldNames ? '' : 'messageId')
    ..aI(3, _omitFieldNames ? '' : 'turnNumber', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'mimeType')
    ..aE<AttachmentKind>(6, _omitFieldNames ? '' : 'kind',
        enumValues: AttachmentKind.values)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'sizeBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(8, _omitFieldNames ? '' : 'availableLocally')
    ..aOB(9, _omitFieldNames ? '' : 'supportedByTarget')
    ..aOS(10, _omitFieldNames ? '' : 'unavailableReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationAttachmentCandidate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationAttachmentCandidate copyWith(
          void Function(ContinuationAttachmentCandidate) updates) =>
      super.copyWith(
              (message) => updates(message as ContinuationAttachmentCandidate))
          as ContinuationAttachmentCandidate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinuationAttachmentCandidate() / ContinuationAttachmentCandidate.new instead')
  static ContinuationAttachmentCandidate create() =>
      ContinuationAttachmentCandidate._();
  static $pb.GeneratedMessage $_createMessage() =>
      ContinuationAttachmentCandidate._();
  @$core.override
  ContinuationAttachmentCandidate createEmptyInstance() =>
      ContinuationAttachmentCandidate._();
  @$core.pragma('dart2js:noInline')
  static ContinuationAttachmentCandidate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationAttachmentCandidate>(
          ContinuationAttachmentCandidate.$_createMessage);
  static ContinuationAttachmentCandidate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get attachmentKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set attachmentKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAttachmentKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearAttachmentKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get messageId => $_getSZ(1);
  @$pb.TagNumber(2)
  set messageId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessageId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessageId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get turnNumber => $_getIZ(2);
  @$pb.TagNumber(3)
  set turnNumber($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnNumber() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get mimeType => $_getSZ(4);
  @$pb.TagNumber(5)
  set mimeType($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMimeType() => $_has(4);
  @$pb.TagNumber(5)
  void clearMimeType() => $_clearField(5);

  @$pb.TagNumber(6)
  AttachmentKind get kind => $_getN(5);
  @$pb.TagNumber(6)
  set kind(AttachmentKind value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasKind() => $_has(5);
  @$pb.TagNumber(6)
  void clearKind() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get sizeBytes => $_getI64(6);
  @$pb.TagNumber(7)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSizeBytes() => $_has(6);
  @$pb.TagNumber(7)
  void clearSizeBytes() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get availableLocally => $_getBF(7);
  @$pb.TagNumber(8)
  set availableLocally($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAvailableLocally() => $_has(7);
  @$pb.TagNumber(8)
  void clearAvailableLocally() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get supportedByTarget => $_getBF(8);
  @$pb.TagNumber(9)
  set supportedByTarget($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSupportedByTarget() => $_has(8);
  @$pb.TagNumber(9)
  void clearSupportedByTarget() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get unavailableReason => $_getSZ(9);
  @$pb.TagNumber(10)
  set unavailableReason($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasUnavailableReason() => $_has(9);
  @$pb.TagNumber(10)
  void clearUnavailableReason() => $_clearField(10);
}

class ContinuationExclusionSummary extends $pb.GeneratedMessage {
  factory ContinuationExclusionSummary({
    $core.int? hiddenThinkingCount,
    $core.int? rolledBackMessageCount,
    $core.int? omittedAttachmentCount,
    $core.int? redactedSecretCount,
    $core.int? strippedSystemCount,
  }) {
    final result = ContinuationExclusionSummary._();
    if (hiddenThinkingCount != null)
      result.hiddenThinkingCount = hiddenThinkingCount;
    if (rolledBackMessageCount != null)
      result.rolledBackMessageCount = rolledBackMessageCount;
    if (omittedAttachmentCount != null)
      result.omittedAttachmentCount = omittedAttachmentCount;
    if (redactedSecretCount != null)
      result.redactedSecretCount = redactedSecretCount;
    if (strippedSystemCount != null)
      result.strippedSystemCount = strippedSystemCount;
    return result;
  }

  ContinuationExclusionSummary._();

  factory ContinuationExclusionSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationExclusionSummary()..mergeFromBuffer(data, registry);
  factory ContinuationExclusionSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationExclusionSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationExclusionSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationExclusionSummary.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'hiddenThinkingCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'rolledBackMessageCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'omittedAttachmentCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'redactedSecretCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'strippedSystemCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationExclusionSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationExclusionSummary copyWith(
          void Function(ContinuationExclusionSummary) updates) =>
      super.copyWith(
              (message) => updates(message as ContinuationExclusionSummary))
          as ContinuationExclusionSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinuationExclusionSummary() / ContinuationExclusionSummary.new instead')
  static ContinuationExclusionSummary create() =>
      ContinuationExclusionSummary._();
  static $pb.GeneratedMessage $_createMessage() =>
      ContinuationExclusionSummary._();
  @$core.override
  ContinuationExclusionSummary createEmptyInstance() =>
      ContinuationExclusionSummary._();
  @$core.pragma('dart2js:noInline')
  static ContinuationExclusionSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationExclusionSummary>(
          ContinuationExclusionSummary.$_createMessage);
  static ContinuationExclusionSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get hiddenThinkingCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set hiddenThinkingCount($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHiddenThinkingCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearHiddenThinkingCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get rolledBackMessageCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set rolledBackMessageCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRolledBackMessageCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearRolledBackMessageCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get omittedAttachmentCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set omittedAttachmentCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOmittedAttachmentCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearOmittedAttachmentCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get redactedSecretCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set redactedSecretCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRedactedSecretCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearRedactedSecretCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get strippedSystemCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set strippedSystemCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStrippedSystemCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearStrippedSystemCount() => $_clearField(5);
}

class PrepareContinuationRequest extends $pb.GeneratedMessage {
  factory PrepareContinuationRequest({
    $core.String? sessionId,
    $fixnum.Int64? expectedSegmentId,
    ContinuationTargetRef? target,
    $core.Iterable<$core.String>? selectedHistoryAttachmentKeys,
    $fixnum.Int64? draftVersion,
    $fixnum.Int64? draftCharCount,
    $fixnum.Int64? newAttachmentsBytes,
  }) {
    final result = PrepareContinuationRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (expectedSegmentId != null) result.expectedSegmentId = expectedSegmentId;
    if (target != null) result.target = target;
    if (selectedHistoryAttachmentKeys != null)
      result.selectedHistoryAttachmentKeys
          .addAll(selectedHistoryAttachmentKeys);
    if (draftVersion != null) result.draftVersion = draftVersion;
    if (draftCharCount != null) result.draftCharCount = draftCharCount;
    if (newAttachmentsBytes != null)
      result.newAttachmentsBytes = newAttachmentsBytes;
    return result;
  }

  PrepareContinuationRequest._();

  factory PrepareContinuationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrepareContinuationRequest()..mergeFromBuffer(data, registry);
  factory PrepareContinuationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrepareContinuationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrepareContinuationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PrepareContinuationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'expectedSegmentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<ContinuationTargetRef>(3, _omitFieldNames ? '' : 'target',
        subBuilder: ContinuationTargetRef.$_createMessage)
    ..pPS(4, _omitFieldNames ? '' : 'selectedHistoryAttachmentKeys')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'draftVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'draftCharCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'newAttachmentsBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrepareContinuationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrepareContinuationRequest copyWith(
          void Function(PrepareContinuationRequest) updates) =>
      super.copyWith(
              (message) => updates(message as PrepareContinuationRequest))
          as PrepareContinuationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrepareContinuationRequest() / PrepareContinuationRequest.new instead')
  static PrepareContinuationRequest create() => PrepareContinuationRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      PrepareContinuationRequest._();
  @$core.override
  PrepareContinuationRequest createEmptyInstance() =>
      PrepareContinuationRequest._();
  @$core.pragma('dart2js:noInline')
  static PrepareContinuationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrepareContinuationRequest>(
          PrepareContinuationRequest.$_createMessage);
  static PrepareContinuationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expectedSegmentId => $_getI64(1);
  @$pb.TagNumber(2)
  set expectedSegmentId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedSegmentId() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedSegmentId() => $_clearField(2);

  @$pb.TagNumber(3)
  ContinuationTargetRef get target => $_getN(2);
  @$pb.TagNumber(3)
  set target(ContinuationTargetRef value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTarget() => $_has(2);
  @$pb.TagNumber(3)
  void clearTarget() => $_clearField(3);
  @$pb.TagNumber(3)
  ContinuationTargetRef ensureTarget() => $_ensure(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get selectedHistoryAttachmentKeys => $_getList(3);

  @$pb.TagNumber(5)
  $fixnum.Int64 get draftVersion => $_getI64(4);
  @$pb.TagNumber(5)
  set draftVersion($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDraftVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearDraftVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get draftCharCount => $_getI64(5);
  @$pb.TagNumber(6)
  set draftCharCount($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDraftCharCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearDraftCharCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get newAttachmentsBytes => $_getI64(6);
  @$pb.TagNumber(7)
  set newAttachmentsBytes($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasNewAttachmentsBytes() => $_has(6);
  @$pb.TagNumber(7)
  void clearNewAttachmentsBytes() => $_clearField(7);
}

class PrepareContinuationResponse extends $pb.GeneratedMessage {
  factory PrepareContinuationResponse({
    $core.String? previewId,
    $fixnum.Int64? expiresUnixMs,
    ContinuationReason? reason,
    $fixnum.Int64? sourceSegmentId,
    $core.String? historyVersion,
    $core.String? purifiedContentSha256,
    $core.int? includedTurnCount,
    $core.String? cutoffTurnId,
    $fixnum.Int64? cutoffSeq,
    ContinuationRecipient? targetRecipient,
    ContinuationBudget? targetBudget,
    $core.bool? fullTranscriptAvailable,
    $core.String? fullTranscriptBlockedReason,
    $core.bool? summaryAvailable,
    $core.String? summaryBlockedReason,
    ContinuationRecipient? summaryRecipient,
    $core.bool? summarySameAsTarget,
    ContinuationExclusionSummary? exclusions,
    $core.Iterable<ContinuationAttachmentCandidate>? historyAttachments,
    $core.String? emptyDraftSuggestion,
  }) {
    final result = PrepareContinuationResponse._();
    if (previewId != null) result.previewId = previewId;
    if (expiresUnixMs != null) result.expiresUnixMs = expiresUnixMs;
    if (reason != null) result.reason = reason;
    if (sourceSegmentId != null) result.sourceSegmentId = sourceSegmentId;
    if (historyVersion != null) result.historyVersion = historyVersion;
    if (purifiedContentSha256 != null)
      result.purifiedContentSha256 = purifiedContentSha256;
    if (includedTurnCount != null) result.includedTurnCount = includedTurnCount;
    if (cutoffTurnId != null) result.cutoffTurnId = cutoffTurnId;
    if (cutoffSeq != null) result.cutoffSeq = cutoffSeq;
    if (targetRecipient != null) result.targetRecipient = targetRecipient;
    if (targetBudget != null) result.targetBudget = targetBudget;
    if (fullTranscriptAvailable != null)
      result.fullTranscriptAvailable = fullTranscriptAvailable;
    if (fullTranscriptBlockedReason != null)
      result.fullTranscriptBlockedReason = fullTranscriptBlockedReason;
    if (summaryAvailable != null) result.summaryAvailable = summaryAvailable;
    if (summaryBlockedReason != null)
      result.summaryBlockedReason = summaryBlockedReason;
    if (summaryRecipient != null) result.summaryRecipient = summaryRecipient;
    if (summarySameAsTarget != null)
      result.summarySameAsTarget = summarySameAsTarget;
    if (exclusions != null) result.exclusions = exclusions;
    if (historyAttachments != null)
      result.historyAttachments.addAll(historyAttachments);
    if (emptyDraftSuggestion != null)
      result.emptyDraftSuggestion = emptyDraftSuggestion;
    return result;
  }

  PrepareContinuationResponse._();

  factory PrepareContinuationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrepareContinuationResponse()..mergeFromBuffer(data, registry);
  factory PrepareContinuationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrepareContinuationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrepareContinuationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PrepareContinuationResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'previewId')
    ..aInt64(2, _omitFieldNames ? '' : 'expiresUnixMs')
    ..aE<ContinuationReason>(3, _omitFieldNames ? '' : 'reason',
        enumValues: ContinuationReason.values)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'sourceSegmentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(5, _omitFieldNames ? '' : 'historyVersion')
    ..aOS(6, _omitFieldNames ? '' : 'purifiedContentSha256')
    ..aI(7, _omitFieldNames ? '' : 'includedTurnCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(8, _omitFieldNames ? '' : 'cutoffTurnId')
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'cutoffSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<ContinuationRecipient>(10, _omitFieldNames ? '' : 'targetRecipient',
        subBuilder: ContinuationRecipient.$_createMessage)
    ..aOM<ContinuationBudget>(11, _omitFieldNames ? '' : 'targetBudget',
        subBuilder: ContinuationBudget.$_createMessage)
    ..aOB(12, _omitFieldNames ? '' : 'fullTranscriptAvailable')
    ..aOS(13, _omitFieldNames ? '' : 'fullTranscriptBlockedReason')
    ..aOB(14, _omitFieldNames ? '' : 'summaryAvailable')
    ..aOS(15, _omitFieldNames ? '' : 'summaryBlockedReason')
    ..aOM<ContinuationRecipient>(16, _omitFieldNames ? '' : 'summaryRecipient',
        subBuilder: ContinuationRecipient.$_createMessage)
    ..aOB(17, _omitFieldNames ? '' : 'summarySameAsTarget')
    ..aOM<ContinuationExclusionSummary>(18, _omitFieldNames ? '' : 'exclusions',
        subBuilder: ContinuationExclusionSummary.$_createMessage)
    ..pPM<ContinuationAttachmentCandidate>(
        19, _omitFieldNames ? '' : 'historyAttachments',
        subBuilder: ContinuationAttachmentCandidate.$_createMessage)
    ..aOS(20, _omitFieldNames ? '' : 'emptyDraftSuggestion')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrepareContinuationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrepareContinuationResponse copyWith(
          void Function(PrepareContinuationResponse) updates) =>
      super.copyWith(
              (message) => updates(message as PrepareContinuationResponse))
          as PrepareContinuationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrepareContinuationResponse() / PrepareContinuationResponse.new instead')
  static PrepareContinuationResponse create() =>
      PrepareContinuationResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      PrepareContinuationResponse._();
  @$core.override
  PrepareContinuationResponse createEmptyInstance() =>
      PrepareContinuationResponse._();
  @$core.pragma('dart2js:noInline')
  static PrepareContinuationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrepareContinuationResponse>(
          PrepareContinuationResponse.$_createMessage);
  static PrepareContinuationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get previewId => $_getSZ(0);
  @$pb.TagNumber(1)
  set previewId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPreviewId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreviewId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expiresUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set expiresUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpiresUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpiresUnixMs() => $_clearField(2);

  @$pb.TagNumber(3)
  ContinuationReason get reason => $_getN(2);
  @$pb.TagNumber(3)
  set reason(ContinuationReason value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearReason() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get sourceSegmentId => $_getI64(3);
  @$pb.TagNumber(4)
  set sourceSegmentId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSourceSegmentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSourceSegmentId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get historyVersion => $_getSZ(4);
  @$pb.TagNumber(5)
  set historyVersion($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHistoryVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearHistoryVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get purifiedContentSha256 => $_getSZ(5);
  @$pb.TagNumber(6)
  set purifiedContentSha256($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPurifiedContentSha256() => $_has(5);
  @$pb.TagNumber(6)
  void clearPurifiedContentSha256() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get includedTurnCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set includedTurnCount($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIncludedTurnCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearIncludedTurnCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get cutoffTurnId => $_getSZ(7);
  @$pb.TagNumber(8)
  set cutoffTurnId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCutoffTurnId() => $_has(7);
  @$pb.TagNumber(8)
  void clearCutoffTurnId() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get cutoffSeq => $_getI64(8);
  @$pb.TagNumber(9)
  set cutoffSeq($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCutoffSeq() => $_has(8);
  @$pb.TagNumber(9)
  void clearCutoffSeq() => $_clearField(9);

  @$pb.TagNumber(10)
  ContinuationRecipient get targetRecipient => $_getN(9);
  @$pb.TagNumber(10)
  set targetRecipient(ContinuationRecipient value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasTargetRecipient() => $_has(9);
  @$pb.TagNumber(10)
  void clearTargetRecipient() => $_clearField(10);
  @$pb.TagNumber(10)
  ContinuationRecipient ensureTargetRecipient() => $_ensure(9);

  @$pb.TagNumber(11)
  ContinuationBudget get targetBudget => $_getN(10);
  @$pb.TagNumber(11)
  set targetBudget(ContinuationBudget value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasTargetBudget() => $_has(10);
  @$pb.TagNumber(11)
  void clearTargetBudget() => $_clearField(11);
  @$pb.TagNumber(11)
  ContinuationBudget ensureTargetBudget() => $_ensure(10);

  @$pb.TagNumber(12)
  $core.bool get fullTranscriptAvailable => $_getBF(11);
  @$pb.TagNumber(12)
  set fullTranscriptAvailable($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasFullTranscriptAvailable() => $_has(11);
  @$pb.TagNumber(12)
  void clearFullTranscriptAvailable() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get fullTranscriptBlockedReason => $_getSZ(12);
  @$pb.TagNumber(13)
  set fullTranscriptBlockedReason($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasFullTranscriptBlockedReason() => $_has(12);
  @$pb.TagNumber(13)
  void clearFullTranscriptBlockedReason() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get summaryAvailable => $_getBF(13);
  @$pb.TagNumber(14)
  set summaryAvailable($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasSummaryAvailable() => $_has(13);
  @$pb.TagNumber(14)
  void clearSummaryAvailable() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get summaryBlockedReason => $_getSZ(14);
  @$pb.TagNumber(15)
  set summaryBlockedReason($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasSummaryBlockedReason() => $_has(14);
  @$pb.TagNumber(15)
  void clearSummaryBlockedReason() => $_clearField(15);

  @$pb.TagNumber(16)
  ContinuationRecipient get summaryRecipient => $_getN(15);
  @$pb.TagNumber(16)
  set summaryRecipient(ContinuationRecipient value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasSummaryRecipient() => $_has(15);
  @$pb.TagNumber(16)
  void clearSummaryRecipient() => $_clearField(16);
  @$pb.TagNumber(16)
  ContinuationRecipient ensureSummaryRecipient() => $_ensure(15);

  @$pb.TagNumber(17)
  $core.bool get summarySameAsTarget => $_getBF(16);
  @$pb.TagNumber(17)
  set summarySameAsTarget($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(17)
  $core.bool hasSummarySameAsTarget() => $_has(16);
  @$pb.TagNumber(17)
  void clearSummarySameAsTarget() => $_clearField(17);

  @$pb.TagNumber(18)
  ContinuationExclusionSummary get exclusions => $_getN(17);
  @$pb.TagNumber(18)
  set exclusions(ContinuationExclusionSummary value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasExclusions() => $_has(17);
  @$pb.TagNumber(18)
  void clearExclusions() => $_clearField(18);
  @$pb.TagNumber(18)
  ContinuationExclusionSummary ensureExclusions() => $_ensure(17);

  @$pb.TagNumber(19)
  $pb.PbList<ContinuationAttachmentCandidate> get historyAttachments =>
      $_getList(18);

  @$pb.TagNumber(20)
  $core.String get emptyDraftSuggestion => $_getSZ(19);
  @$pb.TagNumber(20)
  set emptyDraftSuggestion($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasEmptyDraftSuggestion() => $_has(19);
  @$pb.TagNumber(20)
  void clearEmptyDraftSuggestion() => $_clearField(20);
}

class ReadContinuationPreviewRequest extends $pb.GeneratedMessage {
  factory ReadContinuationPreviewRequest({
    $core.String? previewId,
    $core.String? cursor,
    $core.int? pageSize,
  }) {
    final result = ReadContinuationPreviewRequest._();
    if (previewId != null) result.previewId = previewId;
    if (cursor != null) result.cursor = cursor;
    if (pageSize != null) result.pageSize = pageSize;
    return result;
  }

  ReadContinuationPreviewRequest._();

  factory ReadContinuationPreviewRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadContinuationPreviewRequest()..mergeFromBuffer(data, registry);
  factory ReadContinuationPreviewRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadContinuationPreviewRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadContinuationPreviewRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadContinuationPreviewRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'previewId')
    ..aOS(2, _omitFieldNames ? '' : 'cursor')
    ..aI(3, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadContinuationPreviewRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadContinuationPreviewRequest copyWith(
          void Function(ReadContinuationPreviewRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ReadContinuationPreviewRequest))
          as ReadContinuationPreviewRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadContinuationPreviewRequest() / ReadContinuationPreviewRequest.new instead')
  static ReadContinuationPreviewRequest create() =>
      ReadContinuationPreviewRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReadContinuationPreviewRequest._();
  @$core.override
  ReadContinuationPreviewRequest createEmptyInstance() =>
      ReadContinuationPreviewRequest._();
  @$core.pragma('dart2js:noInline')
  static ReadContinuationPreviewRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadContinuationPreviewRequest>(
          ReadContinuationPreviewRequest.$_createMessage);
  static ReadContinuationPreviewRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get previewId => $_getSZ(0);
  @$pb.TagNumber(1)
  set previewId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPreviewId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreviewId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cursor => $_getSZ(1);
  @$pb.TagNumber(2)
  set cursor($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearCursor() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);
}

class ContinuationPreviewRecord extends $pb.GeneratedMessage {
  factory ContinuationPreviewRecord({
    $core.int? turnNumber,
    $core.String? messageId,
    MessageRole? role,
    $core.String? authorLabel,
    $core.String? purifiedText,
    $core.bool? interrupted,
    $core.Iterable<$core.String>? toolSummaries,
    $core.Iterable<$core.String>? omittedAttachments,
  }) {
    final result = ContinuationPreviewRecord._();
    if (turnNumber != null) result.turnNumber = turnNumber;
    if (messageId != null) result.messageId = messageId;
    if (role != null) result.role = role;
    if (authorLabel != null) result.authorLabel = authorLabel;
    if (purifiedText != null) result.purifiedText = purifiedText;
    if (interrupted != null) result.interrupted = interrupted;
    if (toolSummaries != null) result.toolSummaries.addAll(toolSummaries);
    if (omittedAttachments != null)
      result.omittedAttachments.addAll(omittedAttachments);
    return result;
  }

  ContinuationPreviewRecord._();

  factory ContinuationPreviewRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationPreviewRecord()..mergeFromBuffer(data, registry);
  factory ContinuationPreviewRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationPreviewRecord()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationPreviewRecord',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationPreviewRecord.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'turnNumber', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'messageId')
    ..aE<MessageRole>(3, _omitFieldNames ? '' : 'role',
        enumValues: MessageRole.values)
    ..aOS(4, _omitFieldNames ? '' : 'authorLabel')
    ..aOS(5, _omitFieldNames ? '' : 'purifiedText')
    ..aOB(6, _omitFieldNames ? '' : 'interrupted')
    ..pPS(7, _omitFieldNames ? '' : 'toolSummaries')
    ..pPS(8, _omitFieldNames ? '' : 'omittedAttachments')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationPreviewRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationPreviewRecord copyWith(
          void Function(ContinuationPreviewRecord) updates) =>
      super.copyWith((message) => updates(message as ContinuationPreviewRecord))
          as ContinuationPreviewRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinuationPreviewRecord() / ContinuationPreviewRecord.new instead')
  static ContinuationPreviewRecord create() => ContinuationPreviewRecord._();
  static $pb.GeneratedMessage $_createMessage() =>
      ContinuationPreviewRecord._();
  @$core.override
  ContinuationPreviewRecord createEmptyInstance() =>
      ContinuationPreviewRecord._();
  @$core.pragma('dart2js:noInline')
  static ContinuationPreviewRecord getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationPreviewRecord>(
          ContinuationPreviewRecord.$_createMessage);
  static ContinuationPreviewRecord? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get turnNumber => $_getIZ(0);
  @$pb.TagNumber(1)
  set turnNumber($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTurnNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearTurnNumber() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get messageId => $_getSZ(1);
  @$pb.TagNumber(2)
  set messageId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessageId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessageId() => $_clearField(2);

  @$pb.TagNumber(3)
  MessageRole get role => $_getN(2);
  @$pb.TagNumber(3)
  set role(MessageRole value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRole() => $_has(2);
  @$pb.TagNumber(3)
  void clearRole() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get authorLabel => $_getSZ(3);
  @$pb.TagNumber(4)
  set authorLabel($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthorLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthorLabel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get purifiedText => $_getSZ(4);
  @$pb.TagNumber(5)
  set purifiedText($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPurifiedText() => $_has(4);
  @$pb.TagNumber(5)
  void clearPurifiedText() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get interrupted => $_getBF(5);
  @$pb.TagNumber(6)
  set interrupted($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInterrupted() => $_has(5);
  @$pb.TagNumber(6)
  void clearInterrupted() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get toolSummaries => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get omittedAttachments => $_getList(7);
}

class ReadContinuationPreviewResponse extends $pb.GeneratedMessage {
  factory ReadContinuationPreviewResponse({
    $core.Iterable<ContinuationPreviewRecord>? records,
    $core.String? nextCursor,
    $core.bool? hasMore,
    ContinuationExclusionSummary? exclusions,
  }) {
    final result = ReadContinuationPreviewResponse._();
    if (records != null) result.records.addAll(records);
    if (nextCursor != null) result.nextCursor = nextCursor;
    if (hasMore != null) result.hasMore = hasMore;
    if (exclusions != null) result.exclusions = exclusions;
    return result;
  }

  ReadContinuationPreviewResponse._();

  factory ReadContinuationPreviewResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadContinuationPreviewResponse()..mergeFromBuffer(data, registry);
  factory ReadContinuationPreviewResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadContinuationPreviewResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadContinuationPreviewResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadContinuationPreviewResponse.$_createMessage)
    ..pPM<ContinuationPreviewRecord>(1, _omitFieldNames ? '' : 'records',
        subBuilder: ContinuationPreviewRecord.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextCursor')
    ..aOB(3, _omitFieldNames ? '' : 'hasMore')
    ..aOM<ContinuationExclusionSummary>(4, _omitFieldNames ? '' : 'exclusions',
        subBuilder: ContinuationExclusionSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadContinuationPreviewResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadContinuationPreviewResponse copyWith(
          void Function(ReadContinuationPreviewResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ReadContinuationPreviewResponse))
          as ReadContinuationPreviewResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadContinuationPreviewResponse() / ReadContinuationPreviewResponse.new instead')
  static ReadContinuationPreviewResponse create() =>
      ReadContinuationPreviewResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReadContinuationPreviewResponse._();
  @$core.override
  ReadContinuationPreviewResponse createEmptyInstance() =>
      ReadContinuationPreviewResponse._();
  @$core.pragma('dart2js:noInline')
  static ReadContinuationPreviewResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadContinuationPreviewResponse>(
          ReadContinuationPreviewResponse.$_createMessage);
  static ReadContinuationPreviewResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ContinuationPreviewRecord> get records => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextCursor => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextCursor($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextCursor() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get hasMore => $_getBF(2);
  @$pb.TagNumber(3)
  set hasMore($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasMore() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasMore() => $_clearField(3);

  @$pb.TagNumber(4)
  ContinuationExclusionSummary get exclusions => $_getN(3);
  @$pb.TagNumber(4)
  set exclusions(ContinuationExclusionSummary value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasExclusions() => $_has(3);
  @$pb.TagNumber(4)
  void clearExclusions() => $_clearField(4);
  @$pb.TagNumber(4)
  ContinuationExclusionSummary ensureExclusions() => $_ensure(3);
}

class GenerateContinuationSummaryRequest extends $pb.GeneratedMessage {
  factory GenerateContinuationSummaryRequest({
    $core.String? previewId,
    $core.String? summaryRequestId,
    $core.String? confirmedSummaryRecipientFingerprint,
  }) {
    final result = GenerateContinuationSummaryRequest._();
    if (previewId != null) result.previewId = previewId;
    if (summaryRequestId != null) result.summaryRequestId = summaryRequestId;
    if (confirmedSummaryRecipientFingerprint != null)
      result.confirmedSummaryRecipientFingerprint =
          confirmedSummaryRecipientFingerprint;
    return result;
  }

  GenerateContinuationSummaryRequest._();

  factory GenerateContinuationSummaryRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GenerateContinuationSummaryRequest()..mergeFromBuffer(data, registry);
  factory GenerateContinuationSummaryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GenerateContinuationSummaryRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GenerateContinuationSummaryRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GenerateContinuationSummaryRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'previewId')
    ..aOS(2, _omitFieldNames ? '' : 'summaryRequestId')
    ..aOS(3, _omitFieldNames ? '' : 'confirmedSummaryRecipientFingerprint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GenerateContinuationSummaryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GenerateContinuationSummaryRequest copyWith(
          void Function(GenerateContinuationSummaryRequest) updates) =>
      super.copyWith((message) =>
              updates(message as GenerateContinuationSummaryRequest))
          as GenerateContinuationSummaryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GenerateContinuationSummaryRequest() / GenerateContinuationSummaryRequest.new instead')
  static GenerateContinuationSummaryRequest create() =>
      GenerateContinuationSummaryRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GenerateContinuationSummaryRequest._();
  @$core.override
  GenerateContinuationSummaryRequest createEmptyInstance() =>
      GenerateContinuationSummaryRequest._();
  @$core.pragma('dart2js:noInline')
  static GenerateContinuationSummaryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GenerateContinuationSummaryRequest>(
          GenerateContinuationSummaryRequest.$_createMessage);
  static GenerateContinuationSummaryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get previewId => $_getSZ(0);
  @$pb.TagNumber(1)
  set previewId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPreviewId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreviewId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get summaryRequestId => $_getSZ(1);
  @$pb.TagNumber(2)
  set summaryRequestId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSummaryRequestId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSummaryRequestId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get confirmedSummaryRecipientFingerprint => $_getSZ(2);
  @$pb.TagNumber(3)
  set confirmedSummaryRecipientFingerprint($core.String value) =>
      $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasConfirmedSummaryRecipientFingerprint() => $_has(2);
  @$pb.TagNumber(3)
  void clearConfirmedSummaryRecipientFingerprint() => $_clearField(3);
}

class ContinuationSummaryFrame extends $pb.GeneratedMessage {
  factory ContinuationSummaryFrame({
    $core.String? summaryRequestId,
    $core.int? completedChunks,
    $core.int? totalChunks,
    $core.String? stageLabel,
    $core.String? textDelta,
    $core.bool? done,
    $core.String? finalSummaryText,
    $fixnum.Int64? estimatedSummaryTokens,
    $core.bool? fitsTargetBudget,
    ContinuationErrorCode? errorCode,
    $core.String? errorMessage,
  }) {
    final result = ContinuationSummaryFrame._();
    if (summaryRequestId != null) result.summaryRequestId = summaryRequestId;
    if (completedChunks != null) result.completedChunks = completedChunks;
    if (totalChunks != null) result.totalChunks = totalChunks;
    if (stageLabel != null) result.stageLabel = stageLabel;
    if (textDelta != null) result.textDelta = textDelta;
    if (done != null) result.done = done;
    if (finalSummaryText != null) result.finalSummaryText = finalSummaryText;
    if (estimatedSummaryTokens != null)
      result.estimatedSummaryTokens = estimatedSummaryTokens;
    if (fitsTargetBudget != null) result.fitsTargetBudget = fitsTargetBudget;
    if (errorCode != null) result.errorCode = errorCode;
    if (errorMessage != null) result.errorMessage = errorMessage;
    return result;
  }

  ContinuationSummaryFrame._();

  factory ContinuationSummaryFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationSummaryFrame()..mergeFromBuffer(data, registry);
  factory ContinuationSummaryFrame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationSummaryFrame()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationSummaryFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationSummaryFrame.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'summaryRequestId')
    ..aI(2, _omitFieldNames ? '' : 'completedChunks',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'totalChunks',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'stageLabel')
    ..aOS(5, _omitFieldNames ? '' : 'textDelta')
    ..aOB(6, _omitFieldNames ? '' : 'done')
    ..aOS(7, _omitFieldNames ? '' : 'finalSummaryText')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'estimatedSummaryTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(9, _omitFieldNames ? '' : 'fitsTargetBudget')
    ..aE<ContinuationErrorCode>(10, _omitFieldNames ? '' : 'errorCode',
        enumValues: ContinuationErrorCode.values)
    ..aOS(11, _omitFieldNames ? '' : 'errorMessage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationSummaryFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationSummaryFrame copyWith(
          void Function(ContinuationSummaryFrame) updates) =>
      super.copyWith((message) => updates(message as ContinuationSummaryFrame))
          as ContinuationSummaryFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinuationSummaryFrame() / ContinuationSummaryFrame.new instead')
  static ContinuationSummaryFrame create() => ContinuationSummaryFrame._();
  static $pb.GeneratedMessage $_createMessage() => ContinuationSummaryFrame._();
  @$core.override
  ContinuationSummaryFrame createEmptyInstance() =>
      ContinuationSummaryFrame._();
  @$core.pragma('dart2js:noInline')
  static ContinuationSummaryFrame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationSummaryFrame>(
          ContinuationSummaryFrame.$_createMessage);
  static ContinuationSummaryFrame? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get summaryRequestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set summaryRequestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSummaryRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSummaryRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get completedChunks => $_getIZ(1);
  @$pb.TagNumber(2)
  set completedChunks($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCompletedChunks() => $_has(1);
  @$pb.TagNumber(2)
  void clearCompletedChunks() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get totalChunks => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalChunks($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalChunks() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalChunks() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get stageLabel => $_getSZ(3);
  @$pb.TagNumber(4)
  set stageLabel($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStageLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearStageLabel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get textDelta => $_getSZ(4);
  @$pb.TagNumber(5)
  set textDelta($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTextDelta() => $_has(4);
  @$pb.TagNumber(5)
  void clearTextDelta() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get done => $_getBF(5);
  @$pb.TagNumber(6)
  set done($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDone() => $_has(5);
  @$pb.TagNumber(6)
  void clearDone() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get finalSummaryText => $_getSZ(6);
  @$pb.TagNumber(7)
  set finalSummaryText($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFinalSummaryText() => $_has(6);
  @$pb.TagNumber(7)
  void clearFinalSummaryText() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get estimatedSummaryTokens => $_getI64(7);
  @$pb.TagNumber(8)
  set estimatedSummaryTokens($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasEstimatedSummaryTokens() => $_has(7);
  @$pb.TagNumber(8)
  void clearEstimatedSummaryTokens() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get fitsTargetBudget => $_getBF(8);
  @$pb.TagNumber(9)
  set fitsTargetBudget($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasFitsTargetBudget() => $_has(8);
  @$pb.TagNumber(9)
  void clearFitsTargetBudget() => $_clearField(9);

  @$pb.TagNumber(10)
  ContinuationErrorCode get errorCode => $_getN(9);
  @$pb.TagNumber(10)
  set errorCode(ContinuationErrorCode value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasErrorCode() => $_has(9);
  @$pb.TagNumber(10)
  void clearErrorCode() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get errorMessage => $_getSZ(10);
  @$pb.TagNumber(11)
  set errorMessage($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasErrorMessage() => $_has(10);
  @$pb.TagNumber(11)
  void clearErrorMessage() => $_clearField(11);
}

class CommitContinuationRequest extends $pb.GeneratedMessage {
  factory CommitContinuationRequest({
    $core.String? sessionId,
    $core.String? previewId,
    $core.String? operationId,
    ContinuationMode? mode,
    $core.String? confirmedHistoryVersion,
    $core.String? confirmedPurifiedContentSha256,
    $core.String? confirmedTargetRecipientFingerprint,
    $core.Iterable<$core.String>? selectedHistoryAttachmentKeys,
    $core.String? confirmedSummaryText,
    $fixnum.Int64? draftVersion,
    $core.String? prompt,
    $core.Iterable<$core.String>? mentions,
    $core.Iterable<TurnAttachment>? attachments,
  }) {
    final result = CommitContinuationRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (previewId != null) result.previewId = previewId;
    if (operationId != null) result.operationId = operationId;
    if (mode != null) result.mode = mode;
    if (confirmedHistoryVersion != null)
      result.confirmedHistoryVersion = confirmedHistoryVersion;
    if (confirmedPurifiedContentSha256 != null)
      result.confirmedPurifiedContentSha256 = confirmedPurifiedContentSha256;
    if (confirmedTargetRecipientFingerprint != null)
      result.confirmedTargetRecipientFingerprint =
          confirmedTargetRecipientFingerprint;
    if (selectedHistoryAttachmentKeys != null)
      result.selectedHistoryAttachmentKeys
          .addAll(selectedHistoryAttachmentKeys);
    if (confirmedSummaryText != null)
      result.confirmedSummaryText = confirmedSummaryText;
    if (draftVersion != null) result.draftVersion = draftVersion;
    if (prompt != null) result.prompt = prompt;
    if (mentions != null) result.mentions.addAll(mentions);
    if (attachments != null) result.attachments.addAll(attachments);
    return result;
  }

  CommitContinuationRequest._();

  factory CommitContinuationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommitContinuationRequest()..mergeFromBuffer(data, registry);
  factory CommitContinuationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommitContinuationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommitContinuationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CommitContinuationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'previewId')
    ..aOS(3, _omitFieldNames ? '' : 'operationId')
    ..aE<ContinuationMode>(4, _omitFieldNames ? '' : 'mode',
        enumValues: ContinuationMode.values)
    ..aOS(5, _omitFieldNames ? '' : 'confirmedHistoryVersion')
    ..aOS(6, _omitFieldNames ? '' : 'confirmedPurifiedContentSha256')
    ..aOS(7, _omitFieldNames ? '' : 'confirmedTargetRecipientFingerprint')
    ..pPS(8, _omitFieldNames ? '' : 'selectedHistoryAttachmentKeys')
    ..aOS(9, _omitFieldNames ? '' : 'confirmedSummaryText')
    ..a<$fixnum.Int64>(
        10, _omitFieldNames ? '' : 'draftVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(11, _omitFieldNames ? '' : 'prompt')
    ..pPS(12, _omitFieldNames ? '' : 'mentions')
    ..pPM<TurnAttachment>(13, _omitFieldNames ? '' : 'attachments',
        subBuilder: TurnAttachment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommitContinuationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommitContinuationRequest copyWith(
          void Function(CommitContinuationRequest) updates) =>
      super.copyWith((message) => updates(message as CommitContinuationRequest))
          as CommitContinuationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CommitContinuationRequest() / CommitContinuationRequest.new instead')
  static CommitContinuationRequest create() => CommitContinuationRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CommitContinuationRequest._();
  @$core.override
  CommitContinuationRequest createEmptyInstance() =>
      CommitContinuationRequest._();
  @$core.pragma('dart2js:noInline')
  static CommitContinuationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommitContinuationRequest>(
          CommitContinuationRequest.$_createMessage);
  static CommitContinuationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get previewId => $_getSZ(1);
  @$pb.TagNumber(2)
  set previewId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPreviewId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPreviewId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get operationId => $_getSZ(2);
  @$pb.TagNumber(3)
  set operationId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOperationId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOperationId() => $_clearField(3);

  @$pb.TagNumber(4)
  ContinuationMode get mode => $_getN(3);
  @$pb.TagNumber(4)
  set mode(ContinuationMode value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get confirmedHistoryVersion => $_getSZ(4);
  @$pb.TagNumber(5)
  set confirmedHistoryVersion($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasConfirmedHistoryVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearConfirmedHistoryVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get confirmedPurifiedContentSha256 => $_getSZ(5);
  @$pb.TagNumber(6)
  set confirmedPurifiedContentSha256($core.String value) =>
      $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasConfirmedPurifiedContentSha256() => $_has(5);
  @$pb.TagNumber(6)
  void clearConfirmedPurifiedContentSha256() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get confirmedTargetRecipientFingerprint => $_getSZ(6);
  @$pb.TagNumber(7)
  set confirmedTargetRecipientFingerprint($core.String value) =>
      $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasConfirmedTargetRecipientFingerprint() => $_has(6);
  @$pb.TagNumber(7)
  void clearConfirmedTargetRecipientFingerprint() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get selectedHistoryAttachmentKeys => $_getList(7);

  @$pb.TagNumber(9)
  $core.String get confirmedSummaryText => $_getSZ(8);
  @$pb.TagNumber(9)
  set confirmedSummaryText($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasConfirmedSummaryText() => $_has(8);
  @$pb.TagNumber(9)
  void clearConfirmedSummaryText() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get draftVersion => $_getI64(9);
  @$pb.TagNumber(10)
  set draftVersion($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDraftVersion() => $_has(9);
  @$pb.TagNumber(10)
  void clearDraftVersion() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get prompt => $_getSZ(10);
  @$pb.TagNumber(11)
  set prompt($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasPrompt() => $_has(10);
  @$pb.TagNumber(11)
  void clearPrompt() => $_clearField(11);

  @$pb.TagNumber(12)
  $pb.PbList<$core.String> get mentions => $_getList(11);

  @$pb.TagNumber(13)
  $pb.PbList<TurnAttachment> get attachments => $_getList(12);
}

class ContinuationMarker extends $pb.GeneratedMessage {
  factory ContinuationMarker({
    $core.String? operationId,
    $core.String? firstTurnId,
    $fixnum.Int64? markerSeq,
    $fixnum.Int64? sourceSegmentId,
    $fixnum.Int64? targetSegmentId,
    ContinuationReason? reason,
    ContinuationMode? mode,
    $core.String? sourceProviderId,
    $2.HarnessKind? sourceHarnessKind,
    $core.String? sourceModelProvider,
    $core.String? sourceModelId,
    $core.String? targetProviderId,
    $2.HarnessKind? targetHarnessKind,
    $core.String? targetModelProvider,
    $core.String? targetModelId,
    $core.String? targetRecipientLabel,
    $core.int? includedTurnCount,
    $core.String? throughTurnId,
    $core.String? firstSourceMessageId,
    $core.String? lastSourceMessageId,
    $core.Iterable<$core.String>? includedAttachmentNames,
    $core.Iterable<$core.String>? omittedAttachmentNames,
    $core.String? confirmedSummaryText,
    $fixnum.Int64? createdUnixMs,
    $core.String? sourceAccountId,
    $core.String? sourceAccountLabel,
    $core.String? targetAccountId,
    $core.String? targetAccountLabel,
  }) {
    final result = ContinuationMarker._();
    if (operationId != null) result.operationId = operationId;
    if (firstTurnId != null) result.firstTurnId = firstTurnId;
    if (markerSeq != null) result.markerSeq = markerSeq;
    if (sourceSegmentId != null) result.sourceSegmentId = sourceSegmentId;
    if (targetSegmentId != null) result.targetSegmentId = targetSegmentId;
    if (reason != null) result.reason = reason;
    if (mode != null) result.mode = mode;
    if (sourceProviderId != null) result.sourceProviderId = sourceProviderId;
    if (sourceHarnessKind != null) result.sourceHarnessKind = sourceHarnessKind;
    if (sourceModelProvider != null)
      result.sourceModelProvider = sourceModelProvider;
    if (sourceModelId != null) result.sourceModelId = sourceModelId;
    if (targetProviderId != null) result.targetProviderId = targetProviderId;
    if (targetHarnessKind != null) result.targetHarnessKind = targetHarnessKind;
    if (targetModelProvider != null)
      result.targetModelProvider = targetModelProvider;
    if (targetModelId != null) result.targetModelId = targetModelId;
    if (targetRecipientLabel != null)
      result.targetRecipientLabel = targetRecipientLabel;
    if (includedTurnCount != null) result.includedTurnCount = includedTurnCount;
    if (throughTurnId != null) result.throughTurnId = throughTurnId;
    if (firstSourceMessageId != null)
      result.firstSourceMessageId = firstSourceMessageId;
    if (lastSourceMessageId != null)
      result.lastSourceMessageId = lastSourceMessageId;
    if (includedAttachmentNames != null)
      result.includedAttachmentNames.addAll(includedAttachmentNames);
    if (omittedAttachmentNames != null)
      result.omittedAttachmentNames.addAll(omittedAttachmentNames);
    if (confirmedSummaryText != null)
      result.confirmedSummaryText = confirmedSummaryText;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (sourceAccountId != null) result.sourceAccountId = sourceAccountId;
    if (sourceAccountLabel != null)
      result.sourceAccountLabel = sourceAccountLabel;
    if (targetAccountId != null) result.targetAccountId = targetAccountId;
    if (targetAccountLabel != null)
      result.targetAccountLabel = targetAccountLabel;
    return result;
  }

  ContinuationMarker._();

  factory ContinuationMarker.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationMarker()..mergeFromBuffer(data, registry);
  factory ContinuationMarker.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationMarker()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationMarker',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationMarker.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'operationId')
    ..aOS(2, _omitFieldNames ? '' : 'firstTurnId')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'markerSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'sourceSegmentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'targetSegmentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<ContinuationReason>(6, _omitFieldNames ? '' : 'reason',
        enumValues: ContinuationReason.values)
    ..aE<ContinuationMode>(7, _omitFieldNames ? '' : 'mode',
        enumValues: ContinuationMode.values)
    ..aOS(8, _omitFieldNames ? '' : 'sourceProviderId')
    ..aE<$2.HarnessKind>(9, _omitFieldNames ? '' : 'sourceHarnessKind',
        enumValues: $2.HarnessKind.values)
    ..aOS(10, _omitFieldNames ? '' : 'sourceModelProvider')
    ..aOS(11, _omitFieldNames ? '' : 'sourceModelId')
    ..aOS(12, _omitFieldNames ? '' : 'targetProviderId')
    ..aE<$2.HarnessKind>(13, _omitFieldNames ? '' : 'targetHarnessKind',
        enumValues: $2.HarnessKind.values)
    ..aOS(14, _omitFieldNames ? '' : 'targetModelProvider')
    ..aOS(15, _omitFieldNames ? '' : 'targetModelId')
    ..aOS(16, _omitFieldNames ? '' : 'targetRecipientLabel')
    ..aI(17, _omitFieldNames ? '' : 'includedTurnCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(18, _omitFieldNames ? '' : 'throughTurnId')
    ..aOS(19, _omitFieldNames ? '' : 'firstSourceMessageId')
    ..aOS(20, _omitFieldNames ? '' : 'lastSourceMessageId')
    ..pPS(21, _omitFieldNames ? '' : 'includedAttachmentNames')
    ..pPS(22, _omitFieldNames ? '' : 'omittedAttachmentNames')
    ..aOS(23, _omitFieldNames ? '' : 'confirmedSummaryText')
    ..aInt64(24, _omitFieldNames ? '' : 'createdUnixMs')
    ..aOS(25, _omitFieldNames ? '' : 'sourceAccountId')
    ..aOS(26, _omitFieldNames ? '' : 'sourceAccountLabel')
    ..aOS(27, _omitFieldNames ? '' : 'targetAccountId')
    ..aOS(28, _omitFieldNames ? '' : 'targetAccountLabel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationMarker clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationMarker copyWith(void Function(ContinuationMarker) updates) =>
      super.copyWith((message) => updates(message as ContinuationMarker))
          as ContinuationMarker;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ContinuationMarker() / ContinuationMarker.new instead')
  static ContinuationMarker create() => ContinuationMarker._();
  static $pb.GeneratedMessage $_createMessage() => ContinuationMarker._();
  @$core.override
  ContinuationMarker createEmptyInstance() => ContinuationMarker._();
  @$core.pragma('dart2js:noInline')
  static ContinuationMarker getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationMarker>(
          ContinuationMarker.$_createMessage);
  static ContinuationMarker? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get operationId => $_getSZ(0);
  @$pb.TagNumber(1)
  set operationId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOperationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearOperationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get firstTurnId => $_getSZ(1);
  @$pb.TagNumber(2)
  set firstTurnId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFirstTurnId() => $_has(1);
  @$pb.TagNumber(2)
  void clearFirstTurnId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get markerSeq => $_getI64(2);
  @$pb.TagNumber(3)
  set markerSeq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMarkerSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearMarkerSeq() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get sourceSegmentId => $_getI64(3);
  @$pb.TagNumber(4)
  set sourceSegmentId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSourceSegmentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSourceSegmentId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get targetSegmentId => $_getI64(4);
  @$pb.TagNumber(5)
  set targetSegmentId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTargetSegmentId() => $_has(4);
  @$pb.TagNumber(5)
  void clearTargetSegmentId() => $_clearField(5);

  @$pb.TagNumber(6)
  ContinuationReason get reason => $_getN(5);
  @$pb.TagNumber(6)
  set reason(ContinuationReason value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearReason() => $_clearField(6);

  @$pb.TagNumber(7)
  ContinuationMode get mode => $_getN(6);
  @$pb.TagNumber(7)
  set mode(ContinuationMode value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasMode() => $_has(6);
  @$pb.TagNumber(7)
  void clearMode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get sourceProviderId => $_getSZ(7);
  @$pb.TagNumber(8)
  set sourceProviderId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSourceProviderId() => $_has(7);
  @$pb.TagNumber(8)
  void clearSourceProviderId() => $_clearField(8);

  @$pb.TagNumber(9)
  $2.HarnessKind get sourceHarnessKind => $_getN(8);
  @$pb.TagNumber(9)
  set sourceHarnessKind($2.HarnessKind value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasSourceHarnessKind() => $_has(8);
  @$pb.TagNumber(9)
  void clearSourceHarnessKind() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get sourceModelProvider => $_getSZ(9);
  @$pb.TagNumber(10)
  set sourceModelProvider($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSourceModelProvider() => $_has(9);
  @$pb.TagNumber(10)
  void clearSourceModelProvider() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get sourceModelId => $_getSZ(10);
  @$pb.TagNumber(11)
  set sourceModelId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasSourceModelId() => $_has(10);
  @$pb.TagNumber(11)
  void clearSourceModelId() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get targetProviderId => $_getSZ(11);
  @$pb.TagNumber(12)
  set targetProviderId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasTargetProviderId() => $_has(11);
  @$pb.TagNumber(12)
  void clearTargetProviderId() => $_clearField(12);

  @$pb.TagNumber(13)
  $2.HarnessKind get targetHarnessKind => $_getN(12);
  @$pb.TagNumber(13)
  set targetHarnessKind($2.HarnessKind value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasTargetHarnessKind() => $_has(12);
  @$pb.TagNumber(13)
  void clearTargetHarnessKind() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get targetModelProvider => $_getSZ(13);
  @$pb.TagNumber(14)
  set targetModelProvider($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasTargetModelProvider() => $_has(13);
  @$pb.TagNumber(14)
  void clearTargetModelProvider() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get targetModelId => $_getSZ(14);
  @$pb.TagNumber(15)
  set targetModelId($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasTargetModelId() => $_has(14);
  @$pb.TagNumber(15)
  void clearTargetModelId() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get targetRecipientLabel => $_getSZ(15);
  @$pb.TagNumber(16)
  set targetRecipientLabel($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasTargetRecipientLabel() => $_has(15);
  @$pb.TagNumber(16)
  void clearTargetRecipientLabel() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.int get includedTurnCount => $_getIZ(16);
  @$pb.TagNumber(17)
  set includedTurnCount($core.int value) => $_setUnsignedInt32(16, value);
  @$pb.TagNumber(17)
  $core.bool hasIncludedTurnCount() => $_has(16);
  @$pb.TagNumber(17)
  void clearIncludedTurnCount() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get throughTurnId => $_getSZ(17);
  @$pb.TagNumber(18)
  set throughTurnId($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasThroughTurnId() => $_has(17);
  @$pb.TagNumber(18)
  void clearThroughTurnId() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get firstSourceMessageId => $_getSZ(18);
  @$pb.TagNumber(19)
  set firstSourceMessageId($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasFirstSourceMessageId() => $_has(18);
  @$pb.TagNumber(19)
  void clearFirstSourceMessageId() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get lastSourceMessageId => $_getSZ(19);
  @$pb.TagNumber(20)
  set lastSourceMessageId($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasLastSourceMessageId() => $_has(19);
  @$pb.TagNumber(20)
  void clearLastSourceMessageId() => $_clearField(20);

  @$pb.TagNumber(21)
  $pb.PbList<$core.String> get includedAttachmentNames => $_getList(20);

  @$pb.TagNumber(22)
  $pb.PbList<$core.String> get omittedAttachmentNames => $_getList(21);

  @$pb.TagNumber(23)
  $core.String get confirmedSummaryText => $_getSZ(22);
  @$pb.TagNumber(23)
  set confirmedSummaryText($core.String value) => $_setString(22, value);
  @$pb.TagNumber(23)
  $core.bool hasConfirmedSummaryText() => $_has(22);
  @$pb.TagNumber(23)
  void clearConfirmedSummaryText() => $_clearField(23);

  @$pb.TagNumber(24)
  $fixnum.Int64 get createdUnixMs => $_getI64(23);
  @$pb.TagNumber(24)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(23, value);
  @$pb.TagNumber(24)
  $core.bool hasCreatedUnixMs() => $_has(23);
  @$pb.TagNumber(24)
  void clearCreatedUnixMs() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.String get sourceAccountId => $_getSZ(24);
  @$pb.TagNumber(25)
  set sourceAccountId($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasSourceAccountId() => $_has(24);
  @$pb.TagNumber(25)
  void clearSourceAccountId() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.String get sourceAccountLabel => $_getSZ(25);
  @$pb.TagNumber(26)
  set sourceAccountLabel($core.String value) => $_setString(25, value);
  @$pb.TagNumber(26)
  $core.bool hasSourceAccountLabel() => $_has(25);
  @$pb.TagNumber(26)
  void clearSourceAccountLabel() => $_clearField(26);

  @$pb.TagNumber(27)
  $core.String get targetAccountId => $_getSZ(26);
  @$pb.TagNumber(27)
  set targetAccountId($core.String value) => $_setString(26, value);
  @$pb.TagNumber(27)
  $core.bool hasTargetAccountId() => $_has(26);
  @$pb.TagNumber(27)
  void clearTargetAccountId() => $_clearField(27);

  @$pb.TagNumber(28)
  $core.String get targetAccountLabel => $_getSZ(27);
  @$pb.TagNumber(28)
  set targetAccountLabel($core.String value) => $_setString(27, value);
  @$pb.TagNumber(28)
  $core.bool hasTargetAccountLabel() => $_has(27);
  @$pb.TagNumber(28)
  void clearTargetAccountLabel() => $_clearField(28);
}

class ContinuationOperation extends $pb.GeneratedMessage {
  factory ContinuationOperation({
    $core.String? sessionId,
    $core.String? operationId,
    $fixnum.Int64? sourceSegmentId,
    $fixnum.Int64? targetSegmentId,
    ContinuationMode? mode,
    ContinuationPhase? phase,
    $core.String? targetTurnId,
    ContinuationErrorCode? errorCode,
    $core.String? errorMessage,
    ContinuationMarker? marker,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = ContinuationOperation._();
    if (sessionId != null) result.sessionId = sessionId;
    if (operationId != null) result.operationId = operationId;
    if (sourceSegmentId != null) result.sourceSegmentId = sourceSegmentId;
    if (targetSegmentId != null) result.targetSegmentId = targetSegmentId;
    if (mode != null) result.mode = mode;
    if (phase != null) result.phase = phase;
    if (targetTurnId != null) result.targetTurnId = targetTurnId;
    if (errorCode != null) result.errorCode = errorCode;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (marker != null) result.marker = marker;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  ContinuationOperation._();

  factory ContinuationOperation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationOperation()..mergeFromBuffer(data, registry);
  factory ContinuationOperation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationOperation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationOperation',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationOperation.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'operationId')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'sourceSegmentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'targetSegmentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<ContinuationMode>(5, _omitFieldNames ? '' : 'mode',
        enumValues: ContinuationMode.values)
    ..aE<ContinuationPhase>(6, _omitFieldNames ? '' : 'phase',
        enumValues: ContinuationPhase.values)
    ..aOS(7, _omitFieldNames ? '' : 'targetTurnId')
    ..aE<ContinuationErrorCode>(8, _omitFieldNames ? '' : 'errorCode',
        enumValues: ContinuationErrorCode.values)
    ..aOS(9, _omitFieldNames ? '' : 'errorMessage')
    ..aOM<ContinuationMarker>(10, _omitFieldNames ? '' : 'marker',
        subBuilder: ContinuationMarker.$_createMessage)
    ..aInt64(11, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationOperation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationOperation copyWith(
          void Function(ContinuationOperation) updates) =>
      super.copyWith((message) => updates(message as ContinuationOperation))
          as ContinuationOperation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinuationOperation() / ContinuationOperation.new instead')
  static ContinuationOperation create() => ContinuationOperation._();
  static $pb.GeneratedMessage $_createMessage() => ContinuationOperation._();
  @$core.override
  ContinuationOperation createEmptyInstance() => ContinuationOperation._();
  @$core.pragma('dart2js:noInline')
  static ContinuationOperation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationOperation>(
          ContinuationOperation.$_createMessage);
  static ContinuationOperation? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get operationId => $_getSZ(1);
  @$pb.TagNumber(2)
  set operationId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOperationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOperationId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get sourceSegmentId => $_getI64(2);
  @$pb.TagNumber(3)
  set sourceSegmentId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSourceSegmentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSourceSegmentId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get targetSegmentId => $_getI64(3);
  @$pb.TagNumber(4)
  set targetSegmentId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetSegmentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetSegmentId() => $_clearField(4);

  @$pb.TagNumber(5)
  ContinuationMode get mode => $_getN(4);
  @$pb.TagNumber(5)
  set mode(ContinuationMode value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearMode() => $_clearField(5);

  @$pb.TagNumber(6)
  ContinuationPhase get phase => $_getN(5);
  @$pb.TagNumber(6)
  set phase(ContinuationPhase value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasPhase() => $_has(5);
  @$pb.TagNumber(6)
  void clearPhase() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get targetTurnId => $_getSZ(6);
  @$pb.TagNumber(7)
  set targetTurnId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTargetTurnId() => $_has(6);
  @$pb.TagNumber(7)
  void clearTargetTurnId() => $_clearField(7);

  @$pb.TagNumber(8)
  ContinuationErrorCode get errorCode => $_getN(7);
  @$pb.TagNumber(8)
  set errorCode(ContinuationErrorCode value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasErrorCode() => $_has(7);
  @$pb.TagNumber(8)
  void clearErrorCode() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get errorMessage => $_getSZ(8);
  @$pb.TagNumber(9)
  set errorMessage($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasErrorMessage() => $_has(8);
  @$pb.TagNumber(9)
  void clearErrorMessage() => $_clearField(9);

  @$pb.TagNumber(10)
  ContinuationMarker get marker => $_getN(9);
  @$pb.TagNumber(10)
  set marker(ContinuationMarker value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasMarker() => $_has(9);
  @$pb.TagNumber(10)
  void clearMarker() => $_clearField(10);
  @$pb.TagNumber(10)
  ContinuationMarker ensureMarker() => $_ensure(9);

  @$pb.TagNumber(11)
  $fixnum.Int64 get updatedUnixMs => $_getI64(10);
  @$pb.TagNumber(11)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasUpdatedUnixMs() => $_has(10);
  @$pb.TagNumber(11)
  void clearUpdatedUnixMs() => $_clearField(11);
}

class CommitContinuationResponse extends $pb.GeneratedMessage {
  factory CommitContinuationResponse({
    ContinuationOperation? operation,
  }) {
    final result = CommitContinuationResponse._();
    if (operation != null) result.operation = operation;
    return result;
  }

  CommitContinuationResponse._();

  factory CommitContinuationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommitContinuationResponse()..mergeFromBuffer(data, registry);
  factory CommitContinuationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommitContinuationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommitContinuationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CommitContinuationResponse.$_createMessage)
    ..aOM<ContinuationOperation>(1, _omitFieldNames ? '' : 'operation',
        subBuilder: ContinuationOperation.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommitContinuationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommitContinuationResponse copyWith(
          void Function(CommitContinuationResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CommitContinuationResponse))
          as CommitContinuationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CommitContinuationResponse() / CommitContinuationResponse.new instead')
  static CommitContinuationResponse create() => CommitContinuationResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CommitContinuationResponse._();
  @$core.override
  CommitContinuationResponse createEmptyInstance() =>
      CommitContinuationResponse._();
  @$core.pragma('dart2js:noInline')
  static CommitContinuationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommitContinuationResponse>(
          CommitContinuationResponse.$_createMessage);
  static CommitContinuationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ContinuationOperation get operation => $_getN(0);
  @$pb.TagNumber(1)
  set operation(ContinuationOperation value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOperation() => $_has(0);
  @$pb.TagNumber(1)
  void clearOperation() => $_clearField(1);
  @$pb.TagNumber(1)
  ContinuationOperation ensureOperation() => $_ensure(0);
}

class GetContinuationRequest extends $pb.GeneratedMessage {
  factory GetContinuationRequest({
    $core.String? sessionId,
    $core.String? operationId,
  }) {
    final result = GetContinuationRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (operationId != null) result.operationId = operationId;
    return result;
  }

  GetContinuationRequest._();

  factory GetContinuationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetContinuationRequest()..mergeFromBuffer(data, registry);
  factory GetContinuationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetContinuationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetContinuationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetContinuationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'operationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetContinuationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetContinuationRequest copyWith(
          void Function(GetContinuationRequest) updates) =>
      super.copyWith((message) => updates(message as GetContinuationRequest))
          as GetContinuationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetContinuationRequest() / GetContinuationRequest.new instead')
  static GetContinuationRequest create() => GetContinuationRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetContinuationRequest._();
  @$core.override
  GetContinuationRequest createEmptyInstance() => GetContinuationRequest._();
  @$core.pragma('dart2js:noInline')
  static GetContinuationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetContinuationRequest>(
          GetContinuationRequest.$_createMessage);
  static GetContinuationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get operationId => $_getSZ(1);
  @$pb.TagNumber(2)
  set operationId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOperationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOperationId() => $_clearField(2);
}

class GetContinuationResponse extends $pb.GeneratedMessage {
  factory GetContinuationResponse({
    ContinuationOperation? operation,
  }) {
    final result = GetContinuationResponse._();
    if (operation != null) result.operation = operation;
    return result;
  }

  GetContinuationResponse._();

  factory GetContinuationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetContinuationResponse()..mergeFromBuffer(data, registry);
  factory GetContinuationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetContinuationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetContinuationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetContinuationResponse.$_createMessage)
    ..aOM<ContinuationOperation>(1, _omitFieldNames ? '' : 'operation',
        subBuilder: ContinuationOperation.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetContinuationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetContinuationResponse copyWith(
          void Function(GetContinuationResponse) updates) =>
      super.copyWith((message) => updates(message as GetContinuationResponse))
          as GetContinuationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetContinuationResponse() / GetContinuationResponse.new instead')
  static GetContinuationResponse create() => GetContinuationResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetContinuationResponse._();
  @$core.override
  GetContinuationResponse createEmptyInstance() => GetContinuationResponse._();
  @$core.pragma('dart2js:noInline')
  static GetContinuationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetContinuationResponse>(
          GetContinuationResponse.$_createMessage);
  static GetContinuationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ContinuationOperation get operation => $_getN(0);
  @$pb.TagNumber(1)
  set operation(ContinuationOperation value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOperation() => $_has(0);
  @$pb.TagNumber(1)
  void clearOperation() => $_clearField(1);
  @$pb.TagNumber(1)
  ContinuationOperation ensureOperation() => $_ensure(0);
}

class CancelContinuationRequest extends $pb.GeneratedMessage {
  factory CancelContinuationRequest({
    $core.String? sessionId,
    $core.String? previewId,
    $core.String? operationId,
    $core.bool? abandonReconcile,
  }) {
    final result = CancelContinuationRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (previewId != null) result.previewId = previewId;
    if (operationId != null) result.operationId = operationId;
    if (abandonReconcile != null) result.abandonReconcile = abandonReconcile;
    return result;
  }

  CancelContinuationRequest._();

  factory CancelContinuationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelContinuationRequest()..mergeFromBuffer(data, registry);
  factory CancelContinuationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelContinuationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CancelContinuationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CancelContinuationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'previewId')
    ..aOS(3, _omitFieldNames ? '' : 'operationId')
    ..aOB(4, _omitFieldNames ? '' : 'abandonReconcile')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelContinuationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelContinuationRequest copyWith(
          void Function(CancelContinuationRequest) updates) =>
      super.copyWith((message) => updates(message as CancelContinuationRequest))
          as CancelContinuationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CancelContinuationRequest() / CancelContinuationRequest.new instead')
  static CancelContinuationRequest create() => CancelContinuationRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CancelContinuationRequest._();
  @$core.override
  CancelContinuationRequest createEmptyInstance() =>
      CancelContinuationRequest._();
  @$core.pragma('dart2js:noInline')
  static CancelContinuationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CancelContinuationRequest>(
          CancelContinuationRequest.$_createMessage);
  static CancelContinuationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get previewId => $_getSZ(1);
  @$pb.TagNumber(2)
  set previewId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPreviewId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPreviewId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get operationId => $_getSZ(2);
  @$pb.TagNumber(3)
  set operationId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOperationId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOperationId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get abandonReconcile => $_getBF(3);
  @$pb.TagNumber(4)
  set abandonReconcile($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAbandonReconcile() => $_has(3);
  @$pb.TagNumber(4)
  void clearAbandonReconcile() => $_clearField(4);
}

class CancelContinuationResponse extends $pb.GeneratedMessage {
  factory CancelContinuationResponse({
    ContinuationPhase? phase,
    $core.bool? released,
  }) {
    final result = CancelContinuationResponse._();
    if (phase != null) result.phase = phase;
    if (released != null) result.released = released;
    return result;
  }

  CancelContinuationResponse._();

  factory CancelContinuationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelContinuationResponse()..mergeFromBuffer(data, registry);
  factory CancelContinuationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelContinuationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CancelContinuationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CancelContinuationResponse.$_createMessage)
    ..aE<ContinuationPhase>(1, _omitFieldNames ? '' : 'phase',
        enumValues: ContinuationPhase.values)
    ..aOB(2, _omitFieldNames ? '' : 'released')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelContinuationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelContinuationResponse copyWith(
          void Function(CancelContinuationResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CancelContinuationResponse))
          as CancelContinuationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CancelContinuationResponse() / CancelContinuationResponse.new instead')
  static CancelContinuationResponse create() => CancelContinuationResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CancelContinuationResponse._();
  @$core.override
  CancelContinuationResponse createEmptyInstance() =>
      CancelContinuationResponse._();
  @$core.pragma('dart2js:noInline')
  static CancelContinuationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CancelContinuationResponse>(
          CancelContinuationResponse.$_createMessage);
  static CancelContinuationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ContinuationPhase get phase => $_getN(0);
  @$pb.TagNumber(1)
  set phase(ContinuationPhase value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPhase() => $_has(0);
  @$pb.TagNumber(1)
  void clearPhase() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get released => $_getBF(1);
  @$pb.TagNumber(2)
  set released($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReleased() => $_has(1);
  @$pb.TagNumber(2)
  void clearReleased() => $_clearField(2);
}

class ContinuationUpdatedEvent extends $pb.GeneratedMessage {
  factory ContinuationUpdatedEvent({
    ContinuationOperation? operation,
  }) {
    final result = ContinuationUpdatedEvent._();
    if (operation != null) result.operation = operation;
    return result;
  }

  ContinuationUpdatedEvent._();

  factory ContinuationUpdatedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationUpdatedEvent()..mergeFromBuffer(data, registry);
  factory ContinuationUpdatedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationUpdatedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationUpdatedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationUpdatedEvent.$_createMessage)
    ..aOM<ContinuationOperation>(1, _omitFieldNames ? '' : 'operation',
        subBuilder: ContinuationOperation.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationUpdatedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationUpdatedEvent copyWith(
          void Function(ContinuationUpdatedEvent) updates) =>
      super.copyWith((message) => updates(message as ContinuationUpdatedEvent))
          as ContinuationUpdatedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinuationUpdatedEvent() / ContinuationUpdatedEvent.new instead')
  static ContinuationUpdatedEvent create() => ContinuationUpdatedEvent._();
  static $pb.GeneratedMessage $_createMessage() => ContinuationUpdatedEvent._();
  @$core.override
  ContinuationUpdatedEvent createEmptyInstance() =>
      ContinuationUpdatedEvent._();
  @$core.pragma('dart2js:noInline')
  static ContinuationUpdatedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationUpdatedEvent>(
          ContinuationUpdatedEvent.$_createMessage);
  static ContinuationUpdatedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  ContinuationOperation get operation => $_getN(0);
  @$pb.TagNumber(1)
  set operation(ContinuationOperation value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOperation() => $_has(0);
  @$pb.TagNumber(1)
  void clearOperation() => $_clearField(1);
  @$pb.TagNumber(1)
  ContinuationOperation ensureOperation() => $_ensure(0);
}

class ContinuationCommittedEvent extends $pb.GeneratedMessage {
  factory ContinuationCommittedEvent({
    ContinuationMarker? marker,
    SessionSummary? updatedSession,
  }) {
    final result = ContinuationCommittedEvent._();
    if (marker != null) result.marker = marker;
    if (updatedSession != null) result.updatedSession = updatedSession;
    return result;
  }

  ContinuationCommittedEvent._();

  factory ContinuationCommittedEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationCommittedEvent()..mergeFromBuffer(data, registry);
  factory ContinuationCommittedEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContinuationCommittedEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContinuationCommittedEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContinuationCommittedEvent.$_createMessage)
    ..aOM<ContinuationMarker>(1, _omitFieldNames ? '' : 'marker',
        subBuilder: ContinuationMarker.$_createMessage)
    ..aOM<SessionSummary>(2, _omitFieldNames ? '' : 'updatedSession',
        subBuilder: SessionSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationCommittedEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContinuationCommittedEvent copyWith(
          void Function(ContinuationCommittedEvent) updates) =>
      super.copyWith(
              (message) => updates(message as ContinuationCommittedEvent))
          as ContinuationCommittedEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContinuationCommittedEvent() / ContinuationCommittedEvent.new instead')
  static ContinuationCommittedEvent create() => ContinuationCommittedEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      ContinuationCommittedEvent._();
  @$core.override
  ContinuationCommittedEvent createEmptyInstance() =>
      ContinuationCommittedEvent._();
  @$core.pragma('dart2js:noInline')
  static ContinuationCommittedEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContinuationCommittedEvent>(
          ContinuationCommittedEvent.$_createMessage);
  static ContinuationCommittedEvent? _defaultInstance;

  @$pb.TagNumber(1)
  ContinuationMarker get marker => $_getN(0);
  @$pb.TagNumber(1)
  set marker(ContinuationMarker value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMarker() => $_has(0);
  @$pb.TagNumber(1)
  void clearMarker() => $_clearField(1);
  @$pb.TagNumber(1)
  ContinuationMarker ensureMarker() => $_ensure(0);

  @$pb.TagNumber(2)
  SessionSummary get updatedSession => $_getN(1);
  @$pb.TagNumber(2)
  set updatedSession(SessionSummary value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdatedSession() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdatedSession() => $_clearField(2);
  @$pb.TagNumber(2)
  SessionSummary ensureUpdatedSession() => $_ensure(1);
}

/// ComposerDraft persists an unsent composer draft in the daemon SQLite database
/// (both session-scoped drafts keyed by "session:<id>" and welcome/new-session drafts keyed by "welcome").
class ComposerDraft extends $pb.GeneratedMessage {
  factory ComposerDraft({
    $core.String? draftKey,
    $core.String? sessionId,
    $core.String? markup,
    $core.Iterable<TurnAttachment>? attachments,
    $core.String? payloadJson,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = ComposerDraft._();
    if (draftKey != null) result.draftKey = draftKey;
    if (sessionId != null) result.sessionId = sessionId;
    if (markup != null) result.markup = markup;
    if (attachments != null) result.attachments.addAll(attachments);
    if (payloadJson != null) result.payloadJson = payloadJson;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  ComposerDraft._();

  factory ComposerDraft.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComposerDraft()..mergeFromBuffer(data, registry);
  factory ComposerDraft.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComposerDraft()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComposerDraft',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComposerDraft.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'draftKey')
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
    ..aOS(3, _omitFieldNames ? '' : 'markup')
    ..pPM<TurnAttachment>(4, _omitFieldNames ? '' : 'attachments',
        subBuilder: TurnAttachment.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'payloadJson')
    ..aInt64(6, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComposerDraft clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComposerDraft copyWith(void Function(ComposerDraft) updates) =>
      super.copyWith((message) => updates(message as ComposerDraft))
          as ComposerDraft;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ComposerDraft() / ComposerDraft.new instead')
  static ComposerDraft create() => ComposerDraft._();
  static $pb.GeneratedMessage $_createMessage() => ComposerDraft._();
  @$core.override
  ComposerDraft createEmptyInstance() => ComposerDraft._();
  @$core.pragma('dart2js:noInline')
  static ComposerDraft getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ComposerDraft>(
          ComposerDraft.$_createMessage);
  static ComposerDraft? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get draftKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set draftKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDraftKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearDraftKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get markup => $_getSZ(2);
  @$pb.TagNumber(3)
  set markup($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMarkup() => $_has(2);
  @$pb.TagNumber(3)
  void clearMarkup() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<TurnAttachment> get attachments => $_getList(3);

  @$pb.TagNumber(5)
  $core.String get payloadJson => $_getSZ(4);
  @$pb.TagNumber(5)
  set payloadJson($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPayloadJson() => $_has(4);
  @$pb.TagNumber(5)
  void clearPayloadJson() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get updatedUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUpdatedUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearUpdatedUnixMs() => $_clearField(6);
}

class GetComposerDraftRequest extends $pb.GeneratedMessage {
  factory GetComposerDraftRequest({
    $core.String? draftKey,
  }) {
    final result = GetComposerDraftRequest._();
    if (draftKey != null) result.draftKey = draftKey;
    return result;
  }

  GetComposerDraftRequest._();

  factory GetComposerDraftRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetComposerDraftRequest()..mergeFromBuffer(data, registry);
  factory GetComposerDraftRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetComposerDraftRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetComposerDraftRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetComposerDraftRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'draftKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetComposerDraftRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetComposerDraftRequest copyWith(
          void Function(GetComposerDraftRequest) updates) =>
      super.copyWith((message) => updates(message as GetComposerDraftRequest))
          as GetComposerDraftRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetComposerDraftRequest() / GetComposerDraftRequest.new instead')
  static GetComposerDraftRequest create() => GetComposerDraftRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetComposerDraftRequest._();
  @$core.override
  GetComposerDraftRequest createEmptyInstance() => GetComposerDraftRequest._();
  @$core.pragma('dart2js:noInline')
  static GetComposerDraftRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetComposerDraftRequest>(
          GetComposerDraftRequest.$_createMessage);
  static GetComposerDraftRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get draftKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set draftKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDraftKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearDraftKey() => $_clearField(1);
}

class GetComposerDraftResponse extends $pb.GeneratedMessage {
  factory GetComposerDraftResponse({
    ComposerDraft? draft,
  }) {
    final result = GetComposerDraftResponse._();
    if (draft != null) result.draft = draft;
    return result;
  }

  GetComposerDraftResponse._();

  factory GetComposerDraftResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetComposerDraftResponse()..mergeFromBuffer(data, registry);
  factory GetComposerDraftResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetComposerDraftResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetComposerDraftResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetComposerDraftResponse.$_createMessage)
    ..aOM<ComposerDraft>(1, _omitFieldNames ? '' : 'draft',
        subBuilder: ComposerDraft.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetComposerDraftResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetComposerDraftResponse copyWith(
          void Function(GetComposerDraftResponse) updates) =>
      super.copyWith((message) => updates(message as GetComposerDraftResponse))
          as GetComposerDraftResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetComposerDraftResponse() / GetComposerDraftResponse.new instead')
  static GetComposerDraftResponse create() => GetComposerDraftResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetComposerDraftResponse._();
  @$core.override
  GetComposerDraftResponse createEmptyInstance() =>
      GetComposerDraftResponse._();
  @$core.pragma('dart2js:noInline')
  static GetComposerDraftResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetComposerDraftResponse>(
          GetComposerDraftResponse.$_createMessage);
  static GetComposerDraftResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ComposerDraft get draft => $_getN(0);
  @$pb.TagNumber(1)
  set draft(ComposerDraft value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDraft() => $_has(0);
  @$pb.TagNumber(1)
  void clearDraft() => $_clearField(1);
  @$pb.TagNumber(1)
  ComposerDraft ensureDraft() => $_ensure(0);
}

class UpsertComposerDraftRequest extends $pb.GeneratedMessage {
  factory UpsertComposerDraftRequest({
    ComposerDraft? draft,
  }) {
    final result = UpsertComposerDraftRequest._();
    if (draft != null) result.draft = draft;
    return result;
  }

  UpsertComposerDraftRequest._();

  factory UpsertComposerDraftRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertComposerDraftRequest()..mergeFromBuffer(data, registry);
  factory UpsertComposerDraftRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertComposerDraftRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertComposerDraftRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertComposerDraftRequest.$_createMessage)
    ..aOM<ComposerDraft>(1, _omitFieldNames ? '' : 'draft',
        subBuilder: ComposerDraft.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertComposerDraftRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertComposerDraftRequest copyWith(
          void Function(UpsertComposerDraftRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertComposerDraftRequest))
          as UpsertComposerDraftRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertComposerDraftRequest() / UpsertComposerDraftRequest.new instead')
  static UpsertComposerDraftRequest create() => UpsertComposerDraftRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertComposerDraftRequest._();
  @$core.override
  UpsertComposerDraftRequest createEmptyInstance() =>
      UpsertComposerDraftRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertComposerDraftRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertComposerDraftRequest>(
          UpsertComposerDraftRequest.$_createMessage);
  static UpsertComposerDraftRequest? _defaultInstance;

  @$pb.TagNumber(1)
  ComposerDraft get draft => $_getN(0);
  @$pb.TagNumber(1)
  set draft(ComposerDraft value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDraft() => $_has(0);
  @$pb.TagNumber(1)
  void clearDraft() => $_clearField(1);
  @$pb.TagNumber(1)
  ComposerDraft ensureDraft() => $_ensure(0);
}

class UpsertComposerDraftResponse extends $pb.GeneratedMessage {
  factory UpsertComposerDraftResponse({
    ComposerDraft? draft,
  }) {
    final result = UpsertComposerDraftResponse._();
    if (draft != null) result.draft = draft;
    return result;
  }

  UpsertComposerDraftResponse._();

  factory UpsertComposerDraftResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertComposerDraftResponse()..mergeFromBuffer(data, registry);
  factory UpsertComposerDraftResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertComposerDraftResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertComposerDraftResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertComposerDraftResponse.$_createMessage)
    ..aOM<ComposerDraft>(1, _omitFieldNames ? '' : 'draft',
        subBuilder: ComposerDraft.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertComposerDraftResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertComposerDraftResponse copyWith(
          void Function(UpsertComposerDraftResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertComposerDraftResponse))
          as UpsertComposerDraftResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertComposerDraftResponse() / UpsertComposerDraftResponse.new instead')
  static UpsertComposerDraftResponse create() =>
      UpsertComposerDraftResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertComposerDraftResponse._();
  @$core.override
  UpsertComposerDraftResponse createEmptyInstance() =>
      UpsertComposerDraftResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertComposerDraftResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertComposerDraftResponse>(
          UpsertComposerDraftResponse.$_createMessage);
  static UpsertComposerDraftResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ComposerDraft get draft => $_getN(0);
  @$pb.TagNumber(1)
  set draft(ComposerDraft value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDraft() => $_has(0);
  @$pb.TagNumber(1)
  void clearDraft() => $_clearField(1);
  @$pb.TagNumber(1)
  ComposerDraft ensureDraft() => $_ensure(0);
}

class DeleteComposerDraftRequest extends $pb.GeneratedMessage {
  factory DeleteComposerDraftRequest({
    $core.String? draftKey,
  }) {
    final result = DeleteComposerDraftRequest._();
    if (draftKey != null) result.draftKey = draftKey;
    return result;
  }

  DeleteComposerDraftRequest._();

  factory DeleteComposerDraftRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteComposerDraftRequest()..mergeFromBuffer(data, registry);
  factory DeleteComposerDraftRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteComposerDraftRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteComposerDraftRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteComposerDraftRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'draftKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteComposerDraftRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteComposerDraftRequest copyWith(
          void Function(DeleteComposerDraftRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteComposerDraftRequest))
          as DeleteComposerDraftRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteComposerDraftRequest() / DeleteComposerDraftRequest.new instead')
  static DeleteComposerDraftRequest create() => DeleteComposerDraftRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteComposerDraftRequest._();
  @$core.override
  DeleteComposerDraftRequest createEmptyInstance() =>
      DeleteComposerDraftRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteComposerDraftRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteComposerDraftRequest>(
          DeleteComposerDraftRequest.$_createMessage);
  static DeleteComposerDraftRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get draftKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set draftKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDraftKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearDraftKey() => $_clearField(1);
}

class DeleteComposerDraftResponse extends $pb.GeneratedMessage {
  factory DeleteComposerDraftResponse() => DeleteComposerDraftResponse._();

  DeleteComposerDraftResponse._();

  factory DeleteComposerDraftResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteComposerDraftResponse()..mergeFromBuffer(data, registry);
  factory DeleteComposerDraftResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteComposerDraftResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteComposerDraftResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteComposerDraftResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteComposerDraftResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteComposerDraftResponse copyWith(
          void Function(DeleteComposerDraftResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteComposerDraftResponse))
          as DeleteComposerDraftResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteComposerDraftResponse() / DeleteComposerDraftResponse.new instead')
  static DeleteComposerDraftResponse create() =>
      DeleteComposerDraftResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteComposerDraftResponse._();
  @$core.override
  DeleteComposerDraftResponse createEmptyInstance() =>
      DeleteComposerDraftResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteComposerDraftResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteComposerDraftResponse>(
          DeleteComposerDraftResponse.$_createMessage);
  static DeleteComposerDraftResponse? _defaultInstance;
}

/// SessionRightSideState persists a conversation's Right Side workspace layout,
/// module tabs, open file tabs, module view state, and manual browser tabs.
class SessionRightSideState extends $pb.GeneratedMessage {
  factory SessionRightSideState({
    $core.String? sessionId,
    $core.int? schemaVersion,
    $fixnum.Int64? revision,
    $core.String? stateJson,
    $core.String? updatedByClientId,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = SessionRightSideState._();
    if (sessionId != null) result.sessionId = sessionId;
    if (schemaVersion != null) result.schemaVersion = schemaVersion;
    if (revision != null) result.revision = revision;
    if (stateJson != null) result.stateJson = stateJson;
    if (updatedByClientId != null) result.updatedByClientId = updatedByClientId;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    return result;
  }

  SessionRightSideState._();

  factory SessionRightSideState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRightSideState()..mergeFromBuffer(data, registry);
  factory SessionRightSideState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRightSideState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRightSideState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SessionRightSideState.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aI(2, _omitFieldNames ? '' : 'schemaVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'stateJson')
    ..aOS(5, _omitFieldNames ? '' : 'updatedByClientId')
    ..aInt64(6, _omitFieldNames ? '' : 'updatedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRightSideState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRightSideState copyWith(
          void Function(SessionRightSideState) updates) =>
      super.copyWith((message) => updates(message as SessionRightSideState))
          as SessionRightSideState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionRightSideState() / SessionRightSideState.new instead')
  static SessionRightSideState create() => SessionRightSideState._();
  static $pb.GeneratedMessage $_createMessage() => SessionRightSideState._();
  @$core.override
  SessionRightSideState createEmptyInstance() => SessionRightSideState._();
  @$core.pragma('dart2js:noInline')
  static SessionRightSideState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRightSideState>(
          SessionRightSideState.$_createMessage);
  static SessionRightSideState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get schemaVersion => $_getIZ(1);
  @$pb.TagNumber(2)
  set schemaVersion($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSchemaVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearSchemaVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get revision => $_getI64(2);
  @$pb.TagNumber(3)
  set revision($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearRevision() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get stateJson => $_getSZ(3);
  @$pb.TagNumber(4)
  set stateJson($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStateJson() => $_has(3);
  @$pb.TagNumber(4)
  void clearStateJson() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get updatedByClientId => $_getSZ(4);
  @$pb.TagNumber(5)
  set updatedByClientId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUpdatedByClientId() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpdatedByClientId() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get updatedUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUpdatedUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearUpdatedUnixMs() => $_clearField(6);
}

class GetSessionRightSideStateRequest extends $pb.GeneratedMessage {
  factory GetSessionRightSideStateRequest({
    $core.String? sessionId,
  }) {
    final result = GetSessionRightSideStateRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  GetSessionRightSideStateRequest._();

  factory GetSessionRightSideStateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionRightSideStateRequest()..mergeFromBuffer(data, registry);
  factory GetSessionRightSideStateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionRightSideStateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSessionRightSideStateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetSessionRightSideStateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionRightSideStateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionRightSideStateRequest copyWith(
          void Function(GetSessionRightSideStateRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetSessionRightSideStateRequest))
          as GetSessionRightSideStateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSessionRightSideStateRequest() / GetSessionRightSideStateRequest.new instead')
  static GetSessionRightSideStateRequest create() =>
      GetSessionRightSideStateRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSessionRightSideStateRequest._();
  @$core.override
  GetSessionRightSideStateRequest createEmptyInstance() =>
      GetSessionRightSideStateRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSessionRightSideStateRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSessionRightSideStateRequest>(
          GetSessionRightSideStateRequest.$_createMessage);
  static GetSessionRightSideStateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class GetSessionRightSideStateResponse extends $pb.GeneratedMessage {
  factory GetSessionRightSideStateResponse({
    SessionRightSideState? state,
  }) {
    final result = GetSessionRightSideStateResponse._();
    if (state != null) result.state = state;
    return result;
  }

  GetSessionRightSideStateResponse._();

  factory GetSessionRightSideStateResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionRightSideStateResponse()..mergeFromBuffer(data, registry);
  factory GetSessionRightSideStateResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSessionRightSideStateResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSessionRightSideStateResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetSessionRightSideStateResponse.$_createMessage)
    ..aOM<SessionRightSideState>(1, _omitFieldNames ? '' : 'state',
        subBuilder: SessionRightSideState.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionRightSideStateResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSessionRightSideStateResponse copyWith(
          void Function(GetSessionRightSideStateResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetSessionRightSideStateResponse))
          as GetSessionRightSideStateResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSessionRightSideStateResponse() / GetSessionRightSideStateResponse.new instead')
  static GetSessionRightSideStateResponse create() =>
      GetSessionRightSideStateResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSessionRightSideStateResponse._();
  @$core.override
  GetSessionRightSideStateResponse createEmptyInstance() =>
      GetSessionRightSideStateResponse._();
  @$core.pragma('dart2js:noInline')
  static GetSessionRightSideStateResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSessionRightSideStateResponse>(
          GetSessionRightSideStateResponse.$_createMessage);
  static GetSessionRightSideStateResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionRightSideState get state => $_getN(0);
  @$pb.TagNumber(1)
  set state(SessionRightSideState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionRightSideState ensureState() => $_ensure(0);
}

class UpsertSessionRightSideStateRequest extends $pb.GeneratedMessage {
  factory UpsertSessionRightSideStateRequest({
    $core.String? sessionId,
    $core.int? schemaVersion,
    $fixnum.Int64? expectedRevision,
    $core.String? stateJson,
    $core.String? clientId,
  }) {
    final result = UpsertSessionRightSideStateRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (schemaVersion != null) result.schemaVersion = schemaVersion;
    if (expectedRevision != null) result.expectedRevision = expectedRevision;
    if (stateJson != null) result.stateJson = stateJson;
    if (clientId != null) result.clientId = clientId;
    return result;
  }

  UpsertSessionRightSideStateRequest._();

  factory UpsertSessionRightSideStateRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertSessionRightSideStateRequest()..mergeFromBuffer(data, registry);
  factory UpsertSessionRightSideStateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertSessionRightSideStateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertSessionRightSideStateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertSessionRightSideStateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aI(2, _omitFieldNames ? '' : 'schemaVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'expectedRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'stateJson')
    ..aOS(5, _omitFieldNames ? '' : 'clientId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertSessionRightSideStateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertSessionRightSideStateRequest copyWith(
          void Function(UpsertSessionRightSideStateRequest) updates) =>
      super.copyWith((message) =>
              updates(message as UpsertSessionRightSideStateRequest))
          as UpsertSessionRightSideStateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertSessionRightSideStateRequest() / UpsertSessionRightSideStateRequest.new instead')
  static UpsertSessionRightSideStateRequest create() =>
      UpsertSessionRightSideStateRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertSessionRightSideStateRequest._();
  @$core.override
  UpsertSessionRightSideStateRequest createEmptyInstance() =>
      UpsertSessionRightSideStateRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertSessionRightSideStateRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertSessionRightSideStateRequest>(
          UpsertSessionRightSideStateRequest.$_createMessage);
  static UpsertSessionRightSideStateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get schemaVersion => $_getIZ(1);
  @$pb.TagNumber(2)
  set schemaVersion($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSchemaVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearSchemaVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get expectedRevision => $_getI64(2);
  @$pb.TagNumber(3)
  set expectedRevision($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpectedRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedRevision() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get stateJson => $_getSZ(3);
  @$pb.TagNumber(4)
  set stateJson($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStateJson() => $_has(3);
  @$pb.TagNumber(4)
  void clearStateJson() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get clientId => $_getSZ(4);
  @$pb.TagNumber(5)
  set clientId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasClientId() => $_has(4);
  @$pb.TagNumber(5)
  void clearClientId() => $_clearField(5);
}

class UpsertSessionRightSideStateResponse extends $pb.GeneratedMessage {
  factory UpsertSessionRightSideStateResponse({
    SessionRightSideState? state,
    $core.bool? conflict,
  }) {
    final result = UpsertSessionRightSideStateResponse._();
    if (state != null) result.state = state;
    if (conflict != null) result.conflict = conflict;
    return result;
  }

  UpsertSessionRightSideStateResponse._();

  factory UpsertSessionRightSideStateResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertSessionRightSideStateResponse()..mergeFromBuffer(data, registry);
  factory UpsertSessionRightSideStateResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertSessionRightSideStateResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertSessionRightSideStateResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertSessionRightSideStateResponse.$_createMessage)
    ..aOM<SessionRightSideState>(1, _omitFieldNames ? '' : 'state',
        subBuilder: SessionRightSideState.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'conflict')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertSessionRightSideStateResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertSessionRightSideStateResponse copyWith(
          void Function(UpsertSessionRightSideStateResponse) updates) =>
      super.copyWith((message) =>
              updates(message as UpsertSessionRightSideStateResponse))
          as UpsertSessionRightSideStateResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertSessionRightSideStateResponse() / UpsertSessionRightSideStateResponse.new instead')
  static UpsertSessionRightSideStateResponse create() =>
      UpsertSessionRightSideStateResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertSessionRightSideStateResponse._();
  @$core.override
  UpsertSessionRightSideStateResponse createEmptyInstance() =>
      UpsertSessionRightSideStateResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertSessionRightSideStateResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              UpsertSessionRightSideStateResponse>(
          UpsertSessionRightSideStateResponse.$_createMessage);
  static UpsertSessionRightSideStateResponse? _defaultInstance;

  @$pb.TagNumber(1)
  SessionRightSideState get state => $_getN(0);
  @$pb.TagNumber(1)
  set state(SessionRightSideState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);
  @$pb.TagNumber(1)
  SessionRightSideState ensureState() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get conflict => $_getBF(1);
  @$pb.TagNumber(2)
  set conflict($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasConflict() => $_has(1);
  @$pb.TagNumber(2)
  void clearConflict() => $_clearField(2);
}

class DeleteSessionRightSideStateRequest extends $pb.GeneratedMessage {
  factory DeleteSessionRightSideStateRequest({
    $core.String? sessionId,
  }) {
    final result = DeleteSessionRightSideStateRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  DeleteSessionRightSideStateRequest._();

  factory DeleteSessionRightSideStateRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteSessionRightSideStateRequest()..mergeFromBuffer(data, registry);
  factory DeleteSessionRightSideStateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteSessionRightSideStateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteSessionRightSideStateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteSessionRightSideStateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSessionRightSideStateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSessionRightSideStateRequest copyWith(
          void Function(DeleteSessionRightSideStateRequest) updates) =>
      super.copyWith((message) =>
              updates(message as DeleteSessionRightSideStateRequest))
          as DeleteSessionRightSideStateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteSessionRightSideStateRequest() / DeleteSessionRightSideStateRequest.new instead')
  static DeleteSessionRightSideStateRequest create() =>
      DeleteSessionRightSideStateRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteSessionRightSideStateRequest._();
  @$core.override
  DeleteSessionRightSideStateRequest createEmptyInstance() =>
      DeleteSessionRightSideStateRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteSessionRightSideStateRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteSessionRightSideStateRequest>(
          DeleteSessionRightSideStateRequest.$_createMessage);
  static DeleteSessionRightSideStateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);
}

class DeleteSessionRightSideStateResponse extends $pb.GeneratedMessage {
  factory DeleteSessionRightSideStateResponse() =>
      DeleteSessionRightSideStateResponse._();

  DeleteSessionRightSideStateResponse._();

  factory DeleteSessionRightSideStateResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteSessionRightSideStateResponse()..mergeFromBuffer(data, registry);
  factory DeleteSessionRightSideStateResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteSessionRightSideStateResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteSessionRightSideStateResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteSessionRightSideStateResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSessionRightSideStateResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSessionRightSideStateResponse copyWith(
          void Function(DeleteSessionRightSideStateResponse) updates) =>
      super.copyWith((message) =>
              updates(message as DeleteSessionRightSideStateResponse))
          as DeleteSessionRightSideStateResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteSessionRightSideStateResponse() / DeleteSessionRightSideStateResponse.new instead')
  static DeleteSessionRightSideStateResponse create() =>
      DeleteSessionRightSideStateResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteSessionRightSideStateResponse._();
  @$core.override
  DeleteSessionRightSideStateResponse createEmptyInstance() =>
      DeleteSessionRightSideStateResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteSessionRightSideStateResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeleteSessionRightSideStateResponse>(
          DeleteSessionRightSideStateResponse.$_createMessage);
  static DeleteSessionRightSideStateResponse? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
