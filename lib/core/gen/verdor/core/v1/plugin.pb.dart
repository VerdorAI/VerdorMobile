// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/plugin.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'plugin.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'plugin.pbenum.dart';

class PreviewLinkRequest extends $pb.GeneratedMessage {
  factory PreviewLinkRequest({
    $core.String? url,
    $core.String? workspaceId,
    $core.String? locale,
    $core.bool? allowWebPreview,
  }) {
    final result = PreviewLinkRequest._();
    if (url != null) result.url = url;
    if (workspaceId != null) result.workspaceId = workspaceId;
    if (locale != null) result.locale = locale;
    if (allowWebPreview != null) result.allowWebPreview = allowWebPreview;
    return result;
  }

  PreviewLinkRequest._();

  factory PreviewLinkRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewLinkRequest()..mergeFromBuffer(data, registry);
  factory PreviewLinkRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewLinkRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PreviewLinkRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PreviewLinkRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'url')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceId')
    ..aOS(3, _omitFieldNames ? '' : 'locale')
    ..aOB(4, _omitFieldNames ? '' : 'allowWebPreview')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewLinkRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewLinkRequest copyWith(void Function(PreviewLinkRequest) updates) =>
      super.copyWith((message) => updates(message as PreviewLinkRequest))
          as PreviewLinkRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PreviewLinkRequest() / PreviewLinkRequest.new instead')
  static PreviewLinkRequest create() => PreviewLinkRequest._();
  static $pb.GeneratedMessage $_createMessage() => PreviewLinkRequest._();
  @$core.override
  PreviewLinkRequest createEmptyInstance() => PreviewLinkRequest._();
  @$core.pragma('dart2js:noInline')
  static PreviewLinkRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PreviewLinkRequest>(
          PreviewLinkRequest.$_createMessage);
  static PreviewLinkRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get url => $_getSZ(0);
  @$pb.TagNumber(1)
  set url($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearUrl() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get locale => $_getSZ(2);
  @$pb.TagNumber(3)
  set locale($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLocale() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocale() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get allowWebPreview => $_getBF(3);
  @$pb.TagNumber(4)
  set allowWebPreview($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAllowWebPreview() => $_has(3);
  @$pb.TagNumber(4)
  void clearAllowWebPreview() => $_clearField(4);
}

class LinkCardBadge extends $pb.GeneratedMessage {
  factory LinkCardBadge({
    $core.String? text,
    LinkCardTone? tone,
    $core.String? icon,
  }) {
    final result = LinkCardBadge._();
    if (text != null) result.text = text;
    if (tone != null) result.tone = tone;
    if (icon != null) result.icon = icon;
    return result;
  }

  LinkCardBadge._();

  factory LinkCardBadge.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardBadge()..mergeFromBuffer(data, registry);
  factory LinkCardBadge.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardBadge()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinkCardBadge',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LinkCardBadge.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..aE<LinkCardTone>(2, _omitFieldNames ? '' : 'tone',
        enumValues: LinkCardTone.values)
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardBadge clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardBadge copyWith(void Function(LinkCardBadge) updates) =>
      super.copyWith((message) => updates(message as LinkCardBadge))
          as LinkCardBadge;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LinkCardBadge() / LinkCardBadge.new instead')
  static LinkCardBadge create() => LinkCardBadge._();
  static $pb.GeneratedMessage $_createMessage() => LinkCardBadge._();
  @$core.override
  LinkCardBadge createEmptyInstance() => LinkCardBadge._();
  @$core.pragma('dart2js:noInline')
  static LinkCardBadge getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LinkCardBadge>(
          LinkCardBadge.$_createMessage);
  static LinkCardBadge? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);

  @$pb.TagNumber(2)
  LinkCardTone get tone => $_getN(1);
  @$pb.TagNumber(2)
  set tone(LinkCardTone value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTone() => $_has(1);
  @$pb.TagNumber(2)
  void clearTone() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);
}

class LinkCardField extends $pb.GeneratedMessage {
  factory LinkCardField({
    $core.String? label,
    $core.String? value,
    $core.bool? mono,
  }) {
    final result = LinkCardField._();
    if (label != null) result.label = label;
    if (value != null) result.value = value;
    if (mono != null) result.mono = mono;
    return result;
  }

  LinkCardField._();

  factory LinkCardField.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardField()..mergeFromBuffer(data, registry);
  factory LinkCardField.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardField()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinkCardField',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LinkCardField.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'label')
    ..aOS(2, _omitFieldNames ? '' : 'value')
    ..aOB(3, _omitFieldNames ? '' : 'mono')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardField clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardField copyWith(void Function(LinkCardField) updates) =>
      super.copyWith((message) => updates(message as LinkCardField))
          as LinkCardField;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LinkCardField() / LinkCardField.new instead')
  static LinkCardField create() => LinkCardField._();
  static $pb.GeneratedMessage $_createMessage() => LinkCardField._();
  @$core.override
  LinkCardField createEmptyInstance() => LinkCardField._();
  @$core.pragma('dart2js:noInline')
  static LinkCardField getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LinkCardField>(
          LinkCardField.$_createMessage);
  static LinkCardField? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get label => $_getSZ(0);
  @$pb.TagNumber(1)
  set label($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get value => $_getSZ(1);
  @$pb.TagNumber(2)
  set value($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get mono => $_getBF(2);
  @$pb.TagNumber(3)
  set mono($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMono() => $_has(2);
  @$pb.TagNumber(3)
  void clearMono() => $_clearField(3);
}

class LinkCardAuthor extends $pb.GeneratedMessage {
  factory LinkCardAuthor({
    $core.String? name,
    $core.String? avatarDataUrl,
  }) {
    final result = LinkCardAuthor._();
    if (name != null) result.name = name;
    if (avatarDataUrl != null) result.avatarDataUrl = avatarDataUrl;
    return result;
  }

  LinkCardAuthor._();

  factory LinkCardAuthor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardAuthor()..mergeFromBuffer(data, registry);
  factory LinkCardAuthor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardAuthor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinkCardAuthor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LinkCardAuthor.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'avatarDataUrl')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardAuthor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardAuthor copyWith(void Function(LinkCardAuthor) updates) =>
      super.copyWith((message) => updates(message as LinkCardAuthor))
          as LinkCardAuthor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LinkCardAuthor() / LinkCardAuthor.new instead')
  static LinkCardAuthor create() => LinkCardAuthor._();
  static $pb.GeneratedMessage $_createMessage() => LinkCardAuthor._();
  @$core.override
  LinkCardAuthor createEmptyInstance() => LinkCardAuthor._();
  @$core.pragma('dart2js:noInline')
  static LinkCardAuthor getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LinkCardAuthor>(
          LinkCardAuthor.$_createMessage);
  static LinkCardAuthor? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get avatarDataUrl => $_getSZ(1);
  @$pb.TagNumber(2)
  set avatarDataUrl($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAvatarDataUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearAvatarDataUrl() => $_clearField(2);
}

class LinkCardDiffStats extends $pb.GeneratedMessage {
  factory LinkCardDiffStats({
    $core.int? additions,
    $core.int? deletions,
  }) {
    final result = LinkCardDiffStats._();
    if (additions != null) result.additions = additions;
    if (deletions != null) result.deletions = deletions;
    return result;
  }

  LinkCardDiffStats._();

  factory LinkCardDiffStats.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardDiffStats()..mergeFromBuffer(data, registry);
  factory LinkCardDiffStats.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardDiffStats()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinkCardDiffStats',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LinkCardDiffStats.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'additions', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'deletions', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardDiffStats clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardDiffStats copyWith(void Function(LinkCardDiffStats) updates) =>
      super.copyWith((message) => updates(message as LinkCardDiffStats))
          as LinkCardDiffStats;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LinkCardDiffStats() / LinkCardDiffStats.new instead')
  static LinkCardDiffStats create() => LinkCardDiffStats._();
  static $pb.GeneratedMessage $_createMessage() => LinkCardDiffStats._();
  @$core.override
  LinkCardDiffStats createEmptyInstance() => LinkCardDiffStats._();
  @$core.pragma('dart2js:noInline')
  static LinkCardDiffStats getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LinkCardDiffStats>(
          LinkCardDiffStats.$_createMessage);
  static LinkCardDiffStats? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get additions => $_getIZ(0);
  @$pb.TagNumber(1)
  set additions($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAdditions() => $_has(0);
  @$pb.TagNumber(1)
  void clearAdditions() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get deletions => $_getIZ(1);
  @$pb.TagNumber(2)
  set deletions($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeletions() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeletions() => $_clearField(2);
}

class LinkCardCanvasSlot extends $pb.GeneratedMessage {
  factory LinkCardCanvasSlot({
    $core.String? sduiViewJson,
    $core.String? iframePath,
    $core.String? fallbackSummary,
    $core.int? maxHeightPx,
  }) {
    final result = LinkCardCanvasSlot._();
    if (sduiViewJson != null) result.sduiViewJson = sduiViewJson;
    if (iframePath != null) result.iframePath = iframePath;
    if (fallbackSummary != null) result.fallbackSummary = fallbackSummary;
    if (maxHeightPx != null) result.maxHeightPx = maxHeightPx;
    return result;
  }

  LinkCardCanvasSlot._();

  factory LinkCardCanvasSlot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardCanvasSlot()..mergeFromBuffer(data, registry);
  factory LinkCardCanvasSlot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCardCanvasSlot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinkCardCanvasSlot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LinkCardCanvasSlot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sduiViewJson')
    ..aOS(2, _omitFieldNames ? '' : 'iframePath')
    ..aOS(3, _omitFieldNames ? '' : 'fallbackSummary')
    ..aI(4, _omitFieldNames ? '' : 'maxHeightPx',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardCanvasSlot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCardCanvasSlot copyWith(void Function(LinkCardCanvasSlot) updates) =>
      super.copyWith((message) => updates(message as LinkCardCanvasSlot))
          as LinkCardCanvasSlot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LinkCardCanvasSlot() / LinkCardCanvasSlot.new instead')
  static LinkCardCanvasSlot create() => LinkCardCanvasSlot._();
  static $pb.GeneratedMessage $_createMessage() => LinkCardCanvasSlot._();
  @$core.override
  LinkCardCanvasSlot createEmptyInstance() => LinkCardCanvasSlot._();
  @$core.pragma('dart2js:noInline')
  static LinkCardCanvasSlot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LinkCardCanvasSlot>(
          LinkCardCanvasSlot.$_createMessage);
  static LinkCardCanvasSlot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sduiViewJson => $_getSZ(0);
  @$pb.TagNumber(1)
  set sduiViewJson($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSduiViewJson() => $_has(0);
  @$pb.TagNumber(1)
  void clearSduiViewJson() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get iframePath => $_getSZ(1);
  @$pb.TagNumber(2)
  set iframePath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIframePath() => $_has(1);
  @$pb.TagNumber(2)
  void clearIframePath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get fallbackSummary => $_getSZ(2);
  @$pb.TagNumber(3)
  set fallbackSummary($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFallbackSummary() => $_has(2);
  @$pb.TagNumber(3)
  void clearFallbackSummary() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get maxHeightPx => $_getIZ(3);
  @$pb.TagNumber(4)
  set maxHeightPx($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMaxHeightPx() => $_has(3);
  @$pb.TagNumber(4)
  void clearMaxHeightPx() => $_clearField(4);
}

class LinkCard extends $pb.GeneratedMessage {
  factory LinkCard({
    LinkCardTemplate? template,
    $core.String? label,
    $core.String? end,
    $core.String? title,
    $core.String? subtitle,
    $core.String? body,
    $core.Iterable<LinkCardBadge>? badges,
    $core.Iterable<LinkCardField>? fields,
    $core.String? mediaDataUrl,
    $core.int? mediaWidth,
    $core.int? mediaHeight,
    $core.String? footerText,
    $core.String? footerIconDataUrl,
    $core.String? canonicalUrl,
    LinkCardAuthor? author,
    LinkCardDiffStats? diffStats,
    LinkCardCanvasSlot? canvasSlot,
  }) {
    final result = LinkCard._();
    if (template != null) result.template = template;
    if (label != null) result.label = label;
    if (end != null) result.end = end;
    if (title != null) result.title = title;
    if (subtitle != null) result.subtitle = subtitle;
    if (body != null) result.body = body;
    if (badges != null) result.badges.addAll(badges);
    if (fields != null) result.fields.addAll(fields);
    if (mediaDataUrl != null) result.mediaDataUrl = mediaDataUrl;
    if (mediaWidth != null) result.mediaWidth = mediaWidth;
    if (mediaHeight != null) result.mediaHeight = mediaHeight;
    if (footerText != null) result.footerText = footerText;
    if (footerIconDataUrl != null) result.footerIconDataUrl = footerIconDataUrl;
    if (canonicalUrl != null) result.canonicalUrl = canonicalUrl;
    if (author != null) result.author = author;
    if (diffStats != null) result.diffStats = diffStats;
    if (canvasSlot != null) result.canvasSlot = canvasSlot;
    return result;
  }

  LinkCard._();

  factory LinkCard.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCard()..mergeFromBuffer(data, registry);
  factory LinkCard.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkCard()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinkCard',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LinkCard.$_createMessage)
    ..aE<LinkCardTemplate>(1, _omitFieldNames ? '' : 'template',
        enumValues: LinkCardTemplate.values)
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'end')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'subtitle')
    ..aOS(6, _omitFieldNames ? '' : 'body')
    ..pPM<LinkCardBadge>(7, _omitFieldNames ? '' : 'badges',
        subBuilder: LinkCardBadge.$_createMessage)
    ..pPM<LinkCardField>(8, _omitFieldNames ? '' : 'fields',
        subBuilder: LinkCardField.$_createMessage)
    ..aOS(9, _omitFieldNames ? '' : 'mediaDataUrl')
    ..aI(10, _omitFieldNames ? '' : 'mediaWidth',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(11, _omitFieldNames ? '' : 'mediaHeight',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(12, _omitFieldNames ? '' : 'footerText')
    ..aOS(13, _omitFieldNames ? '' : 'footerIconDataUrl')
    ..aOS(14, _omitFieldNames ? '' : 'canonicalUrl')
    ..aOM<LinkCardAuthor>(15, _omitFieldNames ? '' : 'author',
        subBuilder: LinkCardAuthor.$_createMessage)
    ..aOM<LinkCardDiffStats>(16, _omitFieldNames ? '' : 'diffStats',
        subBuilder: LinkCardDiffStats.$_createMessage)
    ..aOM<LinkCardCanvasSlot>(17, _omitFieldNames ? '' : 'canvasSlot',
        subBuilder: LinkCardCanvasSlot.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCard clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkCard copyWith(void Function(LinkCard) updates) =>
      super.copyWith((message) => updates(message as LinkCard)) as LinkCard;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LinkCard() / LinkCard.new instead')
  static LinkCard create() => LinkCard._();
  static $pb.GeneratedMessage $_createMessage() => LinkCard._();
  @$core.override
  LinkCard createEmptyInstance() => LinkCard._();
  @$core.pragma('dart2js:noInline')
  static LinkCard getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LinkCard>(LinkCard.$_createMessage);
  static LinkCard? _defaultInstance;

  @$pb.TagNumber(1)
  LinkCardTemplate get template => $_getN(0);
  @$pb.TagNumber(1)
  set template(LinkCardTemplate value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTemplate() => $_has(0);
  @$pb.TagNumber(1)
  void clearTemplate() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get end => $_getSZ(2);
  @$pb.TagNumber(3)
  set end($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get subtitle => $_getSZ(4);
  @$pb.TagNumber(5)
  set subtitle($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubtitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubtitle() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get body => $_getSZ(5);
  @$pb.TagNumber(6)
  set body($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBody() => $_has(5);
  @$pb.TagNumber(6)
  void clearBody() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<LinkCardBadge> get badges => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<LinkCardField> get fields => $_getList(7);

  @$pb.TagNumber(9)
  $core.String get mediaDataUrl => $_getSZ(8);
  @$pb.TagNumber(9)
  set mediaDataUrl($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMediaDataUrl() => $_has(8);
  @$pb.TagNumber(9)
  void clearMediaDataUrl() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get mediaWidth => $_getIZ(9);
  @$pb.TagNumber(10)
  set mediaWidth($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasMediaWidth() => $_has(9);
  @$pb.TagNumber(10)
  void clearMediaWidth() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get mediaHeight => $_getIZ(10);
  @$pb.TagNumber(11)
  set mediaHeight($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasMediaHeight() => $_has(10);
  @$pb.TagNumber(11)
  void clearMediaHeight() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get footerText => $_getSZ(11);
  @$pb.TagNumber(12)
  set footerText($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasFooterText() => $_has(11);
  @$pb.TagNumber(12)
  void clearFooterText() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get footerIconDataUrl => $_getSZ(12);
  @$pb.TagNumber(13)
  set footerIconDataUrl($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasFooterIconDataUrl() => $_has(12);
  @$pb.TagNumber(13)
  void clearFooterIconDataUrl() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get canonicalUrl => $_getSZ(13);
  @$pb.TagNumber(14)
  set canonicalUrl($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasCanonicalUrl() => $_has(13);
  @$pb.TagNumber(14)
  void clearCanonicalUrl() => $_clearField(14);

  @$pb.TagNumber(15)
  LinkCardAuthor get author => $_getN(14);
  @$pb.TagNumber(15)
  set author(LinkCardAuthor value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasAuthor() => $_has(14);
  @$pb.TagNumber(15)
  void clearAuthor() => $_clearField(15);
  @$pb.TagNumber(15)
  LinkCardAuthor ensureAuthor() => $_ensure(14);

  @$pb.TagNumber(16)
  LinkCardDiffStats get diffStats => $_getN(15);
  @$pb.TagNumber(16)
  set diffStats(LinkCardDiffStats value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasDiffStats() => $_has(15);
  @$pb.TagNumber(16)
  void clearDiffStats() => $_clearField(16);
  @$pb.TagNumber(16)
  LinkCardDiffStats ensureDiffStats() => $_ensure(15);

  @$pb.TagNumber(17)
  LinkCardCanvasSlot get canvasSlot => $_getN(16);
  @$pb.TagNumber(17)
  set canvasSlot(LinkCardCanvasSlot value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasCanvasSlot() => $_has(16);
  @$pb.TagNumber(17)
  void clearCanvasSlot() => $_clearField(17);
  @$pb.TagNumber(17)
  LinkCardCanvasSlot ensureCanvasSlot() => $_ensure(16);
}

class PreviewLinkResponse extends $pb.GeneratedMessage {
  factory PreviewLinkResponse({
    $core.bool? ok,
    PreviewLinkSource? source,
    $core.String? pluginId,
    LinkCard? card,
    $core.String? failureReason,
  }) {
    final result = PreviewLinkResponse._();
    if (ok != null) result.ok = ok;
    if (source != null) result.source = source;
    if (pluginId != null) result.pluginId = pluginId;
    if (card != null) result.card = card;
    if (failureReason != null) result.failureReason = failureReason;
    return result;
  }

  PreviewLinkResponse._();

  factory PreviewLinkResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewLinkResponse()..mergeFromBuffer(data, registry);
  factory PreviewLinkResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewLinkResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PreviewLinkResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PreviewLinkResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aE<PreviewLinkSource>(2, _omitFieldNames ? '' : 'source',
        enumValues: PreviewLinkSource.values)
    ..aOS(3, _omitFieldNames ? '' : 'pluginId')
    ..aOM<LinkCard>(4, _omitFieldNames ? '' : 'card',
        subBuilder: LinkCard.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'failureReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewLinkResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewLinkResponse copyWith(void Function(PreviewLinkResponse) updates) =>
      super.copyWith((message) => updates(message as PreviewLinkResponse))
          as PreviewLinkResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use PreviewLinkResponse() / PreviewLinkResponse.new instead')
  static PreviewLinkResponse create() => PreviewLinkResponse._();
  static $pb.GeneratedMessage $_createMessage() => PreviewLinkResponse._();
  @$core.override
  PreviewLinkResponse createEmptyInstance() => PreviewLinkResponse._();
  @$core.pragma('dart2js:noInline')
  static PreviewLinkResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PreviewLinkResponse>(
          PreviewLinkResponse.$_createMessage);
  static PreviewLinkResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  PreviewLinkSource get source => $_getN(1);
  @$pb.TagNumber(2)
  set source(PreviewLinkSource value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSource() => $_has(1);
  @$pb.TagNumber(2)
  void clearSource() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get pluginId => $_getSZ(2);
  @$pb.TagNumber(3)
  set pluginId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPluginId() => $_has(2);
  @$pb.TagNumber(3)
  void clearPluginId() => $_clearField(3);

  @$pb.TagNumber(4)
  LinkCard get card => $_getN(3);
  @$pb.TagNumber(4)
  set card(LinkCard value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCard() => $_has(3);
  @$pb.TagNumber(4)
  void clearCard() => $_clearField(4);
  @$pb.TagNumber(4)
  LinkCard ensureCard() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get failureReason => $_getSZ(4);
  @$pb.TagNumber(5)
  set failureReason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFailureReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearFailureReason() => $_clearField(5);
}

class PluginRightSideInfo extends $pb.GeneratedMessage {
  factory PluginRightSideInfo({
    $core.bool? register,
    $core.String? title,
    $core.String? icon,
    $core.String? uiMode,
    $core.String? entry,
    $core.bool? sheetEnabled,
    $core.String? sheetPolicy,
    $core.double? defaultWidthRatio,
    $core.String? mobileFallback,
    $core.String? tuiFallback,
  }) {
    final result = PluginRightSideInfo._();
    if (register != null) result.register = register;
    if (title != null) result.title = title;
    if (icon != null) result.icon = icon;
    if (uiMode != null) result.uiMode = uiMode;
    if (entry != null) result.entry = entry;
    if (sheetEnabled != null) result.sheetEnabled = sheetEnabled;
    if (sheetPolicy != null) result.sheetPolicy = sheetPolicy;
    if (defaultWidthRatio != null) result.defaultWidthRatio = defaultWidthRatio;
    if (mobileFallback != null) result.mobileFallback = mobileFallback;
    if (tuiFallback != null) result.tuiFallback = tuiFallback;
    return result;
  }

  PluginRightSideInfo._();

  factory PluginRightSideInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginRightSideInfo()..mergeFromBuffer(data, registry);
  factory PluginRightSideInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginRightSideInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginRightSideInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginRightSideInfo.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'register')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..aOS(4, _omitFieldNames ? '' : 'uiMode')
    ..aOS(5, _omitFieldNames ? '' : 'entry')
    ..aOB(6, _omitFieldNames ? '' : 'sheetEnabled')
    ..aOS(7, _omitFieldNames ? '' : 'sheetPolicy')
    ..aD(8, _omitFieldNames ? '' : 'defaultWidthRatio')
    ..aOS(9, _omitFieldNames ? '' : 'mobileFallback')
    ..aOS(10, _omitFieldNames ? '' : 'tuiFallback')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginRightSideInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginRightSideInfo copyWith(void Function(PluginRightSideInfo) updates) =>
      super.copyWith((message) => updates(message as PluginRightSideInfo))
          as PluginRightSideInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use PluginRightSideInfo() / PluginRightSideInfo.new instead')
  static PluginRightSideInfo create() => PluginRightSideInfo._();
  static $pb.GeneratedMessage $_createMessage() => PluginRightSideInfo._();
  @$core.override
  PluginRightSideInfo createEmptyInstance() => PluginRightSideInfo._();
  @$core.pragma('dart2js:noInline')
  static PluginRightSideInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginRightSideInfo>(
          PluginRightSideInfo.$_createMessage);
  static PluginRightSideInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get register => $_getBF(0);
  @$pb.TagNumber(1)
  set register($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRegister() => $_has(0);
  @$pb.TagNumber(1)
  void clearRegister() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get uiMode => $_getSZ(3);
  @$pb.TagNumber(4)
  set uiMode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUiMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearUiMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get entry => $_getSZ(4);
  @$pb.TagNumber(5)
  set entry($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEntry() => $_has(4);
  @$pb.TagNumber(5)
  void clearEntry() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get sheetEnabled => $_getBF(5);
  @$pb.TagNumber(6)
  set sheetEnabled($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSheetEnabled() => $_has(5);
  @$pb.TagNumber(6)
  void clearSheetEnabled() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sheetPolicy => $_getSZ(6);
  @$pb.TagNumber(7)
  set sheetPolicy($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSheetPolicy() => $_has(6);
  @$pb.TagNumber(7)
  void clearSheetPolicy() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get defaultWidthRatio => $_getN(7);
  @$pb.TagNumber(8)
  set defaultWidthRatio($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDefaultWidthRatio() => $_has(7);
  @$pb.TagNumber(8)
  void clearDefaultWidthRatio() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get mobileFallback => $_getSZ(8);
  @$pb.TagNumber(9)
  set mobileFallback($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMobileFallback() => $_has(8);
  @$pb.TagNumber(9)
  void clearMobileFallback() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get tuiFallback => $_getSZ(9);
  @$pb.TagNumber(10)
  set tuiFallback($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasTuiFallback() => $_has(9);
  @$pb.TagNumber(10)
  void clearTuiFallback() => $_clearField(10);
}

class PluginToolInfo extends $pb.GeneratedMessage {
  factory PluginToolInfo({
    $core.String? name,
    $core.String? qualifiedName,
    $core.String? description,
    $core.bool? requiresApproval,
    $core.String? inputSchemaJson,
  }) {
    final result = PluginToolInfo._();
    if (name != null) result.name = name;
    if (qualifiedName != null) result.qualifiedName = qualifiedName;
    if (description != null) result.description = description;
    if (requiresApproval != null) result.requiresApproval = requiresApproval;
    if (inputSchemaJson != null) result.inputSchemaJson = inputSchemaJson;
    return result;
  }

  PluginToolInfo._();

  factory PluginToolInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolInfo()..mergeFromBuffer(data, registry);
  factory PluginToolInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginToolInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginToolInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginToolInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'qualifiedName')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOB(4, _omitFieldNames ? '' : 'requiresApproval')
    ..aOS(5, _omitFieldNames ? '' : 'inputSchemaJson')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginToolInfo copyWith(void Function(PluginToolInfo) updates) =>
      super.copyWith((message) => updates(message as PluginToolInfo))
          as PluginToolInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginToolInfo() / PluginToolInfo.new instead')
  static PluginToolInfo create() => PluginToolInfo._();
  static $pb.GeneratedMessage $_createMessage() => PluginToolInfo._();
  @$core.override
  PluginToolInfo createEmptyInstance() => PluginToolInfo._();
  @$core.pragma('dart2js:noInline')
  static PluginToolInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PluginToolInfo>(
          PluginToolInfo.$_createMessage);
  static PluginToolInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get qualifiedName => $_getSZ(1);
  @$pb.TagNumber(2)
  set qualifiedName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasQualifiedName() => $_has(1);
  @$pb.TagNumber(2)
  void clearQualifiedName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get requiresApproval => $_getBF(3);
  @$pb.TagNumber(4)
  set requiresApproval($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRequiresApproval() => $_has(3);
  @$pb.TagNumber(4)
  void clearRequiresApproval() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get inputSchemaJson => $_getSZ(4);
  @$pb.TagNumber(5)
  set inputSchemaJson($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInputSchemaJson() => $_has(4);
  @$pb.TagNumber(5)
  void clearInputSchemaJson() => $_clearField(5);
}

class PluginLinkRuleInfo extends $pb.GeneratedMessage {
  factory PluginLinkRuleInfo({
    $core.String? id,
    $core.Iterable<$core.String>? patterns,
    $core.String? icon,
  }) {
    final result = PluginLinkRuleInfo._();
    if (id != null) result.id = id;
    if (patterns != null) result.patterns.addAll(patterns);
    if (icon != null) result.icon = icon;
    return result;
  }

  PluginLinkRuleInfo._();

  factory PluginLinkRuleInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginLinkRuleInfo()..mergeFromBuffer(data, registry);
  factory PluginLinkRuleInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginLinkRuleInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginLinkRuleInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginLinkRuleInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..pPS(2, _omitFieldNames ? '' : 'patterns')
    ..aOS(3, _omitFieldNames ? '' : 'icon')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginLinkRuleInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginLinkRuleInfo copyWith(void Function(PluginLinkRuleInfo) updates) =>
      super.copyWith((message) => updates(message as PluginLinkRuleInfo))
          as PluginLinkRuleInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginLinkRuleInfo() / PluginLinkRuleInfo.new instead')
  static PluginLinkRuleInfo create() => PluginLinkRuleInfo._();
  static $pb.GeneratedMessage $_createMessage() => PluginLinkRuleInfo._();
  @$core.override
  PluginLinkRuleInfo createEmptyInstance() => PluginLinkRuleInfo._();
  @$core.pragma('dart2js:noInline')
  static PluginLinkRuleInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginLinkRuleInfo>(
          PluginLinkRuleInfo.$_createMessage);
  static PluginLinkRuleInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get patterns => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get icon => $_getSZ(2);
  @$pb.TagNumber(3)
  set icon($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIcon() => $_has(2);
  @$pb.TagNumber(3)
  void clearIcon() => $_clearField(3);
}

class PluginInfo extends $pb.GeneratedMessage {
  factory PluginInfo({
    $core.String? pluginId,
    $core.String? displayName,
    $core.String? version,
    $core.String? description,
    PluginSourceKind? source,
    $core.String? workspaceRoot,
    PluginRuntimeKind? runtimeKind,
    PluginLifecycleState? state,
    $core.bool? trusted,
    $core.bool? enabled,
    $core.String? manifestHash,
    $core.String? lastError,
    $core.Iterable<$core.String>? abilitiesProvides,
    $core.Iterable<$core.String>? abilitiesUses,
    $core.Iterable<$core.String>? permissions,
    $core.Iterable<$core.String>? grantedPermissions,
    PluginRightSideInfo? rightSide,
    $core.Iterable<PluginToolInfo>? tools,
    $core.Iterable<PluginLinkRuleInfo>? links,
    $core.String? iconAssetPath,
    ImportedPluginOrigin? origin,
  }) {
    final result = PluginInfo._();
    if (pluginId != null) result.pluginId = pluginId;
    if (displayName != null) result.displayName = displayName;
    if (version != null) result.version = version;
    if (description != null) result.description = description;
    if (source != null) result.source = source;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (runtimeKind != null) result.runtimeKind = runtimeKind;
    if (state != null) result.state = state;
    if (trusted != null) result.trusted = trusted;
    if (enabled != null) result.enabled = enabled;
    if (manifestHash != null) result.manifestHash = manifestHash;
    if (lastError != null) result.lastError = lastError;
    if (abilitiesProvides != null)
      result.abilitiesProvides.addAll(abilitiesProvides);
    if (abilitiesUses != null) result.abilitiesUses.addAll(abilitiesUses);
    if (permissions != null) result.permissions.addAll(permissions);
    if (grantedPermissions != null)
      result.grantedPermissions.addAll(grantedPermissions);
    if (rightSide != null) result.rightSide = rightSide;
    if (tools != null) result.tools.addAll(tools);
    if (links != null) result.links.addAll(links);
    if (iconAssetPath != null) result.iconAssetPath = iconAssetPath;
    if (origin != null) result.origin = origin;
    return result;
  }

  PluginInfo._();

  factory PluginInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginInfo()..mergeFromBuffer(data, registry);
  factory PluginInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'version')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aE<PluginSourceKind>(5, _omitFieldNames ? '' : 'source',
        enumValues: PluginSourceKind.values)
    ..aOS(6, _omitFieldNames ? '' : 'workspaceRoot')
    ..aE<PluginRuntimeKind>(7, _omitFieldNames ? '' : 'runtimeKind',
        enumValues: PluginRuntimeKind.values)
    ..aE<PluginLifecycleState>(8, _omitFieldNames ? '' : 'state',
        enumValues: PluginLifecycleState.values)
    ..aOB(9, _omitFieldNames ? '' : 'trusted')
    ..aOB(10, _omitFieldNames ? '' : 'enabled')
    ..aOS(11, _omitFieldNames ? '' : 'manifestHash')
    ..aOS(12, _omitFieldNames ? '' : 'lastError')
    ..pPS(13, _omitFieldNames ? '' : 'abilitiesProvides')
    ..pPS(14, _omitFieldNames ? '' : 'abilitiesUses')
    ..pPS(15, _omitFieldNames ? '' : 'permissions')
    ..pPS(16, _omitFieldNames ? '' : 'grantedPermissions')
    ..aOM<PluginRightSideInfo>(17, _omitFieldNames ? '' : 'rightSide',
        subBuilder: PluginRightSideInfo.$_createMessage)
    ..pPM<PluginToolInfo>(18, _omitFieldNames ? '' : 'tools',
        subBuilder: PluginToolInfo.$_createMessage)
    ..pPM<PluginLinkRuleInfo>(19, _omitFieldNames ? '' : 'links',
        subBuilder: PluginLinkRuleInfo.$_createMessage)
    ..aOS(20, _omitFieldNames ? '' : 'iconAssetPath')
    ..aOM<ImportedPluginOrigin>(21, _omitFieldNames ? '' : 'origin',
        subBuilder: ImportedPluginOrigin.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginInfo copyWith(void Function(PluginInfo) updates) =>
      super.copyWith((message) => updates(message as PluginInfo)) as PluginInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginInfo() / PluginInfo.new instead')
  static PluginInfo create() => PluginInfo._();
  static $pb.GeneratedMessage $_createMessage() => PluginInfo._();
  @$core.override
  PluginInfo createEmptyInstance() => PluginInfo._();
  @$core.pragma('dart2js:noInline')
  static PluginInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginInfo>(PluginInfo.$_createMessage);
  static PluginInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get version => $_getSZ(2);
  @$pb.TagNumber(3)
  set version($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  PluginSourceKind get source => $_getN(4);
  @$pb.TagNumber(5)
  set source(PluginSourceKind value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSource() => $_has(4);
  @$pb.TagNumber(5)
  void clearSource() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get workspaceRoot => $_getSZ(5);
  @$pb.TagNumber(6)
  set workspaceRoot($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasWorkspaceRoot() => $_has(5);
  @$pb.TagNumber(6)
  void clearWorkspaceRoot() => $_clearField(6);

  @$pb.TagNumber(7)
  PluginRuntimeKind get runtimeKind => $_getN(6);
  @$pb.TagNumber(7)
  set runtimeKind(PluginRuntimeKind value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRuntimeKind() => $_has(6);
  @$pb.TagNumber(7)
  void clearRuntimeKind() => $_clearField(7);

  @$pb.TagNumber(8)
  PluginLifecycleState get state => $_getN(7);
  @$pb.TagNumber(8)
  set state(PluginLifecycleState value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasState() => $_has(7);
  @$pb.TagNumber(8)
  void clearState() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get trusted => $_getBF(8);
  @$pb.TagNumber(9)
  set trusted($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasTrusted() => $_has(8);
  @$pb.TagNumber(9)
  void clearTrusted() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get enabled => $_getBF(9);
  @$pb.TagNumber(10)
  set enabled($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasEnabled() => $_has(9);
  @$pb.TagNumber(10)
  void clearEnabled() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get manifestHash => $_getSZ(10);
  @$pb.TagNumber(11)
  set manifestHash($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasManifestHash() => $_has(10);
  @$pb.TagNumber(11)
  void clearManifestHash() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get lastError => $_getSZ(11);
  @$pb.TagNumber(12)
  set lastError($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasLastError() => $_has(11);
  @$pb.TagNumber(12)
  void clearLastError() => $_clearField(12);

  @$pb.TagNumber(13)
  $pb.PbList<$core.String> get abilitiesProvides => $_getList(12);

  @$pb.TagNumber(14)
  $pb.PbList<$core.String> get abilitiesUses => $_getList(13);

  @$pb.TagNumber(15)
  $pb.PbList<$core.String> get permissions => $_getList(14);

  @$pb.TagNumber(16)
  $pb.PbList<$core.String> get grantedPermissions => $_getList(15);

  @$pb.TagNumber(17)
  PluginRightSideInfo get rightSide => $_getN(16);
  @$pb.TagNumber(17)
  set rightSide(PluginRightSideInfo value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasRightSide() => $_has(16);
  @$pb.TagNumber(17)
  void clearRightSide() => $_clearField(17);
  @$pb.TagNumber(17)
  PluginRightSideInfo ensureRightSide() => $_ensure(16);

  @$pb.TagNumber(18)
  $pb.PbList<PluginToolInfo> get tools => $_getList(17);

  @$pb.TagNumber(19)
  $pb.PbList<PluginLinkRuleInfo> get links => $_getList(18);

  @$pb.TagNumber(20)
  $core.String get iconAssetPath => $_getSZ(19);
  @$pb.TagNumber(20)
  set iconAssetPath($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasIconAssetPath() => $_has(19);
  @$pb.TagNumber(20)
  void clearIconAssetPath() => $_clearField(20);

  @$pb.TagNumber(21)
  ImportedPluginOrigin get origin => $_getN(20);
  @$pb.TagNumber(21)
  set origin(ImportedPluginOrigin value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasOrigin() => $_has(20);
  @$pb.TagNumber(21)
  void clearOrigin() => $_clearField(21);
  @$pb.TagNumber(21)
  ImportedPluginOrigin ensureOrigin() => $_ensure(20);
}

class ListPluginsRequest extends $pb.GeneratedMessage {
  factory ListPluginsRequest({
    $core.String? workspaceRoot,
    $core.bool? includeDisabled,
  }) {
    final result = ListPluginsRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (includeDisabled != null) result.includeDisabled = includeDisabled;
    return result;
  }

  ListPluginsRequest._();

  factory ListPluginsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginsRequest()..mergeFromBuffer(data, registry);
  factory ListPluginsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPluginsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListPluginsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOB(2, _omitFieldNames ? '' : 'includeDisabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginsRequest copyWith(void Function(ListPluginsRequest) updates) =>
      super.copyWith((message) => updates(message as ListPluginsRequest))
          as ListPluginsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListPluginsRequest() / ListPluginsRequest.new instead')
  static ListPluginsRequest create() => ListPluginsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListPluginsRequest._();
  @$core.override
  ListPluginsRequest createEmptyInstance() => ListPluginsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPluginsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPluginsRequest>(
          ListPluginsRequest.$_createMessage);
  static ListPluginsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeDisabled => $_getBF(1);
  @$pb.TagNumber(2)
  set includeDisabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeDisabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeDisabled() => $_clearField(2);
}

class ListPluginsResponse extends $pb.GeneratedMessage {
  factory ListPluginsResponse({
    $core.Iterable<PluginInfo>? plugins,
    $core.bool? pluginsEnabled,
  }) {
    final result = ListPluginsResponse._();
    if (plugins != null) result.plugins.addAll(plugins);
    if (pluginsEnabled != null) result.pluginsEnabled = pluginsEnabled;
    return result;
  }

  ListPluginsResponse._();

  factory ListPluginsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginsResponse()..mergeFromBuffer(data, registry);
  factory ListPluginsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPluginsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListPluginsResponse.$_createMessage)
    ..pPM<PluginInfo>(1, _omitFieldNames ? '' : 'plugins',
        subBuilder: PluginInfo.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'pluginsEnabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginsResponse copyWith(void Function(ListPluginsResponse) updates) =>
      super.copyWith((message) => updates(message as ListPluginsResponse))
          as ListPluginsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ListPluginsResponse() / ListPluginsResponse.new instead')
  static ListPluginsResponse create() => ListPluginsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListPluginsResponse._();
  @$core.override
  ListPluginsResponse createEmptyInstance() => ListPluginsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPluginsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPluginsResponse>(
          ListPluginsResponse.$_createMessage);
  static ListPluginsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PluginInfo> get plugins => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get pluginsEnabled => $_getBF(1);
  @$pb.TagNumber(2)
  set pluginsEnabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginsEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginsEnabled() => $_clearField(2);
}

class SetPluginTrustRequest extends $pb.GeneratedMessage {
  factory SetPluginTrustRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? manifestHash,
    $core.bool? trusted,
    $core.bool? enabled,
    $core.Iterable<$core.String>? grantedPermissions,
  }) {
    final result = SetPluginTrustRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (manifestHash != null) result.manifestHash = manifestHash;
    if (trusted != null) result.trusted = trusted;
    if (enabled != null) result.enabled = enabled;
    if (grantedPermissions != null)
      result.grantedPermissions.addAll(grantedPermissions);
    return result;
  }

  SetPluginTrustRequest._();

  factory SetPluginTrustRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPluginTrustRequest()..mergeFromBuffer(data, registry);
  factory SetPluginTrustRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPluginTrustRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetPluginTrustRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetPluginTrustRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'manifestHash')
    ..aOB(4, _omitFieldNames ? '' : 'trusted')
    ..aOB(5, _omitFieldNames ? '' : 'enabled')
    ..pPS(6, _omitFieldNames ? '' : 'grantedPermissions')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPluginTrustRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPluginTrustRequest copyWith(
          void Function(SetPluginTrustRequest) updates) =>
      super.copyWith((message) => updates(message as SetPluginTrustRequest))
          as SetPluginTrustRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetPluginTrustRequest() / SetPluginTrustRequest.new instead')
  static SetPluginTrustRequest create() => SetPluginTrustRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetPluginTrustRequest._();
  @$core.override
  SetPluginTrustRequest createEmptyInstance() => SetPluginTrustRequest._();
  @$core.pragma('dart2js:noInline')
  static SetPluginTrustRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetPluginTrustRequest>(
          SetPluginTrustRequest.$_createMessage);
  static SetPluginTrustRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get manifestHash => $_getSZ(2);
  @$pb.TagNumber(3)
  set manifestHash($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasManifestHash() => $_has(2);
  @$pb.TagNumber(3)
  void clearManifestHash() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get trusted => $_getBF(3);
  @$pb.TagNumber(4)
  set trusted($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTrusted() => $_has(3);
  @$pb.TagNumber(4)
  void clearTrusted() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get enabled => $_getBF(4);
  @$pb.TagNumber(5)
  set enabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get grantedPermissions => $_getList(5);
}

class SetPluginTrustResponse extends $pb.GeneratedMessage {
  factory SetPluginTrustResponse({
    PluginInfo? plugin,
  }) {
    final result = SetPluginTrustResponse._();
    if (plugin != null) result.plugin = plugin;
    return result;
  }

  SetPluginTrustResponse._();

  factory SetPluginTrustResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPluginTrustResponse()..mergeFromBuffer(data, registry);
  factory SetPluginTrustResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPluginTrustResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetPluginTrustResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetPluginTrustResponse.$_createMessage)
    ..aOM<PluginInfo>(1, _omitFieldNames ? '' : 'plugin',
        subBuilder: PluginInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPluginTrustResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPluginTrustResponse copyWith(
          void Function(SetPluginTrustResponse) updates) =>
      super.copyWith((message) => updates(message as SetPluginTrustResponse))
          as SetPluginTrustResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetPluginTrustResponse() / SetPluginTrustResponse.new instead')
  static SetPluginTrustResponse create() => SetPluginTrustResponse._();
  static $pb.GeneratedMessage $_createMessage() => SetPluginTrustResponse._();
  @$core.override
  SetPluginTrustResponse createEmptyInstance() => SetPluginTrustResponse._();
  @$core.pragma('dart2js:noInline')
  static SetPluginTrustResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetPluginTrustResponse>(
          SetPluginTrustResponse.$_createMessage);
  static SetPluginTrustResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PluginInfo get plugin => $_getN(0);
  @$pb.TagNumber(1)
  set plugin(PluginInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPlugin() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlugin() => $_clearField(1);
  @$pb.TagNumber(1)
  PluginInfo ensurePlugin() => $_ensure(0);
}

class ReadPluginAssetRequest extends $pb.GeneratedMessage {
  factory ReadPluginAssetRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? assetPath,
    $core.String? ifNoneMatch,
  }) {
    final result = ReadPluginAssetRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (assetPath != null) result.assetPath = assetPath;
    if (ifNoneMatch != null) result.ifNoneMatch = ifNoneMatch;
    return result;
  }

  ReadPluginAssetRequest._();

  factory ReadPluginAssetRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginAssetRequest()..mergeFromBuffer(data, registry);
  factory ReadPluginAssetRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginAssetRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadPluginAssetRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadPluginAssetRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'assetPath')
    ..aOS(4, _omitFieldNames ? '' : 'ifNoneMatch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginAssetRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginAssetRequest copyWith(
          void Function(ReadPluginAssetRequest) updates) =>
      super.copyWith((message) => updates(message as ReadPluginAssetRequest))
          as ReadPluginAssetRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadPluginAssetRequest() / ReadPluginAssetRequest.new instead')
  static ReadPluginAssetRequest create() => ReadPluginAssetRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReadPluginAssetRequest._();
  @$core.override
  ReadPluginAssetRequest createEmptyInstance() => ReadPluginAssetRequest._();
  @$core.pragma('dart2js:noInline')
  static ReadPluginAssetRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadPluginAssetRequest>(
          ReadPluginAssetRequest.$_createMessage);
  static ReadPluginAssetRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get assetPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set assetPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAssetPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearAssetPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get ifNoneMatch => $_getSZ(3);
  @$pb.TagNumber(4)
  set ifNoneMatch($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIfNoneMatch() => $_has(3);
  @$pb.TagNumber(4)
  void clearIfNoneMatch() => $_clearField(4);
}

class ReadPluginAssetResponse extends $pb.GeneratedMessage {
  factory ReadPluginAssetResponse({
    $core.bool? notModified,
    $core.String? contentType,
    $core.String? etag,
    $core.List<$core.int>? content,
  }) {
    final result = ReadPluginAssetResponse._();
    if (notModified != null) result.notModified = notModified;
    if (contentType != null) result.contentType = contentType;
    if (etag != null) result.etag = etag;
    if (content != null) result.content = content;
    return result;
  }

  ReadPluginAssetResponse._();

  factory ReadPluginAssetResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginAssetResponse()..mergeFromBuffer(data, registry);
  factory ReadPluginAssetResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginAssetResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadPluginAssetResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadPluginAssetResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'notModified')
    ..aOS(2, _omitFieldNames ? '' : 'contentType')
    ..aOS(3, _omitFieldNames ? '' : 'etag')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'content', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginAssetResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginAssetResponse copyWith(
          void Function(ReadPluginAssetResponse) updates) =>
      super.copyWith((message) => updates(message as ReadPluginAssetResponse))
          as ReadPluginAssetResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadPluginAssetResponse() / ReadPluginAssetResponse.new instead')
  static ReadPluginAssetResponse create() => ReadPluginAssetResponse._();
  static $pb.GeneratedMessage $_createMessage() => ReadPluginAssetResponse._();
  @$core.override
  ReadPluginAssetResponse createEmptyInstance() => ReadPluginAssetResponse._();
  @$core.pragma('dart2js:noInline')
  static ReadPluginAssetResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadPluginAssetResponse>(
          ReadPluginAssetResponse.$_createMessage);
  static ReadPluginAssetResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get notModified => $_getBF(0);
  @$pb.TagNumber(1)
  set notModified($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotModified() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotModified() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get contentType => $_getSZ(1);
  @$pb.TagNumber(2)
  set contentType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContentType() => $_has(1);
  @$pb.TagNumber(2)
  void clearContentType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get etag => $_getSZ(2);
  @$pb.TagNumber(3)
  set etag($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEtag() => $_has(2);
  @$pb.TagNumber(3)
  void clearEtag() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get content => $_getN(3);
  @$pb.TagNumber(4)
  set content($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearContent() => $_clearField(4);
}

class PluginViewNode extends $pb.GeneratedMessage {
  factory PluginViewNode({
    $core.String? id,
    $core.String? kind,
    $core.String? label,
    $core.String? text,
    $core.String? tone,
    $core.String? surface,
    $core.String? stateKey,
    $core.String? visibleWhen,
    $core.String? disabledWhen,
    $core.String? actionId,
    $core.String? actionKind,
    $core.String? actionPayloadJson,
    $core.String? propsJson,
    $core.Iterable<PluginViewNode>? children,
  }) {
    final result = PluginViewNode._();
    if (id != null) result.id = id;
    if (kind != null) result.kind = kind;
    if (label != null) result.label = label;
    if (text != null) result.text = text;
    if (tone != null) result.tone = tone;
    if (surface != null) result.surface = surface;
    if (stateKey != null) result.stateKey = stateKey;
    if (visibleWhen != null) result.visibleWhen = visibleWhen;
    if (disabledWhen != null) result.disabledWhen = disabledWhen;
    if (actionId != null) result.actionId = actionId;
    if (actionKind != null) result.actionKind = actionKind;
    if (actionPayloadJson != null) result.actionPayloadJson = actionPayloadJson;
    if (propsJson != null) result.propsJson = propsJson;
    if (children != null) result.children.addAll(children);
    return result;
  }

  PluginViewNode._();

  factory PluginViewNode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginViewNode()..mergeFromBuffer(data, registry);
  factory PluginViewNode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginViewNode()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginViewNode',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginViewNode.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aOS(3, _omitFieldNames ? '' : 'label')
    ..aOS(4, _omitFieldNames ? '' : 'text')
    ..aOS(5, _omitFieldNames ? '' : 'tone')
    ..aOS(6, _omitFieldNames ? '' : 'surface')
    ..aOS(7, _omitFieldNames ? '' : 'stateKey')
    ..aOS(8, _omitFieldNames ? '' : 'visibleWhen')
    ..aOS(9, _omitFieldNames ? '' : 'disabledWhen')
    ..aOS(10, _omitFieldNames ? '' : 'actionId')
    ..aOS(11, _omitFieldNames ? '' : 'actionKind')
    ..aOS(12, _omitFieldNames ? '' : 'actionPayloadJson')
    ..aOS(13, _omitFieldNames ? '' : 'propsJson')
    ..pPM<PluginViewNode>(14, _omitFieldNames ? '' : 'children',
        subBuilder: PluginViewNode.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginViewNode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginViewNode copyWith(void Function(PluginViewNode) updates) =>
      super.copyWith((message) => updates(message as PluginViewNode))
          as PluginViewNode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginViewNode() / PluginViewNode.new instead')
  static PluginViewNode create() => PluginViewNode._();
  static $pb.GeneratedMessage $_createMessage() => PluginViewNode._();
  @$core.override
  PluginViewNode createEmptyInstance() => PluginViewNode._();
  @$core.pragma('dart2js:noInline')
  static PluginViewNode getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PluginViewNode>(
          PluginViewNode.$_createMessage);
  static PluginViewNode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get label => $_getSZ(2);
  @$pb.TagNumber(3)
  set label($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get text => $_getSZ(3);
  @$pb.TagNumber(4)
  set text($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasText() => $_has(3);
  @$pb.TagNumber(4)
  void clearText() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get tone => $_getSZ(4);
  @$pb.TagNumber(5)
  set tone($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTone() => $_has(4);
  @$pb.TagNumber(5)
  void clearTone() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get surface => $_getSZ(5);
  @$pb.TagNumber(6)
  set surface($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSurface() => $_has(5);
  @$pb.TagNumber(6)
  void clearSurface() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get stateKey => $_getSZ(6);
  @$pb.TagNumber(7)
  set stateKey($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStateKey() => $_has(6);
  @$pb.TagNumber(7)
  void clearStateKey() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get visibleWhen => $_getSZ(7);
  @$pb.TagNumber(8)
  set visibleWhen($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasVisibleWhen() => $_has(7);
  @$pb.TagNumber(8)
  void clearVisibleWhen() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get disabledWhen => $_getSZ(8);
  @$pb.TagNumber(9)
  set disabledWhen($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDisabledWhen() => $_has(8);
  @$pb.TagNumber(9)
  void clearDisabledWhen() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get actionId => $_getSZ(9);
  @$pb.TagNumber(10)
  set actionId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasActionId() => $_has(9);
  @$pb.TagNumber(10)
  void clearActionId() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get actionKind => $_getSZ(10);
  @$pb.TagNumber(11)
  set actionKind($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasActionKind() => $_has(10);
  @$pb.TagNumber(11)
  void clearActionKind() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get actionPayloadJson => $_getSZ(11);
  @$pb.TagNumber(12)
  set actionPayloadJson($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasActionPayloadJson() => $_has(11);
  @$pb.TagNumber(12)
  void clearActionPayloadJson() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get propsJson => $_getSZ(12);
  @$pb.TagNumber(13)
  set propsJson($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasPropsJson() => $_has(12);
  @$pb.TagNumber(13)
  void clearPropsJson() => $_clearField(13);

  @$pb.TagNumber(14)
  $pb.PbList<PluginViewNode> get children => $_getList(13);
}

class PluginViewDocument extends $pb.GeneratedMessage {
  factory PluginViewDocument({
    $core.String? viewId,
    $core.String? layoutHash,
    $fixnum.Int64? dataRev,
    $core.String? title,
    $core.String? subtitle,
    $core.String? stateJson,
    PluginViewNode? root,
    $core.Iterable<PluginViewNode>? footerActions,
  }) {
    final result = PluginViewDocument._();
    if (viewId != null) result.viewId = viewId;
    if (layoutHash != null) result.layoutHash = layoutHash;
    if (dataRev != null) result.dataRev = dataRev;
    if (title != null) result.title = title;
    if (subtitle != null) result.subtitle = subtitle;
    if (stateJson != null) result.stateJson = stateJson;
    if (root != null) result.root = root;
    if (footerActions != null) result.footerActions.addAll(footerActions);
    return result;
  }

  PluginViewDocument._();

  factory PluginViewDocument.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginViewDocument()..mergeFromBuffer(data, registry);
  factory PluginViewDocument.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginViewDocument()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginViewDocument',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginViewDocument.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'viewId')
    ..aOS(2, _omitFieldNames ? '' : 'layoutHash')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'dataRev', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'subtitle')
    ..aOS(6, _omitFieldNames ? '' : 'stateJson')
    ..aOM<PluginViewNode>(7, _omitFieldNames ? '' : 'root',
        subBuilder: PluginViewNode.$_createMessage)
    ..pPM<PluginViewNode>(8, _omitFieldNames ? '' : 'footerActions',
        subBuilder: PluginViewNode.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginViewDocument clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginViewDocument copyWith(void Function(PluginViewDocument) updates) =>
      super.copyWith((message) => updates(message as PluginViewDocument))
          as PluginViewDocument;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginViewDocument() / PluginViewDocument.new instead')
  static PluginViewDocument create() => PluginViewDocument._();
  static $pb.GeneratedMessage $_createMessage() => PluginViewDocument._();
  @$core.override
  PluginViewDocument createEmptyInstance() => PluginViewDocument._();
  @$core.pragma('dart2js:noInline')
  static PluginViewDocument getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginViewDocument>(
          PluginViewDocument.$_createMessage);
  static PluginViewDocument? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get viewId => $_getSZ(0);
  @$pb.TagNumber(1)
  set viewId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasViewId() => $_has(0);
  @$pb.TagNumber(1)
  void clearViewId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get layoutHash => $_getSZ(1);
  @$pb.TagNumber(2)
  set layoutHash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLayoutHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearLayoutHash() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get dataRev => $_getI64(2);
  @$pb.TagNumber(3)
  set dataRev($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDataRev() => $_has(2);
  @$pb.TagNumber(3)
  void clearDataRev() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get subtitle => $_getSZ(4);
  @$pb.TagNumber(5)
  set subtitle($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubtitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubtitle() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get stateJson => $_getSZ(5);
  @$pb.TagNumber(6)
  set stateJson($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStateJson() => $_has(5);
  @$pb.TagNumber(6)
  void clearStateJson() => $_clearField(6);

  @$pb.TagNumber(7)
  PluginViewNode get root => $_getN(6);
  @$pb.TagNumber(7)
  set root(PluginViewNode value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRoot() => $_has(6);
  @$pb.TagNumber(7)
  void clearRoot() => $_clearField(7);
  @$pb.TagNumber(7)
  PluginViewNode ensureRoot() => $_ensure(6);

  @$pb.TagNumber(8)
  $pb.PbList<PluginViewNode> get footerActions => $_getList(7);
}

class PluginViewPatch extends $pb.GeneratedMessage {
  factory PluginViewPatch({
    $fixnum.Int64? dataRev,
    $core.String? targetNodeId,
    $core.String? op,
    $core.String? path,
    $core.String? payloadJson,
    $core.String? nextCursor,
    PluginViewNode? replacementNode,
  }) {
    final result = PluginViewPatch._();
    if (dataRev != null) result.dataRev = dataRev;
    if (targetNodeId != null) result.targetNodeId = targetNodeId;
    if (op != null) result.op = op;
    if (path != null) result.path = path;
    if (payloadJson != null) result.payloadJson = payloadJson;
    if (nextCursor != null) result.nextCursor = nextCursor;
    if (replacementNode != null) result.replacementNode = replacementNode;
    return result;
  }

  PluginViewPatch._();

  factory PluginViewPatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginViewPatch()..mergeFromBuffer(data, registry);
  factory PluginViewPatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginViewPatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginViewPatch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginViewPatch.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'dataRev', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'targetNodeId')
    ..aOS(3, _omitFieldNames ? '' : 'op')
    ..aOS(4, _omitFieldNames ? '' : 'path')
    ..aOS(5, _omitFieldNames ? '' : 'payloadJson')
    ..aOS(6, _omitFieldNames ? '' : 'nextCursor')
    ..aOM<PluginViewNode>(7, _omitFieldNames ? '' : 'replacementNode',
        subBuilder: PluginViewNode.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginViewPatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginViewPatch copyWith(void Function(PluginViewPatch) updates) =>
      super.copyWith((message) => updates(message as PluginViewPatch))
          as PluginViewPatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginViewPatch() / PluginViewPatch.new instead')
  static PluginViewPatch create() => PluginViewPatch._();
  static $pb.GeneratedMessage $_createMessage() => PluginViewPatch._();
  @$core.override
  PluginViewPatch createEmptyInstance() => PluginViewPatch._();
  @$core.pragma('dart2js:noInline')
  static PluginViewPatch getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PluginViewPatch>(
          PluginViewPatch.$_createMessage);
  static PluginViewPatch? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get dataRev => $_getI64(0);
  @$pb.TagNumber(1)
  set dataRev($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDataRev() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataRev() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetNodeId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetNodeId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetNodeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetNodeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get op => $_getSZ(2);
  @$pb.TagNumber(3)
  set op($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOp() => $_has(2);
  @$pb.TagNumber(3)
  void clearOp() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get path => $_getSZ(3);
  @$pb.TagNumber(4)
  set path($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get payloadJson => $_getSZ(4);
  @$pb.TagNumber(5)
  set payloadJson($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPayloadJson() => $_has(4);
  @$pb.TagNumber(5)
  void clearPayloadJson() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get nextCursor => $_getSZ(5);
  @$pb.TagNumber(6)
  set nextCursor($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasNextCursor() => $_has(5);
  @$pb.TagNumber(6)
  void clearNextCursor() => $_clearField(6);

  @$pb.TagNumber(7)
  PluginViewNode get replacementNode => $_getN(6);
  @$pb.TagNumber(7)
  set replacementNode(PluginViewNode value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasReplacementNode() => $_has(6);
  @$pb.TagNumber(7)
  void clearReplacementNode() => $_clearField(7);
  @$pb.TagNumber(7)
  PluginViewNode ensureReplacementNode() => $_ensure(6);
}

class GetPluginViewRequest extends $pb.GeneratedMessage {
  factory GetPluginViewRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? sessionId,
    $core.String? viewId,
    $core.String? knownLayoutHash,
    $fixnum.Int64? knownDataRev,
    $core.String? slot,
    $core.String? cursor,
    $core.int? pageSize,
  }) {
    final result = GetPluginViewRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (sessionId != null) result.sessionId = sessionId;
    if (viewId != null) result.viewId = viewId;
    if (knownLayoutHash != null) result.knownLayoutHash = knownLayoutHash;
    if (knownDataRev != null) result.knownDataRev = knownDataRev;
    if (slot != null) result.slot = slot;
    if (cursor != null) result.cursor = cursor;
    if (pageSize != null) result.pageSize = pageSize;
    return result;
  }

  GetPluginViewRequest._();

  factory GetPluginViewRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPluginViewRequest()..mergeFromBuffer(data, registry);
  factory GetPluginViewRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPluginViewRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPluginViewRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetPluginViewRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'viewId')
    ..aOS(5, _omitFieldNames ? '' : 'knownLayoutHash')
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'knownDataRev', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(7, _omitFieldNames ? '' : 'slot')
    ..aOS(8, _omitFieldNames ? '' : 'cursor')
    ..aI(9, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPluginViewRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPluginViewRequest copyWith(void Function(GetPluginViewRequest) updates) =>
      super.copyWith((message) => updates(message as GetPluginViewRequest))
          as GetPluginViewRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetPluginViewRequest() / GetPluginViewRequest.new instead')
  static GetPluginViewRequest create() => GetPluginViewRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetPluginViewRequest._();
  @$core.override
  GetPluginViewRequest createEmptyInstance() => GetPluginViewRequest._();
  @$core.pragma('dart2js:noInline')
  static GetPluginViewRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPluginViewRequest>(
          GetPluginViewRequest.$_createMessage);
  static GetPluginViewRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get viewId => $_getSZ(3);
  @$pb.TagNumber(4)
  set viewId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasViewId() => $_has(3);
  @$pb.TagNumber(4)
  void clearViewId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get knownLayoutHash => $_getSZ(4);
  @$pb.TagNumber(5)
  set knownLayoutHash($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasKnownLayoutHash() => $_has(4);
  @$pb.TagNumber(5)
  void clearKnownLayoutHash() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get knownDataRev => $_getI64(5);
  @$pb.TagNumber(6)
  set knownDataRev($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasKnownDataRev() => $_has(5);
  @$pb.TagNumber(6)
  void clearKnownDataRev() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get slot => $_getSZ(6);
  @$pb.TagNumber(7)
  set slot($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSlot() => $_has(6);
  @$pb.TagNumber(7)
  void clearSlot() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get cursor => $_getSZ(7);
  @$pb.TagNumber(8)
  set cursor($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCursor() => $_has(7);
  @$pb.TagNumber(8)
  void clearCursor() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get pageSize => $_getIZ(8);
  @$pb.TagNumber(9)
  set pageSize($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPageSize() => $_has(8);
  @$pb.TagNumber(9)
  void clearPageSize() => $_clearField(9);
}

class GetPluginViewResponse extends $pb.GeneratedMessage {
  factory GetPluginViewResponse({
    $core.bool? notModified,
    $core.bool? layoutUnchanged,
    PluginViewDocument? document,
    $core.Iterable<PluginViewPatch>? patches,
  }) {
    final result = GetPluginViewResponse._();
    if (notModified != null) result.notModified = notModified;
    if (layoutUnchanged != null) result.layoutUnchanged = layoutUnchanged;
    if (document != null) result.document = document;
    if (patches != null) result.patches.addAll(patches);
    return result;
  }

  GetPluginViewResponse._();

  factory GetPluginViewResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPluginViewResponse()..mergeFromBuffer(data, registry);
  factory GetPluginViewResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPluginViewResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPluginViewResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetPluginViewResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'notModified')
    ..aOB(2, _omitFieldNames ? '' : 'layoutUnchanged')
    ..aOM<PluginViewDocument>(3, _omitFieldNames ? '' : 'document',
        subBuilder: PluginViewDocument.$_createMessage)
    ..pPM<PluginViewPatch>(4, _omitFieldNames ? '' : 'patches',
        subBuilder: PluginViewPatch.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPluginViewResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPluginViewResponse copyWith(
          void Function(GetPluginViewResponse) updates) =>
      super.copyWith((message) => updates(message as GetPluginViewResponse))
          as GetPluginViewResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetPluginViewResponse() / GetPluginViewResponse.new instead')
  static GetPluginViewResponse create() => GetPluginViewResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetPluginViewResponse._();
  @$core.override
  GetPluginViewResponse createEmptyInstance() => GetPluginViewResponse._();
  @$core.pragma('dart2js:noInline')
  static GetPluginViewResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPluginViewResponse>(
          GetPluginViewResponse.$_createMessage);
  static GetPluginViewResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get notModified => $_getBF(0);
  @$pb.TagNumber(1)
  set notModified($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotModified() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotModified() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get layoutUnchanged => $_getBF(1);
  @$pb.TagNumber(2)
  set layoutUnchanged($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLayoutUnchanged() => $_has(1);
  @$pb.TagNumber(2)
  void clearLayoutUnchanged() => $_clearField(2);

  @$pb.TagNumber(3)
  PluginViewDocument get document => $_getN(2);
  @$pb.TagNumber(3)
  set document(PluginViewDocument value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDocument() => $_has(2);
  @$pb.TagNumber(3)
  void clearDocument() => $_clearField(3);
  @$pb.TagNumber(3)
  PluginViewDocument ensureDocument() => $_ensure(2);

  @$pb.TagNumber(4)
  $pb.PbList<PluginViewPatch> get patches => $_getList(3);
}

class InvokePluginActionRequest extends $pb.GeneratedMessage {
  factory InvokePluginActionRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? sessionId,
    $core.String? viewId,
    $core.String? actionId,
    $core.String? payloadJson,
    $core.String? stateJson,
    $core.String? cursor,
    $core.int? pageSize,
  }) {
    final result = InvokePluginActionRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (sessionId != null) result.sessionId = sessionId;
    if (viewId != null) result.viewId = viewId;
    if (actionId != null) result.actionId = actionId;
    if (payloadJson != null) result.payloadJson = payloadJson;
    if (stateJson != null) result.stateJson = stateJson;
    if (cursor != null) result.cursor = cursor;
    if (pageSize != null) result.pageSize = pageSize;
    return result;
  }

  InvokePluginActionRequest._();

  factory InvokePluginActionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InvokePluginActionRequest()..mergeFromBuffer(data, registry);
  factory InvokePluginActionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InvokePluginActionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InvokePluginActionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InvokePluginActionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'viewId')
    ..aOS(5, _omitFieldNames ? '' : 'actionId')
    ..aOS(6, _omitFieldNames ? '' : 'payloadJson')
    ..aOS(7, _omitFieldNames ? '' : 'stateJson')
    ..aOS(8, _omitFieldNames ? '' : 'cursor')
    ..aI(9, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvokePluginActionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvokePluginActionRequest copyWith(
          void Function(InvokePluginActionRequest) updates) =>
      super.copyWith((message) => updates(message as InvokePluginActionRequest))
          as InvokePluginActionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InvokePluginActionRequest() / InvokePluginActionRequest.new instead')
  static InvokePluginActionRequest create() => InvokePluginActionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      InvokePluginActionRequest._();
  @$core.override
  InvokePluginActionRequest createEmptyInstance() =>
      InvokePluginActionRequest._();
  @$core.pragma('dart2js:noInline')
  static InvokePluginActionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InvokePluginActionRequest>(
          InvokePluginActionRequest.$_createMessage);
  static InvokePluginActionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get viewId => $_getSZ(3);
  @$pb.TagNumber(4)
  set viewId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasViewId() => $_has(3);
  @$pb.TagNumber(4)
  void clearViewId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get actionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set actionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasActionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearActionId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get payloadJson => $_getSZ(5);
  @$pb.TagNumber(6)
  set payloadJson($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPayloadJson() => $_has(5);
  @$pb.TagNumber(6)
  void clearPayloadJson() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get stateJson => $_getSZ(6);
  @$pb.TagNumber(7)
  set stateJson($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStateJson() => $_has(6);
  @$pb.TagNumber(7)
  void clearStateJson() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get cursor => $_getSZ(7);
  @$pb.TagNumber(8)
  set cursor($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCursor() => $_has(7);
  @$pb.TagNumber(8)
  void clearCursor() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get pageSize => $_getIZ(8);
  @$pb.TagNumber(9)
  set pageSize($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPageSize() => $_has(8);
  @$pb.TagNumber(9)
  void clearPageSize() => $_clearField(9);
}

class InvokePluginActionResponse extends $pb.GeneratedMessage {
  factory InvokePluginActionResponse({
    $core.bool? ok,
    $core.String? resultJson,
    $core.String? errorMessage,
    $core.Iterable<PluginViewPatch>? patches,
    PluginViewDocument? updatedDocument,
    $core.String? composeQuote,
    $core.bool? openSheet,
    $core.bool? closeSheet,
    $core.String? focusItemId,
  }) {
    final result = InvokePluginActionResponse._();
    if (ok != null) result.ok = ok;
    if (resultJson != null) result.resultJson = resultJson;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (patches != null) result.patches.addAll(patches);
    if (updatedDocument != null) result.updatedDocument = updatedDocument;
    if (composeQuote != null) result.composeQuote = composeQuote;
    if (openSheet != null) result.openSheet = openSheet;
    if (closeSheet != null) result.closeSheet = closeSheet;
    if (focusItemId != null) result.focusItemId = focusItemId;
    return result;
  }

  InvokePluginActionResponse._();

  factory InvokePluginActionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InvokePluginActionResponse()..mergeFromBuffer(data, registry);
  factory InvokePluginActionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InvokePluginActionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InvokePluginActionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InvokePluginActionResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aOS(2, _omitFieldNames ? '' : 'resultJson')
    ..aOS(3, _omitFieldNames ? '' : 'errorMessage')
    ..pPM<PluginViewPatch>(4, _omitFieldNames ? '' : 'patches',
        subBuilder: PluginViewPatch.$_createMessage)
    ..aOM<PluginViewDocument>(5, _omitFieldNames ? '' : 'updatedDocument',
        subBuilder: PluginViewDocument.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'composeQuote')
    ..aOB(7, _omitFieldNames ? '' : 'openSheet')
    ..aOB(8, _omitFieldNames ? '' : 'closeSheet')
    ..aOS(9, _omitFieldNames ? '' : 'focusItemId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvokePluginActionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvokePluginActionResponse copyWith(
          void Function(InvokePluginActionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as InvokePluginActionResponse))
          as InvokePluginActionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InvokePluginActionResponse() / InvokePluginActionResponse.new instead')
  static InvokePluginActionResponse create() => InvokePluginActionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      InvokePluginActionResponse._();
  @$core.override
  InvokePluginActionResponse createEmptyInstance() =>
      InvokePluginActionResponse._();
  @$core.pragma('dart2js:noInline')
  static InvokePluginActionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InvokePluginActionResponse>(
          InvokePluginActionResponse.$_createMessage);
  static InvokePluginActionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get resultJson => $_getSZ(1);
  @$pb.TagNumber(2)
  set resultJson($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasResultJson() => $_has(1);
  @$pb.TagNumber(2)
  void clearResultJson() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get errorMessage => $_getSZ(2);
  @$pb.TagNumber(3)
  set errorMessage($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasErrorMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearErrorMessage() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<PluginViewPatch> get patches => $_getList(3);

  @$pb.TagNumber(5)
  PluginViewDocument get updatedDocument => $_getN(4);
  @$pb.TagNumber(5)
  set updatedDocument(PluginViewDocument value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasUpdatedDocument() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpdatedDocument() => $_clearField(5);
  @$pb.TagNumber(5)
  PluginViewDocument ensureUpdatedDocument() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.String get composeQuote => $_getSZ(5);
  @$pb.TagNumber(6)
  set composeQuote($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasComposeQuote() => $_has(5);
  @$pb.TagNumber(6)
  void clearComposeQuote() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get openSheet => $_getBF(6);
  @$pb.TagNumber(7)
  set openSheet($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOpenSheet() => $_has(6);
  @$pb.TagNumber(7)
  void clearOpenSheet() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get closeSheet => $_getBF(7);
  @$pb.TagNumber(8)
  set closeSheet($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCloseSheet() => $_has(7);
  @$pb.TagNumber(8)
  void clearCloseSheet() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get focusItemId => $_getSZ(8);
  @$pb.TagNumber(9)
  set focusItemId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasFocusItemId() => $_has(8);
  @$pb.TagNumber(9)
  void clearFocusItemId() => $_clearField(9);
}

class RenderPluginTuiRequest extends $pb.GeneratedMessage {
  factory RenderPluginTuiRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? viewId,
    $core.int? cols,
    $core.int? rows,
    $core.String? keyEvent,
    $core.String? stateJson,
    $fixnum.Int64? lastFrameRev,
  }) {
    final result = RenderPluginTuiRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (viewId != null) result.viewId = viewId;
    if (cols != null) result.cols = cols;
    if (rows != null) result.rows = rows;
    if (keyEvent != null) result.keyEvent = keyEvent;
    if (stateJson != null) result.stateJson = stateJson;
    if (lastFrameRev != null) result.lastFrameRev = lastFrameRev;
    return result;
  }

  RenderPluginTuiRequest._();

  factory RenderPluginTuiRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RenderPluginTuiRequest()..mergeFromBuffer(data, registry);
  factory RenderPluginTuiRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RenderPluginTuiRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RenderPluginTuiRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RenderPluginTuiRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'viewId')
    ..aI(4, _omitFieldNames ? '' : 'cols', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'rows', fieldType: $pb.PbFieldType.OU3)
    ..aOS(6, _omitFieldNames ? '' : 'keyEvent')
    ..aOS(7, _omitFieldNames ? '' : 'stateJson')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'lastFrameRev', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RenderPluginTuiRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RenderPluginTuiRequest copyWith(
          void Function(RenderPluginTuiRequest) updates) =>
      super.copyWith((message) => updates(message as RenderPluginTuiRequest))
          as RenderPluginTuiRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RenderPluginTuiRequest() / RenderPluginTuiRequest.new instead')
  static RenderPluginTuiRequest create() => RenderPluginTuiRequest._();
  static $pb.GeneratedMessage $_createMessage() => RenderPluginTuiRequest._();
  @$core.override
  RenderPluginTuiRequest createEmptyInstance() => RenderPluginTuiRequest._();
  @$core.pragma('dart2js:noInline')
  static RenderPluginTuiRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RenderPluginTuiRequest>(
          RenderPluginTuiRequest.$_createMessage);
  static RenderPluginTuiRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get viewId => $_getSZ(2);
  @$pb.TagNumber(3)
  set viewId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasViewId() => $_has(2);
  @$pb.TagNumber(3)
  void clearViewId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get cols => $_getIZ(3);
  @$pb.TagNumber(4)
  set cols($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCols() => $_has(3);
  @$pb.TagNumber(4)
  void clearCols() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get rows => $_getIZ(4);
  @$pb.TagNumber(5)
  set rows($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRows() => $_has(4);
  @$pb.TagNumber(5)
  void clearRows() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get keyEvent => $_getSZ(5);
  @$pb.TagNumber(6)
  set keyEvent($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasKeyEvent() => $_has(5);
  @$pb.TagNumber(6)
  void clearKeyEvent() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get stateJson => $_getSZ(6);
  @$pb.TagNumber(7)
  set stateJson($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStateJson() => $_has(6);
  @$pb.TagNumber(7)
  void clearStateJson() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get lastFrameRev => $_getI64(7);
  @$pb.TagNumber(8)
  set lastFrameRev($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLastFrameRev() => $_has(7);
  @$pb.TagNumber(8)
  void clearLastFrameRev() => $_clearField(8);
}

class PluginTuiDirtyRow extends $pb.GeneratedMessage {
  factory PluginTuiDirtyRow({
    $core.int? row,
    $core.String? ansiLine,
  }) {
    final result = PluginTuiDirtyRow._();
    if (row != null) result.row = row;
    if (ansiLine != null) result.ansiLine = ansiLine;
    return result;
  }

  PluginTuiDirtyRow._();

  factory PluginTuiDirtyRow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginTuiDirtyRow()..mergeFromBuffer(data, registry);
  factory PluginTuiDirtyRow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginTuiDirtyRow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginTuiDirtyRow',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginTuiDirtyRow.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'row', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'ansiLine')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginTuiDirtyRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginTuiDirtyRow copyWith(void Function(PluginTuiDirtyRow) updates) =>
      super.copyWith((message) => updates(message as PluginTuiDirtyRow))
          as PluginTuiDirtyRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PluginTuiDirtyRow() / PluginTuiDirtyRow.new instead')
  static PluginTuiDirtyRow create() => PluginTuiDirtyRow._();
  static $pb.GeneratedMessage $_createMessage() => PluginTuiDirtyRow._();
  @$core.override
  PluginTuiDirtyRow createEmptyInstance() => PluginTuiDirtyRow._();
  @$core.pragma('dart2js:noInline')
  static PluginTuiDirtyRow getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PluginTuiDirtyRow>(
          PluginTuiDirtyRow.$_createMessage);
  static PluginTuiDirtyRow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get row => $_getIZ(0);
  @$pb.TagNumber(1)
  set row($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRow() => $_has(0);
  @$pb.TagNumber(1)
  void clearRow() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get ansiLine => $_getSZ(1);
  @$pb.TagNumber(2)
  set ansiLine($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAnsiLine() => $_has(1);
  @$pb.TagNumber(2)
  void clearAnsiLine() => $_clearField(2);
}

class RenderPluginTuiResponse extends $pb.GeneratedMessage {
  factory RenderPluginTuiResponse({
    $fixnum.Int64? frameRev,
    $core.String? ansiFrame,
    $core.Iterable<PluginTuiDirtyRow>? dirtyRows,
    $core.bool? closeRequested,
    $core.String? composeQuote,
  }) {
    final result = RenderPluginTuiResponse._();
    if (frameRev != null) result.frameRev = frameRev;
    if (ansiFrame != null) result.ansiFrame = ansiFrame;
    if (dirtyRows != null) result.dirtyRows.addAll(dirtyRows);
    if (closeRequested != null) result.closeRequested = closeRequested;
    if (composeQuote != null) result.composeQuote = composeQuote;
    return result;
  }

  RenderPluginTuiResponse._();

  factory RenderPluginTuiResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RenderPluginTuiResponse()..mergeFromBuffer(data, registry);
  factory RenderPluginTuiResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RenderPluginTuiResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RenderPluginTuiResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RenderPluginTuiResponse.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'frameRev', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'ansiFrame')
    ..pPM<PluginTuiDirtyRow>(3, _omitFieldNames ? '' : 'dirtyRows',
        subBuilder: PluginTuiDirtyRow.$_createMessage)
    ..aOB(4, _omitFieldNames ? '' : 'closeRequested')
    ..aOS(5, _omitFieldNames ? '' : 'composeQuote')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RenderPluginTuiResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RenderPluginTuiResponse copyWith(
          void Function(RenderPluginTuiResponse) updates) =>
      super.copyWith((message) => updates(message as RenderPluginTuiResponse))
          as RenderPluginTuiResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RenderPluginTuiResponse() / RenderPluginTuiResponse.new instead')
  static RenderPluginTuiResponse create() => RenderPluginTuiResponse._();
  static $pb.GeneratedMessage $_createMessage() => RenderPluginTuiResponse._();
  @$core.override
  RenderPluginTuiResponse createEmptyInstance() => RenderPluginTuiResponse._();
  @$core.pragma('dart2js:noInline')
  static RenderPluginTuiResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RenderPluginTuiResponse>(
          RenderPluginTuiResponse.$_createMessage);
  static RenderPluginTuiResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get frameRev => $_getI64(0);
  @$pb.TagNumber(1)
  set frameRev($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFrameRev() => $_has(0);
  @$pb.TagNumber(1)
  void clearFrameRev() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get ansiFrame => $_getSZ(1);
  @$pb.TagNumber(2)
  set ansiFrame($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAnsiFrame() => $_has(1);
  @$pb.TagNumber(2)
  void clearAnsiFrame() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<PluginTuiDirtyRow> get dirtyRows => $_getList(2);

  @$pb.TagNumber(4)
  $core.bool get closeRequested => $_getBF(3);
  @$pb.TagNumber(4)
  set closeRequested($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCloseRequested() => $_has(3);
  @$pb.TagNumber(4)
  void clearCloseRequested() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get composeQuote => $_getSZ(4);
  @$pb.TagNumber(5)
  set composeQuote($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasComposeQuote() => $_has(4);
  @$pb.TagNumber(5)
  void clearComposeQuote() => $_clearField(5);
}

class PluginBoardStatusItem extends $pb.GeneratedMessage {
  factory PluginBoardStatusItem({
    $core.String? pluginId,
    $core.String? id,
    $core.String? label,
    $core.String? value,
    $core.String? tone,
    $core.String? detail,
    $core.String? actionId,
  }) {
    final result = PluginBoardStatusItem._();
    if (pluginId != null) result.pluginId = pluginId;
    if (id != null) result.id = id;
    if (label != null) result.label = label;
    if (value != null) result.value = value;
    if (tone != null) result.tone = tone;
    if (detail != null) result.detail = detail;
    if (actionId != null) result.actionId = actionId;
    return result;
  }

  PluginBoardStatusItem._();

  factory PluginBoardStatusItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginBoardStatusItem()..mergeFromBuffer(data, registry);
  factory PluginBoardStatusItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginBoardStatusItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginBoardStatusItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginBoardStatusItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'id')
    ..aOS(3, _omitFieldNames ? '' : 'label')
    ..aOS(4, _omitFieldNames ? '' : 'value')
    ..aOS(5, _omitFieldNames ? '' : 'tone')
    ..aOS(6, _omitFieldNames ? '' : 'detail')
    ..aOS(7, _omitFieldNames ? '' : 'actionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginBoardStatusItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginBoardStatusItem copyWith(
          void Function(PluginBoardStatusItem) updates) =>
      super.copyWith((message) => updates(message as PluginBoardStatusItem))
          as PluginBoardStatusItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginBoardStatusItem() / PluginBoardStatusItem.new instead')
  static PluginBoardStatusItem create() => PluginBoardStatusItem._();
  static $pb.GeneratedMessage $_createMessage() => PluginBoardStatusItem._();
  @$core.override
  PluginBoardStatusItem createEmptyInstance() => PluginBoardStatusItem._();
  @$core.pragma('dart2js:noInline')
  static PluginBoardStatusItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginBoardStatusItem>(
          PluginBoardStatusItem.$_createMessage);
  static PluginBoardStatusItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get id => $_getSZ(1);
  @$pb.TagNumber(2)
  set id($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get label => $_getSZ(2);
  @$pb.TagNumber(3)
  set label($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get value => $_getSZ(3);
  @$pb.TagNumber(4)
  set value($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasValue() => $_has(3);
  @$pb.TagNumber(4)
  void clearValue() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get tone => $_getSZ(4);
  @$pb.TagNumber(5)
  set tone($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTone() => $_has(4);
  @$pb.TagNumber(5)
  void clearTone() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get detail => $_getSZ(5);
  @$pb.TagNumber(6)
  set detail($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDetail() => $_has(5);
  @$pb.TagNumber(6)
  void clearDetail() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get actionId => $_getSZ(6);
  @$pb.TagNumber(7)
  set actionId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasActionId() => $_has(6);
  @$pb.TagNumber(7)
  void clearActionId() => $_clearField(7);
}

class ListPluginBoardStatusRequest extends $pb.GeneratedMessage {
  factory ListPluginBoardStatusRequest({
    $core.String? workspaceRoot,
  }) {
    final result = ListPluginBoardStatusRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  ListPluginBoardStatusRequest._();

  factory ListPluginBoardStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginBoardStatusRequest()..mergeFromBuffer(data, registry);
  factory ListPluginBoardStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginBoardStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPluginBoardStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListPluginBoardStatusRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginBoardStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginBoardStatusRequest copyWith(
          void Function(ListPluginBoardStatusRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListPluginBoardStatusRequest))
          as ListPluginBoardStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPluginBoardStatusRequest() / ListPluginBoardStatusRequest.new instead')
  static ListPluginBoardStatusRequest create() =>
      ListPluginBoardStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListPluginBoardStatusRequest._();
  @$core.override
  ListPluginBoardStatusRequest createEmptyInstance() =>
      ListPluginBoardStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPluginBoardStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPluginBoardStatusRequest>(
          ListPluginBoardStatusRequest.$_createMessage);
  static ListPluginBoardStatusRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);
}

class ListPluginBoardStatusResponse extends $pb.GeneratedMessage {
  factory ListPluginBoardStatusResponse({
    $core.Iterable<PluginBoardStatusItem>? items,
  }) {
    final result = ListPluginBoardStatusResponse._();
    if (items != null) result.items.addAll(items);
    return result;
  }

  ListPluginBoardStatusResponse._();

  factory ListPluginBoardStatusResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginBoardStatusResponse()..mergeFromBuffer(data, registry);
  factory ListPluginBoardStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginBoardStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPluginBoardStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListPluginBoardStatusResponse.$_createMessage)
    ..pPM<PluginBoardStatusItem>(1, _omitFieldNames ? '' : 'items',
        subBuilder: PluginBoardStatusItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginBoardStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginBoardStatusResponse copyWith(
          void Function(ListPluginBoardStatusResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListPluginBoardStatusResponse))
          as ListPluginBoardStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPluginBoardStatusResponse() / ListPluginBoardStatusResponse.new instead')
  static ListPluginBoardStatusResponse create() =>
      ListPluginBoardStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListPluginBoardStatusResponse._();
  @$core.override
  ListPluginBoardStatusResponse createEmptyInstance() =>
      ListPluginBoardStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPluginBoardStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPluginBoardStatusResponse>(
          ListPluginBoardStatusResponse.$_createMessage);
  static ListPluginBoardStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PluginBoardStatusItem> get items => $_getList(0);
}

class ImportedPluginOrigin extends $pb.GeneratedMessage {
  factory ImportedPluginOrigin({
    ExternalPluginEcosystem? ecosystem,
    ExternalPluginSourceKind? sourceKind,
    $core.String? externalKey,
    $core.String? marketplaceName,
    $core.String? sourceLocation,
    $core.String? installedVersion,
    $core.String? sourceRevision,
    $fixnum.Int64? importedUnixMs,
  }) {
    final result = ImportedPluginOrigin._();
    if (ecosystem != null) result.ecosystem = ecosystem;
    if (sourceKind != null) result.sourceKind = sourceKind;
    if (externalKey != null) result.externalKey = externalKey;
    if (marketplaceName != null) result.marketplaceName = marketplaceName;
    if (sourceLocation != null) result.sourceLocation = sourceLocation;
    if (installedVersion != null) result.installedVersion = installedVersion;
    if (sourceRevision != null) result.sourceRevision = sourceRevision;
    if (importedUnixMs != null) result.importedUnixMs = importedUnixMs;
    return result;
  }

  ImportedPluginOrigin._();

  factory ImportedPluginOrigin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportedPluginOrigin()..mergeFromBuffer(data, registry);
  factory ImportedPluginOrigin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportedPluginOrigin()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportedPluginOrigin',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ImportedPluginOrigin.$_createMessage)
    ..aE<ExternalPluginEcosystem>(1, _omitFieldNames ? '' : 'ecosystem',
        enumValues: ExternalPluginEcosystem.values)
    ..aE<ExternalPluginSourceKind>(2, _omitFieldNames ? '' : 'sourceKind',
        enumValues: ExternalPluginSourceKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'externalKey')
    ..aOS(4, _omitFieldNames ? '' : 'marketplaceName')
    ..aOS(5, _omitFieldNames ? '' : 'sourceLocation')
    ..aOS(6, _omitFieldNames ? '' : 'installedVersion')
    ..aOS(7, _omitFieldNames ? '' : 'sourceRevision')
    ..aInt64(8, _omitFieldNames ? '' : 'importedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportedPluginOrigin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportedPluginOrigin copyWith(void Function(ImportedPluginOrigin) updates) =>
      super.copyWith((message) => updates(message as ImportedPluginOrigin))
          as ImportedPluginOrigin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ImportedPluginOrigin() / ImportedPluginOrigin.new instead')
  static ImportedPluginOrigin create() => ImportedPluginOrigin._();
  static $pb.GeneratedMessage $_createMessage() => ImportedPluginOrigin._();
  @$core.override
  ImportedPluginOrigin createEmptyInstance() => ImportedPluginOrigin._();
  @$core.pragma('dart2js:noInline')
  static ImportedPluginOrigin getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImportedPluginOrigin>(
          ImportedPluginOrigin.$_createMessage);
  static ImportedPluginOrigin? _defaultInstance;

  @$pb.TagNumber(1)
  ExternalPluginEcosystem get ecosystem => $_getN(0);
  @$pb.TagNumber(1)
  set ecosystem(ExternalPluginEcosystem value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEcosystem() => $_has(0);
  @$pb.TagNumber(1)
  void clearEcosystem() => $_clearField(1);

  @$pb.TagNumber(2)
  ExternalPluginSourceKind get sourceKind => $_getN(1);
  @$pb.TagNumber(2)
  set sourceKind(ExternalPluginSourceKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSourceKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearSourceKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get externalKey => $_getSZ(2);
  @$pb.TagNumber(3)
  set externalKey($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExternalKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearExternalKey() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get marketplaceName => $_getSZ(3);
  @$pb.TagNumber(4)
  set marketplaceName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMarketplaceName() => $_has(3);
  @$pb.TagNumber(4)
  void clearMarketplaceName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get sourceLocation => $_getSZ(4);
  @$pb.TagNumber(5)
  set sourceLocation($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSourceLocation() => $_has(4);
  @$pb.TagNumber(5)
  void clearSourceLocation() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get installedVersion => $_getSZ(5);
  @$pb.TagNumber(6)
  set installedVersion($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInstalledVersion() => $_has(5);
  @$pb.TagNumber(6)
  void clearInstalledVersion() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sourceRevision => $_getSZ(6);
  @$pb.TagNumber(7)
  set sourceRevision($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSourceRevision() => $_has(6);
  @$pb.TagNumber(7)
  void clearSourceRevision() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get importedUnixMs => $_getI64(7);
  @$pb.TagNumber(8)
  set importedUnixMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasImportedUnixMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearImportedUnixMs() => $_clearField(8);
}

class ImportCompatibilityItem extends $pb.GeneratedMessage {
  factory ImportCompatibilityItem({
    $core.String? assetKind,
    $core.String? name,
    $core.String? target,
    ImportCompatibilityStatus? status,
    $core.String? note,
  }) {
    final result = ImportCompatibilityItem._();
    if (assetKind != null) result.assetKind = assetKind;
    if (name != null) result.name = name;
    if (target != null) result.target = target;
    if (status != null) result.status = status;
    if (note != null) result.note = note;
    return result;
  }

  ImportCompatibilityItem._();

  factory ImportCompatibilityItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportCompatibilityItem()..mergeFromBuffer(data, registry);
  factory ImportCompatibilityItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportCompatibilityItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportCompatibilityItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ImportCompatibilityItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'assetKind')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'target')
    ..aE<ImportCompatibilityStatus>(4, _omitFieldNames ? '' : 'status',
        enumValues: ImportCompatibilityStatus.values)
    ..aOS(5, _omitFieldNames ? '' : 'note')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportCompatibilityItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportCompatibilityItem copyWith(
          void Function(ImportCompatibilityItem) updates) =>
      super.copyWith((message) => updates(message as ImportCompatibilityItem))
          as ImportCompatibilityItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ImportCompatibilityItem() / ImportCompatibilityItem.new instead')
  static ImportCompatibilityItem create() => ImportCompatibilityItem._();
  static $pb.GeneratedMessage $_createMessage() => ImportCompatibilityItem._();
  @$core.override
  ImportCompatibilityItem createEmptyInstance() => ImportCompatibilityItem._();
  @$core.pragma('dart2js:noInline')
  static ImportCompatibilityItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImportCompatibilityItem>(
          ImportCompatibilityItem.$_createMessage);
  static ImportCompatibilityItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get assetKind => $_getSZ(0);
  @$pb.TagNumber(1)
  set assetKind($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssetKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssetKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get target => $_getSZ(2);
  @$pb.TagNumber(3)
  set target($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTarget() => $_has(2);
  @$pb.TagNumber(3)
  void clearTarget() => $_clearField(3);

  @$pb.TagNumber(4)
  ImportCompatibilityStatus get status => $_getN(3);
  @$pb.TagNumber(4)
  set status(ImportCompatibilityStatus value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get note => $_getSZ(4);
  @$pb.TagNumber(5)
  set note($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNote() => $_has(4);
  @$pb.TagNumber(5)
  void clearNote() => $_clearField(5);
}

class ImportEnvRequirement extends $pb.GeneratedMessage {
  factory ImportEnvRequirement({
    $core.String? name,
    $core.bool? required,
    $core.String? defaultValue,
    $core.bool? isSet,
    $core.Iterable<$core.String>? referencedBy,
  }) {
    final result = ImportEnvRequirement._();
    if (name != null) result.name = name;
    if (required != null) result.required = required;
    if (defaultValue != null) result.defaultValue = defaultValue;
    if (isSet != null) result.isSet = isSet;
    if (referencedBy != null) result.referencedBy.addAll(referencedBy);
    return result;
  }

  ImportEnvRequirement._();

  factory ImportEnvRequirement.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportEnvRequirement()..mergeFromBuffer(data, registry);
  factory ImportEnvRequirement.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportEnvRequirement()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportEnvRequirement',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ImportEnvRequirement.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOB(2, _omitFieldNames ? '' : 'required')
    ..aOS(3, _omitFieldNames ? '' : 'defaultValue')
    ..aOB(4, _omitFieldNames ? '' : 'isSet')
    ..pPS(5, _omitFieldNames ? '' : 'referencedBy')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportEnvRequirement clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportEnvRequirement copyWith(void Function(ImportEnvRequirement) updates) =>
      super.copyWith((message) => updates(message as ImportEnvRequirement))
          as ImportEnvRequirement;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ImportEnvRequirement() / ImportEnvRequirement.new instead')
  static ImportEnvRequirement create() => ImportEnvRequirement._();
  static $pb.GeneratedMessage $_createMessage() => ImportEnvRequirement._();
  @$core.override
  ImportEnvRequirement createEmptyInstance() => ImportEnvRequirement._();
  @$core.pragma('dart2js:noInline')
  static ImportEnvRequirement getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImportEnvRequirement>(
          ImportEnvRequirement.$_createMessage);
  static ImportEnvRequirement? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get required => $_getBF(1);
  @$pb.TagNumber(2)
  set required($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRequired() => $_has(1);
  @$pb.TagNumber(2)
  void clearRequired() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get defaultValue => $_getSZ(2);
  @$pb.TagNumber(3)
  set defaultValue($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDefaultValue() => $_has(2);
  @$pb.TagNumber(3)
  void clearDefaultValue() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isSet => $_getBF(3);
  @$pb.TagNumber(4)
  set isSet($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsSet() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsSet() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get referencedBy => $_getList(4);
}

class ExternalMcpServerPreview extends $pb.GeneratedMessage {
  factory ExternalMcpServerPreview({
    $core.String? id,
    $core.String? name,
    $core.String? transport,
    $core.String? command,
    $core.Iterable<$core.String>? args,
    $core.String? url,
    $core.bool? hasStdioCommand,
  }) {
    final result = ExternalMcpServerPreview._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (transport != null) result.transport = transport;
    if (command != null) result.command = command;
    if (args != null) result.args.addAll(args);
    if (url != null) result.url = url;
    if (hasStdioCommand != null) result.hasStdioCommand = hasStdioCommand;
    return result;
  }

  ExternalMcpServerPreview._();

  factory ExternalMcpServerPreview.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalMcpServerPreview()..mergeFromBuffer(data, registry);
  factory ExternalMcpServerPreview.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalMcpServerPreview()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExternalMcpServerPreview',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ExternalMcpServerPreview.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'transport')
    ..aOS(4, _omitFieldNames ? '' : 'command')
    ..pPS(5, _omitFieldNames ? '' : 'args')
    ..aOS(6, _omitFieldNames ? '' : 'url')
    ..aOB(7, _omitFieldNames ? '' : 'hasStdioCommand')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalMcpServerPreview clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalMcpServerPreview copyWith(
          void Function(ExternalMcpServerPreview) updates) =>
      super.copyWith((message) => updates(message as ExternalMcpServerPreview))
          as ExternalMcpServerPreview;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExternalMcpServerPreview() / ExternalMcpServerPreview.new instead')
  static ExternalMcpServerPreview create() => ExternalMcpServerPreview._();
  static $pb.GeneratedMessage $_createMessage() => ExternalMcpServerPreview._();
  @$core.override
  ExternalMcpServerPreview createEmptyInstance() =>
      ExternalMcpServerPreview._();
  @$core.pragma('dart2js:noInline')
  static ExternalMcpServerPreview getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExternalMcpServerPreview>(
          ExternalMcpServerPreview.$_createMessage);
  static ExternalMcpServerPreview? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get transport => $_getSZ(2);
  @$pb.TagNumber(3)
  set transport($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTransport() => $_has(2);
  @$pb.TagNumber(3)
  void clearTransport() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get command => $_getSZ(3);
  @$pb.TagNumber(4)
  set command($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCommand() => $_has(3);
  @$pb.TagNumber(4)
  void clearCommand() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get args => $_getList(4);

  @$pb.TagNumber(6)
  $core.String get url => $_getSZ(5);
  @$pb.TagNumber(6)
  set url($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUrl() => $_has(5);
  @$pb.TagNumber(6)
  void clearUrl() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get hasStdioCommand => $_getBF(6);
  @$pb.TagNumber(7)
  set hasStdioCommand($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHasStdioCommand() => $_has(6);
  @$pb.TagNumber(7)
  void clearHasStdioCommand() => $_clearField(7);
}

class ExternalPluginCandidate extends $pb.GeneratedMessage {
  factory ExternalPluginCandidate({
    ExternalPluginEcosystem? ecosystem,
    ExternalPluginSourceKind? sourceKind,
    $core.String? externalKey,
    $core.String? name,
    $core.String? displayName,
    $core.String? version,
    $core.String? description,
    $core.String? marketplaceName,
    $core.String? sourceLocation,
    $core.String? sourceRevision,
    $core.bool? enabledInOrigin,
    $core.String? installedPluginId,
    $core.String? installStatus,
  }) {
    final result = ExternalPluginCandidate._();
    if (ecosystem != null) result.ecosystem = ecosystem;
    if (sourceKind != null) result.sourceKind = sourceKind;
    if (externalKey != null) result.externalKey = externalKey;
    if (name != null) result.name = name;
    if (displayName != null) result.displayName = displayName;
    if (version != null) result.version = version;
    if (description != null) result.description = description;
    if (marketplaceName != null) result.marketplaceName = marketplaceName;
    if (sourceLocation != null) result.sourceLocation = sourceLocation;
    if (sourceRevision != null) result.sourceRevision = sourceRevision;
    if (enabledInOrigin != null) result.enabledInOrigin = enabledInOrigin;
    if (installedPluginId != null) result.installedPluginId = installedPluginId;
    if (installStatus != null) result.installStatus = installStatus;
    return result;
  }

  ExternalPluginCandidate._();

  factory ExternalPluginCandidate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalPluginCandidate()..mergeFromBuffer(data, registry);
  factory ExternalPluginCandidate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalPluginCandidate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExternalPluginCandidate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ExternalPluginCandidate.$_createMessage)
    ..aE<ExternalPluginEcosystem>(1, _omitFieldNames ? '' : 'ecosystem',
        enumValues: ExternalPluginEcosystem.values)
    ..aE<ExternalPluginSourceKind>(2, _omitFieldNames ? '' : 'sourceKind',
        enumValues: ExternalPluginSourceKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'externalKey')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'displayName')
    ..aOS(6, _omitFieldNames ? '' : 'version')
    ..aOS(7, _omitFieldNames ? '' : 'description')
    ..aOS(8, _omitFieldNames ? '' : 'marketplaceName')
    ..aOS(9, _omitFieldNames ? '' : 'sourceLocation')
    ..aOS(10, _omitFieldNames ? '' : 'sourceRevision')
    ..aOB(11, _omitFieldNames ? '' : 'enabledInOrigin')
    ..aOS(12, _omitFieldNames ? '' : 'installedPluginId')
    ..aOS(13, _omitFieldNames ? '' : 'installStatus')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalPluginCandidate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalPluginCandidate copyWith(
          void Function(ExternalPluginCandidate) updates) =>
      super.copyWith((message) => updates(message as ExternalPluginCandidate))
          as ExternalPluginCandidate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExternalPluginCandidate() / ExternalPluginCandidate.new instead')
  static ExternalPluginCandidate create() => ExternalPluginCandidate._();
  static $pb.GeneratedMessage $_createMessage() => ExternalPluginCandidate._();
  @$core.override
  ExternalPluginCandidate createEmptyInstance() => ExternalPluginCandidate._();
  @$core.pragma('dart2js:noInline')
  static ExternalPluginCandidate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExternalPluginCandidate>(
          ExternalPluginCandidate.$_createMessage);
  static ExternalPluginCandidate? _defaultInstance;

  @$pb.TagNumber(1)
  ExternalPluginEcosystem get ecosystem => $_getN(0);
  @$pb.TagNumber(1)
  set ecosystem(ExternalPluginEcosystem value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEcosystem() => $_has(0);
  @$pb.TagNumber(1)
  void clearEcosystem() => $_clearField(1);

  @$pb.TagNumber(2)
  ExternalPluginSourceKind get sourceKind => $_getN(1);
  @$pb.TagNumber(2)
  set sourceKind(ExternalPluginSourceKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSourceKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearSourceKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get externalKey => $_getSZ(2);
  @$pb.TagNumber(3)
  set externalKey($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExternalKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearExternalKey() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get displayName => $_getSZ(4);
  @$pb.TagNumber(5)
  set displayName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDisplayName() => $_has(4);
  @$pb.TagNumber(5)
  void clearDisplayName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get version => $_getSZ(5);
  @$pb.TagNumber(6)
  set version($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasVersion() => $_has(5);
  @$pb.TagNumber(6)
  void clearVersion() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(6);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(6);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get marketplaceName => $_getSZ(7);
  @$pb.TagNumber(8)
  set marketplaceName($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasMarketplaceName() => $_has(7);
  @$pb.TagNumber(8)
  void clearMarketplaceName() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get sourceLocation => $_getSZ(8);
  @$pb.TagNumber(9)
  set sourceLocation($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSourceLocation() => $_has(8);
  @$pb.TagNumber(9)
  void clearSourceLocation() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get sourceRevision => $_getSZ(9);
  @$pb.TagNumber(10)
  set sourceRevision($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSourceRevision() => $_has(9);
  @$pb.TagNumber(10)
  void clearSourceRevision() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get enabledInOrigin => $_getBF(10);
  @$pb.TagNumber(11)
  set enabledInOrigin($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasEnabledInOrigin() => $_has(10);
  @$pb.TagNumber(11)
  void clearEnabledInOrigin() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get installedPluginId => $_getSZ(11);
  @$pb.TagNumber(12)
  set installedPluginId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasInstalledPluginId() => $_has(11);
  @$pb.TagNumber(12)
  void clearInstalledPluginId() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get installStatus => $_getSZ(12);
  @$pb.TagNumber(13)
  set installStatus($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasInstallStatus() => $_has(12);
  @$pb.TagNumber(13)
  void clearInstallStatus() => $_clearField(13);
}

class ExternalPluginInspection extends $pb.GeneratedMessage {
  factory ExternalPluginInspection({
    ExternalPluginEcosystem? ecosystem,
    ExternalPluginSourceKind? sourceKind,
    $core.String? suggestedPluginId,
    $core.String? displayName,
    $core.String? version,
    $core.String? description,
    $core.String? externalKey,
    $core.String? marketplaceName,
    $core.String? sourceLocation,
    $core.String? sourceRevision,
    $core.Iterable<ImportCompatibilityItem>? compatibility,
    $core.Iterable<ImportEnvRequirement>? envRequirements,
    $core.Iterable<ExternalMcpServerPreview>? mcpServers,
    $core.bool? requiresExecutionApproval,
    $core.String? approvalSummary,
    $core.Iterable<ExternalPluginCandidate>? marketplaceEntries,
  }) {
    final result = ExternalPluginInspection._();
    if (ecosystem != null) result.ecosystem = ecosystem;
    if (sourceKind != null) result.sourceKind = sourceKind;
    if (suggestedPluginId != null) result.suggestedPluginId = suggestedPluginId;
    if (displayName != null) result.displayName = displayName;
    if (version != null) result.version = version;
    if (description != null) result.description = description;
    if (externalKey != null) result.externalKey = externalKey;
    if (marketplaceName != null) result.marketplaceName = marketplaceName;
    if (sourceLocation != null) result.sourceLocation = sourceLocation;
    if (sourceRevision != null) result.sourceRevision = sourceRevision;
    if (compatibility != null) result.compatibility.addAll(compatibility);
    if (envRequirements != null) result.envRequirements.addAll(envRequirements);
    if (mcpServers != null) result.mcpServers.addAll(mcpServers);
    if (requiresExecutionApproval != null)
      result.requiresExecutionApproval = requiresExecutionApproval;
    if (approvalSummary != null) result.approvalSummary = approvalSummary;
    if (marketplaceEntries != null)
      result.marketplaceEntries.addAll(marketplaceEntries);
    return result;
  }

  ExternalPluginInspection._();

  factory ExternalPluginInspection.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalPluginInspection()..mergeFromBuffer(data, registry);
  factory ExternalPluginInspection.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalPluginInspection()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExternalPluginInspection',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ExternalPluginInspection.$_createMessage)
    ..aE<ExternalPluginEcosystem>(1, _omitFieldNames ? '' : 'ecosystem',
        enumValues: ExternalPluginEcosystem.values)
    ..aE<ExternalPluginSourceKind>(2, _omitFieldNames ? '' : 'sourceKind',
        enumValues: ExternalPluginSourceKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'suggestedPluginId')
    ..aOS(4, _omitFieldNames ? '' : 'displayName')
    ..aOS(5, _omitFieldNames ? '' : 'version')
    ..aOS(6, _omitFieldNames ? '' : 'description')
    ..aOS(7, _omitFieldNames ? '' : 'externalKey')
    ..aOS(8, _omitFieldNames ? '' : 'marketplaceName')
    ..aOS(9, _omitFieldNames ? '' : 'sourceLocation')
    ..aOS(10, _omitFieldNames ? '' : 'sourceRevision')
    ..pPM<ImportCompatibilityItem>(11, _omitFieldNames ? '' : 'compatibility',
        subBuilder: ImportCompatibilityItem.$_createMessage)
    ..pPM<ImportEnvRequirement>(12, _omitFieldNames ? '' : 'envRequirements',
        subBuilder: ImportEnvRequirement.$_createMessage)
    ..pPM<ExternalMcpServerPreview>(13, _omitFieldNames ? '' : 'mcpServers',
        subBuilder: ExternalMcpServerPreview.$_createMessage)
    ..aOB(14, _omitFieldNames ? '' : 'requiresExecutionApproval')
    ..aOS(15, _omitFieldNames ? '' : 'approvalSummary')
    ..pPM<ExternalPluginCandidate>(
        16, _omitFieldNames ? '' : 'marketplaceEntries',
        subBuilder: ExternalPluginCandidate.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalPluginInspection clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalPluginInspection copyWith(
          void Function(ExternalPluginInspection) updates) =>
      super.copyWith((message) => updates(message as ExternalPluginInspection))
          as ExternalPluginInspection;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExternalPluginInspection() / ExternalPluginInspection.new instead')
  static ExternalPluginInspection create() => ExternalPluginInspection._();
  static $pb.GeneratedMessage $_createMessage() => ExternalPluginInspection._();
  @$core.override
  ExternalPluginInspection createEmptyInstance() =>
      ExternalPluginInspection._();
  @$core.pragma('dart2js:noInline')
  static ExternalPluginInspection getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExternalPluginInspection>(
          ExternalPluginInspection.$_createMessage);
  static ExternalPluginInspection? _defaultInstance;

  @$pb.TagNumber(1)
  ExternalPluginEcosystem get ecosystem => $_getN(0);
  @$pb.TagNumber(1)
  set ecosystem(ExternalPluginEcosystem value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEcosystem() => $_has(0);
  @$pb.TagNumber(1)
  void clearEcosystem() => $_clearField(1);

  @$pb.TagNumber(2)
  ExternalPluginSourceKind get sourceKind => $_getN(1);
  @$pb.TagNumber(2)
  set sourceKind(ExternalPluginSourceKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSourceKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearSourceKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get suggestedPluginId => $_getSZ(2);
  @$pb.TagNumber(3)
  set suggestedPluginId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSuggestedPluginId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSuggestedPluginId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get displayName => $_getSZ(3);
  @$pb.TagNumber(4)
  set displayName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDisplayName() => $_has(3);
  @$pb.TagNumber(4)
  void clearDisplayName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get version => $_getSZ(4);
  @$pb.TagNumber(5)
  set version($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get description => $_getSZ(5);
  @$pb.TagNumber(6)
  set description($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDescription() => $_has(5);
  @$pb.TagNumber(6)
  void clearDescription() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get externalKey => $_getSZ(6);
  @$pb.TagNumber(7)
  set externalKey($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExternalKey() => $_has(6);
  @$pb.TagNumber(7)
  void clearExternalKey() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get marketplaceName => $_getSZ(7);
  @$pb.TagNumber(8)
  set marketplaceName($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasMarketplaceName() => $_has(7);
  @$pb.TagNumber(8)
  void clearMarketplaceName() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get sourceLocation => $_getSZ(8);
  @$pb.TagNumber(9)
  set sourceLocation($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSourceLocation() => $_has(8);
  @$pb.TagNumber(9)
  void clearSourceLocation() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get sourceRevision => $_getSZ(9);
  @$pb.TagNumber(10)
  set sourceRevision($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSourceRevision() => $_has(9);
  @$pb.TagNumber(10)
  void clearSourceRevision() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<ImportCompatibilityItem> get compatibility => $_getList(10);

  @$pb.TagNumber(12)
  $pb.PbList<ImportEnvRequirement> get envRequirements => $_getList(11);

  @$pb.TagNumber(13)
  $pb.PbList<ExternalMcpServerPreview> get mcpServers => $_getList(12);

  @$pb.TagNumber(14)
  $core.bool get requiresExecutionApproval => $_getBF(13);
  @$pb.TagNumber(14)
  set requiresExecutionApproval($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRequiresExecutionApproval() => $_has(13);
  @$pb.TagNumber(14)
  void clearRequiresExecutionApproval() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get approvalSummary => $_getSZ(14);
  @$pb.TagNumber(15)
  set approvalSummary($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasApprovalSummary() => $_has(14);
  @$pb.TagNumber(15)
  void clearApprovalSummary() => $_clearField(15);

  @$pb.TagNumber(16)
  $pb.PbList<ExternalPluginCandidate> get marketplaceEntries => $_getList(15);
}

class ScanLocalExternalPluginsRequest extends $pb.GeneratedMessage {
  factory ScanLocalExternalPluginsRequest({
    $core.bool? includeDisabled,
  }) {
    final result = ScanLocalExternalPluginsRequest._();
    if (includeDisabled != null) result.includeDisabled = includeDisabled;
    return result;
  }

  ScanLocalExternalPluginsRequest._();

  factory ScanLocalExternalPluginsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScanLocalExternalPluginsRequest()..mergeFromBuffer(data, registry);
  factory ScanLocalExternalPluginsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScanLocalExternalPluginsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScanLocalExternalPluginsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ScanLocalExternalPluginsRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'includeDisabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScanLocalExternalPluginsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScanLocalExternalPluginsRequest copyWith(
          void Function(ScanLocalExternalPluginsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ScanLocalExternalPluginsRequest))
          as ScanLocalExternalPluginsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ScanLocalExternalPluginsRequest() / ScanLocalExternalPluginsRequest.new instead')
  static ScanLocalExternalPluginsRequest create() =>
      ScanLocalExternalPluginsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ScanLocalExternalPluginsRequest._();
  @$core.override
  ScanLocalExternalPluginsRequest createEmptyInstance() =>
      ScanLocalExternalPluginsRequest._();
  @$core.pragma('dart2js:noInline')
  static ScanLocalExternalPluginsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ScanLocalExternalPluginsRequest>(
          ScanLocalExternalPluginsRequest.$_createMessage);
  static ScanLocalExternalPluginsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeDisabled => $_getBF(0);
  @$pb.TagNumber(1)
  set includeDisabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeDisabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeDisabled() => $_clearField(1);
}

class ScanLocalExternalPluginsResponse extends $pb.GeneratedMessage {
  factory ScanLocalExternalPluginsResponse({
    $core.Iterable<ExternalPluginCandidate>? candidates,
    $core.Iterable<$core.String>? warnings,
  }) {
    final result = ScanLocalExternalPluginsResponse._();
    if (candidates != null) result.candidates.addAll(candidates);
    if (warnings != null) result.warnings.addAll(warnings);
    return result;
  }

  ScanLocalExternalPluginsResponse._();

  factory ScanLocalExternalPluginsResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScanLocalExternalPluginsResponse()..mergeFromBuffer(data, registry);
  factory ScanLocalExternalPluginsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScanLocalExternalPluginsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScanLocalExternalPluginsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ScanLocalExternalPluginsResponse.$_createMessage)
    ..pPM<ExternalPluginCandidate>(1, _omitFieldNames ? '' : 'candidates',
        subBuilder: ExternalPluginCandidate.$_createMessage)
    ..pPS(2, _omitFieldNames ? '' : 'warnings')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScanLocalExternalPluginsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScanLocalExternalPluginsResponse copyWith(
          void Function(ScanLocalExternalPluginsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ScanLocalExternalPluginsResponse))
          as ScanLocalExternalPluginsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ScanLocalExternalPluginsResponse() / ScanLocalExternalPluginsResponse.new instead')
  static ScanLocalExternalPluginsResponse create() =>
      ScanLocalExternalPluginsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ScanLocalExternalPluginsResponse._();
  @$core.override
  ScanLocalExternalPluginsResponse createEmptyInstance() =>
      ScanLocalExternalPluginsResponse._();
  @$core.pragma('dart2js:noInline')
  static ScanLocalExternalPluginsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ScanLocalExternalPluginsResponse>(
          ScanLocalExternalPluginsResponse.$_createMessage);
  static ScanLocalExternalPluginsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ExternalPluginCandidate> get candidates => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get warnings => $_getList(1);
}

class InspectExternalPluginRequest extends $pb.GeneratedMessage {
  factory InspectExternalPluginRequest({
    ExternalPluginSourceKind? sourceKind,
    $core.String? location,
    $core.String? pluginSelector,
  }) {
    final result = InspectExternalPluginRequest._();
    if (sourceKind != null) result.sourceKind = sourceKind;
    if (location != null) result.location = location;
    if (pluginSelector != null) result.pluginSelector = pluginSelector;
    return result;
  }

  InspectExternalPluginRequest._();

  factory InspectExternalPluginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectExternalPluginRequest()..mergeFromBuffer(data, registry);
  factory InspectExternalPluginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectExternalPluginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InspectExternalPluginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InspectExternalPluginRequest.$_createMessage)
    ..aE<ExternalPluginSourceKind>(1, _omitFieldNames ? '' : 'sourceKind',
        enumValues: ExternalPluginSourceKind.values)
    ..aOS(2, _omitFieldNames ? '' : 'location')
    ..aOS(3, _omitFieldNames ? '' : 'pluginSelector')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectExternalPluginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectExternalPluginRequest copyWith(
          void Function(InspectExternalPluginRequest) updates) =>
      super.copyWith(
              (message) => updates(message as InspectExternalPluginRequest))
          as InspectExternalPluginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InspectExternalPluginRequest() / InspectExternalPluginRequest.new instead')
  static InspectExternalPluginRequest create() =>
      InspectExternalPluginRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      InspectExternalPluginRequest._();
  @$core.override
  InspectExternalPluginRequest createEmptyInstance() =>
      InspectExternalPluginRequest._();
  @$core.pragma('dart2js:noInline')
  static InspectExternalPluginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InspectExternalPluginRequest>(
          InspectExternalPluginRequest.$_createMessage);
  static InspectExternalPluginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  ExternalPluginSourceKind get sourceKind => $_getN(0);
  @$pb.TagNumber(1)
  set sourceKind(ExternalPluginSourceKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get location => $_getSZ(1);
  @$pb.TagNumber(2)
  set location($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLocation() => $_has(1);
  @$pb.TagNumber(2)
  void clearLocation() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get pluginSelector => $_getSZ(2);
  @$pb.TagNumber(3)
  set pluginSelector($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPluginSelector() => $_has(2);
  @$pb.TagNumber(3)
  void clearPluginSelector() => $_clearField(3);
}

class InspectExternalPluginResponse extends $pb.GeneratedMessage {
  factory InspectExternalPluginResponse({
    ExternalPluginInspection? inspection,
  }) {
    final result = InspectExternalPluginResponse._();
    if (inspection != null) result.inspection = inspection;
    return result;
  }

  InspectExternalPluginResponse._();

  factory InspectExternalPluginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectExternalPluginResponse()..mergeFromBuffer(data, registry);
  factory InspectExternalPluginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectExternalPluginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InspectExternalPluginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InspectExternalPluginResponse.$_createMessage)
    ..aOM<ExternalPluginInspection>(1, _omitFieldNames ? '' : 'inspection',
        subBuilder: ExternalPluginInspection.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectExternalPluginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectExternalPluginResponse copyWith(
          void Function(InspectExternalPluginResponse) updates) =>
      super.copyWith(
              (message) => updates(message as InspectExternalPluginResponse))
          as InspectExternalPluginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InspectExternalPluginResponse() / InspectExternalPluginResponse.new instead')
  static InspectExternalPluginResponse create() =>
      InspectExternalPluginResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      InspectExternalPluginResponse._();
  @$core.override
  InspectExternalPluginResponse createEmptyInstance() =>
      InspectExternalPluginResponse._();
  @$core.pragma('dart2js:noInline')
  static InspectExternalPluginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InspectExternalPluginResponse>(
          InspectExternalPluginResponse.$_createMessage);
  static InspectExternalPluginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ExternalPluginInspection get inspection => $_getN(0);
  @$pb.TagNumber(1)
  set inspection(ExternalPluginInspection value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInspection() => $_has(0);
  @$pb.TagNumber(1)
  void clearInspection() => $_clearField(1);
  @$pb.TagNumber(1)
  ExternalPluginInspection ensureInspection() => $_ensure(0);
}

class InstallExternalPluginRequest extends $pb.GeneratedMessage {
  factory InstallExternalPluginRequest({
    ExternalPluginSourceKind? sourceKind,
    $core.String? location,
    $core.String? pluginSelector,
    $core.String? pluginId,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? envValues,
    $core.bool? approveExecution,
    $core.bool? overwriteExisting,
  }) {
    final result = InstallExternalPluginRequest._();
    if (sourceKind != null) result.sourceKind = sourceKind;
    if (location != null) result.location = location;
    if (pluginSelector != null) result.pluginSelector = pluginSelector;
    if (pluginId != null) result.pluginId = pluginId;
    if (envValues != null) result.envValues.addEntries(envValues);
    if (approveExecution != null) result.approveExecution = approveExecution;
    if (overwriteExisting != null) result.overwriteExisting = overwriteExisting;
    return result;
  }

  InstallExternalPluginRequest._();

  factory InstallExternalPluginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallExternalPluginRequest()..mergeFromBuffer(data, registry);
  factory InstallExternalPluginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallExternalPluginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InstallExternalPluginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InstallExternalPluginRequest.$_createMessage)
    ..aE<ExternalPluginSourceKind>(1, _omitFieldNames ? '' : 'sourceKind',
        enumValues: ExternalPluginSourceKind.values)
    ..aOS(2, _omitFieldNames ? '' : 'location')
    ..aOS(3, _omitFieldNames ? '' : 'pluginSelector')
    ..aOS(4, _omitFieldNames ? '' : 'pluginId')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'envValues',
        entryClassName: 'InstallExternalPluginRequest.EnvValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOB(6, _omitFieldNames ? '' : 'approveExecution')
    ..aOB(7, _omitFieldNames ? '' : 'overwriteExisting')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallExternalPluginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallExternalPluginRequest copyWith(
          void Function(InstallExternalPluginRequest) updates) =>
      super.copyWith(
              (message) => updates(message as InstallExternalPluginRequest))
          as InstallExternalPluginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InstallExternalPluginRequest() / InstallExternalPluginRequest.new instead')
  static InstallExternalPluginRequest create() =>
      InstallExternalPluginRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      InstallExternalPluginRequest._();
  @$core.override
  InstallExternalPluginRequest createEmptyInstance() =>
      InstallExternalPluginRequest._();
  @$core.pragma('dart2js:noInline')
  static InstallExternalPluginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InstallExternalPluginRequest>(
          InstallExternalPluginRequest.$_createMessage);
  static InstallExternalPluginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  ExternalPluginSourceKind get sourceKind => $_getN(0);
  @$pb.TagNumber(1)
  set sourceKind(ExternalPluginSourceKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get location => $_getSZ(1);
  @$pb.TagNumber(2)
  set location($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLocation() => $_has(1);
  @$pb.TagNumber(2)
  void clearLocation() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get pluginSelector => $_getSZ(2);
  @$pb.TagNumber(3)
  set pluginSelector($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPluginSelector() => $_has(2);
  @$pb.TagNumber(3)
  void clearPluginSelector() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pluginId => $_getSZ(3);
  @$pb.TagNumber(4)
  set pluginId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPluginId() => $_has(3);
  @$pb.TagNumber(4)
  void clearPluginId() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get envValues => $_getMap(4);

  @$pb.TagNumber(6)
  $core.bool get approveExecution => $_getBF(5);
  @$pb.TagNumber(6)
  set approveExecution($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasApproveExecution() => $_has(5);
  @$pb.TagNumber(6)
  void clearApproveExecution() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get overwriteExisting => $_getBF(6);
  @$pb.TagNumber(7)
  set overwriteExisting($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOverwriteExisting() => $_has(6);
  @$pb.TagNumber(7)
  void clearOverwriteExisting() => $_clearField(7);
}

class InstallExternalPluginResponse extends $pb.GeneratedMessage {
  factory InstallExternalPluginResponse({
    PluginInfo? plugin,
    ExternalPluginInspection? inspection,
  }) {
    final result = InstallExternalPluginResponse._();
    if (plugin != null) result.plugin = plugin;
    if (inspection != null) result.inspection = inspection;
    return result;
  }

  InstallExternalPluginResponse._();

  factory InstallExternalPluginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallExternalPluginResponse()..mergeFromBuffer(data, registry);
  factory InstallExternalPluginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallExternalPluginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InstallExternalPluginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InstallExternalPluginResponse.$_createMessage)
    ..aOM<PluginInfo>(1, _omitFieldNames ? '' : 'plugin',
        subBuilder: PluginInfo.$_createMessage)
    ..aOM<ExternalPluginInspection>(2, _omitFieldNames ? '' : 'inspection',
        subBuilder: ExternalPluginInspection.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallExternalPluginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallExternalPluginResponse copyWith(
          void Function(InstallExternalPluginResponse) updates) =>
      super.copyWith(
              (message) => updates(message as InstallExternalPluginResponse))
          as InstallExternalPluginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InstallExternalPluginResponse() / InstallExternalPluginResponse.new instead')
  static InstallExternalPluginResponse create() =>
      InstallExternalPluginResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      InstallExternalPluginResponse._();
  @$core.override
  InstallExternalPluginResponse createEmptyInstance() =>
      InstallExternalPluginResponse._();
  @$core.pragma('dart2js:noInline')
  static InstallExternalPluginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InstallExternalPluginResponse>(
          InstallExternalPluginResponse.$_createMessage);
  static InstallExternalPluginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PluginInfo get plugin => $_getN(0);
  @$pb.TagNumber(1)
  set plugin(PluginInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPlugin() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlugin() => $_clearField(1);
  @$pb.TagNumber(1)
  PluginInfo ensurePlugin() => $_ensure(0);

  @$pb.TagNumber(2)
  ExternalPluginInspection get inspection => $_getN(1);
  @$pb.TagNumber(2)
  set inspection(ExternalPluginInspection value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInspection() => $_has(1);
  @$pb.TagNumber(2)
  void clearInspection() => $_clearField(2);
  @$pb.TagNumber(2)
  ExternalPluginInspection ensureInspection() => $_ensure(1);
}

class UpdateImportedPluginRequest extends $pb.GeneratedMessage {
  factory UpdateImportedPluginRequest({
    $core.String? pluginId,
    $core.bool? checkOnly,
    $core.bool? approveExecution,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? envValues,
  }) {
    final result = UpdateImportedPluginRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (checkOnly != null) result.checkOnly = checkOnly;
    if (approveExecution != null) result.approveExecution = approveExecution;
    if (envValues != null) result.envValues.addEntries(envValues);
    return result;
  }

  UpdateImportedPluginRequest._();

  factory UpdateImportedPluginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateImportedPluginRequest()..mergeFromBuffer(data, registry);
  factory UpdateImportedPluginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateImportedPluginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateImportedPluginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateImportedPluginRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOB(2, _omitFieldNames ? '' : 'checkOnly')
    ..aOB(3, _omitFieldNames ? '' : 'approveExecution')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'envValues',
        entryClassName: 'UpdateImportedPluginRequest.EnvValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateImportedPluginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateImportedPluginRequest copyWith(
          void Function(UpdateImportedPluginRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateImportedPluginRequest))
          as UpdateImportedPluginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateImportedPluginRequest() / UpdateImportedPluginRequest.new instead')
  static UpdateImportedPluginRequest create() =>
      UpdateImportedPluginRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateImportedPluginRequest._();
  @$core.override
  UpdateImportedPluginRequest createEmptyInstance() =>
      UpdateImportedPluginRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateImportedPluginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateImportedPluginRequest>(
          UpdateImportedPluginRequest.$_createMessage);
  static UpdateImportedPluginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get checkOnly => $_getBF(1);
  @$pb.TagNumber(2)
  set checkOnly($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCheckOnly() => $_has(1);
  @$pb.TagNumber(2)
  void clearCheckOnly() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get approveExecution => $_getBF(2);
  @$pb.TagNumber(3)
  set approveExecution($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasApproveExecution() => $_has(2);
  @$pb.TagNumber(3)
  void clearApproveExecution() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get envValues => $_getMap(3);
}

class UpdateImportedPluginResponse extends $pb.GeneratedMessage {
  factory UpdateImportedPluginResponse({
    $core.bool? updateAvailable,
    $core.bool? updated,
    PluginInfo? plugin,
    ExternalPluginInspection? inspection,
  }) {
    final result = UpdateImportedPluginResponse._();
    if (updateAvailable != null) result.updateAvailable = updateAvailable;
    if (updated != null) result.updated = updated;
    if (plugin != null) result.plugin = plugin;
    if (inspection != null) result.inspection = inspection;
    return result;
  }

  UpdateImportedPluginResponse._();

  factory UpdateImportedPluginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateImportedPluginResponse()..mergeFromBuffer(data, registry);
  factory UpdateImportedPluginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateImportedPluginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateImportedPluginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateImportedPluginResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'updateAvailable')
    ..aOB(2, _omitFieldNames ? '' : 'updated')
    ..aOM<PluginInfo>(3, _omitFieldNames ? '' : 'plugin',
        subBuilder: PluginInfo.$_createMessage)
    ..aOM<ExternalPluginInspection>(4, _omitFieldNames ? '' : 'inspection',
        subBuilder: ExternalPluginInspection.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateImportedPluginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateImportedPluginResponse copyWith(
          void Function(UpdateImportedPluginResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateImportedPluginResponse))
          as UpdateImportedPluginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateImportedPluginResponse() / UpdateImportedPluginResponse.new instead')
  static UpdateImportedPluginResponse create() =>
      UpdateImportedPluginResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateImportedPluginResponse._();
  @$core.override
  UpdateImportedPluginResponse createEmptyInstance() =>
      UpdateImportedPluginResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateImportedPluginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateImportedPluginResponse>(
          UpdateImportedPluginResponse.$_createMessage);
  static UpdateImportedPluginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get updateAvailable => $_getBF(0);
  @$pb.TagNumber(1)
  set updateAvailable($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUpdateAvailable() => $_has(0);
  @$pb.TagNumber(1)
  void clearUpdateAvailable() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get updated => $_getBF(1);
  @$pb.TagNumber(2)
  set updated($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdated() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdated() => $_clearField(2);

  @$pb.TagNumber(3)
  PluginInfo get plugin => $_getN(2);
  @$pb.TagNumber(3)
  set plugin(PluginInfo value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPlugin() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlugin() => $_clearField(3);
  @$pb.TagNumber(3)
  PluginInfo ensurePlugin() => $_ensure(2);

  @$pb.TagNumber(4)
  ExternalPluginInspection get inspection => $_getN(3);
  @$pb.TagNumber(4)
  set inspection(ExternalPluginInspection value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasInspection() => $_has(3);
  @$pb.TagNumber(4)
  void clearInspection() => $_clearField(4);
  @$pb.TagNumber(4)
  ExternalPluginInspection ensureInspection() => $_ensure(3);
}

class UninstallPluginRequest extends $pb.GeneratedMessage {
  factory UninstallPluginRequest({
    $core.String? pluginId,
    $core.bool? purgeData,
  }) {
    final result = UninstallPluginRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (purgeData != null) result.purgeData = purgeData;
    return result;
  }

  UninstallPluginRequest._();

  factory UninstallPluginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UninstallPluginRequest()..mergeFromBuffer(data, registry);
  factory UninstallPluginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UninstallPluginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UninstallPluginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UninstallPluginRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOB(2, _omitFieldNames ? '' : 'purgeData')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UninstallPluginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UninstallPluginRequest copyWith(
          void Function(UninstallPluginRequest) updates) =>
      super.copyWith((message) => updates(message as UninstallPluginRequest))
          as UninstallPluginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UninstallPluginRequest() / UninstallPluginRequest.new instead')
  static UninstallPluginRequest create() => UninstallPluginRequest._();
  static $pb.GeneratedMessage $_createMessage() => UninstallPluginRequest._();
  @$core.override
  UninstallPluginRequest createEmptyInstance() => UninstallPluginRequest._();
  @$core.pragma('dart2js:noInline')
  static UninstallPluginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UninstallPluginRequest>(
          UninstallPluginRequest.$_createMessage);
  static UninstallPluginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get purgeData => $_getBF(1);
  @$pb.TagNumber(2)
  set purgeData($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPurgeData() => $_has(1);
  @$pb.TagNumber(2)
  void clearPurgeData() => $_clearField(2);
}

class UninstallPluginResponse extends $pb.GeneratedMessage {
  factory UninstallPluginResponse({
    $core.bool? removed,
    $core.String? pluginId,
  }) {
    final result = UninstallPluginResponse._();
    if (removed != null) result.removed = removed;
    if (pluginId != null) result.pluginId = pluginId;
    return result;
  }

  UninstallPluginResponse._();

  factory UninstallPluginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UninstallPluginResponse()..mergeFromBuffer(data, registry);
  factory UninstallPluginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UninstallPluginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UninstallPluginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UninstallPluginResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'removed')
    ..aOS(2, _omitFieldNames ? '' : 'pluginId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UninstallPluginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UninstallPluginResponse copyWith(
          void Function(UninstallPluginResponse) updates) =>
      super.copyWith((message) => updates(message as UninstallPluginResponse))
          as UninstallPluginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UninstallPluginResponse() / UninstallPluginResponse.new instead')
  static UninstallPluginResponse create() => UninstallPluginResponse._();
  static $pb.GeneratedMessage $_createMessage() => UninstallPluginResponse._();
  @$core.override
  UninstallPluginResponse createEmptyInstance() => UninstallPluginResponse._();
  @$core.pragma('dart2js:noInline')
  static UninstallPluginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UninstallPluginResponse>(
          UninstallPluginResponse.$_createMessage);
  static UninstallPluginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get removed => $_getBF(0);
  @$pb.TagNumber(1)
  set removed($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRemoved() => $_has(0);
  @$pb.TagNumber(1)
  void clearRemoved() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pluginId => $_getSZ(1);
  @$pb.TagNumber(2)
  set pluginId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginId() => $_clearField(2);
}

class BrowserCookieEntry extends $pb.GeneratedMessage {
  factory BrowserCookieEntry({
    $core.String? name,
    $core.String? value,
    $core.String? domain,
    $core.String? path,
    $core.bool? secure,
    $core.bool? httpOnly,
    $core.String? sameSite,
    $core.double? expirationUnixSec,
  }) {
    final result = BrowserCookieEntry._();
    if (name != null) result.name = name;
    if (value != null) result.value = value;
    if (domain != null) result.domain = domain;
    if (path != null) result.path = path;
    if (secure != null) result.secure = secure;
    if (httpOnly != null) result.httpOnly = httpOnly;
    if (sameSite != null) result.sameSite = sameSite;
    if (expirationUnixSec != null) result.expirationUnixSec = expirationUnixSec;
    return result;
  }

  BrowserCookieEntry._();

  factory BrowserCookieEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserCookieEntry()..mergeFromBuffer(data, registry);
  factory BrowserCookieEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserCookieEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserCookieEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserCookieEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'value')
    ..aOS(3, _omitFieldNames ? '' : 'domain')
    ..aOS(4, _omitFieldNames ? '' : 'path')
    ..aOB(5, _omitFieldNames ? '' : 'secure')
    ..aOB(6, _omitFieldNames ? '' : 'httpOnly')
    ..aOS(7, _omitFieldNames ? '' : 'sameSite')
    ..aD(8, _omitFieldNames ? '' : 'expirationUnixSec')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserCookieEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserCookieEntry copyWith(void Function(BrowserCookieEntry) updates) =>
      super.copyWith((message) => updates(message as BrowserCookieEntry))
          as BrowserCookieEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BrowserCookieEntry() / BrowserCookieEntry.new instead')
  static BrowserCookieEntry create() => BrowserCookieEntry._();
  static $pb.GeneratedMessage $_createMessage() => BrowserCookieEntry._();
  @$core.override
  BrowserCookieEntry createEmptyInstance() => BrowserCookieEntry._();
  @$core.pragma('dart2js:noInline')
  static BrowserCookieEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserCookieEntry>(
          BrowserCookieEntry.$_createMessage);
  static BrowserCookieEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get value => $_getSZ(1);
  @$pb.TagNumber(2)
  set value($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get domain => $_getSZ(2);
  @$pb.TagNumber(3)
  set domain($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDomain() => $_has(2);
  @$pb.TagNumber(3)
  void clearDomain() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get path => $_getSZ(3);
  @$pb.TagNumber(4)
  set path($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get secure => $_getBF(4);
  @$pb.TagNumber(5)
  set secure($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSecure() => $_has(4);
  @$pb.TagNumber(5)
  void clearSecure() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get httpOnly => $_getBF(5);
  @$pb.TagNumber(6)
  set httpOnly($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHttpOnly() => $_has(5);
  @$pb.TagNumber(6)
  void clearHttpOnly() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sameSite => $_getSZ(6);
  @$pb.TagNumber(7)
  set sameSite($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSameSite() => $_has(6);
  @$pb.TagNumber(7)
  void clearSameSite() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get expirationUnixSec => $_getN(7);
  @$pb.TagNumber(8)
  set expirationUnixSec($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasExpirationUnixSec() => $_has(7);
  @$pb.TagNumber(8)
  void clearExpirationUnixSec() => $_clearField(8);
}

class BrowserImportCookiesRequest extends $pb.GeneratedMessage {
  factory BrowserImportCookiesRequest({
    $core.Iterable<BrowserCookieEntry>? cookies,
    $core.String? source,
  }) {
    final result = BrowserImportCookiesRequest._();
    if (cookies != null) result.cookies.addAll(cookies);
    if (source != null) result.source = source;
    return result;
  }

  BrowserImportCookiesRequest._();

  factory BrowserImportCookiesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserImportCookiesRequest()..mergeFromBuffer(data, registry);
  factory BrowserImportCookiesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserImportCookiesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserImportCookiesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserImportCookiesRequest.$_createMessage)
    ..pPM<BrowserCookieEntry>(1, _omitFieldNames ? '' : 'cookies',
        subBuilder: BrowserCookieEntry.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'source')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserImportCookiesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserImportCookiesRequest copyWith(
          void Function(BrowserImportCookiesRequest) updates) =>
      super.copyWith(
              (message) => updates(message as BrowserImportCookiesRequest))
          as BrowserImportCookiesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BrowserImportCookiesRequest() / BrowserImportCookiesRequest.new instead')
  static BrowserImportCookiesRequest create() =>
      BrowserImportCookiesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      BrowserImportCookiesRequest._();
  @$core.override
  BrowserImportCookiesRequest createEmptyInstance() =>
      BrowserImportCookiesRequest._();
  @$core.pragma('dart2js:noInline')
  static BrowserImportCookiesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserImportCookiesRequest>(
          BrowserImportCookiesRequest.$_createMessage);
  static BrowserImportCookiesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BrowserCookieEntry> get cookies => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get source => $_getSZ(1);
  @$pb.TagNumber(2)
  set source($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSource() => $_has(1);
  @$pb.TagNumber(2)
  void clearSource() => $_clearField(2);
}

class BrowserImportCookiesResponse extends $pb.GeneratedMessage {
  factory BrowserImportCookiesResponse({
    $core.int? importedCount,
    $core.int? skippedCount,
  }) {
    final result = BrowserImportCookiesResponse._();
    if (importedCount != null) result.importedCount = importedCount;
    if (skippedCount != null) result.skippedCount = skippedCount;
    return result;
  }

  BrowserImportCookiesResponse._();

  factory BrowserImportCookiesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserImportCookiesResponse()..mergeFromBuffer(data, registry);
  factory BrowserImportCookiesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserImportCookiesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserImportCookiesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserImportCookiesResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'importedCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'skippedCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserImportCookiesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserImportCookiesResponse copyWith(
          void Function(BrowserImportCookiesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as BrowserImportCookiesResponse))
          as BrowserImportCookiesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BrowserImportCookiesResponse() / BrowserImportCookiesResponse.new instead')
  static BrowserImportCookiesResponse create() =>
      BrowserImportCookiesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      BrowserImportCookiesResponse._();
  @$core.override
  BrowserImportCookiesResponse createEmptyInstance() =>
      BrowserImportCookiesResponse._();
  @$core.pragma('dart2js:noInline')
  static BrowserImportCookiesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserImportCookiesResponse>(
          BrowserImportCookiesResponse.$_createMessage);
  static BrowserImportCookiesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get importedCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set importedCount($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasImportedCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearImportedCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get skippedCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set skippedCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSkippedCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearSkippedCount() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
