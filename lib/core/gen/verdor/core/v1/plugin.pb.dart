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

import 'common.pb.dart' as $1;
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
    $core.String? openViewId,
    $core.bool? openSheet,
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
    if (openViewId != null) result.openViewId = openViewId;
    if (openSheet != null) result.openSheet = openSheet;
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
    ..aOS(18, _omitFieldNames ? '' : 'openViewId')
    ..aOB(19, _omitFieldNames ? '' : 'openSheet')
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

  @$pb.TagNumber(18)
  $core.String get openViewId => $_getSZ(17);
  @$pb.TagNumber(18)
  set openViewId($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasOpenViewId() => $_has(17);
  @$pb.TagNumber(18)
  void clearOpenViewId() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.bool get openSheet => $_getBF(18);
  @$pb.TagNumber(19)
  set openSheet($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasOpenSheet() => $_has(18);
  @$pb.TagNumber(19)
  void clearOpenSheet() => $_clearField(19);
}

class PreviewLinkResponse extends $pb.GeneratedMessage {
  factory PreviewLinkResponse({
    $core.bool? ok,
    PreviewLinkSource? source,
    $core.String? pluginId,
    LinkCard? card,
    $core.String? failureReason,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = PreviewLinkResponse._();
    if (ok != null) result.ok = ok;
    if (source != null) result.source = source;
    if (pluginId != null) result.pluginId = pluginId;
    if (card != null) result.card = card;
    if (failureReason != null) result.failureReason = failureReason;
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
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
    ..aOS(6, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(7, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'PreviewLinkResponse.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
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

class PluginRegisteredView extends $pb.GeneratedMessage {
  factory PluginRegisteredView({
    $core.String? viewId,
    $core.String? slot,
    $core.String? title,
    $core.String? skeletonKind,
    $core.int? staleAfterMs,
    $core.String? optimisticTitleTemplate,
    $core.String? optimisticSubtitleTemplate,
  }) {
    final result = PluginRegisteredView._();
    if (viewId != null) result.viewId = viewId;
    if (slot != null) result.slot = slot;
    if (title != null) result.title = title;
    if (skeletonKind != null) result.skeletonKind = skeletonKind;
    if (staleAfterMs != null) result.staleAfterMs = staleAfterMs;
    if (optimisticTitleTemplate != null)
      result.optimisticTitleTemplate = optimisticTitleTemplate;
    if (optimisticSubtitleTemplate != null)
      result.optimisticSubtitleTemplate = optimisticSubtitleTemplate;
    return result;
  }

  PluginRegisteredView._();

  factory PluginRegisteredView.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginRegisteredView()..mergeFromBuffer(data, registry);
  factory PluginRegisteredView.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginRegisteredView()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginRegisteredView',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginRegisteredView.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'viewId')
    ..aOS(2, _omitFieldNames ? '' : 'slot')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'skeletonKind')
    ..aI(5, _omitFieldNames ? '' : 'staleAfterMs',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(6, _omitFieldNames ? '' : 'optimisticTitleTemplate')
    ..aOS(7, _omitFieldNames ? '' : 'optimisticSubtitleTemplate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginRegisteredView clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginRegisteredView copyWith(void Function(PluginRegisteredView) updates) =>
      super.copyWith((message) => updates(message as PluginRegisteredView))
          as PluginRegisteredView;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginRegisteredView() / PluginRegisteredView.new instead')
  static PluginRegisteredView create() => PluginRegisteredView._();
  static $pb.GeneratedMessage $_createMessage() => PluginRegisteredView._();
  @$core.override
  PluginRegisteredView createEmptyInstance() => PluginRegisteredView._();
  @$core.pragma('dart2js:noInline')
  static PluginRegisteredView getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginRegisteredView>(
          PluginRegisteredView.$_createMessage);
  static PluginRegisteredView? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get viewId => $_getSZ(0);
  @$pb.TagNumber(1)
  set viewId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasViewId() => $_has(0);
  @$pb.TagNumber(1)
  void clearViewId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get slot => $_getSZ(1);
  @$pb.TagNumber(2)
  set slot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlot() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get skeletonKind => $_getSZ(3);
  @$pb.TagNumber(4)
  set skeletonKind($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSkeletonKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearSkeletonKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get staleAfterMs => $_getIZ(4);
  @$pb.TagNumber(5)
  set staleAfterMs($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStaleAfterMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearStaleAfterMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get optimisticTitleTemplate => $_getSZ(5);
  @$pb.TagNumber(6)
  set optimisticTitleTemplate($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOptimisticTitleTemplate() => $_has(5);
  @$pb.TagNumber(6)
  void clearOptimisticTitleTemplate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get optimisticSubtitleTemplate => $_getSZ(6);
  @$pb.TagNumber(7)
  set optimisticSubtitleTemplate($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOptimisticSubtitleTemplate() => $_has(6);
  @$pb.TagNumber(7)
  void clearOptimisticSubtitleTemplate() => $_clearField(7);
}

class PluginActivationClause extends $pb.GeneratedMessage {
  factory PluginActivationClause({
    $core.bool? requiresWorkspace,
    $core.bool? requiresGitRepo,
    $core.Iterable<$core.String>? gitHostKinds,
    $core.Iterable<$core.String>? anyWorkspaceFiles,
    $core.Iterable<$core.String>? allWorkspaceFiles,
    $core.Iterable<$core.String>? requiredSettings,
    $core.Iterable<$core.String>? requiredSecrets,
  }) {
    final result = PluginActivationClause._();
    if (requiresWorkspace != null) result.requiresWorkspace = requiresWorkspace;
    if (requiresGitRepo != null) result.requiresGitRepo = requiresGitRepo;
    if (gitHostKinds != null) result.gitHostKinds.addAll(gitHostKinds);
    if (anyWorkspaceFiles != null)
      result.anyWorkspaceFiles.addAll(anyWorkspaceFiles);
    if (allWorkspaceFiles != null)
      result.allWorkspaceFiles.addAll(allWorkspaceFiles);
    if (requiredSettings != null)
      result.requiredSettings.addAll(requiredSettings);
    if (requiredSecrets != null) result.requiredSecrets.addAll(requiredSecrets);
    return result;
  }

  PluginActivationClause._();

  factory PluginActivationClause.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActivationClause()..mergeFromBuffer(data, registry);
  factory PluginActivationClause.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActivationClause()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginActivationClause',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginActivationClause.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'requiresWorkspace')
    ..aOB(2, _omitFieldNames ? '' : 'requiresGitRepo')
    ..pPS(3, _omitFieldNames ? '' : 'gitHostKinds')
    ..pPS(4, _omitFieldNames ? '' : 'anyWorkspaceFiles')
    ..pPS(5, _omitFieldNames ? '' : 'allWorkspaceFiles')
    ..pPS(6, _omitFieldNames ? '' : 'requiredSettings')
    ..pPS(7, _omitFieldNames ? '' : 'requiredSecrets')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActivationClause clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActivationClause copyWith(
          void Function(PluginActivationClause) updates) =>
      super.copyWith((message) => updates(message as PluginActivationClause))
          as PluginActivationClause;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginActivationClause() / PluginActivationClause.new instead')
  static PluginActivationClause create() => PluginActivationClause._();
  static $pb.GeneratedMessage $_createMessage() => PluginActivationClause._();
  @$core.override
  PluginActivationClause createEmptyInstance() => PluginActivationClause._();
  @$core.pragma('dart2js:noInline')
  static PluginActivationClause getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginActivationClause>(
          PluginActivationClause.$_createMessage);
  static PluginActivationClause? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get requiresWorkspace => $_getBF(0);
  @$pb.TagNumber(1)
  set requiresWorkspace($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequiresWorkspace() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequiresWorkspace() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get requiresGitRepo => $_getBF(1);
  @$pb.TagNumber(2)
  set requiresGitRepo($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRequiresGitRepo() => $_has(1);
  @$pb.TagNumber(2)
  void clearRequiresGitRepo() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get gitHostKinds => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get anyWorkspaceFiles => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get allWorkspaceFiles => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get requiredSettings => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get requiredSecrets => $_getList(6);
}

class PluginSurfaceActivationInfo extends $pb.GeneratedMessage {
  factory PluginSurfaceActivationInfo({
    $core.Iterable<$core.String>? contexts,
    $core.bool? allowArchivedSession,
    $core.bool? requiresWorkspace,
    $core.bool? requiresGitRepo,
    $core.Iterable<$core.String>? gitHostKinds,
    $core.Iterable<$core.String>? anyWorkspaceFiles,
    $core.Iterable<$core.String>? allWorkspaceFiles,
    $core.Iterable<$core.String>? requiredSettings,
    $core.Iterable<$core.String>? requiredSecrets,
    $core.Iterable<PluginActivationClause>? anyOf,
    $core.bool? dynamicCheck,
    $core.String? inactiveHint,
    $core.String? inactiveAction,
    $core.bool? requiresDaemonEvaluation,
  }) {
    final result = PluginSurfaceActivationInfo._();
    if (contexts != null) result.contexts.addAll(contexts);
    if (allowArchivedSession != null)
      result.allowArchivedSession = allowArchivedSession;
    if (requiresWorkspace != null) result.requiresWorkspace = requiresWorkspace;
    if (requiresGitRepo != null) result.requiresGitRepo = requiresGitRepo;
    if (gitHostKinds != null) result.gitHostKinds.addAll(gitHostKinds);
    if (anyWorkspaceFiles != null)
      result.anyWorkspaceFiles.addAll(anyWorkspaceFiles);
    if (allWorkspaceFiles != null)
      result.allWorkspaceFiles.addAll(allWorkspaceFiles);
    if (requiredSettings != null)
      result.requiredSettings.addAll(requiredSettings);
    if (requiredSecrets != null) result.requiredSecrets.addAll(requiredSecrets);
    if (anyOf != null) result.anyOf.addAll(anyOf);
    if (dynamicCheck != null) result.dynamicCheck = dynamicCheck;
    if (inactiveHint != null) result.inactiveHint = inactiveHint;
    if (inactiveAction != null) result.inactiveAction = inactiveAction;
    if (requiresDaemonEvaluation != null)
      result.requiresDaemonEvaluation = requiresDaemonEvaluation;
    return result;
  }

  PluginSurfaceActivationInfo._();

  factory PluginSurfaceActivationInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginSurfaceActivationInfo()..mergeFromBuffer(data, registry);
  factory PluginSurfaceActivationInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginSurfaceActivationInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginSurfaceActivationInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginSurfaceActivationInfo.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'contexts')
    ..aOB(2, _omitFieldNames ? '' : 'allowArchivedSession')
    ..aOB(3, _omitFieldNames ? '' : 'requiresWorkspace')
    ..aOB(4, _omitFieldNames ? '' : 'requiresGitRepo')
    ..pPS(5, _omitFieldNames ? '' : 'gitHostKinds')
    ..pPS(6, _omitFieldNames ? '' : 'anyWorkspaceFiles')
    ..pPS(7, _omitFieldNames ? '' : 'allWorkspaceFiles')
    ..pPS(8, _omitFieldNames ? '' : 'requiredSettings')
    ..pPS(9, _omitFieldNames ? '' : 'requiredSecrets')
    ..pPM<PluginActivationClause>(10, _omitFieldNames ? '' : 'anyOf',
        subBuilder: PluginActivationClause.$_createMessage)
    ..aOB(11, _omitFieldNames ? '' : 'dynamicCheck')
    ..aOS(12, _omitFieldNames ? '' : 'inactiveHint')
    ..aOS(13, _omitFieldNames ? '' : 'inactiveAction')
    ..aOB(14, _omitFieldNames ? '' : 'requiresDaemonEvaluation')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginSurfaceActivationInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginSurfaceActivationInfo copyWith(
          void Function(PluginSurfaceActivationInfo) updates) =>
      super.copyWith(
              (message) => updates(message as PluginSurfaceActivationInfo))
          as PluginSurfaceActivationInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginSurfaceActivationInfo() / PluginSurfaceActivationInfo.new instead')
  static PluginSurfaceActivationInfo create() =>
      PluginSurfaceActivationInfo._();
  static $pb.GeneratedMessage $_createMessage() =>
      PluginSurfaceActivationInfo._();
  @$core.override
  PluginSurfaceActivationInfo createEmptyInstance() =>
      PluginSurfaceActivationInfo._();
  @$core.pragma('dart2js:noInline')
  static PluginSurfaceActivationInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginSurfaceActivationInfo>(
          PluginSurfaceActivationInfo.$_createMessage);
  static PluginSurfaceActivationInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get contexts => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get allowArchivedSession => $_getBF(1);
  @$pb.TagNumber(2)
  set allowArchivedSession($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAllowArchivedSession() => $_has(1);
  @$pb.TagNumber(2)
  void clearAllowArchivedSession() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get requiresWorkspace => $_getBF(2);
  @$pb.TagNumber(3)
  set requiresWorkspace($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRequiresWorkspace() => $_has(2);
  @$pb.TagNumber(3)
  void clearRequiresWorkspace() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get requiresGitRepo => $_getBF(3);
  @$pb.TagNumber(4)
  set requiresGitRepo($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRequiresGitRepo() => $_has(3);
  @$pb.TagNumber(4)
  void clearRequiresGitRepo() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get gitHostKinds => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get anyWorkspaceFiles => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get allWorkspaceFiles => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get requiredSettings => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<$core.String> get requiredSecrets => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<PluginActivationClause> get anyOf => $_getList(9);

  @$pb.TagNumber(11)
  $core.bool get dynamicCheck => $_getBF(10);
  @$pb.TagNumber(11)
  set dynamicCheck($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasDynamicCheck() => $_has(10);
  @$pb.TagNumber(11)
  void clearDynamicCheck() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get inactiveHint => $_getSZ(11);
  @$pb.TagNumber(12)
  set inactiveHint($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasInactiveHint() => $_has(11);
  @$pb.TagNumber(12)
  void clearInactiveHint() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get inactiveAction => $_getSZ(12);
  @$pb.TagNumber(13)
  set inactiveAction($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasInactiveAction() => $_has(12);
  @$pb.TagNumber(13)
  void clearInactiveAction() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get requiresDaemonEvaluation => $_getBF(13);
  @$pb.TagNumber(14)
  set requiresDaemonEvaluation($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRequiresDaemonEvaluation() => $_has(13);
  @$pb.TagNumber(14)
  void clearRequiresDaemonEvaluation() => $_clearField(14);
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
    $core.String? chromeMode,
    $core.bool? keepAlive,
    $core.Iterable<PluginRegisteredView>? registeredViews,
    PluginSurfaceActivationInfo? activation,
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
    if (chromeMode != null) result.chromeMode = chromeMode;
    if (keepAlive != null) result.keepAlive = keepAlive;
    if (registeredViews != null) result.registeredViews.addAll(registeredViews);
    if (activation != null) result.activation = activation;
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
    ..aOS(11, _omitFieldNames ? '' : 'chromeMode')
    ..aOB(12, _omitFieldNames ? '' : 'keepAlive')
    ..pPM<PluginRegisteredView>(13, _omitFieldNames ? '' : 'registeredViews',
        subBuilder: PluginRegisteredView.$_createMessage)
    ..aOM<PluginSurfaceActivationInfo>(14, _omitFieldNames ? '' : 'activation',
        subBuilder: PluginSurfaceActivationInfo.$_createMessage)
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

  @$pb.TagNumber(11)
  $core.String get chromeMode => $_getSZ(10);
  @$pb.TagNumber(11)
  set chromeMode($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasChromeMode() => $_has(10);
  @$pb.TagNumber(11)
  void clearChromeMode() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get keepAlive => $_getBF(11);
  @$pb.TagNumber(12)
  set keepAlive($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasKeepAlive() => $_has(11);
  @$pb.TagNumber(12)
  void clearKeepAlive() => $_clearField(12);

  @$pb.TagNumber(13)
  $pb.PbList<PluginRegisteredView> get registeredViews => $_getList(12);

  @$pb.TagNumber(14)
  PluginSurfaceActivationInfo get activation => $_getN(13);
  @$pb.TagNumber(14)
  set activation(PluginSurfaceActivationInfo value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasActivation() => $_has(13);
  @$pb.TagNumber(14)
  void clearActivation() => $_clearField(14);
  @$pb.TagNumber(14)
  PluginSurfaceActivationInfo ensureActivation() => $_ensure(13);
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
    $core.String? openViewIdTemplate,
    $core.bool? openSheet,
  }) {
    final result = PluginLinkRuleInfo._();
    if (id != null) result.id = id;
    if (patterns != null) result.patterns.addAll(patterns);
    if (icon != null) result.icon = icon;
    if (openViewIdTemplate != null)
      result.openViewIdTemplate = openViewIdTemplate;
    if (openSheet != null) result.openSheet = openSheet;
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
    ..aOS(4, _omitFieldNames ? '' : 'openViewIdTemplate')
    ..aOB(5, _omitFieldNames ? '' : 'openSheet')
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

  @$pb.TagNumber(4)
  $core.String get openViewIdTemplate => $_getSZ(3);
  @$pb.TagNumber(4)
  set openViewIdTemplate($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOpenViewIdTemplate() => $_has(3);
  @$pb.TagNumber(4)
  void clearOpenViewIdTemplate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get openSheet => $_getBF(4);
  @$pb.TagNumber(5)
  set openSheet($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOpenSheet() => $_has(4);
  @$pb.TagNumber(5)
  void clearOpenSheet() => $_clearField(5);
}

class PluginBundleComponent extends $pb.GeneratedMessage {
  factory PluginBundleComponent({
    $core.String? kind,
    $core.String? name,
    $core.String? description,
    $core.String? relPath,
    $core.String? supportMode,
  }) {
    final result = PluginBundleComponent._();
    if (kind != null) result.kind = kind;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (relPath != null) result.relPath = relPath;
    if (supportMode != null) result.supportMode = supportMode;
    return result;
  }

  PluginBundleComponent._();

  factory PluginBundleComponent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginBundleComponent()..mergeFromBuffer(data, registry);
  factory PluginBundleComponent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginBundleComponent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginBundleComponent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginBundleComponent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'kind')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'relPath')
    ..aOS(5, _omitFieldNames ? '' : 'supportMode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginBundleComponent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginBundleComponent copyWith(
          void Function(PluginBundleComponent) updates) =>
      super.copyWith((message) => updates(message as PluginBundleComponent))
          as PluginBundleComponent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginBundleComponent() / PluginBundleComponent.new instead')
  static PluginBundleComponent create() => PluginBundleComponent._();
  static $pb.GeneratedMessage $_createMessage() => PluginBundleComponent._();
  @$core.override
  PluginBundleComponent createEmptyInstance() => PluginBundleComponent._();
  @$core.pragma('dart2js:noInline')
  static PluginBundleComponent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginBundleComponent>(
          PluginBundleComponent.$_createMessage);
  static PluginBundleComponent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get kind => $_getSZ(0);
  @$pb.TagNumber(1)
  set kind($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get relPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set relPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRelPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearRelPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get supportMode => $_getSZ(4);
  @$pb.TagNumber(5)
  set supportMode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSupportMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearSupportMode() => $_clearField(5);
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
    MarketPluginOrigin? marketOrigin,
    $fixnum.Int64? grantRevision,
    $core.Iterable<$core.String>? pendingSensitivePermissions,
    $core.bool? requiresPermissionReview,
    $core.Iterable<PluginSlashCommandDescriptor>? slashCommands,
    $core.bool? supportsMention,
    $core.bool? supportsCommitMessage,
    $core.Iterable<PluginBundleComponent>? bundleComponents,
    $core.String? readmeRelPath,
    $core.bool? supportsBoardTracking,
    $core.String? originEcosystem,
    $core.bool? readonlyExternal,
    $core.String? originKey,
    $core.String? discoveryApprovalState,
    $core.Iterable<$core.String>? shadowedEcosystems,
    $core.String? sourceSha256,
    $core.bool? hasNativeHooks,
    $core.String? releaseStage,
    $core.bool? defaultEnabled,
    PluginEnabledMode? enabledMode,
    $core.Iterable<PluginWindowBlueprintInfo>? windows,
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
    if (marketOrigin != null) result.marketOrigin = marketOrigin;
    if (grantRevision != null) result.grantRevision = grantRevision;
    if (pendingSensitivePermissions != null)
      result.pendingSensitivePermissions.addAll(pendingSensitivePermissions);
    if (requiresPermissionReview != null)
      result.requiresPermissionReview = requiresPermissionReview;
    if (slashCommands != null) result.slashCommands.addAll(slashCommands);
    if (supportsMention != null) result.supportsMention = supportsMention;
    if (supportsCommitMessage != null)
      result.supportsCommitMessage = supportsCommitMessage;
    if (bundleComponents != null)
      result.bundleComponents.addAll(bundleComponents);
    if (readmeRelPath != null) result.readmeRelPath = readmeRelPath;
    if (supportsBoardTracking != null)
      result.supportsBoardTracking = supportsBoardTracking;
    if (originEcosystem != null) result.originEcosystem = originEcosystem;
    if (readonlyExternal != null) result.readonlyExternal = readonlyExternal;
    if (originKey != null) result.originKey = originKey;
    if (discoveryApprovalState != null)
      result.discoveryApprovalState = discoveryApprovalState;
    if (shadowedEcosystems != null)
      result.shadowedEcosystems.addAll(shadowedEcosystems);
    if (sourceSha256 != null) result.sourceSha256 = sourceSha256;
    if (hasNativeHooks != null) result.hasNativeHooks = hasNativeHooks;
    if (releaseStage != null) result.releaseStage = releaseStage;
    if (defaultEnabled != null) result.defaultEnabled = defaultEnabled;
    if (enabledMode != null) result.enabledMode = enabledMode;
    if (windows != null) result.windows.addAll(windows);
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
    ..aOM<MarketPluginOrigin>(22, _omitFieldNames ? '' : 'marketOrigin',
        subBuilder: MarketPluginOrigin.$_createMessage)
    ..a<$fixnum.Int64>(
        23, _omitFieldNames ? '' : 'grantRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPS(24, _omitFieldNames ? '' : 'pendingSensitivePermissions')
    ..aOB(25, _omitFieldNames ? '' : 'requiresPermissionReview')
    ..pPM<PluginSlashCommandDescriptor>(
        26, _omitFieldNames ? '' : 'slashCommands',
        subBuilder: PluginSlashCommandDescriptor.$_createMessage)
    ..aOB(27, _omitFieldNames ? '' : 'supportsMention')
    ..aOB(28, _omitFieldNames ? '' : 'supportsCommitMessage')
    ..pPM<PluginBundleComponent>(29, _omitFieldNames ? '' : 'bundleComponents',
        subBuilder: PluginBundleComponent.$_createMessage)
    ..aOS(30, _omitFieldNames ? '' : 'readmeRelPath')
    ..aOB(31, _omitFieldNames ? '' : 'supportsBoardTracking')
    ..aOS(32, _omitFieldNames ? '' : 'originEcosystem')
    ..aOB(33, _omitFieldNames ? '' : 'readonlyExternal')
    ..aOS(34, _omitFieldNames ? '' : 'originKey')
    ..aOS(35, _omitFieldNames ? '' : 'discoveryApprovalState')
    ..pPS(36, _omitFieldNames ? '' : 'shadowedEcosystems')
    ..aOS(37, _omitFieldNames ? '' : 'sourceSha256')
    ..aOB(38, _omitFieldNames ? '' : 'hasNativeHooks')
    ..aOS(39, _omitFieldNames ? '' : 'releaseStage')
    ..aOB(40, _omitFieldNames ? '' : 'defaultEnabled')
    ..aE<PluginEnabledMode>(41, _omitFieldNames ? '' : 'enabledMode',
        enumValues: PluginEnabledMode.values)
    ..pPM<PluginWindowBlueprintInfo>(42, _omitFieldNames ? '' : 'windows',
        subBuilder: PluginWindowBlueprintInfo.$_createMessage)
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

  @$pb.TagNumber(22)
  MarketPluginOrigin get marketOrigin => $_getN(21);
  @$pb.TagNumber(22)
  set marketOrigin(MarketPluginOrigin value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasMarketOrigin() => $_has(21);
  @$pb.TagNumber(22)
  void clearMarketOrigin() => $_clearField(22);
  @$pb.TagNumber(22)
  MarketPluginOrigin ensureMarketOrigin() => $_ensure(21);

  @$pb.TagNumber(23)
  $fixnum.Int64 get grantRevision => $_getI64(22);
  @$pb.TagNumber(23)
  set grantRevision($fixnum.Int64 value) => $_setInt64(22, value);
  @$pb.TagNumber(23)
  $core.bool hasGrantRevision() => $_has(22);
  @$pb.TagNumber(23)
  void clearGrantRevision() => $_clearField(23);

  @$pb.TagNumber(24)
  $pb.PbList<$core.String> get pendingSensitivePermissions => $_getList(23);

  @$pb.TagNumber(25)
  $core.bool get requiresPermissionReview => $_getBF(24);
  @$pb.TagNumber(25)
  set requiresPermissionReview($core.bool value) => $_setBool(24, value);
  @$pb.TagNumber(25)
  $core.bool hasRequiresPermissionReview() => $_has(24);
  @$pb.TagNumber(25)
  void clearRequiresPermissionReview() => $_clearField(25);

  @$pb.TagNumber(26)
  $pb.PbList<PluginSlashCommandDescriptor> get slashCommands => $_getList(25);

  @$pb.TagNumber(27)
  $core.bool get supportsMention => $_getBF(26);
  @$pb.TagNumber(27)
  set supportsMention($core.bool value) => $_setBool(26, value);
  @$pb.TagNumber(27)
  $core.bool hasSupportsMention() => $_has(26);
  @$pb.TagNumber(27)
  void clearSupportsMention() => $_clearField(27);

  @$pb.TagNumber(28)
  $core.bool get supportsCommitMessage => $_getBF(27);
  @$pb.TagNumber(28)
  set supportsCommitMessage($core.bool value) => $_setBool(27, value);
  @$pb.TagNumber(28)
  $core.bool hasSupportsCommitMessage() => $_has(27);
  @$pb.TagNumber(28)
  void clearSupportsCommitMessage() => $_clearField(28);

  @$pb.TagNumber(29)
  $pb.PbList<PluginBundleComponent> get bundleComponents => $_getList(28);

  @$pb.TagNumber(30)
  $core.String get readmeRelPath => $_getSZ(29);
  @$pb.TagNumber(30)
  set readmeRelPath($core.String value) => $_setString(29, value);
  @$pb.TagNumber(30)
  $core.bool hasReadmeRelPath() => $_has(29);
  @$pb.TagNumber(30)
  void clearReadmeRelPath() => $_clearField(30);

  @$pb.TagNumber(31)
  $core.bool get supportsBoardTracking => $_getBF(30);
  @$pb.TagNumber(31)
  set supportsBoardTracking($core.bool value) => $_setBool(30, value);
  @$pb.TagNumber(31)
  $core.bool hasSupportsBoardTracking() => $_has(30);
  @$pb.TagNumber(31)
  void clearSupportsBoardTracking() => $_clearField(31);

  @$pb.TagNumber(32)
  $core.String get originEcosystem => $_getSZ(31);
  @$pb.TagNumber(32)
  set originEcosystem($core.String value) => $_setString(31, value);
  @$pb.TagNumber(32)
  $core.bool hasOriginEcosystem() => $_has(31);
  @$pb.TagNumber(32)
  void clearOriginEcosystem() => $_clearField(32);

  @$pb.TagNumber(33)
  $core.bool get readonlyExternal => $_getBF(32);
  @$pb.TagNumber(33)
  set readonlyExternal($core.bool value) => $_setBool(32, value);
  @$pb.TagNumber(33)
  $core.bool hasReadonlyExternal() => $_has(32);
  @$pb.TagNumber(33)
  void clearReadonlyExternal() => $_clearField(33);

  @$pb.TagNumber(34)
  $core.String get originKey => $_getSZ(33);
  @$pb.TagNumber(34)
  set originKey($core.String value) => $_setString(33, value);
  @$pb.TagNumber(34)
  $core.bool hasOriginKey() => $_has(33);
  @$pb.TagNumber(34)
  void clearOriginKey() => $_clearField(34);

  @$pb.TagNumber(35)
  $core.String get discoveryApprovalState => $_getSZ(34);
  @$pb.TagNumber(35)
  set discoveryApprovalState($core.String value) => $_setString(34, value);
  @$pb.TagNumber(35)
  $core.bool hasDiscoveryApprovalState() => $_has(34);
  @$pb.TagNumber(35)
  void clearDiscoveryApprovalState() => $_clearField(35);

  @$pb.TagNumber(36)
  $pb.PbList<$core.String> get shadowedEcosystems => $_getList(35);

  @$pb.TagNumber(37)
  $core.String get sourceSha256 => $_getSZ(36);
  @$pb.TagNumber(37)
  set sourceSha256($core.String value) => $_setString(36, value);
  @$pb.TagNumber(37)
  $core.bool hasSourceSha256() => $_has(36);
  @$pb.TagNumber(37)
  void clearSourceSha256() => $_clearField(37);

  @$pb.TagNumber(38)
  $core.bool get hasNativeHooks => $_getBF(37);
  @$pb.TagNumber(38)
  set hasNativeHooks($core.bool value) => $_setBool(37, value);
  @$pb.TagNumber(38)
  $core.bool hasHasNativeHooks() => $_has(37);
  @$pb.TagNumber(38)
  void clearHasNativeHooks() => $_clearField(38);

  @$pb.TagNumber(39)
  $core.String get releaseStage => $_getSZ(38);
  @$pb.TagNumber(39)
  set releaseStage($core.String value) => $_setString(38, value);
  @$pb.TagNumber(39)
  $core.bool hasReleaseStage() => $_has(38);
  @$pb.TagNumber(39)
  void clearReleaseStage() => $_clearField(39);

  @$pb.TagNumber(40)
  $core.bool get defaultEnabled => $_getBF(39);
  @$pb.TagNumber(40)
  set defaultEnabled($core.bool value) => $_setBool(39, value);
  @$pb.TagNumber(40)
  $core.bool hasDefaultEnabled() => $_has(39);
  @$pb.TagNumber(40)
  void clearDefaultEnabled() => $_clearField(40);

  @$pb.TagNumber(41)
  PluginEnabledMode get enabledMode => $_getN(40);
  @$pb.TagNumber(41)
  set enabledMode(PluginEnabledMode value) => $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasEnabledMode() => $_has(40);
  @$pb.TagNumber(41)
  void clearEnabledMode() => $_clearField(41);

  @$pb.TagNumber(42)
  $pb.PbList<PluginWindowBlueprintInfo> get windows => $_getList(41);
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
    PluginEnabledOverrideOp? enabledOverrideOp,
  }) {
    final result = SetPluginTrustRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (manifestHash != null) result.manifestHash = manifestHash;
    if (trusted != null) result.trusted = trusted;
    if (enabled != null) result.enabled = enabled;
    if (grantedPermissions != null)
      result.grantedPermissions.addAll(grantedPermissions);
    if (enabledOverrideOp != null) result.enabledOverrideOp = enabledOverrideOp;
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
    ..aE<PluginEnabledOverrideOp>(7, _omitFieldNames ? '' : 'enabledOverrideOp',
        enumValues: PluginEnabledOverrideOp.values)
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

  @$pb.TagNumber(7)
  PluginEnabledOverrideOp get enabledOverrideOp => $_getN(6);
  @$pb.TagNumber(7)
  set enabledOverrideOp(PluginEnabledOverrideOp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasEnabledOverrideOp() => $_has(6);
  @$pb.TagNumber(7)
  void clearEnabledOverrideOp() => $_clearField(7);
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

class ReadPluginBundleFileRequest extends $pb.GeneratedMessage {
  factory ReadPluginBundleFileRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? relPath,
  }) {
    final result = ReadPluginBundleFileRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (relPath != null) result.relPath = relPath;
    return result;
  }

  ReadPluginBundleFileRequest._();

  factory ReadPluginBundleFileRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginBundleFileRequest()..mergeFromBuffer(data, registry);
  factory ReadPluginBundleFileRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginBundleFileRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadPluginBundleFileRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadPluginBundleFileRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'relPath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginBundleFileRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginBundleFileRequest copyWith(
          void Function(ReadPluginBundleFileRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ReadPluginBundleFileRequest))
          as ReadPluginBundleFileRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadPluginBundleFileRequest() / ReadPluginBundleFileRequest.new instead')
  static ReadPluginBundleFileRequest create() =>
      ReadPluginBundleFileRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReadPluginBundleFileRequest._();
  @$core.override
  ReadPluginBundleFileRequest createEmptyInstance() =>
      ReadPluginBundleFileRequest._();
  @$core.pragma('dart2js:noInline')
  static ReadPluginBundleFileRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadPluginBundleFileRequest>(
          ReadPluginBundleFileRequest.$_createMessage);
  static ReadPluginBundleFileRequest? _defaultInstance;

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
  $core.String get relPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set relPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRelPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearRelPath() => $_clearField(3);
}

class ReadPluginBundleFileResponse extends $pb.GeneratedMessage {
  factory ReadPluginBundleFileResponse({
    $core.String? relPath,
    $core.String? content,
    $core.bool? truncated,
  }) {
    final result = ReadPluginBundleFileResponse._();
    if (relPath != null) result.relPath = relPath;
    if (content != null) result.content = content;
    if (truncated != null) result.truncated = truncated;
    return result;
  }

  ReadPluginBundleFileResponse._();

  factory ReadPluginBundleFileResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginBundleFileResponse()..mergeFromBuffer(data, registry);
  factory ReadPluginBundleFileResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginBundleFileResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadPluginBundleFileResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadPluginBundleFileResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'relPath')
    ..aOS(2, _omitFieldNames ? '' : 'content')
    ..aOB(3, _omitFieldNames ? '' : 'truncated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginBundleFileResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginBundleFileResponse copyWith(
          void Function(ReadPluginBundleFileResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ReadPluginBundleFileResponse))
          as ReadPluginBundleFileResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadPluginBundleFileResponse() / ReadPluginBundleFileResponse.new instead')
  static ReadPluginBundleFileResponse create() =>
      ReadPluginBundleFileResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReadPluginBundleFileResponse._();
  @$core.override
  ReadPluginBundleFileResponse createEmptyInstance() =>
      ReadPluginBundleFileResponse._();
  @$core.pragma('dart2js:noInline')
  static ReadPluginBundleFileResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadPluginBundleFileResponse>(
          ReadPluginBundleFileResponse.$_createMessage);
  static ReadPluginBundleFileResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get relPath => $_getSZ(0);
  @$pb.TagNumber(1)
  set relPath($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRelPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearRelPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get content => $_getSZ(1);
  @$pb.TagNumber(2)
  set content($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get truncated => $_getBF(2);
  @$pb.TagNumber(3)
  set truncated($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTruncated() => $_has(2);
  @$pb.TagNumber(3)
  void clearTruncated() => $_clearField(3);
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
    $core.bool? clientOnly,
    $core.String? linkTargetId,
    $core.String? optimisticSheetJson,
    $core.String? dataKey,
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
    if (clientOnly != null) result.clientOnly = clientOnly;
    if (linkTargetId != null) result.linkTargetId = linkTargetId;
    if (optimisticSheetJson != null)
      result.optimisticSheetJson = optimisticSheetJson;
    if (dataKey != null) result.dataKey = dataKey;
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
    ..aOB(15, _omitFieldNames ? '' : 'clientOnly')
    ..aOS(16, _omitFieldNames ? '' : 'linkTargetId')
    ..aOS(17, _omitFieldNames ? '' : 'optimisticSheetJson')
    ..aOS(18, _omitFieldNames ? '' : 'dataKey')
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

  @$pb.TagNumber(15)
  $core.bool get clientOnly => $_getBF(14);
  @$pb.TagNumber(15)
  set clientOnly($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasClientOnly() => $_has(14);
  @$pb.TagNumber(15)
  void clearClientOnly() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get linkTargetId => $_getSZ(15);
  @$pb.TagNumber(16)
  set linkTargetId($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasLinkTargetId() => $_has(15);
  @$pb.TagNumber(16)
  void clearLinkTargetId() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get optimisticSheetJson => $_getSZ(16);
  @$pb.TagNumber(17)
  set optimisticSheetJson($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasOptimisticSheetJson() => $_has(16);
  @$pb.TagNumber(17)
  void clearOptimisticSheetJson() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get dataKey => $_getSZ(17);
  @$pb.TagNumber(18)
  set dataKey($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasDataKey() => $_has(17);
  @$pb.TagNumber(18)
  void clearDataKey() => $_clearField(18);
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
    $core.String? chromeMode,
    $core.int? staleAfterMs,
    $core.bool? revalidatingHint,
    PluginWindowSummary? windowSummary,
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
    if (chromeMode != null) result.chromeMode = chromeMode;
    if (staleAfterMs != null) result.staleAfterMs = staleAfterMs;
    if (revalidatingHint != null) result.revalidatingHint = revalidatingHint;
    if (windowSummary != null) result.windowSummary = windowSummary;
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
    ..aOS(9, _omitFieldNames ? '' : 'chromeMode')
    ..aI(10, _omitFieldNames ? '' : 'staleAfterMs',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(11, _omitFieldNames ? '' : 'revalidatingHint')
    ..aOM<PluginWindowSummary>(12, _omitFieldNames ? '' : 'windowSummary',
        subBuilder: PluginWindowSummary.$_createMessage)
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

  @$pb.TagNumber(9)
  $core.String get chromeMode => $_getSZ(8);
  @$pb.TagNumber(9)
  set chromeMode($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasChromeMode() => $_has(8);
  @$pb.TagNumber(9)
  void clearChromeMode() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get staleAfterMs => $_getIZ(9);
  @$pb.TagNumber(10)
  set staleAfterMs($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasStaleAfterMs() => $_has(9);
  @$pb.TagNumber(10)
  void clearStaleAfterMs() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get revalidatingHint => $_getBF(10);
  @$pb.TagNumber(11)
  set revalidatingHint($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasRevalidatingHint() => $_has(10);
  @$pb.TagNumber(11)
  void clearRevalidatingHint() => $_clearField(11);

  @$pb.TagNumber(12)
  PluginWindowSummary get windowSummary => $_getN(11);
  @$pb.TagNumber(12)
  set windowSummary(PluginWindowSummary value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasWindowSummary() => $_has(11);
  @$pb.TagNumber(12)
  void clearWindowSummary() => $_clearField(12);
  @$pb.TagNumber(12)
  PluginWindowSummary ensureWindowSummary() => $_ensure(11);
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
    $core.Iterable<$core.String>? repoIds,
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
    if (repoIds != null) result.repoIds.addAll(repoIds);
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
    ..pPS(10, _omitFieldNames ? '' : 'repoIds')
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

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get repoIds => $_getList(9);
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
    $core.Iterable<$core.String>? repoIds,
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
    if (repoIds != null) result.repoIds.addAll(repoIds);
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
    ..pPS(10, _omitFieldNames ? '' : 'repoIds')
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

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get repoIds => $_getList(9);
}

class PluginUiNavigateTarget extends $pb.GeneratedMessage {
  factory PluginUiNavigateTarget({
    $core.String? module,
    $core.String? mountId,
    $core.String? relativePath,
    $core.int? line,
    $core.bool? staged,
  }) {
    final result = PluginUiNavigateTarget._();
    if (module != null) result.module = module;
    if (mountId != null) result.mountId = mountId;
    if (relativePath != null) result.relativePath = relativePath;
    if (line != null) result.line = line;
    if (staged != null) result.staged = staged;
    return result;
  }

  PluginUiNavigateTarget._();

  factory PluginUiNavigateTarget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginUiNavigateTarget()..mergeFromBuffer(data, registry);
  factory PluginUiNavigateTarget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginUiNavigateTarget()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginUiNavigateTarget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginUiNavigateTarget.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'module')
    ..aOS(2, _omitFieldNames ? '' : 'mountId')
    ..aOS(3, _omitFieldNames ? '' : 'relativePath')
    ..aI(4, _omitFieldNames ? '' : 'line', fieldType: $pb.PbFieldType.OU3)
    ..aOB(5, _omitFieldNames ? '' : 'staged')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginUiNavigateTarget clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginUiNavigateTarget copyWith(
          void Function(PluginUiNavigateTarget) updates) =>
      super.copyWith((message) => updates(message as PluginUiNavigateTarget))
          as PluginUiNavigateTarget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginUiNavigateTarget() / PluginUiNavigateTarget.new instead')
  static PluginUiNavigateTarget create() => PluginUiNavigateTarget._();
  static $pb.GeneratedMessage $_createMessage() => PluginUiNavigateTarget._();
  @$core.override
  PluginUiNavigateTarget createEmptyInstance() => PluginUiNavigateTarget._();
  @$core.pragma('dart2js:noInline')
  static PluginUiNavigateTarget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginUiNavigateTarget>(
          PluginUiNavigateTarget.$_createMessage);
  static PluginUiNavigateTarget? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get module => $_getSZ(0);
  @$pb.TagNumber(1)
  set module($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModule() => $_has(0);
  @$pb.TagNumber(1)
  void clearModule() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set mountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMountId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get relativePath => $_getSZ(2);
  @$pb.TagNumber(3)
  set relativePath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRelativePath() => $_has(2);
  @$pb.TagNumber(3)
  void clearRelativePath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get line => $_getIZ(3);
  @$pb.TagNumber(4)
  set line($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLine() => $_has(3);
  @$pb.TagNumber(4)
  void clearLine() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get staged => $_getBF(4);
  @$pb.TagNumber(5)
  set staged($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStaged() => $_has(4);
  @$pb.TagNumber(5)
  void clearStaged() => $_clearField(5);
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
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
    PluginUiNavigateTarget? navigateTarget,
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
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    if (navigateTarget != null) result.navigateTarget = navigateTarget;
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
    ..aOS(10, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(11, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'InvokePluginActionResponse.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOM<PluginUiNavigateTarget>(12, _omitFieldNames ? '' : 'navigateTarget',
        subBuilder: PluginUiNavigateTarget.$_createMessage)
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

  @$pb.TagNumber(10)
  $core.String get errorReason => $_getSZ(9);
  @$pb.TagNumber(10)
  set errorReason($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasErrorReason() => $_has(9);
  @$pb.TagNumber(10)
  void clearErrorReason() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbMap<$core.String, $core.String> get errorMetadata => $_getMap(10);

  @$pb.TagNumber(12)
  PluginUiNavigateTarget get navigateTarget => $_getN(11);
  @$pb.TagNumber(12)
  set navigateTarget(PluginUiNavigateTarget value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasNavigateTarget() => $_has(11);
  @$pb.TagNumber(12)
  void clearNavigateTarget() => $_clearField(12);
  @$pb.TagNumber(12)
  PluginUiNavigateTarget ensureNavigateTarget() => $_ensure(11);
}

class QueryPluginDataRequest extends $pb.GeneratedMessage {
  factory QueryPluginDataRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? sessionId,
    $core.String? dataKey,
    $core.String? paramsJson,
    $core.String? knownEtag,
    $core.String? locale,
    $core.Iterable<$core.String>? repoIds,
  }) {
    final result = QueryPluginDataRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (sessionId != null) result.sessionId = sessionId;
    if (dataKey != null) result.dataKey = dataKey;
    if (paramsJson != null) result.paramsJson = paramsJson;
    if (knownEtag != null) result.knownEtag = knownEtag;
    if (locale != null) result.locale = locale;
    if (repoIds != null) result.repoIds.addAll(repoIds);
    return result;
  }

  QueryPluginDataRequest._();

  factory QueryPluginDataRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryPluginDataRequest()..mergeFromBuffer(data, registry);
  factory QueryPluginDataRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryPluginDataRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QueryPluginDataRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: QueryPluginDataRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'dataKey')
    ..aOS(5, _omitFieldNames ? '' : 'paramsJson')
    ..aOS(6, _omitFieldNames ? '' : 'knownEtag')
    ..aOS(7, _omitFieldNames ? '' : 'locale')
    ..pPS(8, _omitFieldNames ? '' : 'repoIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryPluginDataRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryPluginDataRequest copyWith(
          void Function(QueryPluginDataRequest) updates) =>
      super.copyWith((message) => updates(message as QueryPluginDataRequest))
          as QueryPluginDataRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QueryPluginDataRequest() / QueryPluginDataRequest.new instead')
  static QueryPluginDataRequest create() => QueryPluginDataRequest._();
  static $pb.GeneratedMessage $_createMessage() => QueryPluginDataRequest._();
  @$core.override
  QueryPluginDataRequest createEmptyInstance() => QueryPluginDataRequest._();
  @$core.pragma('dart2js:noInline')
  static QueryPluginDataRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QueryPluginDataRequest>(
          QueryPluginDataRequest.$_createMessage);
  static QueryPluginDataRequest? _defaultInstance;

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
  $core.String get dataKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set dataKey($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDataKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearDataKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get paramsJson => $_getSZ(4);
  @$pb.TagNumber(5)
  set paramsJson($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasParamsJson() => $_has(4);
  @$pb.TagNumber(5)
  void clearParamsJson() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get knownEtag => $_getSZ(5);
  @$pb.TagNumber(6)
  set knownEtag($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasKnownEtag() => $_has(5);
  @$pb.TagNumber(6)
  void clearKnownEtag() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get locale => $_getSZ(6);
  @$pb.TagNumber(7)
  set locale($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLocale() => $_has(6);
  @$pb.TagNumber(7)
  void clearLocale() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get repoIds => $_getList(7);
}

class QueryPluginDataResponse extends $pb.GeneratedMessage {
  factory QueryPluginDataResponse({
    $core.bool? notModified,
    $core.String? etag,
    $core.String? payloadJson,
    $core.int? staleAfterMs,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = QueryPluginDataResponse._();
    if (notModified != null) result.notModified = notModified;
    if (etag != null) result.etag = etag;
    if (payloadJson != null) result.payloadJson = payloadJson;
    if (staleAfterMs != null) result.staleAfterMs = staleAfterMs;
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    return result;
  }

  QueryPluginDataResponse._();

  factory QueryPluginDataResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryPluginDataResponse()..mergeFromBuffer(data, registry);
  factory QueryPluginDataResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryPluginDataResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QueryPluginDataResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: QueryPluginDataResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'notModified')
    ..aOS(2, _omitFieldNames ? '' : 'etag')
    ..aOS(3, _omitFieldNames ? '' : 'payloadJson')
    ..aI(4, _omitFieldNames ? '' : 'staleAfterMs',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'QueryPluginDataResponse.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryPluginDataResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryPluginDataResponse copyWith(
          void Function(QueryPluginDataResponse) updates) =>
      super.copyWith((message) => updates(message as QueryPluginDataResponse))
          as QueryPluginDataResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QueryPluginDataResponse() / QueryPluginDataResponse.new instead')
  static QueryPluginDataResponse create() => QueryPluginDataResponse._();
  static $pb.GeneratedMessage $_createMessage() => QueryPluginDataResponse._();
  @$core.override
  QueryPluginDataResponse createEmptyInstance() => QueryPluginDataResponse._();
  @$core.pragma('dart2js:noInline')
  static QueryPluginDataResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QueryPluginDataResponse>(
          QueryPluginDataResponse.$_createMessage);
  static QueryPluginDataResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get notModified => $_getBF(0);
  @$pb.TagNumber(1)
  set notModified($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotModified() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotModified() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get etag => $_getSZ(1);
  @$pb.TagNumber(2)
  set etag($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEtag() => $_has(1);
  @$pb.TagNumber(2)
  void clearEtag() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get payloadJson => $_getSZ(2);
  @$pb.TagNumber(3)
  set payloadJson($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPayloadJson() => $_has(2);
  @$pb.TagNumber(3)
  void clearPayloadJson() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get staleAfterMs => $_getIZ(3);
  @$pb.TagNumber(4)
  set staleAfterMs($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStaleAfterMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearStaleAfterMs() => $_clearField(4);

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
    $core.String? pluginDisplayName,
    $core.String? lifecycle,
    $core.String? trackSource,
    $core.String? canonicalUrl,
    $core.String? openViewId,
    $core.bool? openSheet,
    $core.bool? removable,
    $core.String? icon,
    $fixnum.Int64? updatedUnixMs,
  }) {
    final result = PluginBoardStatusItem._();
    if (pluginId != null) result.pluginId = pluginId;
    if (id != null) result.id = id;
    if (label != null) result.label = label;
    if (value != null) result.value = value;
    if (tone != null) result.tone = tone;
    if (detail != null) result.detail = detail;
    if (actionId != null) result.actionId = actionId;
    if (pluginDisplayName != null) result.pluginDisplayName = pluginDisplayName;
    if (lifecycle != null) result.lifecycle = lifecycle;
    if (trackSource != null) result.trackSource = trackSource;
    if (canonicalUrl != null) result.canonicalUrl = canonicalUrl;
    if (openViewId != null) result.openViewId = openViewId;
    if (openSheet != null) result.openSheet = openSheet;
    if (removable != null) result.removable = removable;
    if (icon != null) result.icon = icon;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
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
    ..aOS(8, _omitFieldNames ? '' : 'pluginDisplayName')
    ..aOS(9, _omitFieldNames ? '' : 'lifecycle')
    ..aOS(10, _omitFieldNames ? '' : 'trackSource')
    ..aOS(11, _omitFieldNames ? '' : 'canonicalUrl')
    ..aOS(12, _omitFieldNames ? '' : 'openViewId')
    ..aOB(13, _omitFieldNames ? '' : 'openSheet')
    ..aOB(14, _omitFieldNames ? '' : 'removable')
    ..aOS(15, _omitFieldNames ? '' : 'icon')
    ..aInt64(16, _omitFieldNames ? '' : 'updatedUnixMs')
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

  @$pb.TagNumber(8)
  $core.String get pluginDisplayName => $_getSZ(7);
  @$pb.TagNumber(8)
  set pluginDisplayName($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPluginDisplayName() => $_has(7);
  @$pb.TagNumber(8)
  void clearPluginDisplayName() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get lifecycle => $_getSZ(8);
  @$pb.TagNumber(9)
  set lifecycle($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasLifecycle() => $_has(8);
  @$pb.TagNumber(9)
  void clearLifecycle() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get trackSource => $_getSZ(9);
  @$pb.TagNumber(10)
  set trackSource($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasTrackSource() => $_has(9);
  @$pb.TagNumber(10)
  void clearTrackSource() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get canonicalUrl => $_getSZ(10);
  @$pb.TagNumber(11)
  set canonicalUrl($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasCanonicalUrl() => $_has(10);
  @$pb.TagNumber(11)
  void clearCanonicalUrl() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get openViewId => $_getSZ(11);
  @$pb.TagNumber(12)
  set openViewId($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasOpenViewId() => $_has(11);
  @$pb.TagNumber(12)
  void clearOpenViewId() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get openSheet => $_getBF(12);
  @$pb.TagNumber(13)
  set openSheet($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasOpenSheet() => $_has(12);
  @$pb.TagNumber(13)
  void clearOpenSheet() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get removable => $_getBF(13);
  @$pb.TagNumber(14)
  set removable($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRemovable() => $_has(13);
  @$pb.TagNumber(14)
  void clearRemovable() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get icon => $_getSZ(14);
  @$pb.TagNumber(15)
  set icon($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasIcon() => $_has(14);
  @$pb.TagNumber(15)
  void clearIcon() => $_clearField(15);

  @$pb.TagNumber(16)
  $fixnum.Int64 get updatedUnixMs => $_getI64(15);
  @$pb.TagNumber(16)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(15, value);
  @$pb.TagNumber(16)
  $core.bool hasUpdatedUnixMs() => $_has(15);
  @$pb.TagNumber(16)
  void clearUpdatedUnixMs() => $_clearField(16);
}

class ListPluginBoardStatusRequest extends $pb.GeneratedMessage {
  factory ListPluginBoardStatusRequest({
    $core.String? workspaceRoot,
    $core.String? sessionId,
  }) {
    final result = ListPluginBoardStatusRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (sessionId != null) result.sessionId = sessionId;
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
    ..aOS(2, _omitFieldNames ? '' : 'sessionId')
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

  @$pb.TagNumber(2)
  $core.String get sessionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);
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

class TrackPluginBoardStatusRequest extends $pb.GeneratedMessage {
  factory TrackPluginBoardStatusRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? sessionId,
    $core.String? targetKey,
    $core.String? canonicalUrl,
    $core.String? ruleId,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? params,
    $core.String? displayHint,
    $core.String? source,
    $core.String? locale,
  }) {
    final result = TrackPluginBoardStatusRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (sessionId != null) result.sessionId = sessionId;
    if (targetKey != null) result.targetKey = targetKey;
    if (canonicalUrl != null) result.canonicalUrl = canonicalUrl;
    if (ruleId != null) result.ruleId = ruleId;
    if (params != null) result.params.addEntries(params);
    if (displayHint != null) result.displayHint = displayHint;
    if (source != null) result.source = source;
    if (locale != null) result.locale = locale;
    return result;
  }

  TrackPluginBoardStatusRequest._();

  factory TrackPluginBoardStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrackPluginBoardStatusRequest()..mergeFromBuffer(data, registry);
  factory TrackPluginBoardStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrackPluginBoardStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrackPluginBoardStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TrackPluginBoardStatusRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'targetKey')
    ..aOS(5, _omitFieldNames ? '' : 'canonicalUrl')
    ..aOS(6, _omitFieldNames ? '' : 'ruleId')
    ..m<$core.String, $core.String>(7, _omitFieldNames ? '' : 'params',
        entryClassName: 'TrackPluginBoardStatusRequest.ParamsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOS(8, _omitFieldNames ? '' : 'displayHint')
    ..aOS(9, _omitFieldNames ? '' : 'source')
    ..aOS(10, _omitFieldNames ? '' : 'locale')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrackPluginBoardStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrackPluginBoardStatusRequest copyWith(
          void Function(TrackPluginBoardStatusRequest) updates) =>
      super.copyWith(
              (message) => updates(message as TrackPluginBoardStatusRequest))
          as TrackPluginBoardStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TrackPluginBoardStatusRequest() / TrackPluginBoardStatusRequest.new instead')
  static TrackPluginBoardStatusRequest create() =>
      TrackPluginBoardStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      TrackPluginBoardStatusRequest._();
  @$core.override
  TrackPluginBoardStatusRequest createEmptyInstance() =>
      TrackPluginBoardStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static TrackPluginBoardStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrackPluginBoardStatusRequest>(
          TrackPluginBoardStatusRequest.$_createMessage);
  static TrackPluginBoardStatusRequest? _defaultInstance;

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
  $core.String get targetKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set targetKey($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get canonicalUrl => $_getSZ(4);
  @$pb.TagNumber(5)
  set canonicalUrl($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCanonicalUrl() => $_has(4);
  @$pb.TagNumber(5)
  void clearCanonicalUrl() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get ruleId => $_getSZ(5);
  @$pb.TagNumber(6)
  set ruleId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRuleId() => $_has(5);
  @$pb.TagNumber(6)
  void clearRuleId() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbMap<$core.String, $core.String> get params => $_getMap(6);

  @$pb.TagNumber(8)
  $core.String get displayHint => $_getSZ(7);
  @$pb.TagNumber(8)
  set displayHint($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDisplayHint() => $_has(7);
  @$pb.TagNumber(8)
  void clearDisplayHint() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get source => $_getSZ(8);
  @$pb.TagNumber(9)
  set source($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSource() => $_has(8);
  @$pb.TagNumber(9)
  void clearSource() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get locale => $_getSZ(9);
  @$pb.TagNumber(10)
  set locale($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasLocale() => $_has(9);
  @$pb.TagNumber(10)
  void clearLocale() => $_clearField(10);
}

class TrackPluginBoardStatusResponse extends $pb.GeneratedMessage {
  factory TrackPluginBoardStatusResponse({
    $core.bool? ok,
    PluginBoardStatusItem? item,
    $core.Iterable<PluginBoardStatusItem>? items,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = TrackPluginBoardStatusResponse._();
    if (ok != null) result.ok = ok;
    if (item != null) result.item = item;
    if (items != null) result.items.addAll(items);
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    return result;
  }

  TrackPluginBoardStatusResponse._();

  factory TrackPluginBoardStatusResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrackPluginBoardStatusResponse()..mergeFromBuffer(data, registry);
  factory TrackPluginBoardStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrackPluginBoardStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrackPluginBoardStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TrackPluginBoardStatusResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aOM<PluginBoardStatusItem>(2, _omitFieldNames ? '' : 'item',
        subBuilder: PluginBoardStatusItem.$_createMessage)
    ..pPM<PluginBoardStatusItem>(3, _omitFieldNames ? '' : 'items',
        subBuilder: PluginBoardStatusItem.$_createMessage)
    ..aOS(4, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'TrackPluginBoardStatusResponse.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrackPluginBoardStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrackPluginBoardStatusResponse copyWith(
          void Function(TrackPluginBoardStatusResponse) updates) =>
      super.copyWith(
              (message) => updates(message as TrackPluginBoardStatusResponse))
          as TrackPluginBoardStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TrackPluginBoardStatusResponse() / TrackPluginBoardStatusResponse.new instead')
  static TrackPluginBoardStatusResponse create() =>
      TrackPluginBoardStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      TrackPluginBoardStatusResponse._();
  @$core.override
  TrackPluginBoardStatusResponse createEmptyInstance() =>
      TrackPluginBoardStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static TrackPluginBoardStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrackPluginBoardStatusResponse>(
          TrackPluginBoardStatusResponse.$_createMessage);
  static TrackPluginBoardStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  PluginBoardStatusItem get item => $_getN(1);
  @$pb.TagNumber(2)
  set item(PluginBoardStatusItem value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasItem() => $_has(1);
  @$pb.TagNumber(2)
  void clearItem() => $_clearField(2);
  @$pb.TagNumber(2)
  PluginBoardStatusItem ensureItem() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<PluginBoardStatusItem> get items => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get errorReason => $_getSZ(3);
  @$pb.TagNumber(4)
  set errorReason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasErrorReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearErrorReason() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get errorMetadata => $_getMap(4);
}

class UntrackPluginBoardStatusRequest extends $pb.GeneratedMessage {
  factory UntrackPluginBoardStatusRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? sessionId,
    $core.String? itemId,
    $core.String? locale,
  }) {
    final result = UntrackPluginBoardStatusRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (sessionId != null) result.sessionId = sessionId;
    if (itemId != null) result.itemId = itemId;
    if (locale != null) result.locale = locale;
    return result;
  }

  UntrackPluginBoardStatusRequest._();

  factory UntrackPluginBoardStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UntrackPluginBoardStatusRequest()..mergeFromBuffer(data, registry);
  factory UntrackPluginBoardStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UntrackPluginBoardStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UntrackPluginBoardStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UntrackPluginBoardStatusRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'itemId')
    ..aOS(5, _omitFieldNames ? '' : 'locale')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UntrackPluginBoardStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UntrackPluginBoardStatusRequest copyWith(
          void Function(UntrackPluginBoardStatusRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UntrackPluginBoardStatusRequest))
          as UntrackPluginBoardStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UntrackPluginBoardStatusRequest() / UntrackPluginBoardStatusRequest.new instead')
  static UntrackPluginBoardStatusRequest create() =>
      UntrackPluginBoardStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UntrackPluginBoardStatusRequest._();
  @$core.override
  UntrackPluginBoardStatusRequest createEmptyInstance() =>
      UntrackPluginBoardStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static UntrackPluginBoardStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UntrackPluginBoardStatusRequest>(
          UntrackPluginBoardStatusRequest.$_createMessage);
  static UntrackPluginBoardStatusRequest? _defaultInstance;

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
  $core.String get itemId => $_getSZ(3);
  @$pb.TagNumber(4)
  set itemId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasItemId() => $_has(3);
  @$pb.TagNumber(4)
  void clearItemId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get locale => $_getSZ(4);
  @$pb.TagNumber(5)
  set locale($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLocale() => $_has(4);
  @$pb.TagNumber(5)
  void clearLocale() => $_clearField(5);
}

class UntrackPluginBoardStatusResponse extends $pb.GeneratedMessage {
  factory UntrackPluginBoardStatusResponse({
    $core.bool? ok,
    $core.Iterable<PluginBoardStatusItem>? items,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = UntrackPluginBoardStatusResponse._();
    if (ok != null) result.ok = ok;
    if (items != null) result.items.addAll(items);
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    return result;
  }

  UntrackPluginBoardStatusResponse._();

  factory UntrackPluginBoardStatusResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UntrackPluginBoardStatusResponse()..mergeFromBuffer(data, registry);
  factory UntrackPluginBoardStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UntrackPluginBoardStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UntrackPluginBoardStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UntrackPluginBoardStatusResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..pPM<PluginBoardStatusItem>(2, _omitFieldNames ? '' : 'items',
        subBuilder: PluginBoardStatusItem.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'UntrackPluginBoardStatusResponse.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UntrackPluginBoardStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UntrackPluginBoardStatusResponse copyWith(
          void Function(UntrackPluginBoardStatusResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UntrackPluginBoardStatusResponse))
          as UntrackPluginBoardStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UntrackPluginBoardStatusResponse() / UntrackPluginBoardStatusResponse.new instead')
  static UntrackPluginBoardStatusResponse create() =>
      UntrackPluginBoardStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UntrackPluginBoardStatusResponse._();
  @$core.override
  UntrackPluginBoardStatusResponse createEmptyInstance() =>
      UntrackPluginBoardStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static UntrackPluginBoardStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UntrackPluginBoardStatusResponse>(
          UntrackPluginBoardStatusResponse.$_createMessage);
  static UntrackPluginBoardStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<PluginBoardStatusItem> get items => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get errorReason => $_getSZ(2);
  @$pb.TagNumber(3)
  set errorReason($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasErrorReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearErrorReason() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get errorMetadata => $_getMap(3);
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
    $core.Iterable<PluginBundleComponent>? bundleComponents,
    $core.String? readmeMarkdown,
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
    if (bundleComponents != null)
      result.bundleComponents.addAll(bundleComponents);
    if (readmeMarkdown != null) result.readmeMarkdown = readmeMarkdown;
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
    ..pPM<PluginBundleComponent>(17, _omitFieldNames ? '' : 'bundleComponents',
        subBuilder: PluginBundleComponent.$_createMessage)
    ..aOS(18, _omitFieldNames ? '' : 'readmeMarkdown')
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

  @$pb.TagNumber(17)
  $pb.PbList<PluginBundleComponent> get bundleComponents => $_getList(16);

  @$pb.TagNumber(18)
  $core.String get readmeMarkdown => $_getSZ(17);
  @$pb.TagNumber(18)
  set readmeMarkdown($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasReadmeMarkdown() => $_has(17);
  @$pb.TagNumber(18)
  void clearReadmeMarkdown() => $_clearField(18);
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

class MarketPluginOrigin extends $pb.GeneratedMessage {
  factory MarketPluginOrigin({
    $core.String? sourceId,
    $core.String? listingId,
    $core.String? section,
    $core.String? kind,
    $core.String? installedVersion,
    $core.String? artifactTarget,
    $core.String? artifactSha256,
    $core.String? trustTier,
    $core.String? installedAt,
  }) {
    final result = MarketPluginOrigin._();
    if (sourceId != null) result.sourceId = sourceId;
    if (listingId != null) result.listingId = listingId;
    if (section != null) result.section = section;
    if (kind != null) result.kind = kind;
    if (installedVersion != null) result.installedVersion = installedVersion;
    if (artifactTarget != null) result.artifactTarget = artifactTarget;
    if (artifactSha256 != null) result.artifactSha256 = artifactSha256;
    if (trustTier != null) result.trustTier = trustTier;
    if (installedAt != null) result.installedAt = installedAt;
    return result;
  }

  MarketPluginOrigin._();

  factory MarketPluginOrigin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketPluginOrigin()..mergeFromBuffer(data, registry);
  factory MarketPluginOrigin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketPluginOrigin()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketPluginOrigin',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketPluginOrigin.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceId')
    ..aOS(2, _omitFieldNames ? '' : 'listingId')
    ..aOS(3, _omitFieldNames ? '' : 'section')
    ..aOS(4, _omitFieldNames ? '' : 'kind')
    ..aOS(5, _omitFieldNames ? '' : 'installedVersion')
    ..aOS(6, _omitFieldNames ? '' : 'artifactTarget')
    ..aOS(7, _omitFieldNames ? '' : 'artifactSha256')
    ..aOS(8, _omitFieldNames ? '' : 'trustTier')
    ..aOS(9, _omitFieldNames ? '' : 'installedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketPluginOrigin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketPluginOrigin copyWith(void Function(MarketPluginOrigin) updates) =>
      super.copyWith((message) => updates(message as MarketPluginOrigin))
          as MarketPluginOrigin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarketPluginOrigin() / MarketPluginOrigin.new instead')
  static MarketPluginOrigin create() => MarketPluginOrigin._();
  static $pb.GeneratedMessage $_createMessage() => MarketPluginOrigin._();
  @$core.override
  MarketPluginOrigin createEmptyInstance() => MarketPluginOrigin._();
  @$core.pragma('dart2js:noInline')
  static MarketPluginOrigin getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarketPluginOrigin>(
          MarketPluginOrigin.$_createMessage);
  static MarketPluginOrigin? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get listingId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listingId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasListingId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListingId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get section => $_getSZ(2);
  @$pb.TagNumber(3)
  set section($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSection() => $_has(2);
  @$pb.TagNumber(3)
  void clearSection() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get kind => $_getSZ(3);
  @$pb.TagNumber(4)
  set kind($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get installedVersion => $_getSZ(4);
  @$pb.TagNumber(5)
  set installedVersion($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInstalledVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearInstalledVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get artifactTarget => $_getSZ(5);
  @$pb.TagNumber(6)
  set artifactTarget($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasArtifactTarget() => $_has(5);
  @$pb.TagNumber(6)
  void clearArtifactTarget() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get artifactSha256 => $_getSZ(6);
  @$pb.TagNumber(7)
  set artifactSha256($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasArtifactSha256() => $_has(6);
  @$pb.TagNumber(7)
  void clearArtifactSha256() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get trustTier => $_getSZ(7);
  @$pb.TagNumber(8)
  set trustTier($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTrustTier() => $_has(7);
  @$pb.TagNumber(8)
  void clearTrustTier() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get installedAt => $_getSZ(8);
  @$pb.TagNumber(9)
  set installedAt($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasInstalledAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearInstalledAt() => $_clearField(9);
}

class MarketSourceInfo extends $pb.GeneratedMessage {
  factory MarketSourceInfo({
    $core.String? id,
    $core.String? name,
    $core.String? kind,
    $core.String? url,
    $core.bool? enabled,
    $core.bool? builtin,
    $core.Iterable<$core.String>? pinnedPubkeys,
    $core.bool? authConfigured,
    $core.int? itemCount,
    $fixnum.Int64? lastSyncedUnixMs,
    $core.String? lastError,
    $core.String? scope,
    $core.String? ecosystem,
    $core.bool? autoDiscovered,
  }) {
    final result = MarketSourceInfo._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (kind != null) result.kind = kind;
    if (url != null) result.url = url;
    if (enabled != null) result.enabled = enabled;
    if (builtin != null) result.builtin = builtin;
    if (pinnedPubkeys != null) result.pinnedPubkeys.addAll(pinnedPubkeys);
    if (authConfigured != null) result.authConfigured = authConfigured;
    if (itemCount != null) result.itemCount = itemCount;
    if (lastSyncedUnixMs != null) result.lastSyncedUnixMs = lastSyncedUnixMs;
    if (lastError != null) result.lastError = lastError;
    if (scope != null) result.scope = scope;
    if (ecosystem != null) result.ecosystem = ecosystem;
    if (autoDiscovered != null) result.autoDiscovered = autoDiscovered;
    return result;
  }

  MarketSourceInfo._();

  factory MarketSourceInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketSourceInfo()..mergeFromBuffer(data, registry);
  factory MarketSourceInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketSourceInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketSourceInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketSourceInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'kind')
    ..aOS(4, _omitFieldNames ? '' : 'url')
    ..aOB(5, _omitFieldNames ? '' : 'enabled')
    ..aOB(6, _omitFieldNames ? '' : 'builtin')
    ..pPS(7, _omitFieldNames ? '' : 'pinnedPubkeys')
    ..aOB(8, _omitFieldNames ? '' : 'authConfigured')
    ..aI(9, _omitFieldNames ? '' : 'itemCount', fieldType: $pb.PbFieldType.OU3)
    ..aInt64(10, _omitFieldNames ? '' : 'lastSyncedUnixMs')
    ..aOS(11, _omitFieldNames ? '' : 'lastError')
    ..aOS(12, _omitFieldNames ? '' : 'scope')
    ..aOS(13, _omitFieldNames ? '' : 'ecosystem')
    ..aOB(14, _omitFieldNames ? '' : 'autoDiscovered')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketSourceInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketSourceInfo copyWith(void Function(MarketSourceInfo) updates) =>
      super.copyWith((message) => updates(message as MarketSourceInfo))
          as MarketSourceInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarketSourceInfo() / MarketSourceInfo.new instead')
  static MarketSourceInfo create() => MarketSourceInfo._();
  static $pb.GeneratedMessage $_createMessage() => MarketSourceInfo._();
  @$core.override
  MarketSourceInfo createEmptyInstance() => MarketSourceInfo._();
  @$core.pragma('dart2js:noInline')
  static MarketSourceInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarketSourceInfo>(
          MarketSourceInfo.$_createMessage);
  static MarketSourceInfo? _defaultInstance;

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
  $core.String get kind => $_getSZ(2);
  @$pb.TagNumber(3)
  set kind($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get url => $_getSZ(3);
  @$pb.TagNumber(4)
  set url($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUrl() => $_has(3);
  @$pb.TagNumber(4)
  void clearUrl() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get enabled => $_getBF(4);
  @$pb.TagNumber(5)
  set enabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get builtin => $_getBF(5);
  @$pb.TagNumber(6)
  set builtin($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBuiltin() => $_has(5);
  @$pb.TagNumber(6)
  void clearBuiltin() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get pinnedPubkeys => $_getList(6);

  @$pb.TagNumber(8)
  $core.bool get authConfigured => $_getBF(7);
  @$pb.TagNumber(8)
  set authConfigured($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAuthConfigured() => $_has(7);
  @$pb.TagNumber(8)
  void clearAuthConfigured() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get itemCount => $_getIZ(8);
  @$pb.TagNumber(9)
  set itemCount($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasItemCount() => $_has(8);
  @$pb.TagNumber(9)
  void clearItemCount() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get lastSyncedUnixMs => $_getI64(9);
  @$pb.TagNumber(10)
  set lastSyncedUnixMs($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasLastSyncedUnixMs() => $_has(9);
  @$pb.TagNumber(10)
  void clearLastSyncedUnixMs() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get lastError => $_getSZ(10);
  @$pb.TagNumber(11)
  set lastError($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasLastError() => $_has(10);
  @$pb.TagNumber(11)
  void clearLastError() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get scope => $_getSZ(11);
  @$pb.TagNumber(12)
  set scope($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasScope() => $_has(11);
  @$pb.TagNumber(12)
  void clearScope() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get ecosystem => $_getSZ(12);
  @$pb.TagNumber(13)
  set ecosystem($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasEcosystem() => $_has(12);
  @$pb.TagNumber(13)
  void clearEcosystem() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get autoDiscovered => $_getBF(13);
  @$pb.TagNumber(14)
  set autoDiscovered($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasAutoDiscovered() => $_has(13);
  @$pb.TagNumber(14)
  void clearAutoDiscovered() => $_clearField(14);
}

class ListMarketSourcesRequest extends $pb.GeneratedMessage {
  factory ListMarketSourcesRequest({
    $core.bool? refresh,
  }) {
    final result = ListMarketSourcesRequest._();
    if (refresh != null) result.refresh = refresh;
    return result;
  }

  ListMarketSourcesRequest._();

  factory ListMarketSourcesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMarketSourcesRequest()..mergeFromBuffer(data, registry);
  factory ListMarketSourcesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMarketSourcesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMarketSourcesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListMarketSourcesRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'refresh')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMarketSourcesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMarketSourcesRequest copyWith(
          void Function(ListMarketSourcesRequest) updates) =>
      super.copyWith((message) => updates(message as ListMarketSourcesRequest))
          as ListMarketSourcesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListMarketSourcesRequest() / ListMarketSourcesRequest.new instead')
  static ListMarketSourcesRequest create() => ListMarketSourcesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListMarketSourcesRequest._();
  @$core.override
  ListMarketSourcesRequest createEmptyInstance() =>
      ListMarketSourcesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListMarketSourcesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMarketSourcesRequest>(
          ListMarketSourcesRequest.$_createMessage);
  static ListMarketSourcesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get refresh => $_getBF(0);
  @$pb.TagNumber(1)
  set refresh($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRefresh() => $_has(0);
  @$pb.TagNumber(1)
  void clearRefresh() => $_clearField(1);
}

class ListMarketSourcesResponse extends $pb.GeneratedMessage {
  factory ListMarketSourcesResponse({
    $core.Iterable<MarketSourceInfo>? sources,
  }) {
    final result = ListMarketSourcesResponse._();
    if (sources != null) result.sources.addAll(sources);
    return result;
  }

  ListMarketSourcesResponse._();

  factory ListMarketSourcesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMarketSourcesResponse()..mergeFromBuffer(data, registry);
  factory ListMarketSourcesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMarketSourcesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMarketSourcesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListMarketSourcesResponse.$_createMessage)
    ..pPM<MarketSourceInfo>(1, _omitFieldNames ? '' : 'sources',
        subBuilder: MarketSourceInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMarketSourcesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMarketSourcesResponse copyWith(
          void Function(ListMarketSourcesResponse) updates) =>
      super.copyWith((message) => updates(message as ListMarketSourcesResponse))
          as ListMarketSourcesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListMarketSourcesResponse() / ListMarketSourcesResponse.new instead')
  static ListMarketSourcesResponse create() => ListMarketSourcesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListMarketSourcesResponse._();
  @$core.override
  ListMarketSourcesResponse createEmptyInstance() =>
      ListMarketSourcesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListMarketSourcesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMarketSourcesResponse>(
          ListMarketSourcesResponse.$_createMessage);
  static ListMarketSourcesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<MarketSourceInfo> get sources => $_getList(0);
}

class UpsertMarketSourceRequest extends $pb.GeneratedMessage {
  factory UpsertMarketSourceRequest({
    $core.String? id,
    $core.String? name,
    $core.String? kind,
    $core.String? url,
    $core.bool? enabled,
    $core.Iterable<$core.String>? pinnedPubkeys,
    $core.String? authToken,
    $core.bool? clearAuth,
    $core.String? scope,
  }) {
    final result = UpsertMarketSourceRequest._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (kind != null) result.kind = kind;
    if (url != null) result.url = url;
    if (enabled != null) result.enabled = enabled;
    if (pinnedPubkeys != null) result.pinnedPubkeys.addAll(pinnedPubkeys);
    if (authToken != null) result.authToken = authToken;
    if (clearAuth != null) result.clearAuth = clearAuth;
    if (scope != null) result.scope = scope;
    return result;
  }

  UpsertMarketSourceRequest._();

  factory UpsertMarketSourceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertMarketSourceRequest()..mergeFromBuffer(data, registry);
  factory UpsertMarketSourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertMarketSourceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertMarketSourceRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertMarketSourceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'kind')
    ..aOS(4, _omitFieldNames ? '' : 'url')
    ..aOB(5, _omitFieldNames ? '' : 'enabled')
    ..pPS(6, _omitFieldNames ? '' : 'pinnedPubkeys')
    ..aOS(7, _omitFieldNames ? '' : 'authToken')
    ..aOB(8, _omitFieldNames ? '' : 'clearAuth')
    ..aOS(9, _omitFieldNames ? '' : 'scope')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertMarketSourceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertMarketSourceRequest copyWith(
          void Function(UpsertMarketSourceRequest) updates) =>
      super.copyWith((message) => updates(message as UpsertMarketSourceRequest))
          as UpsertMarketSourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertMarketSourceRequest() / UpsertMarketSourceRequest.new instead')
  static UpsertMarketSourceRequest create() => UpsertMarketSourceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertMarketSourceRequest._();
  @$core.override
  UpsertMarketSourceRequest createEmptyInstance() =>
      UpsertMarketSourceRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertMarketSourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertMarketSourceRequest>(
          UpsertMarketSourceRequest.$_createMessage);
  static UpsertMarketSourceRequest? _defaultInstance;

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
  $core.String get kind => $_getSZ(2);
  @$pb.TagNumber(3)
  set kind($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get url => $_getSZ(3);
  @$pb.TagNumber(4)
  set url($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUrl() => $_has(3);
  @$pb.TagNumber(4)
  void clearUrl() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get enabled => $_getBF(4);
  @$pb.TagNumber(5)
  set enabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get pinnedPubkeys => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get authToken => $_getSZ(6);
  @$pb.TagNumber(7)
  set authToken($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAuthToken() => $_has(6);
  @$pb.TagNumber(7)
  void clearAuthToken() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get clearAuth => $_getBF(7);
  @$pb.TagNumber(8)
  set clearAuth($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasClearAuth() => $_has(7);
  @$pb.TagNumber(8)
  void clearClearAuth() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get scope => $_getSZ(8);
  @$pb.TagNumber(9)
  set scope($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasScope() => $_has(8);
  @$pb.TagNumber(9)
  void clearScope() => $_clearField(9);
}

class UpsertMarketSourceResponse extends $pb.GeneratedMessage {
  factory UpsertMarketSourceResponse({
    MarketSourceInfo? source,
  }) {
    final result = UpsertMarketSourceResponse._();
    if (source != null) result.source = source;
    return result;
  }

  UpsertMarketSourceResponse._();

  factory UpsertMarketSourceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertMarketSourceResponse()..mergeFromBuffer(data, registry);
  factory UpsertMarketSourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertMarketSourceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertMarketSourceResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertMarketSourceResponse.$_createMessage)
    ..aOM<MarketSourceInfo>(1, _omitFieldNames ? '' : 'source',
        subBuilder: MarketSourceInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertMarketSourceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertMarketSourceResponse copyWith(
          void Function(UpsertMarketSourceResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertMarketSourceResponse))
          as UpsertMarketSourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertMarketSourceResponse() / UpsertMarketSourceResponse.new instead')
  static UpsertMarketSourceResponse create() => UpsertMarketSourceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertMarketSourceResponse._();
  @$core.override
  UpsertMarketSourceResponse createEmptyInstance() =>
      UpsertMarketSourceResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertMarketSourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertMarketSourceResponse>(
          UpsertMarketSourceResponse.$_createMessage);
  static UpsertMarketSourceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  MarketSourceInfo get source => $_getN(0);
  @$pb.TagNumber(1)
  set source(MarketSourceInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSource() => $_has(0);
  @$pb.TagNumber(1)
  void clearSource() => $_clearField(1);
  @$pb.TagNumber(1)
  MarketSourceInfo ensureSource() => $_ensure(0);
}

class RemoveMarketSourceRequest extends $pb.GeneratedMessage {
  factory RemoveMarketSourceRequest({
    $core.String? id,
  }) {
    final result = RemoveMarketSourceRequest._();
    if (id != null) result.id = id;
    return result;
  }

  RemoveMarketSourceRequest._();

  factory RemoveMarketSourceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMarketSourceRequest()..mergeFromBuffer(data, registry);
  factory RemoveMarketSourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMarketSourceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveMarketSourceRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RemoveMarketSourceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMarketSourceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMarketSourceRequest copyWith(
          void Function(RemoveMarketSourceRequest) updates) =>
      super.copyWith((message) => updates(message as RemoveMarketSourceRequest))
          as RemoveMarketSourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveMarketSourceRequest() / RemoveMarketSourceRequest.new instead')
  static RemoveMarketSourceRequest create() => RemoveMarketSourceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveMarketSourceRequest._();
  @$core.override
  RemoveMarketSourceRequest createEmptyInstance() =>
      RemoveMarketSourceRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveMarketSourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveMarketSourceRequest>(
          RemoveMarketSourceRequest.$_createMessage);
  static RemoveMarketSourceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class RemoveMarketSourceResponse extends $pb.GeneratedMessage {
  factory RemoveMarketSourceResponse({
    $core.bool? removed,
    $core.String? id,
  }) {
    final result = RemoveMarketSourceResponse._();
    if (removed != null) result.removed = removed;
    if (id != null) result.id = id;
    return result;
  }

  RemoveMarketSourceResponse._();

  factory RemoveMarketSourceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMarketSourceResponse()..mergeFromBuffer(data, registry);
  factory RemoveMarketSourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMarketSourceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveMarketSourceResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RemoveMarketSourceResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'removed')
    ..aOS(2, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMarketSourceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMarketSourceResponse copyWith(
          void Function(RemoveMarketSourceResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RemoveMarketSourceResponse))
          as RemoveMarketSourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveMarketSourceResponse() / RemoveMarketSourceResponse.new instead')
  static RemoveMarketSourceResponse create() => RemoveMarketSourceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveMarketSourceResponse._();
  @$core.override
  RemoveMarketSourceResponse createEmptyInstance() =>
      RemoveMarketSourceResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveMarketSourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveMarketSourceResponse>(
          RemoveMarketSourceResponse.$_createMessage);
  static RemoveMarketSourceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get removed => $_getBF(0);
  @$pb.TagNumber(1)
  set removed($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRemoved() => $_has(0);
  @$pb.TagNumber(1)
  void clearRemoved() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get id => $_getSZ(1);
  @$pb.TagNumber(2)
  set id($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);
}

class MarketListingSummary extends $pb.GeneratedMessage {
  factory MarketListingSummary({
    $core.String? sourceId,
    $core.String? listingId,
    $core.String? section,
    $core.String? kind,
    $core.String? displayName,
    $core.String? summary,
    $core.String? author,
    $core.Iterable<$core.String>? categories,
    $core.Iterable<$core.String>? tags,
    $core.String? trustTier,
    $core.String? verificationBadge,
    $core.String? latestVersion,
    $core.String? iconUrl,
    $core.bool? installed,
    $core.String? installedPluginId,
    $core.String? installedVersion,
    $core.bool? updateAvailable,
    $core.bool? yanked,
    $core.bool? compatOk,
    $core.String? compatNote,
    $core.String? updatedAt,
    $core.bool? quickInstallable,
    $core.String? providesSummary,
    $core.String? ecosystem,
    $core.String? marketplaceName,
    $core.int? skillCount,
    $core.int? mcpCount,
    $core.int? commandCount,
    $core.int? agentCount,
    $core.int? hookCount,
  }) {
    final result = MarketListingSummary._();
    if (sourceId != null) result.sourceId = sourceId;
    if (listingId != null) result.listingId = listingId;
    if (section != null) result.section = section;
    if (kind != null) result.kind = kind;
    if (displayName != null) result.displayName = displayName;
    if (summary != null) result.summary = summary;
    if (author != null) result.author = author;
    if (categories != null) result.categories.addAll(categories);
    if (tags != null) result.tags.addAll(tags);
    if (trustTier != null) result.trustTier = trustTier;
    if (verificationBadge != null) result.verificationBadge = verificationBadge;
    if (latestVersion != null) result.latestVersion = latestVersion;
    if (iconUrl != null) result.iconUrl = iconUrl;
    if (installed != null) result.installed = installed;
    if (installedPluginId != null) result.installedPluginId = installedPluginId;
    if (installedVersion != null) result.installedVersion = installedVersion;
    if (updateAvailable != null) result.updateAvailable = updateAvailable;
    if (yanked != null) result.yanked = yanked;
    if (compatOk != null) result.compatOk = compatOk;
    if (compatNote != null) result.compatNote = compatNote;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (quickInstallable != null) result.quickInstallable = quickInstallable;
    if (providesSummary != null) result.providesSummary = providesSummary;
    if (ecosystem != null) result.ecosystem = ecosystem;
    if (marketplaceName != null) result.marketplaceName = marketplaceName;
    if (skillCount != null) result.skillCount = skillCount;
    if (mcpCount != null) result.mcpCount = mcpCount;
    if (commandCount != null) result.commandCount = commandCount;
    if (agentCount != null) result.agentCount = agentCount;
    if (hookCount != null) result.hookCount = hookCount;
    return result;
  }

  MarketListingSummary._();

  factory MarketListingSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketListingSummary()..mergeFromBuffer(data, registry);
  factory MarketListingSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketListingSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketListingSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketListingSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceId')
    ..aOS(2, _omitFieldNames ? '' : 'listingId')
    ..aOS(3, _omitFieldNames ? '' : 'section')
    ..aOS(4, _omitFieldNames ? '' : 'kind')
    ..aOS(5, _omitFieldNames ? '' : 'displayName')
    ..aOS(6, _omitFieldNames ? '' : 'summary')
    ..aOS(7, _omitFieldNames ? '' : 'author')
    ..pPS(8, _omitFieldNames ? '' : 'categories')
    ..pPS(9, _omitFieldNames ? '' : 'tags')
    ..aOS(10, _omitFieldNames ? '' : 'trustTier')
    ..aOS(11, _omitFieldNames ? '' : 'verificationBadge')
    ..aOS(12, _omitFieldNames ? '' : 'latestVersion')
    ..aOS(13, _omitFieldNames ? '' : 'iconUrl')
    ..aOB(14, _omitFieldNames ? '' : 'installed')
    ..aOS(15, _omitFieldNames ? '' : 'installedPluginId')
    ..aOS(16, _omitFieldNames ? '' : 'installedVersion')
    ..aOB(17, _omitFieldNames ? '' : 'updateAvailable')
    ..aOB(18, _omitFieldNames ? '' : 'yanked')
    ..aOB(19, _omitFieldNames ? '' : 'compatOk')
    ..aOS(20, _omitFieldNames ? '' : 'compatNote')
    ..aOS(21, _omitFieldNames ? '' : 'updatedAt')
    ..aOB(22, _omitFieldNames ? '' : 'quickInstallable')
    ..aOS(23, _omitFieldNames ? '' : 'providesSummary')
    ..aOS(24, _omitFieldNames ? '' : 'ecosystem')
    ..aOS(25, _omitFieldNames ? '' : 'marketplaceName')
    ..aI(26, _omitFieldNames ? '' : 'skillCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(27, _omitFieldNames ? '' : 'mcpCount', fieldType: $pb.PbFieldType.OU3)
    ..aI(28, _omitFieldNames ? '' : 'commandCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(29, _omitFieldNames ? '' : 'agentCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(30, _omitFieldNames ? '' : 'hookCount', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketListingSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketListingSummary copyWith(void Function(MarketListingSummary) updates) =>
      super.copyWith((message) => updates(message as MarketListingSummary))
          as MarketListingSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarketListingSummary() / MarketListingSummary.new instead')
  static MarketListingSummary create() => MarketListingSummary._();
  static $pb.GeneratedMessage $_createMessage() => MarketListingSummary._();
  @$core.override
  MarketListingSummary createEmptyInstance() => MarketListingSummary._();
  @$core.pragma('dart2js:noInline')
  static MarketListingSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarketListingSummary>(
          MarketListingSummary.$_createMessage);
  static MarketListingSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get listingId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listingId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasListingId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListingId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get section => $_getSZ(2);
  @$pb.TagNumber(3)
  set section($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSection() => $_has(2);
  @$pb.TagNumber(3)
  void clearSection() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get kind => $_getSZ(3);
  @$pb.TagNumber(4)
  set kind($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get displayName => $_getSZ(4);
  @$pb.TagNumber(5)
  set displayName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDisplayName() => $_has(4);
  @$pb.TagNumber(5)
  void clearDisplayName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get summary => $_getSZ(5);
  @$pb.TagNumber(6)
  set summary($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSummary() => $_has(5);
  @$pb.TagNumber(6)
  void clearSummary() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get author => $_getSZ(6);
  @$pb.TagNumber(7)
  set author($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAuthor() => $_has(6);
  @$pb.TagNumber(7)
  void clearAuthor() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get categories => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<$core.String> get tags => $_getList(8);

  @$pb.TagNumber(10)
  $core.String get trustTier => $_getSZ(9);
  @$pb.TagNumber(10)
  set trustTier($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasTrustTier() => $_has(9);
  @$pb.TagNumber(10)
  void clearTrustTier() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get verificationBadge => $_getSZ(10);
  @$pb.TagNumber(11)
  set verificationBadge($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasVerificationBadge() => $_has(10);
  @$pb.TagNumber(11)
  void clearVerificationBadge() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get latestVersion => $_getSZ(11);
  @$pb.TagNumber(12)
  set latestVersion($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasLatestVersion() => $_has(11);
  @$pb.TagNumber(12)
  void clearLatestVersion() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get iconUrl => $_getSZ(12);
  @$pb.TagNumber(13)
  set iconUrl($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasIconUrl() => $_has(12);
  @$pb.TagNumber(13)
  void clearIconUrl() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get installed => $_getBF(13);
  @$pb.TagNumber(14)
  set installed($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasInstalled() => $_has(13);
  @$pb.TagNumber(14)
  void clearInstalled() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get installedPluginId => $_getSZ(14);
  @$pb.TagNumber(15)
  set installedPluginId($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasInstalledPluginId() => $_has(14);
  @$pb.TagNumber(15)
  void clearInstalledPluginId() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get installedVersion => $_getSZ(15);
  @$pb.TagNumber(16)
  set installedVersion($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasInstalledVersion() => $_has(15);
  @$pb.TagNumber(16)
  void clearInstalledVersion() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.bool get updateAvailable => $_getBF(16);
  @$pb.TagNumber(17)
  set updateAvailable($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(17)
  $core.bool hasUpdateAvailable() => $_has(16);
  @$pb.TagNumber(17)
  void clearUpdateAvailable() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.bool get yanked => $_getBF(17);
  @$pb.TagNumber(18)
  set yanked($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(18)
  $core.bool hasYanked() => $_has(17);
  @$pb.TagNumber(18)
  void clearYanked() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.bool get compatOk => $_getBF(18);
  @$pb.TagNumber(19)
  set compatOk($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasCompatOk() => $_has(18);
  @$pb.TagNumber(19)
  void clearCompatOk() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get compatNote => $_getSZ(19);
  @$pb.TagNumber(20)
  set compatNote($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasCompatNote() => $_has(19);
  @$pb.TagNumber(20)
  void clearCompatNote() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get updatedAt => $_getSZ(20);
  @$pb.TagNumber(21)
  set updatedAt($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasUpdatedAt() => $_has(20);
  @$pb.TagNumber(21)
  void clearUpdatedAt() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.bool get quickInstallable => $_getBF(21);
  @$pb.TagNumber(22)
  set quickInstallable($core.bool value) => $_setBool(21, value);
  @$pb.TagNumber(22)
  $core.bool hasQuickInstallable() => $_has(21);
  @$pb.TagNumber(22)
  void clearQuickInstallable() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.String get providesSummary => $_getSZ(22);
  @$pb.TagNumber(23)
  set providesSummary($core.String value) => $_setString(22, value);
  @$pb.TagNumber(23)
  $core.bool hasProvidesSummary() => $_has(22);
  @$pb.TagNumber(23)
  void clearProvidesSummary() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.String get ecosystem => $_getSZ(23);
  @$pb.TagNumber(24)
  set ecosystem($core.String value) => $_setString(23, value);
  @$pb.TagNumber(24)
  $core.bool hasEcosystem() => $_has(23);
  @$pb.TagNumber(24)
  void clearEcosystem() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.String get marketplaceName => $_getSZ(24);
  @$pb.TagNumber(25)
  set marketplaceName($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasMarketplaceName() => $_has(24);
  @$pb.TagNumber(25)
  void clearMarketplaceName() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.int get skillCount => $_getIZ(25);
  @$pb.TagNumber(26)
  set skillCount($core.int value) => $_setUnsignedInt32(25, value);
  @$pb.TagNumber(26)
  $core.bool hasSkillCount() => $_has(25);
  @$pb.TagNumber(26)
  void clearSkillCount() => $_clearField(26);

  @$pb.TagNumber(27)
  $core.int get mcpCount => $_getIZ(26);
  @$pb.TagNumber(27)
  set mcpCount($core.int value) => $_setUnsignedInt32(26, value);
  @$pb.TagNumber(27)
  $core.bool hasMcpCount() => $_has(26);
  @$pb.TagNumber(27)
  void clearMcpCount() => $_clearField(27);

  @$pb.TagNumber(28)
  $core.int get commandCount => $_getIZ(27);
  @$pb.TagNumber(28)
  set commandCount($core.int value) => $_setUnsignedInt32(27, value);
  @$pb.TagNumber(28)
  $core.bool hasCommandCount() => $_has(27);
  @$pb.TagNumber(28)
  void clearCommandCount() => $_clearField(28);

  @$pb.TagNumber(29)
  $core.int get agentCount => $_getIZ(28);
  @$pb.TagNumber(29)
  set agentCount($core.int value) => $_setUnsignedInt32(28, value);
  @$pb.TagNumber(29)
  $core.bool hasAgentCount() => $_has(28);
  @$pb.TagNumber(29)
  void clearAgentCount() => $_clearField(29);

  @$pb.TagNumber(30)
  $core.int get hookCount => $_getIZ(29);
  @$pb.TagNumber(30)
  set hookCount($core.int value) => $_setUnsignedInt32(29, value);
  @$pb.TagNumber(30)
  $core.bool hasHookCount() => $_has(29);
  @$pb.TagNumber(30)
  void clearHookCount() => $_clearField(30);
}

class MarketArtifactSpec extends $pb.GeneratedMessage {
  factory MarketArtifactSpec({
    $core.String? target,
    $core.String? format,
    $core.String? url,
    $core.String? sha256,
    $fixnum.Int64? sizeBytes,
    $core.String? mirrorUrl,
  }) {
    final result = MarketArtifactSpec._();
    if (target != null) result.target = target;
    if (format != null) result.format = format;
    if (url != null) result.url = url;
    if (sha256 != null) result.sha256 = sha256;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    if (mirrorUrl != null) result.mirrorUrl = mirrorUrl;
    return result;
  }

  MarketArtifactSpec._();

  factory MarketArtifactSpec.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketArtifactSpec()..mergeFromBuffer(data, registry);
  factory MarketArtifactSpec.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketArtifactSpec()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketArtifactSpec',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketArtifactSpec.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'target')
    ..aOS(2, _omitFieldNames ? '' : 'format')
    ..aOS(3, _omitFieldNames ? '' : 'url')
    ..aOS(4, _omitFieldNames ? '' : 'sha256')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'sizeBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(6, _omitFieldNames ? '' : 'mirrorUrl')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketArtifactSpec clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketArtifactSpec copyWith(void Function(MarketArtifactSpec) updates) =>
      super.copyWith((message) => updates(message as MarketArtifactSpec))
          as MarketArtifactSpec;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarketArtifactSpec() / MarketArtifactSpec.new instead')
  static MarketArtifactSpec create() => MarketArtifactSpec._();
  static $pb.GeneratedMessage $_createMessage() => MarketArtifactSpec._();
  @$core.override
  MarketArtifactSpec createEmptyInstance() => MarketArtifactSpec._();
  @$core.pragma('dart2js:noInline')
  static MarketArtifactSpec getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarketArtifactSpec>(
          MarketArtifactSpec.$_createMessage);
  static MarketArtifactSpec? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get target => $_getSZ(0);
  @$pb.TagNumber(1)
  set target($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTarget() => $_has(0);
  @$pb.TagNumber(1)
  void clearTarget() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get format => $_getSZ(1);
  @$pb.TagNumber(2)
  set format($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFormat() => $_has(1);
  @$pb.TagNumber(2)
  void clearFormat() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get url => $_getSZ(2);
  @$pb.TagNumber(3)
  set url($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrl() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sha256 => $_getSZ(3);
  @$pb.TagNumber(4)
  set sha256($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSha256() => $_has(3);
  @$pb.TagNumber(4)
  void clearSha256() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get sizeBytes => $_getI64(4);
  @$pb.TagNumber(5)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSizeBytes() => $_has(4);
  @$pb.TagNumber(5)
  void clearSizeBytes() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get mirrorUrl => $_getSZ(5);
  @$pb.TagNumber(6)
  set mirrorUrl($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMirrorUrl() => $_has(5);
  @$pb.TagNumber(6)
  void clearMirrorUrl() => $_clearField(6);
}

class MarketVersionSpec extends $pb.GeneratedMessage {
  factory MarketVersionSpec({
    $core.String? version,
    $core.String? publishedAt,
    $core.String? releaseNotes,
    $core.String? status,
    $core.String? minDaemonVersion,
    $core.int? minPluginProtocol,
    $core.Iterable<MarketArtifactSpec>? artifacts,
  }) {
    final result = MarketVersionSpec._();
    if (version != null) result.version = version;
    if (publishedAt != null) result.publishedAt = publishedAt;
    if (releaseNotes != null) result.releaseNotes = releaseNotes;
    if (status != null) result.status = status;
    if (minDaemonVersion != null) result.minDaemonVersion = minDaemonVersion;
    if (minPluginProtocol != null) result.minPluginProtocol = minPluginProtocol;
    if (artifacts != null) result.artifacts.addAll(artifacts);
    return result;
  }

  MarketVersionSpec._();

  factory MarketVersionSpec.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketVersionSpec()..mergeFromBuffer(data, registry);
  factory MarketVersionSpec.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketVersionSpec()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketVersionSpec',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketVersionSpec.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOS(2, _omitFieldNames ? '' : 'publishedAt')
    ..aOS(3, _omitFieldNames ? '' : 'releaseNotes')
    ..aOS(4, _omitFieldNames ? '' : 'status')
    ..aOS(5, _omitFieldNames ? '' : 'minDaemonVersion')
    ..aI(6, _omitFieldNames ? '' : 'minPluginProtocol',
        fieldType: $pb.PbFieldType.OU3)
    ..pPM<MarketArtifactSpec>(7, _omitFieldNames ? '' : 'artifacts',
        subBuilder: MarketArtifactSpec.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketVersionSpec clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketVersionSpec copyWith(void Function(MarketVersionSpec) updates) =>
      super.copyWith((message) => updates(message as MarketVersionSpec))
          as MarketVersionSpec;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarketVersionSpec() / MarketVersionSpec.new instead')
  static MarketVersionSpec create() => MarketVersionSpec._();
  static $pb.GeneratedMessage $_createMessage() => MarketVersionSpec._();
  @$core.override
  MarketVersionSpec createEmptyInstance() => MarketVersionSpec._();
  @$core.pragma('dart2js:noInline')
  static MarketVersionSpec getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarketVersionSpec>(
          MarketVersionSpec.$_createMessage);
  static MarketVersionSpec? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get version => $_getSZ(0);
  @$pb.TagNumber(1)
  set version($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get publishedAt => $_getSZ(1);
  @$pb.TagNumber(2)
  set publishedAt($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPublishedAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearPublishedAt() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get releaseNotes => $_getSZ(2);
  @$pb.TagNumber(3)
  set releaseNotes($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReleaseNotes() => $_has(2);
  @$pb.TagNumber(3)
  void clearReleaseNotes() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get status => $_getSZ(3);
  @$pb.TagNumber(4)
  set status($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get minDaemonVersion => $_getSZ(4);
  @$pb.TagNumber(5)
  set minDaemonVersion($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMinDaemonVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearMinDaemonVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get minPluginProtocol => $_getIZ(5);
  @$pb.TagNumber(6)
  set minPluginProtocol($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMinPluginProtocol() => $_has(5);
  @$pb.TagNumber(6)
  void clearMinPluginProtocol() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<MarketArtifactSpec> get artifacts => $_getList(6);
}

class MarketListingDetail extends $pb.GeneratedMessage {
  factory MarketListingDetail({
    MarketListingSummary? summary,
    $core.String? overviewMarkdown,
    $core.String? license,
    $core.String? homepage,
    $core.String? repository,
    $core.Iterable<$core.String>? abilitiesProvides,
    $core.Iterable<$core.String>? abilitiesUses,
    $core.Iterable<$core.String>? permissions,
    $core.Iterable<MarketVersionSpec>? versions,
    $core.Iterable<ExternalMcpServerPreview>? mcpServers,
    $core.Iterable<ImportEnvRequirement>? envRequirements,
    $core.String? advisorySeverity,
    $core.String? advisoryReason,
    $core.Iterable<PluginBundleComponent>? bundleComponents,
    $core.String? ecosystem,
    $core.String? marketplaceName,
  }) {
    final result = MarketListingDetail._();
    if (summary != null) result.summary = summary;
    if (overviewMarkdown != null) result.overviewMarkdown = overviewMarkdown;
    if (license != null) result.license = license;
    if (homepage != null) result.homepage = homepage;
    if (repository != null) result.repository = repository;
    if (abilitiesProvides != null)
      result.abilitiesProvides.addAll(abilitiesProvides);
    if (abilitiesUses != null) result.abilitiesUses.addAll(abilitiesUses);
    if (permissions != null) result.permissions.addAll(permissions);
    if (versions != null) result.versions.addAll(versions);
    if (mcpServers != null) result.mcpServers.addAll(mcpServers);
    if (envRequirements != null) result.envRequirements.addAll(envRequirements);
    if (advisorySeverity != null) result.advisorySeverity = advisorySeverity;
    if (advisoryReason != null) result.advisoryReason = advisoryReason;
    if (bundleComponents != null)
      result.bundleComponents.addAll(bundleComponents);
    if (ecosystem != null) result.ecosystem = ecosystem;
    if (marketplaceName != null) result.marketplaceName = marketplaceName;
    return result;
  }

  MarketListingDetail._();

  factory MarketListingDetail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketListingDetail()..mergeFromBuffer(data, registry);
  factory MarketListingDetail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketListingDetail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketListingDetail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketListingDetail.$_createMessage)
    ..aOM<MarketListingSummary>(1, _omitFieldNames ? '' : 'summary',
        subBuilder: MarketListingSummary.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'overviewMarkdown')
    ..aOS(3, _omitFieldNames ? '' : 'license')
    ..aOS(4, _omitFieldNames ? '' : 'homepage')
    ..aOS(5, _omitFieldNames ? '' : 'repository')
    ..pPS(6, _omitFieldNames ? '' : 'abilitiesProvides')
    ..pPS(7, _omitFieldNames ? '' : 'abilitiesUses')
    ..pPS(8, _omitFieldNames ? '' : 'permissions')
    ..pPM<MarketVersionSpec>(9, _omitFieldNames ? '' : 'versions',
        subBuilder: MarketVersionSpec.$_createMessage)
    ..pPM<ExternalMcpServerPreview>(10, _omitFieldNames ? '' : 'mcpServers',
        subBuilder: ExternalMcpServerPreview.$_createMessage)
    ..pPM<ImportEnvRequirement>(11, _omitFieldNames ? '' : 'envRequirements',
        subBuilder: ImportEnvRequirement.$_createMessage)
    ..aOS(12, _omitFieldNames ? '' : 'advisorySeverity')
    ..aOS(13, _omitFieldNames ? '' : 'advisoryReason')
    ..pPM<PluginBundleComponent>(14, _omitFieldNames ? '' : 'bundleComponents',
        subBuilder: PluginBundleComponent.$_createMessage)
    ..aOS(15, _omitFieldNames ? '' : 'ecosystem')
    ..aOS(16, _omitFieldNames ? '' : 'marketplaceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketListingDetail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketListingDetail copyWith(void Function(MarketListingDetail) updates) =>
      super.copyWith((message) => updates(message as MarketListingDetail))
          as MarketListingDetail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use MarketListingDetail() / MarketListingDetail.new instead')
  static MarketListingDetail create() => MarketListingDetail._();
  static $pb.GeneratedMessage $_createMessage() => MarketListingDetail._();
  @$core.override
  MarketListingDetail createEmptyInstance() => MarketListingDetail._();
  @$core.pragma('dart2js:noInline')
  static MarketListingDetail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarketListingDetail>(
          MarketListingDetail.$_createMessage);
  static MarketListingDetail? _defaultInstance;

  @$pb.TagNumber(1)
  MarketListingSummary get summary => $_getN(0);
  @$pb.TagNumber(1)
  set summary(MarketListingSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSummary() => $_has(0);
  @$pb.TagNumber(1)
  void clearSummary() => $_clearField(1);
  @$pb.TagNumber(1)
  MarketListingSummary ensureSummary() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get overviewMarkdown => $_getSZ(1);
  @$pb.TagNumber(2)
  set overviewMarkdown($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOverviewMarkdown() => $_has(1);
  @$pb.TagNumber(2)
  void clearOverviewMarkdown() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get license => $_getSZ(2);
  @$pb.TagNumber(3)
  set license($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLicense() => $_has(2);
  @$pb.TagNumber(3)
  void clearLicense() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get homepage => $_getSZ(3);
  @$pb.TagNumber(4)
  set homepage($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHomepage() => $_has(3);
  @$pb.TagNumber(4)
  void clearHomepage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get repository => $_getSZ(4);
  @$pb.TagNumber(5)
  set repository($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRepository() => $_has(4);
  @$pb.TagNumber(5)
  void clearRepository() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get abilitiesProvides => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get abilitiesUses => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get permissions => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<MarketVersionSpec> get versions => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<ExternalMcpServerPreview> get mcpServers => $_getList(9);

  @$pb.TagNumber(11)
  $pb.PbList<ImportEnvRequirement> get envRequirements => $_getList(10);

  @$pb.TagNumber(12)
  $core.String get advisorySeverity => $_getSZ(11);
  @$pb.TagNumber(12)
  set advisorySeverity($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasAdvisorySeverity() => $_has(11);
  @$pb.TagNumber(12)
  void clearAdvisorySeverity() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get advisoryReason => $_getSZ(12);
  @$pb.TagNumber(13)
  set advisoryReason($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasAdvisoryReason() => $_has(12);
  @$pb.TagNumber(13)
  void clearAdvisoryReason() => $_clearField(13);

  @$pb.TagNumber(14)
  $pb.PbList<PluginBundleComponent> get bundleComponents => $_getList(13);

  @$pb.TagNumber(15)
  $core.String get ecosystem => $_getSZ(14);
  @$pb.TagNumber(15)
  set ecosystem($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasEcosystem() => $_has(14);
  @$pb.TagNumber(15)
  void clearEcosystem() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get marketplaceName => $_getSZ(15);
  @$pb.TagNumber(16)
  set marketplaceName($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasMarketplaceName() => $_has(15);
  @$pb.TagNumber(16)
  void clearMarketplaceName() => $_clearField(16);
}

class SearchMarketRequest extends $pb.GeneratedMessage {
  factory SearchMarketRequest({
    $core.String? sourceId,
    $core.String? section,
    $core.String? kind,
    $core.String? trustTier,
    $core.String? verificationBadge,
    $core.String? category,
    $core.String? query,
    $core.String? sort,
    $core.String? cursor,
    $core.int? limit,
  }) {
    final result = SearchMarketRequest._();
    if (sourceId != null) result.sourceId = sourceId;
    if (section != null) result.section = section;
    if (kind != null) result.kind = kind;
    if (trustTier != null) result.trustTier = trustTier;
    if (verificationBadge != null) result.verificationBadge = verificationBadge;
    if (category != null) result.category = category;
    if (query != null) result.query = query;
    if (sort != null) result.sort = sort;
    if (cursor != null) result.cursor = cursor;
    if (limit != null) result.limit = limit;
    return result;
  }

  SearchMarketRequest._();

  factory SearchMarketRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchMarketRequest()..mergeFromBuffer(data, registry);
  factory SearchMarketRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchMarketRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SearchMarketRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SearchMarketRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceId')
    ..aOS(2, _omitFieldNames ? '' : 'section')
    ..aOS(3, _omitFieldNames ? '' : 'kind')
    ..aOS(4, _omitFieldNames ? '' : 'trustTier')
    ..aOS(5, _omitFieldNames ? '' : 'verificationBadge')
    ..aOS(6, _omitFieldNames ? '' : 'category')
    ..aOS(7, _omitFieldNames ? '' : 'query')
    ..aOS(8, _omitFieldNames ? '' : 'sort')
    ..aOS(9, _omitFieldNames ? '' : 'cursor')
    ..aI(10, _omitFieldNames ? '' : 'limit', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchMarketRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchMarketRequest copyWith(void Function(SearchMarketRequest) updates) =>
      super.copyWith((message) => updates(message as SearchMarketRequest))
          as SearchMarketRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SearchMarketRequest() / SearchMarketRequest.new instead')
  static SearchMarketRequest create() => SearchMarketRequest._();
  static $pb.GeneratedMessage $_createMessage() => SearchMarketRequest._();
  @$core.override
  SearchMarketRequest createEmptyInstance() => SearchMarketRequest._();
  @$core.pragma('dart2js:noInline')
  static SearchMarketRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SearchMarketRequest>(
          SearchMarketRequest.$_createMessage);
  static SearchMarketRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get section => $_getSZ(1);
  @$pb.TagNumber(2)
  set section($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSection() => $_has(1);
  @$pb.TagNumber(2)
  void clearSection() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get kind => $_getSZ(2);
  @$pb.TagNumber(3)
  set kind($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get trustTier => $_getSZ(3);
  @$pb.TagNumber(4)
  set trustTier($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTrustTier() => $_has(3);
  @$pb.TagNumber(4)
  void clearTrustTier() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get verificationBadge => $_getSZ(4);
  @$pb.TagNumber(5)
  set verificationBadge($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasVerificationBadge() => $_has(4);
  @$pb.TagNumber(5)
  void clearVerificationBadge() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get category => $_getSZ(5);
  @$pb.TagNumber(6)
  set category($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCategory() => $_has(5);
  @$pb.TagNumber(6)
  void clearCategory() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get query => $_getSZ(6);
  @$pb.TagNumber(7)
  set query($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasQuery() => $_has(6);
  @$pb.TagNumber(7)
  void clearQuery() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get sort => $_getSZ(7);
  @$pb.TagNumber(8)
  set sort($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSort() => $_has(7);
  @$pb.TagNumber(8)
  void clearSort() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get cursor => $_getSZ(8);
  @$pb.TagNumber(9)
  set cursor($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCursor() => $_has(8);
  @$pb.TagNumber(9)
  void clearCursor() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get limit => $_getIZ(9);
  @$pb.TagNumber(10)
  set limit($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasLimit() => $_has(9);
  @$pb.TagNumber(10)
  void clearLimit() => $_clearField(10);
}

class SearchMarketResponse extends $pb.GeneratedMessage {
  factory SearchMarketResponse({
    $core.Iterable<MarketListingSummary>? items,
    $core.String? nextCursor,
    $core.int? totalEstimate,
    $core.Iterable<$core.String>? warnings,
  }) {
    final result = SearchMarketResponse._();
    if (items != null) result.items.addAll(items);
    if (nextCursor != null) result.nextCursor = nextCursor;
    if (totalEstimate != null) result.totalEstimate = totalEstimate;
    if (warnings != null) result.warnings.addAll(warnings);
    return result;
  }

  SearchMarketResponse._();

  factory SearchMarketResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchMarketResponse()..mergeFromBuffer(data, registry);
  factory SearchMarketResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchMarketResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SearchMarketResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SearchMarketResponse.$_createMessage)
    ..pPM<MarketListingSummary>(1, _omitFieldNames ? '' : 'items',
        subBuilder: MarketListingSummary.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextCursor')
    ..aI(3, _omitFieldNames ? '' : 'totalEstimate',
        fieldType: $pb.PbFieldType.OU3)
    ..pPS(4, _omitFieldNames ? '' : 'warnings')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchMarketResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchMarketResponse copyWith(void Function(SearchMarketResponse) updates) =>
      super.copyWith((message) => updates(message as SearchMarketResponse))
          as SearchMarketResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SearchMarketResponse() / SearchMarketResponse.new instead')
  static SearchMarketResponse create() => SearchMarketResponse._();
  static $pb.GeneratedMessage $_createMessage() => SearchMarketResponse._();
  @$core.override
  SearchMarketResponse createEmptyInstance() => SearchMarketResponse._();
  @$core.pragma('dart2js:noInline')
  static SearchMarketResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SearchMarketResponse>(
          SearchMarketResponse.$_createMessage);
  static SearchMarketResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<MarketListingSummary> get items => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextCursor => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextCursor($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextCursor() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get totalEstimate => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalEstimate($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalEstimate() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalEstimate() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get warnings => $_getList(3);
}

class GetMarketItemRequest extends $pb.GeneratedMessage {
  factory GetMarketItemRequest({
    $core.String? sourceId,
    $core.String? listingId,
  }) {
    final result = GetMarketItemRequest._();
    if (sourceId != null) result.sourceId = sourceId;
    if (listingId != null) result.listingId = listingId;
    return result;
  }

  GetMarketItemRequest._();

  factory GetMarketItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMarketItemRequest()..mergeFromBuffer(data, registry);
  factory GetMarketItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMarketItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMarketItemRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetMarketItemRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceId')
    ..aOS(2, _omitFieldNames ? '' : 'listingId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMarketItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMarketItemRequest copyWith(void Function(GetMarketItemRequest) updates) =>
      super.copyWith((message) => updates(message as GetMarketItemRequest))
          as GetMarketItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetMarketItemRequest() / GetMarketItemRequest.new instead')
  static GetMarketItemRequest create() => GetMarketItemRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetMarketItemRequest._();
  @$core.override
  GetMarketItemRequest createEmptyInstance() => GetMarketItemRequest._();
  @$core.pragma('dart2js:noInline')
  static GetMarketItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMarketItemRequest>(
          GetMarketItemRequest.$_createMessage);
  static GetMarketItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get listingId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listingId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasListingId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListingId() => $_clearField(2);
}

class GetMarketItemResponse extends $pb.GeneratedMessage {
  factory GetMarketItemResponse({
    MarketListingDetail? item,
  }) {
    final result = GetMarketItemResponse._();
    if (item != null) result.item = item;
    return result;
  }

  GetMarketItemResponse._();

  factory GetMarketItemResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMarketItemResponse()..mergeFromBuffer(data, registry);
  factory GetMarketItemResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMarketItemResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMarketItemResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetMarketItemResponse.$_createMessage)
    ..aOM<MarketListingDetail>(1, _omitFieldNames ? '' : 'item',
        subBuilder: MarketListingDetail.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMarketItemResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMarketItemResponse copyWith(
          void Function(GetMarketItemResponse) updates) =>
      super.copyWith((message) => updates(message as GetMarketItemResponse))
          as GetMarketItemResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetMarketItemResponse() / GetMarketItemResponse.new instead')
  static GetMarketItemResponse create() => GetMarketItemResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetMarketItemResponse._();
  @$core.override
  GetMarketItemResponse createEmptyInstance() => GetMarketItemResponse._();
  @$core.pragma('dart2js:noInline')
  static GetMarketItemResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMarketItemResponse>(
          GetMarketItemResponse.$_createMessage);
  static GetMarketItemResponse? _defaultInstance;

  @$pb.TagNumber(1)
  MarketListingDetail get item => $_getN(0);
  @$pb.TagNumber(1)
  set item(MarketListingDetail value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasItem() => $_has(0);
  @$pb.TagNumber(1)
  void clearItem() => $_clearField(1);
  @$pb.TagNumber(1)
  MarketListingDetail ensureItem() => $_ensure(0);
}

class MarketInspection extends $pb.GeneratedMessage {
  factory MarketInspection({
    $core.String? sourceId,
    $core.String? listingId,
    $core.String? suggestedPluginId,
    $core.String? displayName,
    $core.String? section,
    $core.String? kind,
    $core.String? version,
    $core.String? trustTier,
    $core.String? verificationBadge,
    MarketArtifactSpec? selectedArtifact,
    $core.Iterable<$core.String>? permissions,
    $core.Iterable<$core.String>? abilitiesProvides,
    $core.Iterable<ImportEnvRequirement>? envRequirements,
    $core.Iterable<ExternalMcpServerPreview>? mcpServers,
    $core.bool? requiresExecutionApproval,
    $core.Iterable<$core.String>? compatWarnings,
    $core.bool? idConflict,
    $core.String? existingPluginId,
    $core.Iterable<PluginBundleComponent>? bundleComponents,
    $core.String? ecosystem,
  }) {
    final result = MarketInspection._();
    if (sourceId != null) result.sourceId = sourceId;
    if (listingId != null) result.listingId = listingId;
    if (suggestedPluginId != null) result.suggestedPluginId = suggestedPluginId;
    if (displayName != null) result.displayName = displayName;
    if (section != null) result.section = section;
    if (kind != null) result.kind = kind;
    if (version != null) result.version = version;
    if (trustTier != null) result.trustTier = trustTier;
    if (verificationBadge != null) result.verificationBadge = verificationBadge;
    if (selectedArtifact != null) result.selectedArtifact = selectedArtifact;
    if (permissions != null) result.permissions.addAll(permissions);
    if (abilitiesProvides != null)
      result.abilitiesProvides.addAll(abilitiesProvides);
    if (envRequirements != null) result.envRequirements.addAll(envRequirements);
    if (mcpServers != null) result.mcpServers.addAll(mcpServers);
    if (requiresExecutionApproval != null)
      result.requiresExecutionApproval = requiresExecutionApproval;
    if (compatWarnings != null) result.compatWarnings.addAll(compatWarnings);
    if (idConflict != null) result.idConflict = idConflict;
    if (existingPluginId != null) result.existingPluginId = existingPluginId;
    if (bundleComponents != null)
      result.bundleComponents.addAll(bundleComponents);
    if (ecosystem != null) result.ecosystem = ecosystem;
    return result;
  }

  MarketInspection._();

  factory MarketInspection.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketInspection()..mergeFromBuffer(data, registry);
  factory MarketInspection.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketInspection()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketInspection',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketInspection.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceId')
    ..aOS(2, _omitFieldNames ? '' : 'listingId')
    ..aOS(3, _omitFieldNames ? '' : 'suggestedPluginId')
    ..aOS(4, _omitFieldNames ? '' : 'displayName')
    ..aOS(5, _omitFieldNames ? '' : 'section')
    ..aOS(6, _omitFieldNames ? '' : 'kind')
    ..aOS(7, _omitFieldNames ? '' : 'version')
    ..aOS(8, _omitFieldNames ? '' : 'trustTier')
    ..aOS(9, _omitFieldNames ? '' : 'verificationBadge')
    ..aOM<MarketArtifactSpec>(10, _omitFieldNames ? '' : 'selectedArtifact',
        subBuilder: MarketArtifactSpec.$_createMessage)
    ..pPS(11, _omitFieldNames ? '' : 'permissions')
    ..pPS(12, _omitFieldNames ? '' : 'abilitiesProvides')
    ..pPM<ImportEnvRequirement>(13, _omitFieldNames ? '' : 'envRequirements',
        subBuilder: ImportEnvRequirement.$_createMessage)
    ..pPM<ExternalMcpServerPreview>(14, _omitFieldNames ? '' : 'mcpServers',
        subBuilder: ExternalMcpServerPreview.$_createMessage)
    ..aOB(15, _omitFieldNames ? '' : 'requiresExecutionApproval')
    ..pPS(16, _omitFieldNames ? '' : 'compatWarnings')
    ..aOB(17, _omitFieldNames ? '' : 'idConflict')
    ..aOS(18, _omitFieldNames ? '' : 'existingPluginId')
    ..pPM<PluginBundleComponent>(19, _omitFieldNames ? '' : 'bundleComponents',
        subBuilder: PluginBundleComponent.$_createMessage)
    ..aOS(20, _omitFieldNames ? '' : 'ecosystem')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketInspection clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketInspection copyWith(void Function(MarketInspection) updates) =>
      super.copyWith((message) => updates(message as MarketInspection))
          as MarketInspection;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarketInspection() / MarketInspection.new instead')
  static MarketInspection create() => MarketInspection._();
  static $pb.GeneratedMessage $_createMessage() => MarketInspection._();
  @$core.override
  MarketInspection createEmptyInstance() => MarketInspection._();
  @$core.pragma('dart2js:noInline')
  static MarketInspection getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarketInspection>(
          MarketInspection.$_createMessage);
  static MarketInspection? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get listingId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listingId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasListingId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListingId() => $_clearField(2);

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
  $core.String get section => $_getSZ(4);
  @$pb.TagNumber(5)
  set section($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSection() => $_has(4);
  @$pb.TagNumber(5)
  void clearSection() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get kind => $_getSZ(5);
  @$pb.TagNumber(6)
  set kind($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasKind() => $_has(5);
  @$pb.TagNumber(6)
  void clearKind() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get version => $_getSZ(6);
  @$pb.TagNumber(7)
  set version($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasVersion() => $_has(6);
  @$pb.TagNumber(7)
  void clearVersion() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get trustTier => $_getSZ(7);
  @$pb.TagNumber(8)
  set trustTier($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTrustTier() => $_has(7);
  @$pb.TagNumber(8)
  void clearTrustTier() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get verificationBadge => $_getSZ(8);
  @$pb.TagNumber(9)
  set verificationBadge($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasVerificationBadge() => $_has(8);
  @$pb.TagNumber(9)
  void clearVerificationBadge() => $_clearField(9);

  @$pb.TagNumber(10)
  MarketArtifactSpec get selectedArtifact => $_getN(9);
  @$pb.TagNumber(10)
  set selectedArtifact(MarketArtifactSpec value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasSelectedArtifact() => $_has(9);
  @$pb.TagNumber(10)
  void clearSelectedArtifact() => $_clearField(10);
  @$pb.TagNumber(10)
  MarketArtifactSpec ensureSelectedArtifact() => $_ensure(9);

  @$pb.TagNumber(11)
  $pb.PbList<$core.String> get permissions => $_getList(10);

  @$pb.TagNumber(12)
  $pb.PbList<$core.String> get abilitiesProvides => $_getList(11);

  @$pb.TagNumber(13)
  $pb.PbList<ImportEnvRequirement> get envRequirements => $_getList(12);

  @$pb.TagNumber(14)
  $pb.PbList<ExternalMcpServerPreview> get mcpServers => $_getList(13);

  @$pb.TagNumber(15)
  $core.bool get requiresExecutionApproval => $_getBF(14);
  @$pb.TagNumber(15)
  set requiresExecutionApproval($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasRequiresExecutionApproval() => $_has(14);
  @$pb.TagNumber(15)
  void clearRequiresExecutionApproval() => $_clearField(15);

  @$pb.TagNumber(16)
  $pb.PbList<$core.String> get compatWarnings => $_getList(15);

  @$pb.TagNumber(17)
  $core.bool get idConflict => $_getBF(16);
  @$pb.TagNumber(17)
  set idConflict($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(17)
  $core.bool hasIdConflict() => $_has(16);
  @$pb.TagNumber(17)
  void clearIdConflict() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get existingPluginId => $_getSZ(17);
  @$pb.TagNumber(18)
  set existingPluginId($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasExistingPluginId() => $_has(17);
  @$pb.TagNumber(18)
  void clearExistingPluginId() => $_clearField(18);

  @$pb.TagNumber(19)
  $pb.PbList<PluginBundleComponent> get bundleComponents => $_getList(18);

  @$pb.TagNumber(20)
  $core.String get ecosystem => $_getSZ(19);
  @$pb.TagNumber(20)
  set ecosystem($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasEcosystem() => $_has(19);
  @$pb.TagNumber(20)
  void clearEcosystem() => $_clearField(20);
}

class InspectMarketItemRequest extends $pb.GeneratedMessage {
  factory InspectMarketItemRequest({
    $core.String? sourceId,
    $core.String? listingId,
    $core.String? version,
  }) {
    final result = InspectMarketItemRequest._();
    if (sourceId != null) result.sourceId = sourceId;
    if (listingId != null) result.listingId = listingId;
    if (version != null) result.version = version;
    return result;
  }

  InspectMarketItemRequest._();

  factory InspectMarketItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectMarketItemRequest()..mergeFromBuffer(data, registry);
  factory InspectMarketItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectMarketItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InspectMarketItemRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InspectMarketItemRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceId')
    ..aOS(2, _omitFieldNames ? '' : 'listingId')
    ..aOS(3, _omitFieldNames ? '' : 'version')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectMarketItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectMarketItemRequest copyWith(
          void Function(InspectMarketItemRequest) updates) =>
      super.copyWith((message) => updates(message as InspectMarketItemRequest))
          as InspectMarketItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InspectMarketItemRequest() / InspectMarketItemRequest.new instead')
  static InspectMarketItemRequest create() => InspectMarketItemRequest._();
  static $pb.GeneratedMessage $_createMessage() => InspectMarketItemRequest._();
  @$core.override
  InspectMarketItemRequest createEmptyInstance() =>
      InspectMarketItemRequest._();
  @$core.pragma('dart2js:noInline')
  static InspectMarketItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InspectMarketItemRequest>(
          InspectMarketItemRequest.$_createMessage);
  static InspectMarketItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get listingId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listingId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasListingId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListingId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get version => $_getSZ(2);
  @$pb.TagNumber(3)
  set version($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => $_clearField(3);
}

class InspectMarketItemResponse extends $pb.GeneratedMessage {
  factory InspectMarketItemResponse({
    MarketInspection? inspection,
  }) {
    final result = InspectMarketItemResponse._();
    if (inspection != null) result.inspection = inspection;
    return result;
  }

  InspectMarketItemResponse._();

  factory InspectMarketItemResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectMarketItemResponse()..mergeFromBuffer(data, registry);
  factory InspectMarketItemResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InspectMarketItemResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InspectMarketItemResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InspectMarketItemResponse.$_createMessage)
    ..aOM<MarketInspection>(1, _omitFieldNames ? '' : 'inspection',
        subBuilder: MarketInspection.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectMarketItemResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectMarketItemResponse copyWith(
          void Function(InspectMarketItemResponse) updates) =>
      super.copyWith((message) => updates(message as InspectMarketItemResponse))
          as InspectMarketItemResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InspectMarketItemResponse() / InspectMarketItemResponse.new instead')
  static InspectMarketItemResponse create() => InspectMarketItemResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      InspectMarketItemResponse._();
  @$core.override
  InspectMarketItemResponse createEmptyInstance() =>
      InspectMarketItemResponse._();
  @$core.pragma('dart2js:noInline')
  static InspectMarketItemResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InspectMarketItemResponse>(
          InspectMarketItemResponse.$_createMessage);
  static InspectMarketItemResponse? _defaultInstance;

  @$pb.TagNumber(1)
  MarketInspection get inspection => $_getN(0);
  @$pb.TagNumber(1)
  set inspection(MarketInspection value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInspection() => $_has(0);
  @$pb.TagNumber(1)
  void clearInspection() => $_clearField(1);
  @$pb.TagNumber(1)
  MarketInspection ensureInspection() => $_ensure(0);
}

class InstallMarketItemRequest extends $pb.GeneratedMessage {
  factory InstallMarketItemRequest({
    $core.String? sourceId,
    $core.String? listingId,
    $core.String? version,
    $core.String? pluginId,
    $core.String? expectedSha256,
    $core.Iterable<$core.String>? approvedPermissions,
    $core.bool? approveExecution,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? envValues,
    $core.bool? overwriteExisting,
  }) {
    final result = InstallMarketItemRequest._();
    if (sourceId != null) result.sourceId = sourceId;
    if (listingId != null) result.listingId = listingId;
    if (version != null) result.version = version;
    if (pluginId != null) result.pluginId = pluginId;
    if (expectedSha256 != null) result.expectedSha256 = expectedSha256;
    if (approvedPermissions != null)
      result.approvedPermissions.addAll(approvedPermissions);
    if (approveExecution != null) result.approveExecution = approveExecution;
    if (envValues != null) result.envValues.addEntries(envValues);
    if (overwriteExisting != null) result.overwriteExisting = overwriteExisting;
    return result;
  }

  InstallMarketItemRequest._();

  factory InstallMarketItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallMarketItemRequest()..mergeFromBuffer(data, registry);
  factory InstallMarketItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallMarketItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InstallMarketItemRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InstallMarketItemRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceId')
    ..aOS(2, _omitFieldNames ? '' : 'listingId')
    ..aOS(3, _omitFieldNames ? '' : 'version')
    ..aOS(4, _omitFieldNames ? '' : 'pluginId')
    ..aOS(5, _omitFieldNames ? '' : 'expectedSha256')
    ..pPS(6, _omitFieldNames ? '' : 'approvedPermissions')
    ..aOB(7, _omitFieldNames ? '' : 'approveExecution')
    ..m<$core.String, $core.String>(8, _omitFieldNames ? '' : 'envValues',
        entryClassName: 'InstallMarketItemRequest.EnvValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOB(9, _omitFieldNames ? '' : 'overwriteExisting')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallMarketItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallMarketItemRequest copyWith(
          void Function(InstallMarketItemRequest) updates) =>
      super.copyWith((message) => updates(message as InstallMarketItemRequest))
          as InstallMarketItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InstallMarketItemRequest() / InstallMarketItemRequest.new instead')
  static InstallMarketItemRequest create() => InstallMarketItemRequest._();
  static $pb.GeneratedMessage $_createMessage() => InstallMarketItemRequest._();
  @$core.override
  InstallMarketItemRequest createEmptyInstance() =>
      InstallMarketItemRequest._();
  @$core.pragma('dart2js:noInline')
  static InstallMarketItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InstallMarketItemRequest>(
          InstallMarketItemRequest.$_createMessage);
  static InstallMarketItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get listingId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listingId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasListingId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListingId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get version => $_getSZ(2);
  @$pb.TagNumber(3)
  set version($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pluginId => $_getSZ(3);
  @$pb.TagNumber(4)
  set pluginId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPluginId() => $_has(3);
  @$pb.TagNumber(4)
  void clearPluginId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get expectedSha256 => $_getSZ(4);
  @$pb.TagNumber(5)
  set expectedSha256($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasExpectedSha256() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpectedSha256() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get approvedPermissions => $_getList(5);

  @$pb.TagNumber(7)
  $core.bool get approveExecution => $_getBF(6);
  @$pb.TagNumber(7)
  set approveExecution($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasApproveExecution() => $_has(6);
  @$pb.TagNumber(7)
  void clearApproveExecution() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbMap<$core.String, $core.String> get envValues => $_getMap(7);

  @$pb.TagNumber(9)
  $core.bool get overwriteExisting => $_getBF(8);
  @$pb.TagNumber(9)
  set overwriteExisting($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasOverwriteExisting() => $_has(8);
  @$pb.TagNumber(9)
  void clearOverwriteExisting() => $_clearField(9);
}

class InstallMarketItemResponse extends $pb.GeneratedMessage {
  factory InstallMarketItemResponse({
    PluginInfo? plugin,
    MarketInspection? inspection,
  }) {
    final result = InstallMarketItemResponse._();
    if (plugin != null) result.plugin = plugin;
    if (inspection != null) result.inspection = inspection;
    return result;
  }

  InstallMarketItemResponse._();

  factory InstallMarketItemResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallMarketItemResponse()..mergeFromBuffer(data, registry);
  factory InstallMarketItemResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstallMarketItemResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InstallMarketItemResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InstallMarketItemResponse.$_createMessage)
    ..aOM<PluginInfo>(1, _omitFieldNames ? '' : 'plugin',
        subBuilder: PluginInfo.$_createMessage)
    ..aOM<MarketInspection>(2, _omitFieldNames ? '' : 'inspection',
        subBuilder: MarketInspection.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallMarketItemResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstallMarketItemResponse copyWith(
          void Function(InstallMarketItemResponse) updates) =>
      super.copyWith((message) => updates(message as InstallMarketItemResponse))
          as InstallMarketItemResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InstallMarketItemResponse() / InstallMarketItemResponse.new instead')
  static InstallMarketItemResponse create() => InstallMarketItemResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      InstallMarketItemResponse._();
  @$core.override
  InstallMarketItemResponse createEmptyInstance() =>
      InstallMarketItemResponse._();
  @$core.pragma('dart2js:noInline')
  static InstallMarketItemResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InstallMarketItemResponse>(
          InstallMarketItemResponse.$_createMessage);
  static InstallMarketItemResponse? _defaultInstance;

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
  MarketInspection get inspection => $_getN(1);
  @$pb.TagNumber(2)
  set inspection(MarketInspection value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInspection() => $_has(1);
  @$pb.TagNumber(2)
  void clearInspection() => $_clearField(2);
  @$pb.TagNumber(2)
  MarketInspection ensureInspection() => $_ensure(1);
}

class MarketUpdateEntry extends $pb.GeneratedMessage {
  factory MarketUpdateEntry({
    $core.String? pluginId,
    $core.String? sourceId,
    $core.String? listingId,
    $core.String? installedVersion,
    $core.String? latestVersion,
    $core.bool? updateAvailable,
    $core.bool? yanked,
    $core.String? advisorySeverity,
    $core.String? advisoryReason,
  }) {
    final result = MarketUpdateEntry._();
    if (pluginId != null) result.pluginId = pluginId;
    if (sourceId != null) result.sourceId = sourceId;
    if (listingId != null) result.listingId = listingId;
    if (installedVersion != null) result.installedVersion = installedVersion;
    if (latestVersion != null) result.latestVersion = latestVersion;
    if (updateAvailable != null) result.updateAvailable = updateAvailable;
    if (yanked != null) result.yanked = yanked;
    if (advisorySeverity != null) result.advisorySeverity = advisorySeverity;
    if (advisoryReason != null) result.advisoryReason = advisoryReason;
    return result;
  }

  MarketUpdateEntry._();

  factory MarketUpdateEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketUpdateEntry()..mergeFromBuffer(data, registry);
  factory MarketUpdateEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketUpdateEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketUpdateEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketUpdateEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'sourceId')
    ..aOS(3, _omitFieldNames ? '' : 'listingId')
    ..aOS(4, _omitFieldNames ? '' : 'installedVersion')
    ..aOS(5, _omitFieldNames ? '' : 'latestVersion')
    ..aOB(6, _omitFieldNames ? '' : 'updateAvailable')
    ..aOB(7, _omitFieldNames ? '' : 'yanked')
    ..aOS(8, _omitFieldNames ? '' : 'advisorySeverity')
    ..aOS(9, _omitFieldNames ? '' : 'advisoryReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketUpdateEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketUpdateEntry copyWith(void Function(MarketUpdateEntry) updates) =>
      super.copyWith((message) => updates(message as MarketUpdateEntry))
          as MarketUpdateEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarketUpdateEntry() / MarketUpdateEntry.new instead')
  static MarketUpdateEntry create() => MarketUpdateEntry._();
  static $pb.GeneratedMessage $_createMessage() => MarketUpdateEntry._();
  @$core.override
  MarketUpdateEntry createEmptyInstance() => MarketUpdateEntry._();
  @$core.pragma('dart2js:noInline')
  static MarketUpdateEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarketUpdateEntry>(
          MarketUpdateEntry.$_createMessage);
  static MarketUpdateEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sourceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set sourceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSourceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSourceId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get listingId => $_getSZ(2);
  @$pb.TagNumber(3)
  set listingId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasListingId() => $_has(2);
  @$pb.TagNumber(3)
  void clearListingId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get installedVersion => $_getSZ(3);
  @$pb.TagNumber(4)
  set installedVersion($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInstalledVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearInstalledVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get latestVersion => $_getSZ(4);
  @$pb.TagNumber(5)
  set latestVersion($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLatestVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearLatestVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get updateAvailable => $_getBF(5);
  @$pb.TagNumber(6)
  set updateAvailable($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUpdateAvailable() => $_has(5);
  @$pb.TagNumber(6)
  void clearUpdateAvailable() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get yanked => $_getBF(6);
  @$pb.TagNumber(7)
  set yanked($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasYanked() => $_has(6);
  @$pb.TagNumber(7)
  void clearYanked() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get advisorySeverity => $_getSZ(7);
  @$pb.TagNumber(8)
  set advisorySeverity($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAdvisorySeverity() => $_has(7);
  @$pb.TagNumber(8)
  void clearAdvisorySeverity() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get advisoryReason => $_getSZ(8);
  @$pb.TagNumber(9)
  set advisoryReason($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAdvisoryReason() => $_has(8);
  @$pb.TagNumber(9)
  void clearAdvisoryReason() => $_clearField(9);
}

class CheckMarketUpdatesRequest extends $pb.GeneratedMessage {
  factory CheckMarketUpdatesRequest({
    $core.Iterable<$core.String>? pluginIds,
  }) {
    final result = CheckMarketUpdatesRequest._();
    if (pluginIds != null) result.pluginIds.addAll(pluginIds);
    return result;
  }

  CheckMarketUpdatesRequest._();

  factory CheckMarketUpdatesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckMarketUpdatesRequest()..mergeFromBuffer(data, registry);
  factory CheckMarketUpdatesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckMarketUpdatesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckMarketUpdatesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CheckMarketUpdatesRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'pluginIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckMarketUpdatesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckMarketUpdatesRequest copyWith(
          void Function(CheckMarketUpdatesRequest) updates) =>
      super.copyWith((message) => updates(message as CheckMarketUpdatesRequest))
          as CheckMarketUpdatesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CheckMarketUpdatesRequest() / CheckMarketUpdatesRequest.new instead')
  static CheckMarketUpdatesRequest create() => CheckMarketUpdatesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CheckMarketUpdatesRequest._();
  @$core.override
  CheckMarketUpdatesRequest createEmptyInstance() =>
      CheckMarketUpdatesRequest._();
  @$core.pragma('dart2js:noInline')
  static CheckMarketUpdatesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckMarketUpdatesRequest>(
          CheckMarketUpdatesRequest.$_createMessage);
  static CheckMarketUpdatesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get pluginIds => $_getList(0);
}

class CheckMarketUpdatesResponse extends $pb.GeneratedMessage {
  factory CheckMarketUpdatesResponse({
    $core.Iterable<MarketUpdateEntry>? updates,
    $core.Iterable<$core.String>? warnings,
  }) {
    final result = CheckMarketUpdatesResponse._();
    if (updates != null) result.updates.addAll(updates);
    if (warnings != null) result.warnings.addAll(warnings);
    return result;
  }

  CheckMarketUpdatesResponse._();

  factory CheckMarketUpdatesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckMarketUpdatesResponse()..mergeFromBuffer(data, registry);
  factory CheckMarketUpdatesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckMarketUpdatesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckMarketUpdatesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CheckMarketUpdatesResponse.$_createMessage)
    ..pPM<MarketUpdateEntry>(1, _omitFieldNames ? '' : 'updates',
        subBuilder: MarketUpdateEntry.$_createMessage)
    ..pPS(2, _omitFieldNames ? '' : 'warnings')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckMarketUpdatesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckMarketUpdatesResponse copyWith(
          void Function(CheckMarketUpdatesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CheckMarketUpdatesResponse))
          as CheckMarketUpdatesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CheckMarketUpdatesResponse() / CheckMarketUpdatesResponse.new instead')
  static CheckMarketUpdatesResponse create() => CheckMarketUpdatesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CheckMarketUpdatesResponse._();
  @$core.override
  CheckMarketUpdatesResponse createEmptyInstance() =>
      CheckMarketUpdatesResponse._();
  @$core.pragma('dart2js:noInline')
  static CheckMarketUpdatesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckMarketUpdatesResponse>(
          CheckMarketUpdatesResponse.$_createMessage);
  static CheckMarketUpdatesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<MarketUpdateEntry> get updates => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get warnings => $_getList(1);
}

class PluginActionApprovalInfo extends $pb.GeneratedMessage {
  factory PluginActionApprovalInfo({
    $core.String? approvalId,
    $core.String? pluginId,
    $core.String? pluginDisplayName,
    $core.String? actionKind,
    $core.String? targetSummary,
    $core.String? previewDiff,
    $core.String? contentSha256,
    $core.String? reason,
    $core.String? projectId,
    $core.String? sessionId,
    $core.String? mountId,
    PluginActionApprovalState? state,
    $fixnum.Int64? createdUnixMs,
    $fixnum.Int64? expiresUnixMs,
    $fixnum.Int64? resolvedUnixMs,
  }) {
    final result = PluginActionApprovalInfo._();
    if (approvalId != null) result.approvalId = approvalId;
    if (pluginId != null) result.pluginId = pluginId;
    if (pluginDisplayName != null) result.pluginDisplayName = pluginDisplayName;
    if (actionKind != null) result.actionKind = actionKind;
    if (targetSummary != null) result.targetSummary = targetSummary;
    if (previewDiff != null) result.previewDiff = previewDiff;
    if (contentSha256 != null) result.contentSha256 = contentSha256;
    if (reason != null) result.reason = reason;
    if (projectId != null) result.projectId = projectId;
    if (sessionId != null) result.sessionId = sessionId;
    if (mountId != null) result.mountId = mountId;
    if (state != null) result.state = state;
    if (createdUnixMs != null) result.createdUnixMs = createdUnixMs;
    if (expiresUnixMs != null) result.expiresUnixMs = expiresUnixMs;
    if (resolvedUnixMs != null) result.resolvedUnixMs = resolvedUnixMs;
    return result;
  }

  PluginActionApprovalInfo._();

  factory PluginActionApprovalInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActionApprovalInfo()..mergeFromBuffer(data, registry);
  factory PluginActionApprovalInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActionApprovalInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginActionApprovalInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginActionApprovalInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'approvalId')
    ..aOS(2, _omitFieldNames ? '' : 'pluginId')
    ..aOS(3, _omitFieldNames ? '' : 'pluginDisplayName')
    ..aOS(4, _omitFieldNames ? '' : 'actionKind')
    ..aOS(5, _omitFieldNames ? '' : 'targetSummary')
    ..aOS(6, _omitFieldNames ? '' : 'previewDiff')
    ..aOS(7, _omitFieldNames ? '' : 'contentSha256')
    ..aOS(8, _omitFieldNames ? '' : 'reason')
    ..aOS(9, _omitFieldNames ? '' : 'projectId')
    ..aOS(10, _omitFieldNames ? '' : 'sessionId')
    ..aOS(11, _omitFieldNames ? '' : 'mountId')
    ..aE<PluginActionApprovalState>(12, _omitFieldNames ? '' : 'state',
        enumValues: PluginActionApprovalState.values)
    ..aInt64(13, _omitFieldNames ? '' : 'createdUnixMs')
    ..aInt64(14, _omitFieldNames ? '' : 'expiresUnixMs')
    ..aInt64(15, _omitFieldNames ? '' : 'resolvedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActionApprovalInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActionApprovalInfo copyWith(
          void Function(PluginActionApprovalInfo) updates) =>
      super.copyWith((message) => updates(message as PluginActionApprovalInfo))
          as PluginActionApprovalInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginActionApprovalInfo() / PluginActionApprovalInfo.new instead')
  static PluginActionApprovalInfo create() => PluginActionApprovalInfo._();
  static $pb.GeneratedMessage $_createMessage() => PluginActionApprovalInfo._();
  @$core.override
  PluginActionApprovalInfo createEmptyInstance() =>
      PluginActionApprovalInfo._();
  @$core.pragma('dart2js:noInline')
  static PluginActionApprovalInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginActionApprovalInfo>(
          PluginActionApprovalInfo.$_createMessage);
  static PluginActionApprovalInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get approvalId => $_getSZ(0);
  @$pb.TagNumber(1)
  set approvalId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApprovalId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApprovalId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pluginId => $_getSZ(1);
  @$pb.TagNumber(2)
  set pluginId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get pluginDisplayName => $_getSZ(2);
  @$pb.TagNumber(3)
  set pluginDisplayName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPluginDisplayName() => $_has(2);
  @$pb.TagNumber(3)
  void clearPluginDisplayName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get actionKind => $_getSZ(3);
  @$pb.TagNumber(4)
  set actionKind($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasActionKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearActionKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get targetSummary => $_getSZ(4);
  @$pb.TagNumber(5)
  set targetSummary($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTargetSummary() => $_has(4);
  @$pb.TagNumber(5)
  void clearTargetSummary() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get previewDiff => $_getSZ(5);
  @$pb.TagNumber(6)
  set previewDiff($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPreviewDiff() => $_has(5);
  @$pb.TagNumber(6)
  void clearPreviewDiff() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get contentSha256 => $_getSZ(6);
  @$pb.TagNumber(7)
  set contentSha256($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasContentSha256() => $_has(6);
  @$pb.TagNumber(7)
  void clearContentSha256() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get reason => $_getSZ(7);
  @$pb.TagNumber(8)
  set reason($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasReason() => $_has(7);
  @$pb.TagNumber(8)
  void clearReason() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get projectId => $_getSZ(8);
  @$pb.TagNumber(9)
  set projectId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasProjectId() => $_has(8);
  @$pb.TagNumber(9)
  void clearProjectId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get sessionId => $_getSZ(9);
  @$pb.TagNumber(10)
  set sessionId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSessionId() => $_has(9);
  @$pb.TagNumber(10)
  void clearSessionId() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get mountId => $_getSZ(10);
  @$pb.TagNumber(11)
  set mountId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasMountId() => $_has(10);
  @$pb.TagNumber(11)
  void clearMountId() => $_clearField(11);

  @$pb.TagNumber(12)
  PluginActionApprovalState get state => $_getN(11);
  @$pb.TagNumber(12)
  set state(PluginActionApprovalState value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasState() => $_has(11);
  @$pb.TagNumber(12)
  void clearState() => $_clearField(12);

  @$pb.TagNumber(13)
  $fixnum.Int64 get createdUnixMs => $_getI64(12);
  @$pb.TagNumber(13)
  set createdUnixMs($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedUnixMs() => $_has(12);
  @$pb.TagNumber(13)
  void clearCreatedUnixMs() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get expiresUnixMs => $_getI64(13);
  @$pb.TagNumber(14)
  set expiresUnixMs($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasExpiresUnixMs() => $_has(13);
  @$pb.TagNumber(14)
  void clearExpiresUnixMs() => $_clearField(14);

  @$pb.TagNumber(15)
  $fixnum.Int64 get resolvedUnixMs => $_getI64(14);
  @$pb.TagNumber(15)
  set resolvedUnixMs($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(15)
  $core.bool hasResolvedUnixMs() => $_has(14);
  @$pb.TagNumber(15)
  void clearResolvedUnixMs() => $_clearField(15);
}

class ListPendingPluginApprovalsRequest extends $pb.GeneratedMessage {
  factory ListPendingPluginApprovalsRequest({
    $core.String? projectId,
    $core.String? pluginId,
  }) {
    final result = ListPendingPluginApprovalsRequest._();
    if (projectId != null) result.projectId = projectId;
    if (pluginId != null) result.pluginId = pluginId;
    return result;
  }

  ListPendingPluginApprovalsRequest._();

  factory ListPendingPluginApprovalsRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPendingPluginApprovalsRequest()..mergeFromBuffer(data, registry);
  factory ListPendingPluginApprovalsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPendingPluginApprovalsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPendingPluginApprovalsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListPendingPluginApprovalsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'projectId')
    ..aOS(2, _omitFieldNames ? '' : 'pluginId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPendingPluginApprovalsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPendingPluginApprovalsRequest copyWith(
          void Function(ListPendingPluginApprovalsRequest) updates) =>
      super.copyWith((message) =>
              updates(message as ListPendingPluginApprovalsRequest))
          as ListPendingPluginApprovalsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPendingPluginApprovalsRequest() / ListPendingPluginApprovalsRequest.new instead')
  static ListPendingPluginApprovalsRequest create() =>
      ListPendingPluginApprovalsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListPendingPluginApprovalsRequest._();
  @$core.override
  ListPendingPluginApprovalsRequest createEmptyInstance() =>
      ListPendingPluginApprovalsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPendingPluginApprovalsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPendingPluginApprovalsRequest>(
          ListPendingPluginApprovalsRequest.$_createMessage);
  static ListPendingPluginApprovalsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pluginId => $_getSZ(1);
  @$pb.TagNumber(2)
  set pluginId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginId() => $_clearField(2);
}

class ListPendingPluginApprovalsResponse extends $pb.GeneratedMessage {
  factory ListPendingPluginApprovalsResponse({
    $core.Iterable<PluginActionApprovalInfo>? approvals,
  }) {
    final result = ListPendingPluginApprovalsResponse._();
    if (approvals != null) result.approvals.addAll(approvals);
    return result;
  }

  ListPendingPluginApprovalsResponse._();

  factory ListPendingPluginApprovalsResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPendingPluginApprovalsResponse()..mergeFromBuffer(data, registry);
  factory ListPendingPluginApprovalsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPendingPluginApprovalsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPendingPluginApprovalsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListPendingPluginApprovalsResponse.$_createMessage)
    ..pPM<PluginActionApprovalInfo>(1, _omitFieldNames ? '' : 'approvals',
        subBuilder: PluginActionApprovalInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPendingPluginApprovalsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPendingPluginApprovalsResponse copyWith(
          void Function(ListPendingPluginApprovalsResponse) updates) =>
      super.copyWith((message) =>
              updates(message as ListPendingPluginApprovalsResponse))
          as ListPendingPluginApprovalsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPendingPluginApprovalsResponse() / ListPendingPluginApprovalsResponse.new instead')
  static ListPendingPluginApprovalsResponse create() =>
      ListPendingPluginApprovalsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListPendingPluginApprovalsResponse._();
  @$core.override
  ListPendingPluginApprovalsResponse createEmptyInstance() =>
      ListPendingPluginApprovalsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPendingPluginApprovalsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPendingPluginApprovalsResponse>(
          ListPendingPluginApprovalsResponse.$_createMessage);
  static ListPendingPluginApprovalsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PluginActionApprovalInfo> get approvals => $_getList(0);
}

class ResolvePluginApprovalRequest extends $pb.GeneratedMessage {
  factory ResolvePluginApprovalRequest({
    $core.String? approvalId,
    $core.bool? approve,
    $core.String? reason,
  }) {
    final result = ResolvePluginApprovalRequest._();
    if (approvalId != null) result.approvalId = approvalId;
    if (approve != null) result.approve = approve;
    if (reason != null) result.reason = reason;
    return result;
  }

  ResolvePluginApprovalRequest._();

  factory ResolvePluginApprovalRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvePluginApprovalRequest()..mergeFromBuffer(data, registry);
  factory ResolvePluginApprovalRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvePluginApprovalRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolvePluginApprovalRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResolvePluginApprovalRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'approvalId')
    ..aOB(2, _omitFieldNames ? '' : 'approve')
    ..aOS(3, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvePluginApprovalRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvePluginApprovalRequest copyWith(
          void Function(ResolvePluginApprovalRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ResolvePluginApprovalRequest))
          as ResolvePluginApprovalRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolvePluginApprovalRequest() / ResolvePluginApprovalRequest.new instead')
  static ResolvePluginApprovalRequest create() =>
      ResolvePluginApprovalRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ResolvePluginApprovalRequest._();
  @$core.override
  ResolvePluginApprovalRequest createEmptyInstance() =>
      ResolvePluginApprovalRequest._();
  @$core.pragma('dart2js:noInline')
  static ResolvePluginApprovalRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolvePluginApprovalRequest>(
          ResolvePluginApprovalRequest.$_createMessage);
  static ResolvePluginApprovalRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get approvalId => $_getSZ(0);
  @$pb.TagNumber(1)
  set approvalId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApprovalId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApprovalId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get approve => $_getBF(1);
  @$pb.TagNumber(2)
  set approve($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasApprove() => $_has(1);
  @$pb.TagNumber(2)
  void clearApprove() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get reason => $_getSZ(2);
  @$pb.TagNumber(3)
  set reason($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearReason() => $_clearField(3);
}

class ResolvePluginApprovalResponse extends $pb.GeneratedMessage {
  factory ResolvePluginApprovalResponse({
    PluginActionApprovalInfo? approval,
  }) {
    final result = ResolvePluginApprovalResponse._();
    if (approval != null) result.approval = approval;
    return result;
  }

  ResolvePluginApprovalResponse._();

  factory ResolvePluginApprovalResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvePluginApprovalResponse()..mergeFromBuffer(data, registry);
  factory ResolvePluginApprovalResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvePluginApprovalResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolvePluginApprovalResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResolvePluginApprovalResponse.$_createMessage)
    ..aOM<PluginActionApprovalInfo>(1, _omitFieldNames ? '' : 'approval',
        subBuilder: PluginActionApprovalInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvePluginApprovalResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvePluginApprovalResponse copyWith(
          void Function(ResolvePluginApprovalResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ResolvePluginApprovalResponse))
          as ResolvePluginApprovalResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolvePluginApprovalResponse() / ResolvePluginApprovalResponse.new instead')
  static ResolvePluginApprovalResponse create() =>
      ResolvePluginApprovalResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ResolvePluginApprovalResponse._();
  @$core.override
  ResolvePluginApprovalResponse createEmptyInstance() =>
      ResolvePluginApprovalResponse._();
  @$core.pragma('dart2js:noInline')
  static ResolvePluginApprovalResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolvePluginApprovalResponse>(
          ResolvePluginApprovalResponse.$_createMessage);
  static ResolvePluginApprovalResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PluginActionApprovalInfo get approval => $_getN(0);
  @$pb.TagNumber(1)
  set approval(PluginActionApprovalInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasApproval() => $_has(0);
  @$pb.TagNumber(1)
  void clearApproval() => $_clearField(1);
  @$pb.TagNumber(1)
  PluginActionApprovalInfo ensureApproval() => $_ensure(0);
}

class PluginSlashCommandDescriptor extends $pb.GeneratedMessage {
  factory PluginSlashCommandDescriptor({
    $core.String? pluginId,
    $core.String? pluginDisplayName,
    $core.String? name,
    $core.String? qualifiedCommand,
    $core.String? description,
    $core.String? argumentHint,
  }) {
    final result = PluginSlashCommandDescriptor._();
    if (pluginId != null) result.pluginId = pluginId;
    if (pluginDisplayName != null) result.pluginDisplayName = pluginDisplayName;
    if (name != null) result.name = name;
    if (qualifiedCommand != null) result.qualifiedCommand = qualifiedCommand;
    if (description != null) result.description = description;
    if (argumentHint != null) result.argumentHint = argumentHint;
    return result;
  }

  PluginSlashCommandDescriptor._();

  factory PluginSlashCommandDescriptor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginSlashCommandDescriptor()..mergeFromBuffer(data, registry);
  factory PluginSlashCommandDescriptor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginSlashCommandDescriptor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginSlashCommandDescriptor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginSlashCommandDescriptor.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'pluginDisplayName')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'qualifiedCommand')
    ..aOS(5, _omitFieldNames ? '' : 'description')
    ..aOS(6, _omitFieldNames ? '' : 'argumentHint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginSlashCommandDescriptor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginSlashCommandDescriptor copyWith(
          void Function(PluginSlashCommandDescriptor) updates) =>
      super.copyWith(
              (message) => updates(message as PluginSlashCommandDescriptor))
          as PluginSlashCommandDescriptor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginSlashCommandDescriptor() / PluginSlashCommandDescriptor.new instead')
  static PluginSlashCommandDescriptor create() =>
      PluginSlashCommandDescriptor._();
  static $pb.GeneratedMessage $_createMessage() =>
      PluginSlashCommandDescriptor._();
  @$core.override
  PluginSlashCommandDescriptor createEmptyInstance() =>
      PluginSlashCommandDescriptor._();
  @$core.pragma('dart2js:noInline')
  static PluginSlashCommandDescriptor getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginSlashCommandDescriptor>(
          PluginSlashCommandDescriptor.$_createMessage);
  static PluginSlashCommandDescriptor? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pluginDisplayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set pluginDisplayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get qualifiedCommand => $_getSZ(3);
  @$pb.TagNumber(4)
  set qualifiedCommand($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasQualifiedCommand() => $_has(3);
  @$pb.TagNumber(4)
  void clearQualifiedCommand() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get description => $_getSZ(4);
  @$pb.TagNumber(5)
  set description($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDescription() => $_has(4);
  @$pb.TagNumber(5)
  void clearDescription() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get argumentHint => $_getSZ(5);
  @$pb.TagNumber(6)
  set argumentHint($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasArgumentHint() => $_has(5);
  @$pb.TagNumber(6)
  void clearArgumentHint() => $_clearField(6);
}

class ListPluginSlashCommandsRequest extends $pb.GeneratedMessage {
  factory ListPluginSlashCommandsRequest({
    $core.String? workspaceRoot,
    $core.String? projectId,
    $core.String? sessionId,
  }) {
    final result = ListPluginSlashCommandsRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (projectId != null) result.projectId = projectId;
    if (sessionId != null) result.sessionId = sessionId;
    return result;
  }

  ListPluginSlashCommandsRequest._();

  factory ListPluginSlashCommandsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginSlashCommandsRequest()..mergeFromBuffer(data, registry);
  factory ListPluginSlashCommandsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginSlashCommandsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPluginSlashCommandsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListPluginSlashCommandsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'projectId')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginSlashCommandsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginSlashCommandsRequest copyWith(
          void Function(ListPluginSlashCommandsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListPluginSlashCommandsRequest))
          as ListPluginSlashCommandsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPluginSlashCommandsRequest() / ListPluginSlashCommandsRequest.new instead')
  static ListPluginSlashCommandsRequest create() =>
      ListPluginSlashCommandsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListPluginSlashCommandsRequest._();
  @$core.override
  ListPluginSlashCommandsRequest createEmptyInstance() =>
      ListPluginSlashCommandsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPluginSlashCommandsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPluginSlashCommandsRequest>(
          ListPluginSlashCommandsRequest.$_createMessage);
  static ListPluginSlashCommandsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get projectId => $_getSZ(1);
  @$pb.TagNumber(2)
  set projectId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProjectId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProjectId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);
}

class ListPluginSlashCommandsResponse extends $pb.GeneratedMessage {
  factory ListPluginSlashCommandsResponse({
    $core.Iterable<PluginSlashCommandDescriptor>? commands,
  }) {
    final result = ListPluginSlashCommandsResponse._();
    if (commands != null) result.commands.addAll(commands);
    return result;
  }

  ListPluginSlashCommandsResponse._();

  factory ListPluginSlashCommandsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginSlashCommandsResponse()..mergeFromBuffer(data, registry);
  factory ListPluginSlashCommandsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPluginSlashCommandsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPluginSlashCommandsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListPluginSlashCommandsResponse.$_createMessage)
    ..pPM<PluginSlashCommandDescriptor>(1, _omitFieldNames ? '' : 'commands',
        subBuilder: PluginSlashCommandDescriptor.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginSlashCommandsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPluginSlashCommandsResponse copyWith(
          void Function(ListPluginSlashCommandsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListPluginSlashCommandsResponse))
          as ListPluginSlashCommandsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPluginSlashCommandsResponse() / ListPluginSlashCommandsResponse.new instead')
  static ListPluginSlashCommandsResponse create() =>
      ListPluginSlashCommandsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListPluginSlashCommandsResponse._();
  @$core.override
  ListPluginSlashCommandsResponse createEmptyInstance() =>
      ListPluginSlashCommandsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPluginSlashCommandsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPluginSlashCommandsResponse>(
          ListPluginSlashCommandsResponse.$_createMessage);
  static ListPluginSlashCommandsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PluginSlashCommandDescriptor> get commands => $_getList(0);
}

class InvokePluginSlashCommandRequest extends $pb.GeneratedMessage {
  factory InvokePluginSlashCommandRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? projectId,
    $core.String? sessionId,
    $core.String? command,
    $core.String? arguments,
  }) {
    final result = InvokePluginSlashCommandRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (projectId != null) result.projectId = projectId;
    if (sessionId != null) result.sessionId = sessionId;
    if (command != null) result.command = command;
    if (arguments != null) result.arguments = arguments;
    return result;
  }

  InvokePluginSlashCommandRequest._();

  factory InvokePluginSlashCommandRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InvokePluginSlashCommandRequest()..mergeFromBuffer(data, registry);
  factory InvokePluginSlashCommandRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InvokePluginSlashCommandRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InvokePluginSlashCommandRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InvokePluginSlashCommandRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'projectId')
    ..aOS(4, _omitFieldNames ? '' : 'sessionId')
    ..aOS(5, _omitFieldNames ? '' : 'command')
    ..aOS(6, _omitFieldNames ? '' : 'arguments')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvokePluginSlashCommandRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvokePluginSlashCommandRequest copyWith(
          void Function(InvokePluginSlashCommandRequest) updates) =>
      super.copyWith(
              (message) => updates(message as InvokePluginSlashCommandRequest))
          as InvokePluginSlashCommandRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InvokePluginSlashCommandRequest() / InvokePluginSlashCommandRequest.new instead')
  static InvokePluginSlashCommandRequest create() =>
      InvokePluginSlashCommandRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      InvokePluginSlashCommandRequest._();
  @$core.override
  InvokePluginSlashCommandRequest createEmptyInstance() =>
      InvokePluginSlashCommandRequest._();
  @$core.pragma('dart2js:noInline')
  static InvokePluginSlashCommandRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InvokePluginSlashCommandRequest>(
          InvokePluginSlashCommandRequest.$_createMessage);
  static InvokePluginSlashCommandRequest? _defaultInstance;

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
  $core.String get projectId => $_getSZ(2);
  @$pb.TagNumber(3)
  set projectId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProjectId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProjectId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sessionId => $_getSZ(3);
  @$pb.TagNumber(4)
  set sessionId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSessionId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSessionId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get command => $_getSZ(4);
  @$pb.TagNumber(5)
  set command($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCommand() => $_has(4);
  @$pb.TagNumber(5)
  void clearCommand() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get arguments => $_getSZ(5);
  @$pb.TagNumber(6)
  set arguments($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasArguments() => $_has(5);
  @$pb.TagNumber(6)
  void clearArguments() => $_clearField(6);
}

class InvokePluginSlashCommandResponse extends $pb.GeneratedMessage {
  factory InvokePluginSlashCommandResponse({
    $core.bool? ok,
    $core.String? outputMarkdown,
    $core.String? composeQuote,
    $core.String? errorMessage,
    $core.String? errorReason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? errorMetadata,
  }) {
    final result = InvokePluginSlashCommandResponse._();
    if (ok != null) result.ok = ok;
    if (outputMarkdown != null) result.outputMarkdown = outputMarkdown;
    if (composeQuote != null) result.composeQuote = composeQuote;
    if (errorMessage != null) result.errorMessage = errorMessage;
    if (errorReason != null) result.errorReason = errorReason;
    if (errorMetadata != null) result.errorMetadata.addEntries(errorMetadata);
    return result;
  }

  InvokePluginSlashCommandResponse._();

  factory InvokePluginSlashCommandResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InvokePluginSlashCommandResponse()..mergeFromBuffer(data, registry);
  factory InvokePluginSlashCommandResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InvokePluginSlashCommandResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InvokePluginSlashCommandResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: InvokePluginSlashCommandResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aOS(2, _omitFieldNames ? '' : 'outputMarkdown')
    ..aOS(3, _omitFieldNames ? '' : 'composeQuote')
    ..aOS(4, _omitFieldNames ? '' : 'errorMessage')
    ..aOS(5, _omitFieldNames ? '' : 'errorReason')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'errorMetadata',
        entryClassName: 'InvokePluginSlashCommandResponse.ErrorMetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvokePluginSlashCommandResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvokePluginSlashCommandResponse copyWith(
          void Function(InvokePluginSlashCommandResponse) updates) =>
      super.copyWith(
              (message) => updates(message as InvokePluginSlashCommandResponse))
          as InvokePluginSlashCommandResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InvokePluginSlashCommandResponse() / InvokePluginSlashCommandResponse.new instead')
  static InvokePluginSlashCommandResponse create() =>
      InvokePluginSlashCommandResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      InvokePluginSlashCommandResponse._();
  @$core.override
  InvokePluginSlashCommandResponse createEmptyInstance() =>
      InvokePluginSlashCommandResponse._();
  @$core.pragma('dart2js:noInline')
  static InvokePluginSlashCommandResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InvokePluginSlashCommandResponse>(
          InvokePluginSlashCommandResponse.$_createMessage);
  static InvokePluginSlashCommandResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get outputMarkdown => $_getSZ(1);
  @$pb.TagNumber(2)
  set outputMarkdown($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOutputMarkdown() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutputMarkdown() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get composeQuote => $_getSZ(2);
  @$pb.TagNumber(3)
  set composeQuote($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasComposeQuote() => $_has(2);
  @$pb.TagNumber(3)
  void clearComposeQuote() => $_clearField(3);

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

class PluginMentionCandidateItem extends $pb.GeneratedMessage {
  factory PluginMentionCandidateItem({
    $core.String? pluginId,
    $core.String? pluginDisplayName,
    $core.String? id,
    $core.String? label,
    $core.String? subtitle,
    $core.String? insertToken,
    $core.String? icon,
  }) {
    final result = PluginMentionCandidateItem._();
    if (pluginId != null) result.pluginId = pluginId;
    if (pluginDisplayName != null) result.pluginDisplayName = pluginDisplayName;
    if (id != null) result.id = id;
    if (label != null) result.label = label;
    if (subtitle != null) result.subtitle = subtitle;
    if (insertToken != null) result.insertToken = insertToken;
    if (icon != null) result.icon = icon;
    return result;
  }

  PluginMentionCandidateItem._();

  factory PluginMentionCandidateItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginMentionCandidateItem()..mergeFromBuffer(data, registry);
  factory PluginMentionCandidateItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginMentionCandidateItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginMentionCandidateItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginMentionCandidateItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'pluginDisplayName')
    ..aOS(3, _omitFieldNames ? '' : 'id')
    ..aOS(4, _omitFieldNames ? '' : 'label')
    ..aOS(5, _omitFieldNames ? '' : 'subtitle')
    ..aOS(6, _omitFieldNames ? '' : 'insertToken')
    ..aOS(7, _omitFieldNames ? '' : 'icon')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginMentionCandidateItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginMentionCandidateItem copyWith(
          void Function(PluginMentionCandidateItem) updates) =>
      super.copyWith(
              (message) => updates(message as PluginMentionCandidateItem))
          as PluginMentionCandidateItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginMentionCandidateItem() / PluginMentionCandidateItem.new instead')
  static PluginMentionCandidateItem create() => PluginMentionCandidateItem._();
  static $pb.GeneratedMessage $_createMessage() =>
      PluginMentionCandidateItem._();
  @$core.override
  PluginMentionCandidateItem createEmptyInstance() =>
      PluginMentionCandidateItem._();
  @$core.pragma('dart2js:noInline')
  static PluginMentionCandidateItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginMentionCandidateItem>(
          PluginMentionCandidateItem.$_createMessage);
  static PluginMentionCandidateItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pluginDisplayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set pluginDisplayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get id => $_getSZ(2);
  @$pb.TagNumber(3)
  set id($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasId() => $_has(2);
  @$pb.TagNumber(3)
  void clearId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get label => $_getSZ(3);
  @$pb.TagNumber(4)
  set label($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearLabel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get subtitle => $_getSZ(4);
  @$pb.TagNumber(5)
  set subtitle($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubtitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubtitle() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get insertToken => $_getSZ(5);
  @$pb.TagNumber(6)
  set insertToken($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInsertToken() => $_has(5);
  @$pb.TagNumber(6)
  void clearInsertToken() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get icon => $_getSZ(6);
  @$pb.TagNumber(7)
  set icon($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIcon() => $_has(6);
  @$pb.TagNumber(7)
  void clearIcon() => $_clearField(7);
}

class CompletePluginMentionRequest extends $pb.GeneratedMessage {
  factory CompletePluginMentionRequest({
    $core.String? workspaceRoot,
    $core.String? projectId,
    $core.String? sessionId,
    $core.String? query,
    $core.int? limit,
  }) {
    final result = CompletePluginMentionRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (projectId != null) result.projectId = projectId;
    if (sessionId != null) result.sessionId = sessionId;
    if (query != null) result.query = query;
    if (limit != null) result.limit = limit;
    return result;
  }

  CompletePluginMentionRequest._();

  factory CompletePluginMentionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompletePluginMentionRequest()..mergeFromBuffer(data, registry);
  factory CompletePluginMentionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompletePluginMentionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CompletePluginMentionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CompletePluginMentionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(2, _omitFieldNames ? '' : 'projectId')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'query')
    ..aI(5, _omitFieldNames ? '' : 'limit', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompletePluginMentionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompletePluginMentionRequest copyWith(
          void Function(CompletePluginMentionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as CompletePluginMentionRequest))
          as CompletePluginMentionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CompletePluginMentionRequest() / CompletePluginMentionRequest.new instead')
  static CompletePluginMentionRequest create() =>
      CompletePluginMentionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CompletePluginMentionRequest._();
  @$core.override
  CompletePluginMentionRequest createEmptyInstance() =>
      CompletePluginMentionRequest._();
  @$core.pragma('dart2js:noInline')
  static CompletePluginMentionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CompletePluginMentionRequest>(
          CompletePluginMentionRequest.$_createMessage);
  static CompletePluginMentionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get projectId => $_getSZ(1);
  @$pb.TagNumber(2)
  set projectId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProjectId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProjectId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get query => $_getSZ(3);
  @$pb.TagNumber(4)
  set query($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasQuery() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuery() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get limit => $_getIZ(4);
  @$pb.TagNumber(5)
  set limit($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLimit() => $_has(4);
  @$pb.TagNumber(5)
  void clearLimit() => $_clearField(5);
}

class CompletePluginMentionResponse extends $pb.GeneratedMessage {
  factory CompletePluginMentionResponse({
    $core.Iterable<PluginMentionCandidateItem>? candidates,
  }) {
    final result = CompletePluginMentionResponse._();
    if (candidates != null) result.candidates.addAll(candidates);
    return result;
  }

  CompletePluginMentionResponse._();

  factory CompletePluginMentionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompletePluginMentionResponse()..mergeFromBuffer(data, registry);
  factory CompletePluginMentionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompletePluginMentionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CompletePluginMentionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CompletePluginMentionResponse.$_createMessage)
    ..pPM<PluginMentionCandidateItem>(1, _omitFieldNames ? '' : 'candidates',
        subBuilder: PluginMentionCandidateItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompletePluginMentionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompletePluginMentionResponse copyWith(
          void Function(CompletePluginMentionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CompletePluginMentionResponse))
          as CompletePluginMentionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CompletePluginMentionResponse() / CompletePluginMentionResponse.new instead')
  static CompletePluginMentionResponse create() =>
      CompletePluginMentionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CompletePluginMentionResponse._();
  @$core.override
  CompletePluginMentionResponse createEmptyInstance() =>
      CompletePluginMentionResponse._();
  @$core.pragma('dart2js:noInline')
  static CompletePluginMentionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CompletePluginMentionResponse>(
          CompletePluginMentionResponse.$_createMessage);
  static CompletePluginMentionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PluginMentionCandidateItem> get candidates => $_getList(0);
}

class ResolvePluginMentionRequest extends $pb.GeneratedMessage {
  factory ResolvePluginMentionRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? projectId,
    $core.String? sessionId,
    $core.String? mentionId,
    $core.String? insertToken,
  }) {
    final result = ResolvePluginMentionRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (projectId != null) result.projectId = projectId;
    if (sessionId != null) result.sessionId = sessionId;
    if (mentionId != null) result.mentionId = mentionId;
    if (insertToken != null) result.insertToken = insertToken;
    return result;
  }

  ResolvePluginMentionRequest._();

  factory ResolvePluginMentionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvePluginMentionRequest()..mergeFromBuffer(data, registry);
  factory ResolvePluginMentionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvePluginMentionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolvePluginMentionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResolvePluginMentionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'projectId')
    ..aOS(4, _omitFieldNames ? '' : 'sessionId')
    ..aOS(5, _omitFieldNames ? '' : 'mentionId')
    ..aOS(6, _omitFieldNames ? '' : 'insertToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvePluginMentionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvePluginMentionRequest copyWith(
          void Function(ResolvePluginMentionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ResolvePluginMentionRequest))
          as ResolvePluginMentionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolvePluginMentionRequest() / ResolvePluginMentionRequest.new instead')
  static ResolvePluginMentionRequest create() =>
      ResolvePluginMentionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ResolvePluginMentionRequest._();
  @$core.override
  ResolvePluginMentionRequest createEmptyInstance() =>
      ResolvePluginMentionRequest._();
  @$core.pragma('dart2js:noInline')
  static ResolvePluginMentionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolvePluginMentionRequest>(
          ResolvePluginMentionRequest.$_createMessage);
  static ResolvePluginMentionRequest? _defaultInstance;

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
  $core.String get projectId => $_getSZ(2);
  @$pb.TagNumber(3)
  set projectId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProjectId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProjectId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sessionId => $_getSZ(3);
  @$pb.TagNumber(4)
  set sessionId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSessionId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSessionId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get mentionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set mentionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMentionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearMentionId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get insertToken => $_getSZ(5);
  @$pb.TagNumber(6)
  set insertToken($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInsertToken() => $_has(5);
  @$pb.TagNumber(6)
  void clearInsertToken() => $_clearField(6);
}

class ResolvePluginMentionResponse extends $pb.GeneratedMessage {
  factory ResolvePluginMentionResponse({
    $core.bool? ok,
    $core.String? title,
    $core.String? previewMarkdown,
    $core.String? resolvedContext,
    $core.String? errorMessage,
  }) {
    final result = ResolvePluginMentionResponse._();
    if (ok != null) result.ok = ok;
    if (title != null) result.title = title;
    if (previewMarkdown != null) result.previewMarkdown = previewMarkdown;
    if (resolvedContext != null) result.resolvedContext = resolvedContext;
    if (errorMessage != null) result.errorMessage = errorMessage;
    return result;
  }

  ResolvePluginMentionResponse._();

  factory ResolvePluginMentionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvePluginMentionResponse()..mergeFromBuffer(data, registry);
  factory ResolvePluginMentionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvePluginMentionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolvePluginMentionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResolvePluginMentionResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'previewMarkdown')
    ..aOS(4, _omitFieldNames ? '' : 'resolvedContext')
    ..aOS(5, _omitFieldNames ? '' : 'errorMessage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvePluginMentionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvePluginMentionResponse copyWith(
          void Function(ResolvePluginMentionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ResolvePluginMentionResponse))
          as ResolvePluginMentionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolvePluginMentionResponse() / ResolvePluginMentionResponse.new instead')
  static ResolvePluginMentionResponse create() =>
      ResolvePluginMentionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ResolvePluginMentionResponse._();
  @$core.override
  ResolvePluginMentionResponse createEmptyInstance() =>
      ResolvePluginMentionResponse._();
  @$core.pragma('dart2js:noInline')
  static ResolvePluginMentionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolvePluginMentionResponse>(
          ResolvePluginMentionResponse.$_createMessage);
  static ResolvePluginMentionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get previewMarkdown => $_getSZ(2);
  @$pb.TagNumber(3)
  set previewMarkdown($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPreviewMarkdown() => $_has(2);
  @$pb.TagNumber(3)
  void clearPreviewMarkdown() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get resolvedContext => $_getSZ(3);
  @$pb.TagNumber(4)
  set resolvedContext($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasResolvedContext() => $_has(3);
  @$pb.TagNumber(4)
  void clearResolvedContext() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get errorMessage => $_getSZ(4);
  @$pb.TagNumber(5)
  set errorMessage($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasErrorMessage() => $_has(4);
  @$pb.TagNumber(5)
  void clearErrorMessage() => $_clearField(5);
}

class SuggestPluginCommitMessageRequest extends $pb.GeneratedMessage {
  factory SuggestPluginCommitMessageRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? projectId,
    $core.String? mountId,
    $core.String? locale,
  }) {
    final result = SuggestPluginCommitMessageRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (projectId != null) result.projectId = projectId;
    if (mountId != null) result.mountId = mountId;
    if (locale != null) result.locale = locale;
    return result;
  }

  SuggestPluginCommitMessageRequest._();

  factory SuggestPluginCommitMessageRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestPluginCommitMessageRequest()..mergeFromBuffer(data, registry);
  factory SuggestPluginCommitMessageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestPluginCommitMessageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestPluginCommitMessageRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestPluginCommitMessageRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'projectId')
    ..aOS(4, _omitFieldNames ? '' : 'mountId')
    ..aOS(5, _omitFieldNames ? '' : 'locale')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestPluginCommitMessageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestPluginCommitMessageRequest copyWith(
          void Function(SuggestPluginCommitMessageRequest) updates) =>
      super.copyWith((message) =>
              updates(message as SuggestPluginCommitMessageRequest))
          as SuggestPluginCommitMessageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestPluginCommitMessageRequest() / SuggestPluginCommitMessageRequest.new instead')
  static SuggestPluginCommitMessageRequest create() =>
      SuggestPluginCommitMessageRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SuggestPluginCommitMessageRequest._();
  @$core.override
  SuggestPluginCommitMessageRequest createEmptyInstance() =>
      SuggestPluginCommitMessageRequest._();
  @$core.pragma('dart2js:noInline')
  static SuggestPluginCommitMessageRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestPluginCommitMessageRequest>(
          SuggestPluginCommitMessageRequest.$_createMessage);
  static SuggestPluginCommitMessageRequest? _defaultInstance;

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
  $core.String get projectId => $_getSZ(2);
  @$pb.TagNumber(3)
  set projectId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProjectId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProjectId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get mountId => $_getSZ(3);
  @$pb.TagNumber(4)
  set mountId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMountId() => $_has(3);
  @$pb.TagNumber(4)
  void clearMountId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get locale => $_getSZ(4);
  @$pb.TagNumber(5)
  set locale($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLocale() => $_has(4);
  @$pb.TagNumber(5)
  void clearLocale() => $_clearField(5);
}

class SuggestPluginCommitMessageResponse extends $pb.GeneratedMessage {
  factory SuggestPluginCommitMessageResponse({
    $core.bool? ok,
    $core.String? pluginId,
    $core.String? subject,
    $core.String? body,
    $core.String? errorMessage,
  }) {
    final result = SuggestPluginCommitMessageResponse._();
    if (ok != null) result.ok = ok;
    if (pluginId != null) result.pluginId = pluginId;
    if (subject != null) result.subject = subject;
    if (body != null) result.body = body;
    if (errorMessage != null) result.errorMessage = errorMessage;
    return result;
  }

  SuggestPluginCommitMessageResponse._();

  factory SuggestPluginCommitMessageResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestPluginCommitMessageResponse()..mergeFromBuffer(data, registry);
  factory SuggestPluginCommitMessageResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SuggestPluginCommitMessageResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SuggestPluginCommitMessageResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SuggestPluginCommitMessageResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aOS(2, _omitFieldNames ? '' : 'pluginId')
    ..aOS(3, _omitFieldNames ? '' : 'subject')
    ..aOS(4, _omitFieldNames ? '' : 'body')
    ..aOS(5, _omitFieldNames ? '' : 'errorMessage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestPluginCommitMessageResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SuggestPluginCommitMessageResponse copyWith(
          void Function(SuggestPluginCommitMessageResponse) updates) =>
      super.copyWith((message) =>
              updates(message as SuggestPluginCommitMessageResponse))
          as SuggestPluginCommitMessageResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SuggestPluginCommitMessageResponse() / SuggestPluginCommitMessageResponse.new instead')
  static SuggestPluginCommitMessageResponse create() =>
      SuggestPluginCommitMessageResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SuggestPluginCommitMessageResponse._();
  @$core.override
  SuggestPluginCommitMessageResponse createEmptyInstance() =>
      SuggestPluginCommitMessageResponse._();
  @$core.pragma('dart2js:noInline')
  static SuggestPluginCommitMessageResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SuggestPluginCommitMessageResponse>(
          SuggestPluginCommitMessageResponse.$_createMessage);
  static SuggestPluginCommitMessageResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pluginId => $_getSZ(1);
  @$pb.TagNumber(2)
  set pluginId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get subject => $_getSZ(2);
  @$pb.TagNumber(3)
  set subject($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubject() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubject() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get body => $_getSZ(3);
  @$pb.TagNumber(4)
  set body($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBody() => $_has(3);
  @$pb.TagNumber(4)
  void clearBody() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get errorMessage => $_getSZ(4);
  @$pb.TagNumber(5)
  set errorMessage($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasErrorMessage() => $_has(4);
  @$pb.TagNumber(5)
  void clearErrorMessage() => $_clearField(5);
}

class GetPluginSecretStatusRequest extends $pb.GeneratedMessage {
  factory GetPluginSecretStatusRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
  }) {
    final result = GetPluginSecretStatusRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    return result;
  }

  GetPluginSecretStatusRequest._();

  factory GetPluginSecretStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPluginSecretStatusRequest()..mergeFromBuffer(data, registry);
  factory GetPluginSecretStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPluginSecretStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPluginSecretStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetPluginSecretStatusRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPluginSecretStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPluginSecretStatusRequest copyWith(
          void Function(GetPluginSecretStatusRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetPluginSecretStatusRequest))
          as GetPluginSecretStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetPluginSecretStatusRequest() / GetPluginSecretStatusRequest.new instead')
  static GetPluginSecretStatusRequest create() =>
      GetPluginSecretStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetPluginSecretStatusRequest._();
  @$core.override
  GetPluginSecretStatusRequest createEmptyInstance() =>
      GetPluginSecretStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static GetPluginSecretStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPluginSecretStatusRequest>(
          GetPluginSecretStatusRequest.$_createMessage);
  static GetPluginSecretStatusRequest? _defaultInstance;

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
}

class PluginSecretKeyStatus extends $pb.GeneratedMessage {
  factory PluginSecretKeyStatus({
    $core.String? key,
    $core.bool? configured,
    $fixnum.Int64? updatedUnixMs,
    $core.String? authMethod,
    $core.String? accountLogin,
    $core.String? accountHost,
  }) {
    final result = PluginSecretKeyStatus._();
    if (key != null) result.key = key;
    if (configured != null) result.configured = configured;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (authMethod != null) result.authMethod = authMethod;
    if (accountLogin != null) result.accountLogin = accountLogin;
    if (accountHost != null) result.accountHost = accountHost;
    return result;
  }

  PluginSecretKeyStatus._();

  factory PluginSecretKeyStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginSecretKeyStatus()..mergeFromBuffer(data, registry);
  factory PluginSecretKeyStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginSecretKeyStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginSecretKeyStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginSecretKeyStatus.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOB(2, _omitFieldNames ? '' : 'configured')
    ..aInt64(3, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aOS(4, _omitFieldNames ? '' : 'authMethod')
    ..aOS(5, _omitFieldNames ? '' : 'accountLogin')
    ..aOS(6, _omitFieldNames ? '' : 'accountHost')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginSecretKeyStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginSecretKeyStatus copyWith(
          void Function(PluginSecretKeyStatus) updates) =>
      super.copyWith((message) => updates(message as PluginSecretKeyStatus))
          as PluginSecretKeyStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginSecretKeyStatus() / PluginSecretKeyStatus.new instead')
  static PluginSecretKeyStatus create() => PluginSecretKeyStatus._();
  static $pb.GeneratedMessage $_createMessage() => PluginSecretKeyStatus._();
  @$core.override
  PluginSecretKeyStatus createEmptyInstance() => PluginSecretKeyStatus._();
  @$core.pragma('dart2js:noInline')
  static PluginSecretKeyStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginSecretKeyStatus>(
          PluginSecretKeyStatus.$_createMessage);
  static PluginSecretKeyStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get configured => $_getBF(1);
  @$pb.TagNumber(2)
  set configured($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasConfigured() => $_has(1);
  @$pb.TagNumber(2)
  void clearConfigured() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get updatedUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUpdatedUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearUpdatedUnixMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get authMethod => $_getSZ(3);
  @$pb.TagNumber(4)
  set authMethod($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthMethod() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthMethod() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get accountLogin => $_getSZ(4);
  @$pb.TagNumber(5)
  set accountLogin($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAccountLogin() => $_has(4);
  @$pb.TagNumber(5)
  void clearAccountLogin() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get accountHost => $_getSZ(5);
  @$pb.TagNumber(6)
  set accountHost($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAccountHost() => $_has(5);
  @$pb.TagNumber(6)
  void clearAccountHost() => $_clearField(6);
}

class GetPluginSecretStatusResponse extends $pb.GeneratedMessage {
  factory GetPluginSecretStatusResponse({
    $core.Iterable<PluginSecretKeyStatus>? keys,
  }) {
    final result = GetPluginSecretStatusResponse._();
    if (keys != null) result.keys.addAll(keys);
    return result;
  }

  GetPluginSecretStatusResponse._();

  factory GetPluginSecretStatusResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPluginSecretStatusResponse()..mergeFromBuffer(data, registry);
  factory GetPluginSecretStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPluginSecretStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPluginSecretStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetPluginSecretStatusResponse.$_createMessage)
    ..pPM<PluginSecretKeyStatus>(1, _omitFieldNames ? '' : 'keys',
        subBuilder: PluginSecretKeyStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPluginSecretStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPluginSecretStatusResponse copyWith(
          void Function(GetPluginSecretStatusResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetPluginSecretStatusResponse))
          as GetPluginSecretStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetPluginSecretStatusResponse() / GetPluginSecretStatusResponse.new instead')
  static GetPluginSecretStatusResponse create() =>
      GetPluginSecretStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetPluginSecretStatusResponse._();
  @$core.override
  GetPluginSecretStatusResponse createEmptyInstance() =>
      GetPluginSecretStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static GetPluginSecretStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPluginSecretStatusResponse>(
          GetPluginSecretStatusResponse.$_createMessage);
  static GetPluginSecretStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PluginSecretKeyStatus> get keys => $_getList(0);
}

class SetPluginSecretsRequest extends $pb.GeneratedMessage {
  factory SetPluginSecretsRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? setValues,
    $core.Iterable<$core.String>? deleteKeys,
  }) {
    final result = SetPluginSecretsRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (setValues != null) result.setValues.addEntries(setValues);
    if (deleteKeys != null) result.deleteKeys.addAll(deleteKeys);
    return result;
  }

  SetPluginSecretsRequest._();

  factory SetPluginSecretsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPluginSecretsRequest()..mergeFromBuffer(data, registry);
  factory SetPluginSecretsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPluginSecretsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetPluginSecretsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetPluginSecretsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..m<$core.String, $core.String>(3, _omitFieldNames ? '' : 'setValues',
        entryClassName: 'SetPluginSecretsRequest.SetValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..pPS(4, _omitFieldNames ? '' : 'deleteKeys')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPluginSecretsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPluginSecretsRequest copyWith(
          void Function(SetPluginSecretsRequest) updates) =>
      super.copyWith((message) => updates(message as SetPluginSecretsRequest))
          as SetPluginSecretsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetPluginSecretsRequest() / SetPluginSecretsRequest.new instead')
  static SetPluginSecretsRequest create() => SetPluginSecretsRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetPluginSecretsRequest._();
  @$core.override
  SetPluginSecretsRequest createEmptyInstance() => SetPluginSecretsRequest._();
  @$core.pragma('dart2js:noInline')
  static SetPluginSecretsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetPluginSecretsRequest>(
          SetPluginSecretsRequest.$_createMessage);
  static SetPluginSecretsRequest? _defaultInstance;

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
  $pb.PbMap<$core.String, $core.String> get setValues => $_getMap(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get deleteKeys => $_getList(3);
}

class SetPluginSecretsResponse extends $pb.GeneratedMessage {
  factory SetPluginSecretsResponse({
    $core.Iterable<PluginSecretKeyStatus>? keys,
  }) {
    final result = SetPluginSecretsResponse._();
    if (keys != null) result.keys.addAll(keys);
    return result;
  }

  SetPluginSecretsResponse._();

  factory SetPluginSecretsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPluginSecretsResponse()..mergeFromBuffer(data, registry);
  factory SetPluginSecretsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPluginSecretsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetPluginSecretsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetPluginSecretsResponse.$_createMessage)
    ..pPM<PluginSecretKeyStatus>(1, _omitFieldNames ? '' : 'keys',
        subBuilder: PluginSecretKeyStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPluginSecretsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPluginSecretsResponse copyWith(
          void Function(SetPluginSecretsResponse) updates) =>
      super.copyWith((message) => updates(message as SetPluginSecretsResponse))
          as SetPluginSecretsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetPluginSecretsResponse() / SetPluginSecretsResponse.new instead')
  static SetPluginSecretsResponse create() => SetPluginSecretsResponse._();
  static $pb.GeneratedMessage $_createMessage() => SetPluginSecretsResponse._();
  @$core.override
  SetPluginSecretsResponse createEmptyInstance() =>
      SetPluginSecretsResponse._();
  @$core.pragma('dart2js:noInline')
  static SetPluginSecretsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetPluginSecretsResponse>(
          SetPluginSecretsResponse.$_createMessage);
  static SetPluginSecretsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PluginSecretKeyStatus> get keys => $_getList(0);
}

class RescanMarketplaceCapabilitiesRequest extends $pb.GeneratedMessage {
  factory RescanMarketplaceCapabilitiesRequest({
    $core.String? workspaceRoot,
    $core.bool? refreshRemoteMarkets,
  }) {
    final result = RescanMarketplaceCapabilitiesRequest._();
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (refreshRemoteMarkets != null)
      result.refreshRemoteMarkets = refreshRemoteMarkets;
    return result;
  }

  RescanMarketplaceCapabilitiesRequest._();

  factory RescanMarketplaceCapabilitiesRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RescanMarketplaceCapabilitiesRequest()..mergeFromBuffer(data, registry);
  factory RescanMarketplaceCapabilitiesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RescanMarketplaceCapabilitiesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RescanMarketplaceCapabilitiesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: RescanMarketplaceCapabilitiesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOB(2, _omitFieldNames ? '' : 'refreshRemoteMarkets')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RescanMarketplaceCapabilitiesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RescanMarketplaceCapabilitiesRequest copyWith(
          void Function(RescanMarketplaceCapabilitiesRequest) updates) =>
      super.copyWith((message) =>
              updates(message as RescanMarketplaceCapabilitiesRequest))
          as RescanMarketplaceCapabilitiesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RescanMarketplaceCapabilitiesRequest() / RescanMarketplaceCapabilitiesRequest.new instead')
  static RescanMarketplaceCapabilitiesRequest create() =>
      RescanMarketplaceCapabilitiesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RescanMarketplaceCapabilitiesRequest._();
  @$core.override
  RescanMarketplaceCapabilitiesRequest createEmptyInstance() =>
      RescanMarketplaceCapabilitiesRequest._();
  @$core.pragma('dart2js:noInline')
  static RescanMarketplaceCapabilitiesRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              RescanMarketplaceCapabilitiesRequest>(
          RescanMarketplaceCapabilitiesRequest.$_createMessage);
  static RescanMarketplaceCapabilitiesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get workspaceRoot => $_getSZ(0);
  @$pb.TagNumber(1)
  set workspaceRoot($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkspaceRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkspaceRoot() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get refreshRemoteMarkets => $_getBF(1);
  @$pb.TagNumber(2)
  set refreshRemoteMarkets($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRefreshRemoteMarkets() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefreshRemoteMarkets() => $_clearField(2);
}

class RescanMarketplaceCapabilitiesResponse extends $pb.GeneratedMessage {
  factory RescanMarketplaceCapabilitiesResponse({
    $1.MarketplaceLiveMetrics? liveMetrics,
    $core.Iterable<$core.String>? warnings,
  }) {
    final result = RescanMarketplaceCapabilitiesResponse._();
    if (liveMetrics != null) result.liveMetrics = liveMetrics;
    if (warnings != null) result.warnings.addAll(warnings);
    return result;
  }

  RescanMarketplaceCapabilitiesResponse._();

  factory RescanMarketplaceCapabilitiesResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RescanMarketplaceCapabilitiesResponse()..mergeFromBuffer(data, registry);
  factory RescanMarketplaceCapabilitiesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RescanMarketplaceCapabilitiesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RescanMarketplaceCapabilitiesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance:
          RescanMarketplaceCapabilitiesResponse.$_createMessage)
    ..aOM<$1.MarketplaceLiveMetrics>(1, _omitFieldNames ? '' : 'liveMetrics',
        subBuilder: $1.MarketplaceLiveMetrics.$_createMessage)
    ..pPS(2, _omitFieldNames ? '' : 'warnings')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RescanMarketplaceCapabilitiesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RescanMarketplaceCapabilitiesResponse copyWith(
          void Function(RescanMarketplaceCapabilitiesResponse) updates) =>
      super.copyWith((message) =>
              updates(message as RescanMarketplaceCapabilitiesResponse))
          as RescanMarketplaceCapabilitiesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RescanMarketplaceCapabilitiesResponse() / RescanMarketplaceCapabilitiesResponse.new instead')
  static RescanMarketplaceCapabilitiesResponse create() =>
      RescanMarketplaceCapabilitiesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RescanMarketplaceCapabilitiesResponse._();
  @$core.override
  RescanMarketplaceCapabilitiesResponse createEmptyInstance() =>
      RescanMarketplaceCapabilitiesResponse._();
  @$core.pragma('dart2js:noInline')
  static RescanMarketplaceCapabilitiesResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              RescanMarketplaceCapabilitiesResponse>(
          RescanMarketplaceCapabilitiesResponse.$_createMessage);
  static RescanMarketplaceCapabilitiesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.MarketplaceLiveMetrics get liveMetrics => $_getN(0);
  @$pb.TagNumber(1)
  set liveMetrics($1.MarketplaceLiveMetrics value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLiveMetrics() => $_has(0);
  @$pb.TagNumber(1)
  void clearLiveMetrics() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.MarketplaceLiveMetrics ensureLiveMetrics() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get warnings => $_getList(1);
}

class SetExternalCapabilityDecisionRequest extends $pb.GeneratedMessage {
  factory SetExternalCapabilityDecisionRequest({
    $core.String? originKey,
    $core.String? workspaceRoot,
    $core.String? capabilityKind,
    $core.String? originEcosystem,
    $core.String? expectedSourceSha256,
    $core.bool? approved,
    $core.bool? enabled,
  }) {
    final result = SetExternalCapabilityDecisionRequest._();
    if (originKey != null) result.originKey = originKey;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (capabilityKind != null) result.capabilityKind = capabilityKind;
    if (originEcosystem != null) result.originEcosystem = originEcosystem;
    if (expectedSourceSha256 != null)
      result.expectedSourceSha256 = expectedSourceSha256;
    if (approved != null) result.approved = approved;
    if (enabled != null) result.enabled = enabled;
    return result;
  }

  SetExternalCapabilityDecisionRequest._();

  factory SetExternalCapabilityDecisionRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetExternalCapabilityDecisionRequest()..mergeFromBuffer(data, registry);
  factory SetExternalCapabilityDecisionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetExternalCapabilityDecisionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetExternalCapabilityDecisionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetExternalCapabilityDecisionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'originKey')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'capabilityKind')
    ..aOS(4, _omitFieldNames ? '' : 'originEcosystem')
    ..aOS(5, _omitFieldNames ? '' : 'expectedSourceSha256')
    ..aOB(6, _omitFieldNames ? '' : 'approved')
    ..aOB(7, _omitFieldNames ? '' : 'enabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetExternalCapabilityDecisionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetExternalCapabilityDecisionRequest copyWith(
          void Function(SetExternalCapabilityDecisionRequest) updates) =>
      super.copyWith((message) =>
              updates(message as SetExternalCapabilityDecisionRequest))
          as SetExternalCapabilityDecisionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetExternalCapabilityDecisionRequest() / SetExternalCapabilityDecisionRequest.new instead')
  static SetExternalCapabilityDecisionRequest create() =>
      SetExternalCapabilityDecisionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetExternalCapabilityDecisionRequest._();
  @$core.override
  SetExternalCapabilityDecisionRequest createEmptyInstance() =>
      SetExternalCapabilityDecisionRequest._();
  @$core.pragma('dart2js:noInline')
  static SetExternalCapabilityDecisionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              SetExternalCapabilityDecisionRequest>(
          SetExternalCapabilityDecisionRequest.$_createMessage);
  static SetExternalCapabilityDecisionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get originKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set originKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOriginKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearOriginKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workspaceRoot => $_getSZ(1);
  @$pb.TagNumber(2)
  set workspaceRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkspaceRoot() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkspaceRoot() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get capabilityKind => $_getSZ(2);
  @$pb.TagNumber(3)
  set capabilityKind($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCapabilityKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearCapabilityKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get originEcosystem => $_getSZ(3);
  @$pb.TagNumber(4)
  set originEcosystem($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOriginEcosystem() => $_has(3);
  @$pb.TagNumber(4)
  void clearOriginEcosystem() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get expectedSourceSha256 => $_getSZ(4);
  @$pb.TagNumber(5)
  set expectedSourceSha256($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasExpectedSourceSha256() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpectedSourceSha256() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get approved => $_getBF(5);
  @$pb.TagNumber(6)
  set approved($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasApproved() => $_has(5);
  @$pb.TagNumber(6)
  void clearApproved() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get enabled => $_getBF(6);
  @$pb.TagNumber(7)
  set enabled($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEnabled() => $_has(6);
  @$pb.TagNumber(7)
  void clearEnabled() => $_clearField(7);
}

class SetExternalCapabilityDecisionResponse extends $pb.GeneratedMessage {
  factory SetExternalCapabilityDecisionResponse({
    $core.String? originKey,
    $core.String? approvalState,
    $core.bool? approved,
    $core.bool? enabled,
    $fixnum.Int64? decisionRev,
  }) {
    final result = SetExternalCapabilityDecisionResponse._();
    if (originKey != null) result.originKey = originKey;
    if (approvalState != null) result.approvalState = approvalState;
    if (approved != null) result.approved = approved;
    if (enabled != null) result.enabled = enabled;
    if (decisionRev != null) result.decisionRev = decisionRev;
    return result;
  }

  SetExternalCapabilityDecisionResponse._();

  factory SetExternalCapabilityDecisionResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetExternalCapabilityDecisionResponse()..mergeFromBuffer(data, registry);
  factory SetExternalCapabilityDecisionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetExternalCapabilityDecisionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetExternalCapabilityDecisionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance:
          SetExternalCapabilityDecisionResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'originKey')
    ..aOS(2, _omitFieldNames ? '' : 'approvalState')
    ..aOB(3, _omitFieldNames ? '' : 'approved')
    ..aOB(4, _omitFieldNames ? '' : 'enabled')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'decisionRev', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetExternalCapabilityDecisionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetExternalCapabilityDecisionResponse copyWith(
          void Function(SetExternalCapabilityDecisionResponse) updates) =>
      super.copyWith((message) =>
              updates(message as SetExternalCapabilityDecisionResponse))
          as SetExternalCapabilityDecisionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetExternalCapabilityDecisionResponse() / SetExternalCapabilityDecisionResponse.new instead')
  static SetExternalCapabilityDecisionResponse create() =>
      SetExternalCapabilityDecisionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetExternalCapabilityDecisionResponse._();
  @$core.override
  SetExternalCapabilityDecisionResponse createEmptyInstance() =>
      SetExternalCapabilityDecisionResponse._();
  @$core.pragma('dart2js:noInline')
  static SetExternalCapabilityDecisionResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              SetExternalCapabilityDecisionResponse>(
          SetExternalCapabilityDecisionResponse.$_createMessage);
  static SetExternalCapabilityDecisionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get originKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set originKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOriginKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearOriginKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get approvalState => $_getSZ(1);
  @$pb.TagNumber(2)
  set approvalState($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasApprovalState() => $_has(1);
  @$pb.TagNumber(2)
  void clearApprovalState() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get approved => $_getBF(2);
  @$pb.TagNumber(3)
  set approved($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasApproved() => $_has(2);
  @$pb.TagNumber(3)
  void clearApproved() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get enabled => $_getBF(3);
  @$pb.TagNumber(4)
  set enabled($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEnabled() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnabled() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get decisionRev => $_getI64(4);
  @$pb.TagNumber(5)
  set decisionRev($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDecisionRev() => $_has(4);
  @$pb.TagNumber(5)
  void clearDecisionRev() => $_clearField(5);
}

class PluginWindowPopoverInfo extends $pb.GeneratedMessage {
  factory PluginWindowPopoverInfo({
    $core.bool? enabled,
    $core.String? viewId,
    $core.int? maxWidth,
    $core.int? maxHeight,
  }) {
    final result = PluginWindowPopoverInfo._();
    if (enabled != null) result.enabled = enabled;
    if (viewId != null) result.viewId = viewId;
    if (maxWidth != null) result.maxWidth = maxWidth;
    if (maxHeight != null) result.maxHeight = maxHeight;
    return result;
  }

  PluginWindowPopoverInfo._();

  factory PluginWindowPopoverInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowPopoverInfo()..mergeFromBuffer(data, registry);
  factory PluginWindowPopoverInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowPopoverInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginWindowPopoverInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginWindowPopoverInfo.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aOS(2, _omitFieldNames ? '' : 'viewId')
    ..aI(3, _omitFieldNames ? '' : 'maxWidth', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'maxHeight', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowPopoverInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowPopoverInfo copyWith(
          void Function(PluginWindowPopoverInfo) updates) =>
      super.copyWith((message) => updates(message as PluginWindowPopoverInfo))
          as PluginWindowPopoverInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginWindowPopoverInfo() / PluginWindowPopoverInfo.new instead')
  static PluginWindowPopoverInfo create() => PluginWindowPopoverInfo._();
  static $pb.GeneratedMessage $_createMessage() => PluginWindowPopoverInfo._();
  @$core.override
  PluginWindowPopoverInfo createEmptyInstance() => PluginWindowPopoverInfo._();
  @$core.pragma('dart2js:noInline')
  static PluginWindowPopoverInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginWindowPopoverInfo>(
          PluginWindowPopoverInfo.$_createMessage);
  static PluginWindowPopoverInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get viewId => $_getSZ(1);
  @$pb.TagNumber(2)
  set viewId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasViewId() => $_has(1);
  @$pb.TagNumber(2)
  void clearViewId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get maxWidth => $_getIZ(2);
  @$pb.TagNumber(3)
  set maxWidth($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMaxWidth() => $_has(2);
  @$pb.TagNumber(3)
  void clearMaxWidth() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get maxHeight => $_getIZ(3);
  @$pb.TagNumber(4)
  set maxHeight($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMaxHeight() => $_has(3);
  @$pb.TagNumber(4)
  void clearMaxHeight() => $_clearField(4);
}

class PluginWindowPlatformInfo extends $pb.GeneratedMessage {
  factory PluginWindowPlatformInfo({
    $core.String? mode,
    $core.String? viewId,
    $core.String? staticViewPath,
    $core.bool? liveCapsuleSync,
  }) {
    final result = PluginWindowPlatformInfo._();
    if (mode != null) result.mode = mode;
    if (viewId != null) result.viewId = viewId;
    if (staticViewPath != null) result.staticViewPath = staticViewPath;
    if (liveCapsuleSync != null) result.liveCapsuleSync = liveCapsuleSync;
    return result;
  }

  PluginWindowPlatformInfo._();

  factory PluginWindowPlatformInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowPlatformInfo()..mergeFromBuffer(data, registry);
  factory PluginWindowPlatformInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowPlatformInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginWindowPlatformInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginWindowPlatformInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'mode')
    ..aOS(2, _omitFieldNames ? '' : 'viewId')
    ..aOS(3, _omitFieldNames ? '' : 'staticViewPath')
    ..aOB(4, _omitFieldNames ? '' : 'liveCapsuleSync')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowPlatformInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowPlatformInfo copyWith(
          void Function(PluginWindowPlatformInfo) updates) =>
      super.copyWith((message) => updates(message as PluginWindowPlatformInfo))
          as PluginWindowPlatformInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginWindowPlatformInfo() / PluginWindowPlatformInfo.new instead')
  static PluginWindowPlatformInfo create() => PluginWindowPlatformInfo._();
  static $pb.GeneratedMessage $_createMessage() => PluginWindowPlatformInfo._();
  @$core.override
  PluginWindowPlatformInfo createEmptyInstance() =>
      PluginWindowPlatformInfo._();
  @$core.pragma('dart2js:noInline')
  static PluginWindowPlatformInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginWindowPlatformInfo>(
          PluginWindowPlatformInfo.$_createMessage);
  static PluginWindowPlatformInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mode => $_getSZ(0);
  @$pb.TagNumber(1)
  set mode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get viewId => $_getSZ(1);
  @$pb.TagNumber(2)
  set viewId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasViewId() => $_has(1);
  @$pb.TagNumber(2)
  void clearViewId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get staticViewPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set staticViewPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStaticViewPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearStaticViewPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get liveCapsuleSync => $_getBF(3);
  @$pb.TagNumber(4)
  set liveCapsuleSync($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLiveCapsuleSync() => $_has(3);
  @$pb.TagNumber(4)
  void clearLiveCapsuleSync() => $_clearField(4);
}

class PluginWindowBlueprintInfo extends $pb.GeneratedMessage {
  factory PluginWindowBlueprintInfo({
    $core.String? windowKey,
    $core.String? preset,
    $core.String? title,
    $core.String? icon,
    $core.bool? autoOpenOnEnable,
    $core.bool? allowPopOutFromTab,
    $core.String? uiMode,
    $core.String? entry,
    $core.String? viewId,
    $core.String? staticViewPath,
    $core.String? chromeMode,
    $core.int? defaultWidth,
    $core.int? defaultHeight,
    $core.int? minWidth,
    $core.int? minHeight,
    $core.int? maxWidth,
    $core.int? maxHeight,
    $core.bool? resizable,
    $core.bool? alwaysOnTop,
    $core.bool? transparent,
    $core.String? clickThrough,
    $core.bool? snapToEdge,
    $core.bool? showOnAllWorkspaces,
    PluginWindowPopoverInfo? popover,
    PluginWindowPlatformInfo? mobile,
    PluginWindowPlatformInfo? web,
    PluginWindowPlatformInfo? tui,
  }) {
    final result = PluginWindowBlueprintInfo._();
    if (windowKey != null) result.windowKey = windowKey;
    if (preset != null) result.preset = preset;
    if (title != null) result.title = title;
    if (icon != null) result.icon = icon;
    if (autoOpenOnEnable != null) result.autoOpenOnEnable = autoOpenOnEnable;
    if (allowPopOutFromTab != null)
      result.allowPopOutFromTab = allowPopOutFromTab;
    if (uiMode != null) result.uiMode = uiMode;
    if (entry != null) result.entry = entry;
    if (viewId != null) result.viewId = viewId;
    if (staticViewPath != null) result.staticViewPath = staticViewPath;
    if (chromeMode != null) result.chromeMode = chromeMode;
    if (defaultWidth != null) result.defaultWidth = defaultWidth;
    if (defaultHeight != null) result.defaultHeight = defaultHeight;
    if (minWidth != null) result.minWidth = minWidth;
    if (minHeight != null) result.minHeight = minHeight;
    if (maxWidth != null) result.maxWidth = maxWidth;
    if (maxHeight != null) result.maxHeight = maxHeight;
    if (resizable != null) result.resizable = resizable;
    if (alwaysOnTop != null) result.alwaysOnTop = alwaysOnTop;
    if (transparent != null) result.transparent = transparent;
    if (clickThrough != null) result.clickThrough = clickThrough;
    if (snapToEdge != null) result.snapToEdge = snapToEdge;
    if (showOnAllWorkspaces != null)
      result.showOnAllWorkspaces = showOnAllWorkspaces;
    if (popover != null) result.popover = popover;
    if (mobile != null) result.mobile = mobile;
    if (web != null) result.web = web;
    if (tui != null) result.tui = tui;
    return result;
  }

  PluginWindowBlueprintInfo._();

  factory PluginWindowBlueprintInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowBlueprintInfo()..mergeFromBuffer(data, registry);
  factory PluginWindowBlueprintInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowBlueprintInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginWindowBlueprintInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginWindowBlueprintInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'windowKey')
    ..aOS(2, _omitFieldNames ? '' : 'preset')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'icon')
    ..aOB(5, _omitFieldNames ? '' : 'autoOpenOnEnable')
    ..aOB(6, _omitFieldNames ? '' : 'allowPopOutFromTab')
    ..aOS(7, _omitFieldNames ? '' : 'uiMode')
    ..aOS(8, _omitFieldNames ? '' : 'entry')
    ..aOS(9, _omitFieldNames ? '' : 'viewId')
    ..aOS(10, _omitFieldNames ? '' : 'staticViewPath')
    ..aOS(11, _omitFieldNames ? '' : 'chromeMode')
    ..aI(12, _omitFieldNames ? '' : 'defaultWidth',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(13, _omitFieldNames ? '' : 'defaultHeight',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(14, _omitFieldNames ? '' : 'minWidth', fieldType: $pb.PbFieldType.OU3)
    ..aI(15, _omitFieldNames ? '' : 'minHeight', fieldType: $pb.PbFieldType.OU3)
    ..aI(16, _omitFieldNames ? '' : 'maxWidth', fieldType: $pb.PbFieldType.OU3)
    ..aI(17, _omitFieldNames ? '' : 'maxHeight', fieldType: $pb.PbFieldType.OU3)
    ..aOB(18, _omitFieldNames ? '' : 'resizable')
    ..aOB(19, _omitFieldNames ? '' : 'alwaysOnTop')
    ..aOB(20, _omitFieldNames ? '' : 'transparent')
    ..aOS(21, _omitFieldNames ? '' : 'clickThrough')
    ..aOB(22, _omitFieldNames ? '' : 'snapToEdge')
    ..aOB(23, _omitFieldNames ? '' : 'showOnAllWorkspaces')
    ..aOM<PluginWindowPopoverInfo>(24, _omitFieldNames ? '' : 'popover',
        subBuilder: PluginWindowPopoverInfo.$_createMessage)
    ..aOM<PluginWindowPlatformInfo>(25, _omitFieldNames ? '' : 'mobile',
        subBuilder: PluginWindowPlatformInfo.$_createMessage)
    ..aOM<PluginWindowPlatformInfo>(26, _omitFieldNames ? '' : 'web',
        subBuilder: PluginWindowPlatformInfo.$_createMessage)
    ..aOM<PluginWindowPlatformInfo>(27, _omitFieldNames ? '' : 'tui',
        subBuilder: PluginWindowPlatformInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowBlueprintInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowBlueprintInfo copyWith(
          void Function(PluginWindowBlueprintInfo) updates) =>
      super.copyWith((message) => updates(message as PluginWindowBlueprintInfo))
          as PluginWindowBlueprintInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginWindowBlueprintInfo() / PluginWindowBlueprintInfo.new instead')
  static PluginWindowBlueprintInfo create() => PluginWindowBlueprintInfo._();
  static $pb.GeneratedMessage $_createMessage() =>
      PluginWindowBlueprintInfo._();
  @$core.override
  PluginWindowBlueprintInfo createEmptyInstance() =>
      PluginWindowBlueprintInfo._();
  @$core.pragma('dart2js:noInline')
  static PluginWindowBlueprintInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginWindowBlueprintInfo>(
          PluginWindowBlueprintInfo.$_createMessage);
  static PluginWindowBlueprintInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get windowKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set windowKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWindowKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearWindowKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get preset => $_getSZ(1);
  @$pb.TagNumber(2)
  set preset($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPreset() => $_has(1);
  @$pb.TagNumber(2)
  void clearPreset() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get icon => $_getSZ(3);
  @$pb.TagNumber(4)
  set icon($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIcon() => $_has(3);
  @$pb.TagNumber(4)
  void clearIcon() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get autoOpenOnEnable => $_getBF(4);
  @$pb.TagNumber(5)
  set autoOpenOnEnable($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAutoOpenOnEnable() => $_has(4);
  @$pb.TagNumber(5)
  void clearAutoOpenOnEnable() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get allowPopOutFromTab => $_getBF(5);
  @$pb.TagNumber(6)
  set allowPopOutFromTab($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAllowPopOutFromTab() => $_has(5);
  @$pb.TagNumber(6)
  void clearAllowPopOutFromTab() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get uiMode => $_getSZ(6);
  @$pb.TagNumber(7)
  set uiMode($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUiMode() => $_has(6);
  @$pb.TagNumber(7)
  void clearUiMode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get entry => $_getSZ(7);
  @$pb.TagNumber(8)
  set entry($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasEntry() => $_has(7);
  @$pb.TagNumber(8)
  void clearEntry() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get viewId => $_getSZ(8);
  @$pb.TagNumber(9)
  set viewId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasViewId() => $_has(8);
  @$pb.TagNumber(9)
  void clearViewId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get staticViewPath => $_getSZ(9);
  @$pb.TagNumber(10)
  set staticViewPath($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasStaticViewPath() => $_has(9);
  @$pb.TagNumber(10)
  void clearStaticViewPath() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get chromeMode => $_getSZ(10);
  @$pb.TagNumber(11)
  set chromeMode($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasChromeMode() => $_has(10);
  @$pb.TagNumber(11)
  void clearChromeMode() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get defaultWidth => $_getIZ(11);
  @$pb.TagNumber(12)
  set defaultWidth($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDefaultWidth() => $_has(11);
  @$pb.TagNumber(12)
  void clearDefaultWidth() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get defaultHeight => $_getIZ(12);
  @$pb.TagNumber(13)
  set defaultHeight($core.int value) => $_setUnsignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasDefaultHeight() => $_has(12);
  @$pb.TagNumber(13)
  void clearDefaultHeight() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get minWidth => $_getIZ(13);
  @$pb.TagNumber(14)
  set minWidth($core.int value) => $_setUnsignedInt32(13, value);
  @$pb.TagNumber(14)
  $core.bool hasMinWidth() => $_has(13);
  @$pb.TagNumber(14)
  void clearMinWidth() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get minHeight => $_getIZ(14);
  @$pb.TagNumber(15)
  set minHeight($core.int value) => $_setUnsignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasMinHeight() => $_has(14);
  @$pb.TagNumber(15)
  void clearMinHeight() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get maxWidth => $_getIZ(15);
  @$pb.TagNumber(16)
  set maxWidth($core.int value) => $_setUnsignedInt32(15, value);
  @$pb.TagNumber(16)
  $core.bool hasMaxWidth() => $_has(15);
  @$pb.TagNumber(16)
  void clearMaxWidth() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.int get maxHeight => $_getIZ(16);
  @$pb.TagNumber(17)
  set maxHeight($core.int value) => $_setUnsignedInt32(16, value);
  @$pb.TagNumber(17)
  $core.bool hasMaxHeight() => $_has(16);
  @$pb.TagNumber(17)
  void clearMaxHeight() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.bool get resizable => $_getBF(17);
  @$pb.TagNumber(18)
  set resizable($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(18)
  $core.bool hasResizable() => $_has(17);
  @$pb.TagNumber(18)
  void clearResizable() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.bool get alwaysOnTop => $_getBF(18);
  @$pb.TagNumber(19)
  set alwaysOnTop($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasAlwaysOnTop() => $_has(18);
  @$pb.TagNumber(19)
  void clearAlwaysOnTop() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.bool get transparent => $_getBF(19);
  @$pb.TagNumber(20)
  set transparent($core.bool value) => $_setBool(19, value);
  @$pb.TagNumber(20)
  $core.bool hasTransparent() => $_has(19);
  @$pb.TagNumber(20)
  void clearTransparent() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get clickThrough => $_getSZ(20);
  @$pb.TagNumber(21)
  set clickThrough($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasClickThrough() => $_has(20);
  @$pb.TagNumber(21)
  void clearClickThrough() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.bool get snapToEdge => $_getBF(21);
  @$pb.TagNumber(22)
  set snapToEdge($core.bool value) => $_setBool(21, value);
  @$pb.TagNumber(22)
  $core.bool hasSnapToEdge() => $_has(21);
  @$pb.TagNumber(22)
  void clearSnapToEdge() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.bool get showOnAllWorkspaces => $_getBF(22);
  @$pb.TagNumber(23)
  set showOnAllWorkspaces($core.bool value) => $_setBool(22, value);
  @$pb.TagNumber(23)
  $core.bool hasShowOnAllWorkspaces() => $_has(22);
  @$pb.TagNumber(23)
  void clearShowOnAllWorkspaces() => $_clearField(23);

  @$pb.TagNumber(24)
  PluginWindowPopoverInfo get popover => $_getN(23);
  @$pb.TagNumber(24)
  set popover(PluginWindowPopoverInfo value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasPopover() => $_has(23);
  @$pb.TagNumber(24)
  void clearPopover() => $_clearField(24);
  @$pb.TagNumber(24)
  PluginWindowPopoverInfo ensurePopover() => $_ensure(23);

  @$pb.TagNumber(25)
  PluginWindowPlatformInfo get mobile => $_getN(24);
  @$pb.TagNumber(25)
  set mobile(PluginWindowPlatformInfo value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasMobile() => $_has(24);
  @$pb.TagNumber(25)
  void clearMobile() => $_clearField(25);
  @$pb.TagNumber(25)
  PluginWindowPlatformInfo ensureMobile() => $_ensure(24);

  @$pb.TagNumber(26)
  PluginWindowPlatformInfo get web => $_getN(25);
  @$pb.TagNumber(26)
  set web(PluginWindowPlatformInfo value) => $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasWeb() => $_has(25);
  @$pb.TagNumber(26)
  void clearWeb() => $_clearField(26);
  @$pb.TagNumber(26)
  PluginWindowPlatformInfo ensureWeb() => $_ensure(25);

  @$pb.TagNumber(27)
  PluginWindowPlatformInfo get tui => $_getN(26);
  @$pb.TagNumber(27)
  set tui(PluginWindowPlatformInfo value) => $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasTui() => $_has(26);
  @$pb.TagNumber(27)
  void clearTui() => $_clearField(27);
  @$pb.TagNumber(27)
  PluginWindowPlatformInfo ensureTui() => $_ensure(26);
}

class PluginWindowSummary extends $pb.GeneratedMessage {
  factory PluginWindowSummary({
    $core.String? tone,
    $core.String? title,
    $core.String? subtitle,
    $core.int? badgeCount,
    $core.String? targetSessionId,
  }) {
    final result = PluginWindowSummary._();
    if (tone != null) result.tone = tone;
    if (title != null) result.title = title;
    if (subtitle != null) result.subtitle = subtitle;
    if (badgeCount != null) result.badgeCount = badgeCount;
    if (targetSessionId != null) result.targetSessionId = targetSessionId;
    return result;
  }

  PluginWindowSummary._();

  factory PluginWindowSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowSummary()..mergeFromBuffer(data, registry);
  factory PluginWindowSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginWindowSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginWindowSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginWindowSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tone')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'subtitle')
    ..aI(4, _omitFieldNames ? '' : 'badgeCount', fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'targetSessionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginWindowSummary copyWith(void Function(PluginWindowSummary) updates) =>
      super.copyWith((message) => updates(message as PluginWindowSummary))
          as PluginWindowSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use PluginWindowSummary() / PluginWindowSummary.new instead')
  static PluginWindowSummary create() => PluginWindowSummary._();
  static $pb.GeneratedMessage $_createMessage() => PluginWindowSummary._();
  @$core.override
  PluginWindowSummary createEmptyInstance() => PluginWindowSummary._();
  @$core.pragma('dart2js:noInline')
  static PluginWindowSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginWindowSummary>(
          PluginWindowSummary.$_createMessage);
  static PluginWindowSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tone => $_getSZ(0);
  @$pb.TagNumber(1)
  set tone($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTone() => $_has(0);
  @$pb.TagNumber(1)
  void clearTone() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get subtitle => $_getSZ(2);
  @$pb.TagNumber(3)
  set subtitle($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubtitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubtitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get badgeCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set badgeCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBadgeCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearBadgeCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get targetSessionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set targetSessionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTargetSessionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearTargetSessionId() => $_clearField(5);
}

class PluginOpenWindowInstance extends $pb.GeneratedMessage {
  factory PluginOpenWindowInstance({
    $core.String? windowKey,
    $core.String? preset,
    $core.String? title,
    $core.bool? visible,
    $core.bool? focused,
    $core.bool? alwaysOnTop,
    $core.int? logicalWidth,
    $core.int? logicalHeight,
  }) {
    final result = PluginOpenWindowInstance._();
    if (windowKey != null) result.windowKey = windowKey;
    if (preset != null) result.preset = preset;
    if (title != null) result.title = title;
    if (visible != null) result.visible = visible;
    if (focused != null) result.focused = focused;
    if (alwaysOnTop != null) result.alwaysOnTop = alwaysOnTop;
    if (logicalWidth != null) result.logicalWidth = logicalWidth;
    if (logicalHeight != null) result.logicalHeight = logicalHeight;
    return result;
  }

  PluginOpenWindowInstance._();

  factory PluginOpenWindowInstance.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginOpenWindowInstance()..mergeFromBuffer(data, registry);
  factory PluginOpenWindowInstance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginOpenWindowInstance()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginOpenWindowInstance',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginOpenWindowInstance.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'windowKey')
    ..aOS(2, _omitFieldNames ? '' : 'preset')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOB(4, _omitFieldNames ? '' : 'visible')
    ..aOB(5, _omitFieldNames ? '' : 'focused')
    ..aOB(6, _omitFieldNames ? '' : 'alwaysOnTop')
    ..aI(7, _omitFieldNames ? '' : 'logicalWidth',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'logicalHeight',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginOpenWindowInstance clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginOpenWindowInstance copyWith(
          void Function(PluginOpenWindowInstance) updates) =>
      super.copyWith((message) => updates(message as PluginOpenWindowInstance))
          as PluginOpenWindowInstance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginOpenWindowInstance() / PluginOpenWindowInstance.new instead')
  static PluginOpenWindowInstance create() => PluginOpenWindowInstance._();
  static $pb.GeneratedMessage $_createMessage() => PluginOpenWindowInstance._();
  @$core.override
  PluginOpenWindowInstance createEmptyInstance() =>
      PluginOpenWindowInstance._();
  @$core.pragma('dart2js:noInline')
  static PluginOpenWindowInstance getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginOpenWindowInstance>(
          PluginOpenWindowInstance.$_createMessage);
  static PluginOpenWindowInstance? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get windowKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set windowKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWindowKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearWindowKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get preset => $_getSZ(1);
  @$pb.TagNumber(2)
  set preset($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPreset() => $_has(1);
  @$pb.TagNumber(2)
  void clearPreset() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get visible => $_getBF(3);
  @$pb.TagNumber(4)
  set visible($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVisible() => $_has(3);
  @$pb.TagNumber(4)
  void clearVisible() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get focused => $_getBF(4);
  @$pb.TagNumber(5)
  set focused($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFocused() => $_has(4);
  @$pb.TagNumber(5)
  void clearFocused() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get alwaysOnTop => $_getBF(5);
  @$pb.TagNumber(6)
  set alwaysOnTop($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAlwaysOnTop() => $_has(5);
  @$pb.TagNumber(6)
  void clearAlwaysOnTop() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get logicalWidth => $_getIZ(6);
  @$pb.TagNumber(7)
  set logicalWidth($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLogicalWidth() => $_has(6);
  @$pb.TagNumber(7)
  void clearLogicalWidth() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get logicalHeight => $_getIZ(7);
  @$pb.TagNumber(8)
  set logicalHeight($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLogicalHeight() => $_has(7);
  @$pb.TagNumber(8)
  void clearLogicalHeight() => $_clearField(8);
}

class ReadPluginAssetChunkRequest extends $pb.GeneratedMessage {
  factory ReadPluginAssetChunkRequest({
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.String? assetPath,
    $fixnum.Int64? offset,
    $core.int? maxBytes,
    $core.String? ifNoneMatch,
  }) {
    final result = ReadPluginAssetChunkRequest._();
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (assetPath != null) result.assetPath = assetPath;
    if (offset != null) result.offset = offset;
    if (maxBytes != null) result.maxBytes = maxBytes;
    if (ifNoneMatch != null) result.ifNoneMatch = ifNoneMatch;
    return result;
  }

  ReadPluginAssetChunkRequest._();

  factory ReadPluginAssetChunkRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginAssetChunkRequest()..mergeFromBuffer(data, registry);
  factory ReadPluginAssetChunkRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginAssetChunkRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadPluginAssetChunkRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadPluginAssetChunkRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOS(2, _omitFieldNames ? '' : 'workspaceRoot')
    ..aOS(3, _omitFieldNames ? '' : 'assetPath')
    ..a<$fixnum.Int64>(4, _omitFieldNames ? '' : 'offset', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(5, _omitFieldNames ? '' : 'maxBytes', fieldType: $pb.PbFieldType.OU3)
    ..aOS(6, _omitFieldNames ? '' : 'ifNoneMatch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginAssetChunkRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginAssetChunkRequest copyWith(
          void Function(ReadPluginAssetChunkRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ReadPluginAssetChunkRequest))
          as ReadPluginAssetChunkRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadPluginAssetChunkRequest() / ReadPluginAssetChunkRequest.new instead')
  static ReadPluginAssetChunkRequest create() =>
      ReadPluginAssetChunkRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReadPluginAssetChunkRequest._();
  @$core.override
  ReadPluginAssetChunkRequest createEmptyInstance() =>
      ReadPluginAssetChunkRequest._();
  @$core.pragma('dart2js:noInline')
  static ReadPluginAssetChunkRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadPluginAssetChunkRequest>(
          ReadPluginAssetChunkRequest.$_createMessage);
  static ReadPluginAssetChunkRequest? _defaultInstance;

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
  $fixnum.Int64 get offset => $_getI64(3);
  @$pb.TagNumber(4)
  set offset($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOffset() => $_has(3);
  @$pb.TagNumber(4)
  void clearOffset() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get maxBytes => $_getIZ(4);
  @$pb.TagNumber(5)
  set maxBytes($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaxBytes() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaxBytes() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get ifNoneMatch => $_getSZ(5);
  @$pb.TagNumber(6)
  set ifNoneMatch($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIfNoneMatch() => $_has(5);
  @$pb.TagNumber(6)
  void clearIfNoneMatch() => $_clearField(6);
}

class ReadPluginAssetChunkResponse extends $pb.GeneratedMessage {
  factory ReadPluginAssetChunkResponse({
    $core.bool? notModified,
    $core.String? contentType,
    $core.String? etag,
    $core.String? fileSha256,
    $fixnum.Int64? totalBytes,
    $core.List<$core.int>? chunk,
    $core.bool? eof,
  }) {
    final result = ReadPluginAssetChunkResponse._();
    if (notModified != null) result.notModified = notModified;
    if (contentType != null) result.contentType = contentType;
    if (etag != null) result.etag = etag;
    if (fileSha256 != null) result.fileSha256 = fileSha256;
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (chunk != null) result.chunk = chunk;
    if (eof != null) result.eof = eof;
    return result;
  }

  ReadPluginAssetChunkResponse._();

  factory ReadPluginAssetChunkResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginAssetChunkResponse()..mergeFromBuffer(data, registry);
  factory ReadPluginAssetChunkResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadPluginAssetChunkResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadPluginAssetChunkResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReadPluginAssetChunkResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'notModified')
    ..aOS(2, _omitFieldNames ? '' : 'contentType')
    ..aOS(3, _omitFieldNames ? '' : 'etag')
    ..aOS(4, _omitFieldNames ? '' : 'fileSha256')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'totalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'chunk', $pb.PbFieldType.OY)
    ..aOB(7, _omitFieldNames ? '' : 'eof')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginAssetChunkResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadPluginAssetChunkResponse copyWith(
          void Function(ReadPluginAssetChunkResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ReadPluginAssetChunkResponse))
          as ReadPluginAssetChunkResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReadPluginAssetChunkResponse() / ReadPluginAssetChunkResponse.new instead')
  static ReadPluginAssetChunkResponse create() =>
      ReadPluginAssetChunkResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReadPluginAssetChunkResponse._();
  @$core.override
  ReadPluginAssetChunkResponse createEmptyInstance() =>
      ReadPluginAssetChunkResponse._();
  @$core.pragma('dart2js:noInline')
  static ReadPluginAssetChunkResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadPluginAssetChunkResponse>(
          ReadPluginAssetChunkResponse.$_createMessage);
  static ReadPluginAssetChunkResponse? _defaultInstance;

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
  $core.String get fileSha256 => $_getSZ(3);
  @$pb.TagNumber(4)
  set fileSha256($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFileSha256() => $_has(3);
  @$pb.TagNumber(4)
  void clearFileSha256() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get totalBytes => $_getI64(4);
  @$pb.TagNumber(5)
  set totalBytes($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTotalBytes() => $_has(4);
  @$pb.TagNumber(5)
  void clearTotalBytes() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get chunk => $_getN(5);
  @$pb.TagNumber(6)
  set chunk($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasChunk() => $_has(5);
  @$pb.TagNumber(6)
  void clearChunk() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get eof => $_getBF(6);
  @$pb.TagNumber(7)
  set eof($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEof() => $_has(6);
  @$pb.TagNumber(7)
  void clearEof() => $_clearField(7);
}

class ReportPluginWindowStateRequest extends $pb.GeneratedMessage {
  factory ReportPluginWindowStateRequest({
    $core.String? clientId,
    $core.String? pluginId,
    $core.String? workspaceRoot,
    $core.Iterable<PluginOpenWindowInstance>? windows,
  }) {
    final result = ReportPluginWindowStateRequest._();
    if (clientId != null) result.clientId = clientId;
    if (pluginId != null) result.pluginId = pluginId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (windows != null) result.windows.addAll(windows);
    return result;
  }

  ReportPluginWindowStateRequest._();

  factory ReportPluginWindowStateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportPluginWindowStateRequest()..mergeFromBuffer(data, registry);
  factory ReportPluginWindowStateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportPluginWindowStateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportPluginWindowStateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReportPluginWindowStateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'clientId')
    ..aOS(2, _omitFieldNames ? '' : 'pluginId')
    ..aOS(3, _omitFieldNames ? '' : 'workspaceRoot')
    ..pPM<PluginOpenWindowInstance>(4, _omitFieldNames ? '' : 'windows',
        subBuilder: PluginOpenWindowInstance.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportPluginWindowStateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportPluginWindowStateRequest copyWith(
          void Function(ReportPluginWindowStateRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ReportPluginWindowStateRequest))
          as ReportPluginWindowStateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReportPluginWindowStateRequest() / ReportPluginWindowStateRequest.new instead')
  static ReportPluginWindowStateRequest create() =>
      ReportPluginWindowStateRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReportPluginWindowStateRequest._();
  @$core.override
  ReportPluginWindowStateRequest createEmptyInstance() =>
      ReportPluginWindowStateRequest._();
  @$core.pragma('dart2js:noInline')
  static ReportPluginWindowStateRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReportPluginWindowStateRequest>(
          ReportPluginWindowStateRequest.$_createMessage);
  static ReportPluginWindowStateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pluginId => $_getSZ(1);
  @$pb.TagNumber(2)
  set pluginId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workspaceRoot => $_getSZ(2);
  @$pb.TagNumber(3)
  set workspaceRoot($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkspaceRoot() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkspaceRoot() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<PluginOpenWindowInstance> get windows => $_getList(3);
}

class ReportPluginWindowStateResponse extends $pb.GeneratedMessage {
  factory ReportPluginWindowStateResponse({
    $core.bool? ok,
  }) {
    final result = ReportPluginWindowStateResponse._();
    if (ok != null) result.ok = ok;
    return result;
  }

  ReportPluginWindowStateResponse._();

  factory ReportPluginWindowStateResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportPluginWindowStateResponse()..mergeFromBuffer(data, registry);
  factory ReportPluginWindowStateResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportPluginWindowStateResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportPluginWindowStateResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReportPluginWindowStateResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportPluginWindowStateResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportPluginWindowStateResponse copyWith(
          void Function(ReportPluginWindowStateResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ReportPluginWindowStateResponse))
          as ReportPluginWindowStateResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReportPluginWindowStateResponse() / ReportPluginWindowStateResponse.new instead')
  static ReportPluginWindowStateResponse create() =>
      ReportPluginWindowStateResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReportPluginWindowStateResponse._();
  @$core.override
  ReportPluginWindowStateResponse createEmptyInstance() =>
      ReportPluginWindowStateResponse._();
  @$core.pragma('dart2js:noInline')
  static ReportPluginWindowStateResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReportPluginWindowStateResponse>(
          ReportPluginWindowStateResponse.$_createMessage);
  static ReportPluginWindowStateResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);
}

class PluginActivationContext extends $pb.GeneratedMessage {
  factory PluginActivationContext({
    $core.String? surface,
    $core.String? contextKind,
    $core.String? sessionId,
    $core.String? workspaceRoot,
    $core.Iterable<$core.String>? repoIds,
    $core.bool? isArchivedSession,
  }) {
    final result = PluginActivationContext._();
    if (surface != null) result.surface = surface;
    if (contextKind != null) result.contextKind = contextKind;
    if (sessionId != null) result.sessionId = sessionId;
    if (workspaceRoot != null) result.workspaceRoot = workspaceRoot;
    if (repoIds != null) result.repoIds.addAll(repoIds);
    if (isArchivedSession != null) result.isArchivedSession = isArchivedSession;
    return result;
  }

  PluginActivationContext._();

  factory PluginActivationContext.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActivationContext()..mergeFromBuffer(data, registry);
  factory PluginActivationContext.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActivationContext()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginActivationContext',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginActivationContext.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'surface')
    ..aOS(2, _omitFieldNames ? '' : 'contextKind')
    ..aOS(3, _omitFieldNames ? '' : 'sessionId')
    ..aOS(4, _omitFieldNames ? '' : 'workspaceRoot')
    ..pPS(5, _omitFieldNames ? '' : 'repoIds')
    ..aOB(6, _omitFieldNames ? '' : 'isArchivedSession')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActivationContext clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActivationContext copyWith(
          void Function(PluginActivationContext) updates) =>
      super.copyWith((message) => updates(message as PluginActivationContext))
          as PluginActivationContext;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginActivationContext() / PluginActivationContext.new instead')
  static PluginActivationContext create() => PluginActivationContext._();
  static $pb.GeneratedMessage $_createMessage() => PluginActivationContext._();
  @$core.override
  PluginActivationContext createEmptyInstance() => PluginActivationContext._();
  @$core.pragma('dart2js:noInline')
  static PluginActivationContext getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginActivationContext>(
          PluginActivationContext.$_createMessage);
  static PluginActivationContext? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get surface => $_getSZ(0);
  @$pb.TagNumber(1)
  set surface($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSurface() => $_has(0);
  @$pb.TagNumber(1)
  void clearSurface() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get contextKind => $_getSZ(1);
  @$pb.TagNumber(2)
  set contextKind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContextKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearContextKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sessionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set sessionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get workspaceRoot => $_getSZ(3);
  @$pb.TagNumber(4)
  set workspaceRoot($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWorkspaceRoot() => $_has(3);
  @$pb.TagNumber(4)
  void clearWorkspaceRoot() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get repoIds => $_getList(4);

  @$pb.TagNumber(6)
  $core.bool get isArchivedSession => $_getBF(5);
  @$pb.TagNumber(6)
  set isArchivedSession($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsArchivedSession() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsArchivedSession() => $_clearField(6);
}

class EvaluatePluginActivationsRequest extends $pb.GeneratedMessage {
  factory EvaluatePluginActivationsRequest({
    PluginActivationContext? context,
    $core.Iterable<$core.String>? pluginIds,
    $core.String? locale,
  }) {
    final result = EvaluatePluginActivationsRequest._();
    if (context != null) result.context = context;
    if (pluginIds != null) result.pluginIds.addAll(pluginIds);
    if (locale != null) result.locale = locale;
    return result;
  }

  EvaluatePluginActivationsRequest._();

  factory EvaluatePluginActivationsRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EvaluatePluginActivationsRequest()..mergeFromBuffer(data, registry);
  factory EvaluatePluginActivationsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EvaluatePluginActivationsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EvaluatePluginActivationsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: EvaluatePluginActivationsRequest.$_createMessage)
    ..aOM<PluginActivationContext>(1, _omitFieldNames ? '' : 'context',
        subBuilder: PluginActivationContext.$_createMessage)
    ..pPS(2, _omitFieldNames ? '' : 'pluginIds')
    ..aOS(3, _omitFieldNames ? '' : 'locale')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EvaluatePluginActivationsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EvaluatePluginActivationsRequest copyWith(
          void Function(EvaluatePluginActivationsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as EvaluatePluginActivationsRequest))
          as EvaluatePluginActivationsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EvaluatePluginActivationsRequest() / EvaluatePluginActivationsRequest.new instead')
  static EvaluatePluginActivationsRequest create() =>
      EvaluatePluginActivationsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      EvaluatePluginActivationsRequest._();
  @$core.override
  EvaluatePluginActivationsRequest createEmptyInstance() =>
      EvaluatePluginActivationsRequest._();
  @$core.pragma('dart2js:noInline')
  static EvaluatePluginActivationsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EvaluatePluginActivationsRequest>(
          EvaluatePluginActivationsRequest.$_createMessage);
  static EvaluatePluginActivationsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  PluginActivationContext get context => $_getN(0);
  @$pb.TagNumber(1)
  set context(PluginActivationContext value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasContext() => $_has(0);
  @$pb.TagNumber(1)
  void clearContext() => $_clearField(1);
  @$pb.TagNumber(1)
  PluginActivationContext ensureContext() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get pluginIds => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get locale => $_getSZ(2);
  @$pb.TagNumber(3)
  set locale($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLocale() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocale() => $_clearField(3);
}

class PluginActivationResult extends $pb.GeneratedMessage {
  factory PluginActivationResult({
    $core.String? pluginId,
    $core.bool? active,
    $core.String? reasonCode,
    $core.String? reasonMessage,
    $core.String? inactiveAction,
    $core.int? ttlMs,
    $core.bool? degraded,
  }) {
    final result = PluginActivationResult._();
    if (pluginId != null) result.pluginId = pluginId;
    if (active != null) result.active = active;
    if (reasonCode != null) result.reasonCode = reasonCode;
    if (reasonMessage != null) result.reasonMessage = reasonMessage;
    if (inactiveAction != null) result.inactiveAction = inactiveAction;
    if (ttlMs != null) result.ttlMs = ttlMs;
    if (degraded != null) result.degraded = degraded;
    return result;
  }

  PluginActivationResult._();

  factory PluginActivationResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActivationResult()..mergeFromBuffer(data, registry);
  factory PluginActivationResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PluginActivationResult()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PluginActivationResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PluginActivationResult.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pluginId')
    ..aOB(2, _omitFieldNames ? '' : 'active')
    ..aOS(3, _omitFieldNames ? '' : 'reasonCode')
    ..aOS(4, _omitFieldNames ? '' : 'reasonMessage')
    ..aOS(5, _omitFieldNames ? '' : 'inactiveAction')
    ..aI(6, _omitFieldNames ? '' : 'ttlMs', fieldType: $pb.PbFieldType.OU3)
    ..aOB(7, _omitFieldNames ? '' : 'degraded')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActivationResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PluginActivationResult copyWith(
          void Function(PluginActivationResult) updates) =>
      super.copyWith((message) => updates(message as PluginActivationResult))
          as PluginActivationResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PluginActivationResult() / PluginActivationResult.new instead')
  static PluginActivationResult create() => PluginActivationResult._();
  static $pb.GeneratedMessage $_createMessage() => PluginActivationResult._();
  @$core.override
  PluginActivationResult createEmptyInstance() => PluginActivationResult._();
  @$core.pragma('dart2js:noInline')
  static PluginActivationResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PluginActivationResult>(
          PluginActivationResult.$_createMessage);
  static PluginActivationResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluginId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluginId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get active => $_getBF(1);
  @$pb.TagNumber(2)
  set active($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActive() => $_has(1);
  @$pb.TagNumber(2)
  void clearActive() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get reasonCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set reasonCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReasonCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearReasonCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reasonMessage => $_getSZ(3);
  @$pb.TagNumber(4)
  set reasonMessage($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReasonMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearReasonMessage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get inactiveAction => $_getSZ(4);
  @$pb.TagNumber(5)
  set inactiveAction($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInactiveAction() => $_has(4);
  @$pb.TagNumber(5)
  void clearInactiveAction() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get ttlMs => $_getIZ(5);
  @$pb.TagNumber(6)
  set ttlMs($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTtlMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearTtlMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get degraded => $_getBF(6);
  @$pb.TagNumber(7)
  set degraded($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDegraded() => $_has(6);
  @$pb.TagNumber(7)
  void clearDegraded() => $_clearField(7);
}

class EvaluatePluginActivationsResponse extends $pb.GeneratedMessage {
  factory EvaluatePluginActivationsResponse({
    $core.Iterable<PluginActivationResult>? results,
  }) {
    final result = EvaluatePluginActivationsResponse._();
    if (results != null) result.results.addAll(results);
    return result;
  }

  EvaluatePluginActivationsResponse._();

  factory EvaluatePluginActivationsResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EvaluatePluginActivationsResponse()..mergeFromBuffer(data, registry);
  factory EvaluatePluginActivationsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EvaluatePluginActivationsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EvaluatePluginActivationsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: EvaluatePluginActivationsResponse.$_createMessage)
    ..pPM<PluginActivationResult>(1, _omitFieldNames ? '' : 'results',
        subBuilder: PluginActivationResult.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EvaluatePluginActivationsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EvaluatePluginActivationsResponse copyWith(
          void Function(EvaluatePluginActivationsResponse) updates) =>
      super.copyWith((message) =>
              updates(message as EvaluatePluginActivationsResponse))
          as EvaluatePluginActivationsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EvaluatePluginActivationsResponse() / EvaluatePluginActivationsResponse.new instead')
  static EvaluatePluginActivationsResponse create() =>
      EvaluatePluginActivationsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      EvaluatePluginActivationsResponse._();
  @$core.override
  EvaluatePluginActivationsResponse createEmptyInstance() =>
      EvaluatePluginActivationsResponse._();
  @$core.pragma('dart2js:noInline')
  static EvaluatePluginActivationsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EvaluatePluginActivationsResponse>(
          EvaluatePluginActivationsResponse.$_createMessage);
  static EvaluatePluginActivationsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PluginActivationResult> get results => $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
