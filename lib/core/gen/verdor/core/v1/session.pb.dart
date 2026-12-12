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

import 'common.pb.dart' as $1;
import 'project.pb.dart' as $2;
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
  }) {
    final result = ToolUseContentBlock._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (inputJson != null) result.inputJson = inputJson;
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
}

class ToolResultContentBlock extends $pb.GeneratedMessage {
  factory ToolResultContentBlock({
    $core.String? toolCallId,
    $core.String? toolName,
    $core.String? output,
    $core.bool? isError,
  }) {
    final result = ToolResultContentBlock._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (output != null) result.output = output;
    if (isError != null) result.isError = isError;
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

enum ContentBlock_Block {
  text,
  thinking,
  toolUse,
  toolResult,
  attachment,
  notSet
}

class ContentBlock extends $pb.GeneratedMessage {
  factory ContentBlock({
    TextContentBlock? text,
    ThinkingContentBlock? thinking,
    ToolUseContentBlock? toolUse,
    ToolResultContentBlock? toolResult,
    AttachmentContentBlock? attachment,
  }) {
    final result = ContentBlock._();
    if (text != null) result.text = text;
    if (thinking != null) result.thinking = thinking;
    if (toolUse != null) result.toolUse = toolUse;
    if (toolResult != null) result.toolResult = toolResult;
    if (attachment != null) result.attachment = attachment;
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
    0: ContentBlock_Block.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContentBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ContentBlock.$_createMessage)
    ..oo(0, [10, 11, 12, 13, 14])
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
  ContentBlock_Block whichBlock() => _ContentBlock_BlockByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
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
}

class SessionSummary extends $pb.GeneratedMessage {
  factory SessionSummary({
    $core.String? sessionId,
    $core.String? title,
    $core.String? workspaceRoot,
    $core.String? effectiveCwd,
    $core.String? worktreePath,
    $core.String? worktreeBranch,
    $1.HarnessKind? harnessKind,
    $1.HarnessCapabilities? harnessCapabilities,
    $core.String? externalSessionId,
    $1.InstructionSnapshotMeta? instructionMeta,
    $fixnum.Int64? latestSeq,
    $core.String? activeTurnId,
    $1.TurnStatus? turnStatus,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.int? undoCount,
    $core.String? projectId,
    $core.String? projectHash,
    $core.Iterable<$2.ProjectMount>? mountedRepos,
    $core.String? parentSessionId,
    $core.int? subsessionDepth,
    $core.String? subsessionState,
    $core.String? spawnPurpose,
    $core.Iterable<$1.SessionConfigOption>? configOptions,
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
    ..aE<$1.HarnessKind>(7, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOM<$1.HarnessCapabilities>(
        8, _omitFieldNames ? '' : 'harnessCapabilities',
        subBuilder: $1.HarnessCapabilities.$_createMessage)
    ..aOS(9, _omitFieldNames ? '' : 'externalSessionId')
    ..aOM<$1.InstructionSnapshotMeta>(
        10, _omitFieldNames ? '' : 'instructionMeta',
        subBuilder: $1.InstructionSnapshotMeta.$_createMessage)
    ..a<$fixnum.Int64>(
        11, _omitFieldNames ? '' : 'latestSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(12, _omitFieldNames ? '' : 'activeTurnId')
    ..aE<$1.TurnStatus>(13, _omitFieldNames ? '' : 'turnStatus',
        enumValues: $1.TurnStatus.values)
    ..aInt64(14, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(15, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aOS(16, _omitFieldNames ? '' : 'modelProvider')
    ..aOS(17, _omitFieldNames ? '' : 'modelId')
    ..aI(18, _omitFieldNames ? '' : 'undoCount', fieldType: $pb.PbFieldType.OU3)
    ..aOS(19, _omitFieldNames ? '' : 'projectId')
    ..aOS(20, _omitFieldNames ? '' : 'projectHash')
    ..pPM<$2.ProjectMount>(21, _omitFieldNames ? '' : 'mountedRepos',
        subBuilder: $2.ProjectMount.$_createMessage)
    ..aOS(22, _omitFieldNames ? '' : 'parentSessionId')
    ..aI(23, _omitFieldNames ? '' : 'subsessionDepth',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(24, _omitFieldNames ? '' : 'subsessionState')
    ..aOS(25, _omitFieldNames ? '' : 'spawnPurpose')
    ..pPM<$1.SessionConfigOption>(26, _omitFieldNames ? '' : 'configOptions',
        subBuilder: $1.SessionConfigOption.$_createMessage)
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
  $1.HarnessKind get harnessKind => $_getN(6);
  @$pb.TagNumber(7)
  set harnessKind($1.HarnessKind value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasHarnessKind() => $_has(6);
  @$pb.TagNumber(7)
  void clearHarnessKind() => $_clearField(7);

  @$pb.TagNumber(8)
  $1.HarnessCapabilities get harnessCapabilities => $_getN(7);
  @$pb.TagNumber(8)
  set harnessCapabilities($1.HarnessCapabilities value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasHarnessCapabilities() => $_has(7);
  @$pb.TagNumber(8)
  void clearHarnessCapabilities() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.HarnessCapabilities ensureHarnessCapabilities() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.String get externalSessionId => $_getSZ(8);
  @$pb.TagNumber(9)
  set externalSessionId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasExternalSessionId() => $_has(8);
  @$pb.TagNumber(9)
  void clearExternalSessionId() => $_clearField(9);

  @$pb.TagNumber(10)
  $1.InstructionSnapshotMeta get instructionMeta => $_getN(9);
  @$pb.TagNumber(10)
  set instructionMeta($1.InstructionSnapshotMeta value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasInstructionMeta() => $_has(9);
  @$pb.TagNumber(10)
  void clearInstructionMeta() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.InstructionSnapshotMeta ensureInstructionMeta() => $_ensure(9);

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
  $1.TurnStatus get turnStatus => $_getN(12);
  @$pb.TagNumber(13)
  set turnStatus($1.TurnStatus value) => $_setField(13, value);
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
  $pb.PbList<$2.ProjectMount> get mountedRepos => $_getList(20);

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
  $pb.PbList<$1.SessionConfigOption> get configOptions => $_getList(25);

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
}

class CreateSessionRequest extends $pb.GeneratedMessage {
  factory CreateSessionRequest({
    $core.String? workspaceRoot,
    $1.HarnessKind? harnessKind,
    $core.String? title,
    $1.WorktreeMode? worktreeMode,
    $core.String? worktreeBranch,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? harnessOptions,
    $core.String? projectId,
    $core.Iterable<$core.String>? repoIds,
    $core.String? parentSessionId,
    $core.String? spawnPurpose,
    $core.String? providerId,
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
    if (providerId != null) result.providerId = providerId;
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
    ..aE<$1.HarnessKind>(2, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aE<$1.WorktreeMode>(4, _omitFieldNames ? '' : 'worktreeMode',
        enumValues: $1.WorktreeMode.values)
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
    ..aOS(16, _omitFieldNames ? '' : 'providerId')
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
  $1.HarnessKind get harnessKind => $_getN(1);
  @$pb.TagNumber(2)
  set harnessKind($1.HarnessKind value) => $_setField(2, value);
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
  $1.WorktreeMode get worktreeMode => $_getN(3);
  @$pb.TagNumber(4)
  set worktreeMode($1.WorktreeMode value) => $_setField(4, value);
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

  @$pb.TagNumber(16)
  $core.String get providerId => $_getSZ(12);
  @$pb.TagNumber(16)
  set providerId($core.String value) => $_setString(12, value);
  @$pb.TagNumber(16)
  $core.bool hasProviderId() => $_has(12);
  @$pb.TagNumber(16)
  void clearProviderId() => $_clearField(16);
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
  }) {
    final result = BootstrapStepEvent._();
    if (phase != null) result.phase = phase;
    if (status != null) result.status = status;
    if (target != null) result.target = target;
    if (detail != null) result.detail = detail;
    if (durationMs != null) result.durationMs = durationMs;
    if (errorMessage != null) result.errorMessage = errorMessage;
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
}

class BootstrapAuthRequiredEvent extends $pb.GeneratedMessage {
  factory BootstrapAuthRequiredEvent({
    $core.String? providerId,
    $core.String? providerName,
    $core.String? reason,
    $core.String? authUrl,
    $core.String? failedPhase,
    $core.Iterable<$1.HarnessAuthMethod>? authMethods,
  }) {
    final result = BootstrapAuthRequiredEvent._();
    if (providerId != null) result.providerId = providerId;
    if (providerName != null) result.providerName = providerName;
    if (reason != null) result.reason = reason;
    if (authUrl != null) result.authUrl = authUrl;
    if (failedPhase != null) result.failedPhase = failedPhase;
    if (authMethods != null) result.authMethods.addAll(authMethods);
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
    ..pPM<$1.HarnessAuthMethod>(6, _omitFieldNames ? '' : 'authMethods',
        subBuilder: $1.HarnessAuthMethod.$_createMessage)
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
  $pb.PbList<$1.HarnessAuthMethod> get authMethods => $_getList(5);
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
    $core.Iterable<$1.SlashCommandInfo>? availableCommands,
    SessionRecap? recap,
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
    ..pPM<$1.SlashCommandInfo>(9, _omitFieldNames ? '' : 'availableCommands',
        subBuilder: $1.SlashCommandInfo.$_createMessage)
    ..aOM<SessionRecap>(10, _omitFieldNames ? '' : 'recap',
        subBuilder: SessionRecap.$_createMessage)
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
  $pb.PbList<$1.SlashCommandInfo> get availableCommands => $_getList(8);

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
  }) {
    final result = SessionRecap._();
    if (throughTurnId != null) result.throughTurnId = throughTurnId;
    if (throughSeq != null) result.throughSeq = throughSeq;
    if (generatedUnixMs != null) result.generatedUnixMs = generatedUnixMs;
    if (partial != null) result.partial = partial;
    if (done != null) result.done.addAll(done);
    if (next != null) result.next.addAll(next);
    if (blockers != null) result.blockers.addAll(blockers);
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
  }) {
    final result = ListSessionMessagesResponse._();
    if (messages != null) result.messages.addAll(messages);
    if (hasMore != null) result.hasMore = hasMore;
    if (oldestSeq != null) result.oldestSeq = oldestSeq;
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
      35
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
}

class WatchAttachedEvent extends $pb.GeneratedMessage {
  factory WatchAttachedEvent({
    $core.String? daemonEpoch,
    $fixnum.Int64? latestSeq,
    $fixnum.Int64? replayFromSeq,
    $1.HarnessKind? harnessKind,
    $1.HarnessCapabilities? harnessCapabilities,
    $core.String? activeTurnId,
    $1.TurnStatus? turnStatus,
    $core.Iterable<PendingApproval>? pendingApprovals,
    $core.Iterable<$1.SessionConfigOption>? configOptions,
    $core.Iterable<ExternalSubagentSnapshot>? externalSubagents,
    $core.Iterable<$1.SlashCommandInfo>? availableCommands,
    $core.String? providerId,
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
    if (providerId != null) result.providerId = providerId;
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
    ..aE<$1.HarnessKind>(4, _omitFieldNames ? '' : 'harnessKind',
        enumValues: $1.HarnessKind.values)
    ..aOM<$1.HarnessCapabilities>(
        5, _omitFieldNames ? '' : 'harnessCapabilities',
        subBuilder: $1.HarnessCapabilities.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'activeTurnId')
    ..aE<$1.TurnStatus>(7, _omitFieldNames ? '' : 'turnStatus',
        enumValues: $1.TurnStatus.values)
    ..pPM<PendingApproval>(8, _omitFieldNames ? '' : 'pendingApprovals',
        subBuilder: PendingApproval.$_createMessage)
    ..pPM<$1.SessionConfigOption>(9, _omitFieldNames ? '' : 'configOptions',
        subBuilder: $1.SessionConfigOption.$_createMessage)
    ..pPM<ExternalSubagentSnapshot>(
        10, _omitFieldNames ? '' : 'externalSubagents',
        subBuilder: ExternalSubagentSnapshot.$_createMessage)
    ..pPM<$1.SlashCommandInfo>(11, _omitFieldNames ? '' : 'availableCommands',
        subBuilder: $1.SlashCommandInfo.$_createMessage)
    ..aOS(13, _omitFieldNames ? '' : 'providerId')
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
  $1.HarnessKind get harnessKind => $_getN(3);
  @$pb.TagNumber(4)
  set harnessKind($1.HarnessKind value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasHarnessKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearHarnessKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.HarnessCapabilities get harnessCapabilities => $_getN(4);
  @$pb.TagNumber(5)
  set harnessCapabilities($1.HarnessCapabilities value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasHarnessCapabilities() => $_has(4);
  @$pb.TagNumber(5)
  void clearHarnessCapabilities() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.HarnessCapabilities ensureHarnessCapabilities() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.String get activeTurnId => $_getSZ(5);
  @$pb.TagNumber(6)
  set activeTurnId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasActiveTurnId() => $_has(5);
  @$pb.TagNumber(6)
  void clearActiveTurnId() => $_clearField(6);

  @$pb.TagNumber(7)
  $1.TurnStatus get turnStatus => $_getN(6);
  @$pb.TagNumber(7)
  set turnStatus($1.TurnStatus value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasTurnStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearTurnStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<PendingApproval> get pendingApprovals => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<$1.SessionConfigOption> get configOptions => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<ExternalSubagentSnapshot> get externalSubagents => $_getList(9);

  @$pb.TagNumber(11)
  $pb.PbList<$1.SlashCommandInfo> get availableCommands => $_getList(10);

  @$pb.TagNumber(13)
  $core.String get providerId => $_getSZ(11);
  @$pb.TagNumber(13)
  set providerId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(13)
  $core.bool hasProviderId() => $_has(11);
  @$pb.TagNumber(13)
  void clearProviderId() => $_clearField(13);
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
  }) {
    final result = StreamGapEvent._();
    if (requestedAfterSeq != null) result.requestedAfterSeq = requestedAfterSeq;
    if (earliestAvailableSeq != null)
      result.earliestAvailableSeq = earliestAvailableSeq;
    if (latestSeq != null) result.latestSeq = latestSeq;
    if (reason != null) result.reason = reason;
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
  }) {
    final result = UserTurnCommittedEvent._();
    if (messageId != null) result.messageId = messageId;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (clientId != null) result.clientId = clientId;
    if (prompt != null) result.prompt = prompt;
    if (mentions != null) result.mentions.addAll(mentions);
    if (attachments != null) result.attachments.addAll(attachments);
    if (requestedModel != null) result.requestedModel = requestedModel;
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
}

class SteerCommittedEvent extends $pb.GeneratedMessage {
  factory SteerCommittedEvent({
    $core.String? clientCmdId,
    $core.String? clientId,
    $core.String? text,
  }) {
    final result = SteerCommittedEvent._();
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (clientId != null) result.clientId = clientId;
    if (text != null) result.text = text;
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
  }) {
    final result = ToolCallStartedEvent._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (inputJson != null) result.inputJson = inputJson;
    if (subagentId != null) result.subagentId = subagentId;
    if (parentToolCallId != null) result.parentToolCallId = parentToolCallId;
    if (linkedSubagentId != null) result.linkedSubagentId = linkedSubagentId;
    if (recognitionTier != null) result.recognitionTier = recognitionTier;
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
  }) {
    final result = ToolCallCompletedEvent._();
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (toolName != null) result.toolName = toolName;
    if (output != null) result.output = output;
    if (isError != null) result.isError = isError;
    if (durationMs != null) result.durationMs = durationMs;
    if (subagentId != null) result.subagentId = subagentId;
    if (linkedSubagentId != null) result.linkedSubagentId = linkedSubagentId;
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
    $1.ApprovalDecisionKind? decision,
    $core.String? updatedInputJson,
    $core.String? reason,
    $core.String? resolvedByClientId,
  }) {
    final result = ApprovalResolvedEvent._();
    if (approvalId != null) result.approvalId = approvalId;
    if (toolCallId != null) result.toolCallId = toolCallId;
    if (decision != null) result.decision = decision;
    if (updatedInputJson != null) result.updatedInputJson = updatedInputJson;
    if (reason != null) result.reason = reason;
    if (resolvedByClientId != null)
      result.resolvedByClientId = resolvedByClientId;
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
    ..aE<$1.ApprovalDecisionKind>(3, _omitFieldNames ? '' : 'decision',
        enumValues: $1.ApprovalDecisionKind.values)
    ..aOS(4, _omitFieldNames ? '' : 'updatedInputJson')
    ..aOS(5, _omitFieldNames ? '' : 'reason')
    ..aOS(6, _omitFieldNames ? '' : 'resolvedByClientId')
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
  $1.ApprovalDecisionKind get decision => $_getN(2);
  @$pb.TagNumber(3)
  set decision($1.ApprovalDecisionKind value) => $_setField(3, value);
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
}

class UsageUpdatedEvent extends $pb.GeneratedMessage {
  factory UsageUpdatedEvent({
    $1.UsageMetrics? turnUsage,
    $1.UsageMetrics? sessionTotal,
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
    ..aOM<$1.UsageMetrics>(1, _omitFieldNames ? '' : 'turnUsage',
        subBuilder: $1.UsageMetrics.$_createMessage)
    ..aOM<$1.UsageMetrics>(2, _omitFieldNames ? '' : 'sessionTotal',
        subBuilder: $1.UsageMetrics.$_createMessage)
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
  $1.UsageMetrics get turnUsage => $_getN(0);
  @$pb.TagNumber(1)
  set turnUsage($1.UsageMetrics value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTurnUsage() => $_has(0);
  @$pb.TagNumber(1)
  void clearTurnUsage() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.UsageMetrics ensureTurnUsage() => $_ensure(0);

  @$pb.TagNumber(2)
  $1.UsageMetrics get sessionTotal => $_getN(1);
  @$pb.TagNumber(2)
  set sessionTotal($1.UsageMetrics value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionTotal() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionTotal() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.UsageMetrics ensureSessionTotal() => $_ensure(1);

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
    $1.TurnStatus? status,
    $core.String? errorMessage,
    $1.UsageMetrics? turnUsage,
    $core.int? undoCount,
    ContextWindowMetrics? contextWindow,
  }) {
    final result = TurnSettledEvent._();
    if (status != null) result.status = status;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (turnUsage != null) result.turnUsage = turnUsage;
    if (undoCount != null) result.undoCount = undoCount;
    if (contextWindow != null) result.contextWindow = contextWindow;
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
    ..aE<$1.TurnStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $1.TurnStatus.values)
    ..aOS(2, _omitFieldNames ? '' : 'errorMessage')
    ..aOM<$1.UsageMetrics>(3, _omitFieldNames ? '' : 'turnUsage',
        subBuilder: $1.UsageMetrics.$_createMessage)
    ..aI(4, _omitFieldNames ? '' : 'undoCount', fieldType: $pb.PbFieldType.OU3)
    ..aOM<ContextWindowMetrics>(5, _omitFieldNames ? '' : 'contextWindow',
        subBuilder: ContextWindowMetrics.$_createMessage)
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
  $1.TurnStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status($1.TurnStatus value) => $_setField(1, value);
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
  $1.UsageMetrics get turnUsage => $_getN(2);
  @$pb.TagNumber(3)
  set turnUsage($1.UsageMetrics value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTurnUsage() => $_has(2);
  @$pb.TagNumber(3)
  void clearTurnUsage() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.UsageMetrics ensureTurnUsage() => $_ensure(2);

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
  }) {
    final result = SystemNoticeEvent._();
    if (level != null) result.level = level;
    if (code != null) result.code = code;
    if (message != null) result.message = message;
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
}

class ConfigOptionsUpdatedEvent extends $pb.GeneratedMessage {
  factory ConfigOptionsUpdatedEvent({
    $core.Iterable<$1.SessionConfigOption>? configOptions,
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
    ..pPM<$1.SessionConfigOption>(1, _omitFieldNames ? '' : 'configOptions',
        subBuilder: $1.SessionConfigOption.$_createMessage)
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
  $pb.PbList<$1.SessionConfigOption> get configOptions => $_getList(0);
}

class QueueUpdatedEvent extends $pb.GeneratedMessage {
  factory QueueUpdatedEvent({
    $core.Iterable<$core.String>? steering,
    $core.Iterable<$core.String>? followUp,
  }) {
    final result = QueueUpdatedEvent._();
    if (steering != null) result.steering.addAll(steering);
    if (followUp != null) result.followUp.addAll(followUp);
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
  }) {
    final result = CompactionUpdatedEvent._();
    if (compactionId != null) result.compactionId = compactionId;
    if (status != null) result.status = status;
    if (summary != null) result.summary = summary;
    if (errorMessage != null) result.errorMessage = errorMessage;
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
}

class AvailableCommandsUpdatedEvent extends $pb.GeneratedMessage {
  factory AvailableCommandsUpdatedEvent({
    $core.Iterable<$1.SlashCommandInfo>? commands,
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
    ..pPM<$1.SlashCommandInfo>(1, _omitFieldNames ? '' : 'commands',
        subBuilder: $1.SlashCommandInfo.$_createMessage)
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
  $pb.PbList<$1.SlashCommandInfo> get commands => $_getList(0);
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
  notSet
}

class SendSessionCommandRequest extends $pb.GeneratedMessage {
  factory SendSessionCommandRequest({
    $core.String? sessionId,
    $core.String? clientCmdId,
    SubmitTurnCommand? submitTurn,
    SteerCommand? steer,
    FollowUpCommand? followUp,
    InterruptCommand? interrupt,
    ResolveApprovalCommand? resolveApproval,
    SlashCommand? slashCommand,
    SetSessionConfigOptionCommand? setConfigOption,
    ClearQueueCommand? clearQueue,
    CancelSubagentCommand? cancelSubagent,
  }) {
    final result = SendSessionCommandRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (clientCmdId != null) result.clientCmdId = clientCmdId;
    if (submitTurn != null) result.submitTurn = submitTurn;
    if (steer != null) result.steer = steer;
    if (followUp != null) result.followUp = followUp;
    if (interrupt != null) result.interrupt = interrupt;
    if (resolveApproval != null) result.resolveApproval = resolveApproval;
    if (slashCommand != null) result.slashCommand = slashCommand;
    if (setConfigOption != null) result.setConfigOption = setConfigOption;
    if (clearQueue != null) result.clearQueue = clearQueue;
    if (cancelSubagent != null) result.cancelSubagent = cancelSubagent;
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
    0: SendSessionCommandRequest_Command.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendSessionCommandRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SendSessionCommandRequest.$_createMessage)
    ..oo(0, [10, 11, 12, 13, 14, 15, 16, 17, 18])
    ..aOS(1, _omitFieldNames ? '' : 'sessionId')
    ..aOS(2, _omitFieldNames ? '' : 'clientCmdId')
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

  @$pb.TagNumber(10)
  SubmitTurnCommand get submitTurn => $_getN(2);
  @$pb.TagNumber(10)
  set submitTurn(SubmitTurnCommand value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasSubmitTurn() => $_has(2);
  @$pb.TagNumber(10)
  void clearSubmitTurn() => $_clearField(10);
  @$pb.TagNumber(10)
  SubmitTurnCommand ensureSubmitTurn() => $_ensure(2);

  @$pb.TagNumber(11)
  SteerCommand get steer => $_getN(3);
  @$pb.TagNumber(11)
  set steer(SteerCommand value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasSteer() => $_has(3);
  @$pb.TagNumber(11)
  void clearSteer() => $_clearField(11);
  @$pb.TagNumber(11)
  SteerCommand ensureSteer() => $_ensure(3);

  @$pb.TagNumber(12)
  FollowUpCommand get followUp => $_getN(4);
  @$pb.TagNumber(12)
  set followUp(FollowUpCommand value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasFollowUp() => $_has(4);
  @$pb.TagNumber(12)
  void clearFollowUp() => $_clearField(12);
  @$pb.TagNumber(12)
  FollowUpCommand ensureFollowUp() => $_ensure(4);

  @$pb.TagNumber(13)
  InterruptCommand get interrupt => $_getN(5);
  @$pb.TagNumber(13)
  set interrupt(InterruptCommand value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasInterrupt() => $_has(5);
  @$pb.TagNumber(13)
  void clearInterrupt() => $_clearField(13);
  @$pb.TagNumber(13)
  InterruptCommand ensureInterrupt() => $_ensure(5);

  @$pb.TagNumber(14)
  ResolveApprovalCommand get resolveApproval => $_getN(6);
  @$pb.TagNumber(14)
  set resolveApproval(ResolveApprovalCommand value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasResolveApproval() => $_has(6);
  @$pb.TagNumber(14)
  void clearResolveApproval() => $_clearField(14);
  @$pb.TagNumber(14)
  ResolveApprovalCommand ensureResolveApproval() => $_ensure(6);

  @$pb.TagNumber(15)
  SlashCommand get slashCommand => $_getN(7);
  @$pb.TagNumber(15)
  set slashCommand(SlashCommand value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasSlashCommand() => $_has(7);
  @$pb.TagNumber(15)
  void clearSlashCommand() => $_clearField(15);
  @$pb.TagNumber(15)
  SlashCommand ensureSlashCommand() => $_ensure(7);

  @$pb.TagNumber(16)
  SetSessionConfigOptionCommand get setConfigOption => $_getN(8);
  @$pb.TagNumber(16)
  set setConfigOption(SetSessionConfigOptionCommand value) =>
      $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasSetConfigOption() => $_has(8);
  @$pb.TagNumber(16)
  void clearSetConfigOption() => $_clearField(16);
  @$pb.TagNumber(16)
  SetSessionConfigOptionCommand ensureSetConfigOption() => $_ensure(8);

  @$pb.TagNumber(17)
  ClearQueueCommand get clearQueue => $_getN(9);
  @$pb.TagNumber(17)
  set clearQueue(ClearQueueCommand value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasClearQueue() => $_has(9);
  @$pb.TagNumber(17)
  void clearClearQueue() => $_clearField(17);
  @$pb.TagNumber(17)
  ClearQueueCommand ensureClearQueue() => $_ensure(9);

  @$pb.TagNumber(18)
  CancelSubagentCommand get cancelSubagent => $_getN(10);
  @$pb.TagNumber(18)
  set cancelSubagent(CancelSubagentCommand value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasCancelSubagent() => $_has(10);
  @$pb.TagNumber(18)
  void clearCancelSubagent() => $_clearField(18);
  @$pb.TagNumber(18)
  CancelSubagentCommand ensureCancelSubagent() => $_ensure(10);
}

class SubmitTurnCommand extends $pb.GeneratedMessage {
  factory SubmitTurnCommand({
    $core.String? prompt,
    $core.Iterable<$core.String>? mentions,
    $core.String? modelProvider,
    $core.String? modelId,
    $core.Iterable<TurnAttachment>? attachments,
  }) {
    final result = SubmitTurnCommand._();
    if (prompt != null) result.prompt = prompt;
    if (mentions != null) result.mentions.addAll(mentions);
    if (modelProvider != null) result.modelProvider = modelProvider;
    if (modelId != null) result.modelId = modelId;
    if (attachments != null) result.attachments.addAll(attachments);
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
}

class SteerCommand extends $pb.GeneratedMessage {
  factory SteerCommand({
    $core.String? text,
  }) {
    final result = SteerCommand._();
    if (text != null) result.text = text;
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
}

class FollowUpCommand extends $pb.GeneratedMessage {
  factory FollowUpCommand({
    $core.String? text,
  }) {
    final result = FollowUpCommand._();
    if (text != null) result.text = text;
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
    $1.ApprovalDecisionKind? decision,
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
    ..aE<$1.ApprovalDecisionKind>(2, _omitFieldNames ? '' : 'decision',
        enumValues: $1.ApprovalDecisionKind.values)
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
  $1.ApprovalDecisionKind get decision => $_getN(1);
  @$pb.TagNumber(2)
  set decision($1.ApprovalDecisionKind value) => $_setField(2, value);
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
    $1.CommandAckStatus? status,
    $fixnum.Int64? seq,
    $core.String? turnId,
    $core.String? message,
    $core.String? resolvedByClientId,
    $core.Iterable<$core.String>? clearedSteering,
    $core.Iterable<$core.String>? clearedFollowUp,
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
    ..aE<$1.CommandAckStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $1.CommandAckStatus.values)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'turnId')
    ..aOS(4, _omitFieldNames ? '' : 'message')
    ..aOS(5, _omitFieldNames ? '' : 'resolvedByClientId')
    ..pPS(6, _omitFieldNames ? '' : 'clearedSteering')
    ..pPS(7, _omitFieldNames ? '' : 'clearedFollowUp')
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
  $1.CommandAckStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status($1.CommandAckStatus value) => $_setField(1, value);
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
}

class SessionTagDefinition extends $pb.GeneratedMessage {
  factory SessionTagDefinition({
    $core.String? tagId,
    $core.String? name,
    $core.String? icon,
    $core.String? colorToken,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = SessionTagDefinition._();
    if (tagId != null) result.tagId = tagId;
    if (name != null) result.name = name;
    if (icon != null) result.icon = icon;
    if (colorToken != null) result.colorToken = colorToken;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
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
}

class ArchiveSessionRequest extends $pb.GeneratedMessage {
  factory ArchiveSessionRequest({
    $core.String? sessionId,
    $core.bool? force,
    $core.bool? reclaimWorktree,
  }) {
    final result = ArchiveSessionRequest._();
    if (sessionId != null) result.sessionId = sessionId;
    if (force != null) result.force = force;
    if (reclaimWorktree != null) result.reclaimWorktree = reclaimWorktree;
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

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
