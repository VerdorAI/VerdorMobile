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

import 'package:protobuf/protobuf.dart' as $pb;

class PreviewLinkSource extends $pb.ProtobufEnum {
  static const PreviewLinkSource PREVIEW_LINK_SOURCE_UNSPECIFIED =
      PreviewLinkSource._(
          0, _omitEnumNames ? '' : 'PREVIEW_LINK_SOURCE_UNSPECIFIED');
  static const PreviewLinkSource PREVIEW_LINK_SOURCE_PLUGIN =
      PreviewLinkSource._(
          1, _omitEnumNames ? '' : 'PREVIEW_LINK_SOURCE_PLUGIN');
  static const PreviewLinkSource PREVIEW_LINK_SOURCE_BUILTIN =
      PreviewLinkSource._(
          2, _omitEnumNames ? '' : 'PREVIEW_LINK_SOURCE_BUILTIN');
  static const PreviewLinkSource PREVIEW_LINK_SOURCE_WEB_OG =
      PreviewLinkSource._(
          3, _omitEnumNames ? '' : 'PREVIEW_LINK_SOURCE_WEB_OG');

  static const $core.List<PreviewLinkSource> values = <PreviewLinkSource>[
    PREVIEW_LINK_SOURCE_UNSPECIFIED,
    PREVIEW_LINK_SOURCE_PLUGIN,
    PREVIEW_LINK_SOURCE_BUILTIN,
    PREVIEW_LINK_SOURCE_WEB_OG,
  ];

  static final $core.List<PreviewLinkSource?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static PreviewLinkSource? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PreviewLinkSource._(super.value, super.name);
}

class LinkCardTemplate extends $pb.ProtobufEnum {
  static const LinkCardTemplate LINK_CARD_TEMPLATE_UNSPECIFIED =
      LinkCardTemplate._(
          0, _omitEnumNames ? '' : 'LINK_CARD_TEMPLATE_UNSPECIFIED');
  static const LinkCardTemplate LINK_CARD_TEMPLATE_SUMMARY =
      LinkCardTemplate._(1, _omitEnumNames ? '' : 'LINK_CARD_TEMPLATE_SUMMARY');
  static const LinkCardTemplate LINK_CARD_TEMPLATE_REFERENCE =
      LinkCardTemplate._(
          2, _omitEnumNames ? '' : 'LINK_CARD_TEMPLATE_REFERENCE');
  static const LinkCardTemplate LINK_CARD_TEMPLATE_MEDIA_ROW =
      LinkCardTemplate._(
          3, _omitEnumNames ? '' : 'LINK_CARD_TEMPLATE_MEDIA_ROW');
  static const LinkCardTemplate LINK_CARD_TEMPLATE_MEDIA_BANNER =
      LinkCardTemplate._(
          4, _omitEnumNames ? '' : 'LINK_CARD_TEMPLATE_MEDIA_BANNER');
  static const LinkCardTemplate LINK_CARD_TEMPLATE_GRID =
      LinkCardTemplate._(5, _omitEnumNames ? '' : 'LINK_CARD_TEMPLATE_GRID');
  static const LinkCardTemplate LINK_CARD_TEMPLATE_CUSTOM_CANVAS =
      LinkCardTemplate._(
          6, _omitEnumNames ? '' : 'LINK_CARD_TEMPLATE_CUSTOM_CANVAS');

  static const $core.List<LinkCardTemplate> values = <LinkCardTemplate>[
    LINK_CARD_TEMPLATE_UNSPECIFIED,
    LINK_CARD_TEMPLATE_SUMMARY,
    LINK_CARD_TEMPLATE_REFERENCE,
    LINK_CARD_TEMPLATE_MEDIA_ROW,
    LINK_CARD_TEMPLATE_MEDIA_BANNER,
    LINK_CARD_TEMPLATE_GRID,
    LINK_CARD_TEMPLATE_CUSTOM_CANVAS,
  ];

  static final $core.List<LinkCardTemplate?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static LinkCardTemplate? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LinkCardTemplate._(super.value, super.name);
}

class LinkCardTone extends $pb.ProtobufEnum {
  static const LinkCardTone LINK_CARD_TONE_UNSPECIFIED =
      LinkCardTone._(0, _omitEnumNames ? '' : 'LINK_CARD_TONE_UNSPECIFIED');
  static const LinkCardTone LINK_CARD_TONE_DEFAULT =
      LinkCardTone._(1, _omitEnumNames ? '' : 'LINK_CARD_TONE_DEFAULT');
  static const LinkCardTone LINK_CARD_TONE_PRIMARY =
      LinkCardTone._(2, _omitEnumNames ? '' : 'LINK_CARD_TONE_PRIMARY');
  static const LinkCardTone LINK_CARD_TONE_MUTED =
      LinkCardTone._(3, _omitEnumNames ? '' : 'LINK_CARD_TONE_MUTED');
  static const LinkCardTone LINK_CARD_TONE_DESTRUCTIVE =
      LinkCardTone._(4, _omitEnumNames ? '' : 'LINK_CARD_TONE_DESTRUCTIVE');
  static const LinkCardTone LINK_CARD_TONE_AMBER =
      LinkCardTone._(5, _omitEnumNames ? '' : 'LINK_CARD_TONE_AMBER');

  static const $core.List<LinkCardTone> values = <LinkCardTone>[
    LINK_CARD_TONE_UNSPECIFIED,
    LINK_CARD_TONE_DEFAULT,
    LINK_CARD_TONE_PRIMARY,
    LINK_CARD_TONE_MUTED,
    LINK_CARD_TONE_DESTRUCTIVE,
    LINK_CARD_TONE_AMBER,
  ];

  static final $core.List<LinkCardTone?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static LinkCardTone? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LinkCardTone._(super.value, super.name);
}

class PluginRuntimeKind extends $pb.ProtobufEnum {
  static const PluginRuntimeKind PLUGIN_RUNTIME_KIND_UNSPECIFIED =
      PluginRuntimeKind._(
          0, _omitEnumNames ? '' : 'PLUGIN_RUNTIME_KIND_UNSPECIFIED');
  static const PluginRuntimeKind PLUGIN_RUNTIME_KIND_GRPC =
      PluginRuntimeKind._(1, _omitEnumNames ? '' : 'PLUGIN_RUNTIME_KIND_GRPC');
  static const PluginRuntimeKind PLUGIN_RUNTIME_KIND_WASM =
      PluginRuntimeKind._(2, _omitEnumNames ? '' : 'PLUGIN_RUNTIME_KIND_WASM');
  static const PluginRuntimeKind PLUGIN_RUNTIME_KIND_MCP =
      PluginRuntimeKind._(3, _omitEnumNames ? '' : 'PLUGIN_RUNTIME_KIND_MCP');
  static const PluginRuntimeKind PLUGIN_RUNTIME_KIND_ASSETS =
      PluginRuntimeKind._(
          4, _omitEnumNames ? '' : 'PLUGIN_RUNTIME_KIND_ASSETS');
  static const PluginRuntimeKind PLUGIN_RUNTIME_KIND_BUILTIN =
      PluginRuntimeKind._(
          5, _omitEnumNames ? '' : 'PLUGIN_RUNTIME_KIND_BUILTIN');

  static const $core.List<PluginRuntimeKind> values = <PluginRuntimeKind>[
    PLUGIN_RUNTIME_KIND_UNSPECIFIED,
    PLUGIN_RUNTIME_KIND_GRPC,
    PLUGIN_RUNTIME_KIND_WASM,
    PLUGIN_RUNTIME_KIND_MCP,
    PLUGIN_RUNTIME_KIND_ASSETS,
    PLUGIN_RUNTIME_KIND_BUILTIN,
  ];

  static final $core.List<PluginRuntimeKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static PluginRuntimeKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PluginRuntimeKind._(super.value, super.name);
}

class PluginSourceKind extends $pb.ProtobufEnum {
  static const PluginSourceKind PLUGIN_SOURCE_KIND_UNSPECIFIED =
      PluginSourceKind._(
          0, _omitEnumNames ? '' : 'PLUGIN_SOURCE_KIND_UNSPECIFIED');
  static const PluginSourceKind PLUGIN_SOURCE_KIND_GLOBAL =
      PluginSourceKind._(1, _omitEnumNames ? '' : 'PLUGIN_SOURCE_KIND_GLOBAL');
  static const PluginSourceKind PLUGIN_SOURCE_KIND_WORKSPACE =
      PluginSourceKind._(
          2, _omitEnumNames ? '' : 'PLUGIN_SOURCE_KIND_WORKSPACE');
  static const PluginSourceKind PLUGIN_SOURCE_KIND_BUILTIN =
      PluginSourceKind._(3, _omitEnumNames ? '' : 'PLUGIN_SOURCE_KIND_BUILTIN');

  static const $core.List<PluginSourceKind> values = <PluginSourceKind>[
    PLUGIN_SOURCE_KIND_UNSPECIFIED,
    PLUGIN_SOURCE_KIND_GLOBAL,
    PLUGIN_SOURCE_KIND_WORKSPACE,
    PLUGIN_SOURCE_KIND_BUILTIN,
  ];

  static final $core.List<PluginSourceKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static PluginSourceKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PluginSourceKind._(super.value, super.name);
}

class PluginLifecycleState extends $pb.ProtobufEnum {
  static const PluginLifecycleState PLUGIN_LIFECYCLE_STATE_UNSPECIFIED =
      PluginLifecycleState._(
          0, _omitEnumNames ? '' : 'PLUGIN_LIFECYCLE_STATE_UNSPECIFIED');
  static const PluginLifecycleState PLUGIN_LIFECYCLE_STATE_READY =
      PluginLifecycleState._(
          1, _omitEnumNames ? '' : 'PLUGIN_LIFECYCLE_STATE_READY');
  static const PluginLifecycleState PLUGIN_LIFECYCLE_STATE_STOPPED =
      PluginLifecycleState._(
          2, _omitEnumNames ? '' : 'PLUGIN_LIFECYCLE_STATE_STOPPED');
  static const PluginLifecycleState PLUGIN_LIFECYCLE_STATE_UNTRUSTED =
      PluginLifecycleState._(
          3, _omitEnumNames ? '' : 'PLUGIN_LIFECYCLE_STATE_UNTRUSTED');
  static const PluginLifecycleState PLUGIN_LIFECYCLE_STATE_DISABLED =
      PluginLifecycleState._(
          4, _omitEnumNames ? '' : 'PLUGIN_LIFECYCLE_STATE_DISABLED');
  static const PluginLifecycleState PLUGIN_LIFECYCLE_STATE_ERROR =
      PluginLifecycleState._(
          5, _omitEnumNames ? '' : 'PLUGIN_LIFECYCLE_STATE_ERROR');

  static const $core.List<PluginLifecycleState> values = <PluginLifecycleState>[
    PLUGIN_LIFECYCLE_STATE_UNSPECIFIED,
    PLUGIN_LIFECYCLE_STATE_READY,
    PLUGIN_LIFECYCLE_STATE_STOPPED,
    PLUGIN_LIFECYCLE_STATE_UNTRUSTED,
    PLUGIN_LIFECYCLE_STATE_DISABLED,
    PLUGIN_LIFECYCLE_STATE_ERROR,
  ];

  static final $core.List<PluginLifecycleState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static PluginLifecycleState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PluginLifecycleState._(super.value, super.name);
}

/// PluginEnabledMode describes whether a built-in plugin's enabled state follows
/// the version default or has been explicitly overridden by the user (design/0088).
class PluginEnabledMode extends $pb.ProtobufEnum {
  static const PluginEnabledMode PLUGIN_ENABLED_MODE_UNSPECIFIED =
      PluginEnabledMode._(
          0, _omitEnumNames ? '' : 'PLUGIN_ENABLED_MODE_UNSPECIFIED');
  static const PluginEnabledMode PLUGIN_ENABLED_MODE_DEFAULT =
      PluginEnabledMode._(
          1, _omitEnumNames ? '' : 'PLUGIN_ENABLED_MODE_DEFAULT');
  static const PluginEnabledMode PLUGIN_ENABLED_MODE_EXPLICIT =
      PluginEnabledMode._(
          2, _omitEnumNames ? '' : 'PLUGIN_ENABLED_MODE_EXPLICIT');

  static const $core.List<PluginEnabledMode> values = <PluginEnabledMode>[
    PLUGIN_ENABLED_MODE_UNSPECIFIED,
    PLUGIN_ENABLED_MODE_DEFAULT,
    PLUGIN_ENABLED_MODE_EXPLICIT,
  ];

  static final $core.List<PluginEnabledMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PluginEnabledMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PluginEnabledMode._(super.value, super.name);
}

/// PluginEnabledOverrideOp controls how SetPluginTrust updates a plugin's enabled
/// override state without accidentally locking default-following built-ins (design/0088).
class PluginEnabledOverrideOp extends $pb.ProtobufEnum {
  static const PluginEnabledOverrideOp PLUGIN_ENABLED_OVERRIDE_OP_UNSPECIFIED =
      PluginEnabledOverrideOp._(
          0, _omitEnumNames ? '' : 'PLUGIN_ENABLED_OVERRIDE_OP_UNSPECIFIED');
  static const PluginEnabledOverrideOp PLUGIN_ENABLED_OVERRIDE_OP_SET_EXPLICIT =
      PluginEnabledOverrideOp._(
          1, _omitEnumNames ? '' : 'PLUGIN_ENABLED_OVERRIDE_OP_SET_EXPLICIT');
  static const PluginEnabledOverrideOp PLUGIN_ENABLED_OVERRIDE_OP_PRESERVE =
      PluginEnabledOverrideOp._(
          2, _omitEnumNames ? '' : 'PLUGIN_ENABLED_OVERRIDE_OP_PRESERVE');
  static const PluginEnabledOverrideOp
      PLUGIN_ENABLED_OVERRIDE_OP_FOLLOW_DEFAULT = PluginEnabledOverrideOp._(
          3, _omitEnumNames ? '' : 'PLUGIN_ENABLED_OVERRIDE_OP_FOLLOW_DEFAULT');

  static const $core.List<PluginEnabledOverrideOp> values =
      <PluginEnabledOverrideOp>[
    PLUGIN_ENABLED_OVERRIDE_OP_UNSPECIFIED,
    PLUGIN_ENABLED_OVERRIDE_OP_SET_EXPLICIT,
    PLUGIN_ENABLED_OVERRIDE_OP_PRESERVE,
    PLUGIN_ENABLED_OVERRIDE_OP_FOLLOW_DEFAULT,
  ];

  static final $core.List<PluginEnabledOverrideOp?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static PluginEnabledOverrideOp? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PluginEnabledOverrideOp._(super.value, super.name);
}

class ExternalPluginEcosystem extends $pb.ProtobufEnum {
  static const ExternalPluginEcosystem EXTERNAL_PLUGIN_ECOSYSTEM_UNSPECIFIED =
      ExternalPluginEcosystem._(
          0, _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_ECOSYSTEM_UNSPECIFIED');
  static const ExternalPluginEcosystem EXTERNAL_PLUGIN_ECOSYSTEM_CLAUDE_CODE =
      ExternalPluginEcosystem._(
          1, _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_ECOSYSTEM_CLAUDE_CODE');
  static const ExternalPluginEcosystem EXTERNAL_PLUGIN_ECOSYSTEM_CODEX =
      ExternalPluginEcosystem._(
          2, _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_ECOSYSTEM_CODEX');
  static const ExternalPluginEcosystem EXTERNAL_PLUGIN_ECOSYSTEM_MANIFESTLESS =
      ExternalPluginEcosystem._(
          3, _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_ECOSYSTEM_MANIFESTLESS');

  static const $core.List<ExternalPluginEcosystem> values =
      <ExternalPluginEcosystem>[
    EXTERNAL_PLUGIN_ECOSYSTEM_UNSPECIFIED,
    EXTERNAL_PLUGIN_ECOSYSTEM_CLAUDE_CODE,
    EXTERNAL_PLUGIN_ECOSYSTEM_CODEX,
    EXTERNAL_PLUGIN_ECOSYSTEM_MANIFESTLESS,
  ];

  static final $core.List<ExternalPluginEcosystem?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ExternalPluginEcosystem? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ExternalPluginEcosystem._(super.value, super.name);
}

class ExternalPluginSourceKind extends $pb.ProtobufEnum {
  static const ExternalPluginSourceKind
      EXTERNAL_PLUGIN_SOURCE_KIND_UNSPECIFIED = ExternalPluginSourceKind._(
          0, _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_SOURCE_KIND_UNSPECIFIED');
  static const ExternalPluginSourceKind EXTERNAL_PLUGIN_SOURCE_KIND_LOCAL_PATH =
      ExternalPluginSourceKind._(
          1, _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_SOURCE_KIND_LOCAL_PATH');
  static const ExternalPluginSourceKind EXTERNAL_PLUGIN_SOURCE_KIND_GIT_REPO =
      ExternalPluginSourceKind._(
          2, _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_SOURCE_KIND_GIT_REPO');
  static const ExternalPluginSourceKind
      EXTERNAL_PLUGIN_SOURCE_KIND_MARKETPLACE_URL = ExternalPluginSourceKind._(
          3,
          _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_SOURCE_KIND_MARKETPLACE_URL');
  static const ExternalPluginSourceKind
      EXTERNAL_PLUGIN_SOURCE_KIND_CLAUDE_CACHE = ExternalPluginSourceKind._(
          4, _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_SOURCE_KIND_CLAUDE_CACHE');
  static const ExternalPluginSourceKind
      EXTERNAL_PLUGIN_SOURCE_KIND_CODEX_CACHE = ExternalPluginSourceKind._(
          5, _omitEnumNames ? '' : 'EXTERNAL_PLUGIN_SOURCE_KIND_CODEX_CACHE');

  static const $core.List<ExternalPluginSourceKind> values =
      <ExternalPluginSourceKind>[
    EXTERNAL_PLUGIN_SOURCE_KIND_UNSPECIFIED,
    EXTERNAL_PLUGIN_SOURCE_KIND_LOCAL_PATH,
    EXTERNAL_PLUGIN_SOURCE_KIND_GIT_REPO,
    EXTERNAL_PLUGIN_SOURCE_KIND_MARKETPLACE_URL,
    EXTERNAL_PLUGIN_SOURCE_KIND_CLAUDE_CACHE,
    EXTERNAL_PLUGIN_SOURCE_KIND_CODEX_CACHE,
  ];

  static final $core.List<ExternalPluginSourceKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static ExternalPluginSourceKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ExternalPluginSourceKind._(super.value, super.name);
}

class ImportCompatibilityStatus extends $pb.ProtobufEnum {
  static const ImportCompatibilityStatus
      IMPORT_COMPATIBILITY_STATUS_UNSPECIFIED = ImportCompatibilityStatus._(
          0, _omitEnumNames ? '' : 'IMPORT_COMPATIBILITY_STATUS_UNSPECIFIED');
  static const ImportCompatibilityStatus IMPORT_COMPATIBILITY_STATUS_SUPPORTED =
      ImportCompatibilityStatus._(
          1, _omitEnumNames ? '' : 'IMPORT_COMPATIBILITY_STATUS_SUPPORTED');
  static const ImportCompatibilityStatus IMPORT_COMPATIBILITY_STATUS_DEGRADED =
      ImportCompatibilityStatus._(
          2, _omitEnumNames ? '' : 'IMPORT_COMPATIBILITY_STATUS_DEGRADED');
  static const ImportCompatibilityStatus IMPORT_COMPATIBILITY_STATUS_PRESERVED =
      ImportCompatibilityStatus._(
          3, _omitEnumNames ? '' : 'IMPORT_COMPATIBILITY_STATUS_PRESERVED');
  static const ImportCompatibilityStatus IMPORT_COMPATIBILITY_STATUS_SKIPPED =
      ImportCompatibilityStatus._(
          4, _omitEnumNames ? '' : 'IMPORT_COMPATIBILITY_STATUS_SKIPPED');

  static const $core.List<ImportCompatibilityStatus> values =
      <ImportCompatibilityStatus>[
    IMPORT_COMPATIBILITY_STATUS_UNSPECIFIED,
    IMPORT_COMPATIBILITY_STATUS_SUPPORTED,
    IMPORT_COMPATIBILITY_STATUS_DEGRADED,
    IMPORT_COMPATIBILITY_STATUS_PRESERVED,
    IMPORT_COMPATIBILITY_STATUS_SKIPPED,
  ];

  static final $core.List<ImportCompatibilityStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ImportCompatibilityStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ImportCompatibilityStatus._(super.value, super.name);
}

class PluginActionApprovalState extends $pb.ProtobufEnum {
  static const PluginActionApprovalState
      PLUGIN_ACTION_APPROVAL_STATE_UNSPECIFIED = PluginActionApprovalState._(
          0, _omitEnumNames ? '' : 'PLUGIN_ACTION_APPROVAL_STATE_UNSPECIFIED');
  static const PluginActionApprovalState PLUGIN_ACTION_APPROVAL_STATE_PENDING =
      PluginActionApprovalState._(
          1, _omitEnumNames ? '' : 'PLUGIN_ACTION_APPROVAL_STATE_PENDING');
  static const PluginActionApprovalState PLUGIN_ACTION_APPROVAL_STATE_APPROVED =
      PluginActionApprovalState._(
          2, _omitEnumNames ? '' : 'PLUGIN_ACTION_APPROVAL_STATE_APPROVED');
  static const PluginActionApprovalState PLUGIN_ACTION_APPROVAL_STATE_DENIED =
      PluginActionApprovalState._(
          3, _omitEnumNames ? '' : 'PLUGIN_ACTION_APPROVAL_STATE_DENIED');
  static const PluginActionApprovalState PLUGIN_ACTION_APPROVAL_STATE_EXPIRED =
      PluginActionApprovalState._(
          4, _omitEnumNames ? '' : 'PLUGIN_ACTION_APPROVAL_STATE_EXPIRED');
  static const PluginActionApprovalState PLUGIN_ACTION_APPROVAL_STATE_REVOKED =
      PluginActionApprovalState._(
          5, _omitEnumNames ? '' : 'PLUGIN_ACTION_APPROVAL_STATE_REVOKED');

  static const $core.List<PluginActionApprovalState> values =
      <PluginActionApprovalState>[
    PLUGIN_ACTION_APPROVAL_STATE_UNSPECIFIED,
    PLUGIN_ACTION_APPROVAL_STATE_PENDING,
    PLUGIN_ACTION_APPROVAL_STATE_APPROVED,
    PLUGIN_ACTION_APPROVAL_STATE_DENIED,
    PLUGIN_ACTION_APPROVAL_STATE_EXPIRED,
    PLUGIN_ACTION_APPROVAL_STATE_REVOKED,
  ];

  static final $core.List<PluginActionApprovalState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static PluginActionApprovalState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PluginActionApprovalState._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
