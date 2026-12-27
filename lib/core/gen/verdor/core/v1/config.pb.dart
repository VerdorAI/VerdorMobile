// This is a generated file - do not edit.
//
// Generated from verdor/core/v1/config.proto.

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

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ModelCostConfig extends $pb.GeneratedMessage {
  factory ModelCostConfig({
    $core.double? input,
    $core.double? output,
    $core.double? cacheRead,
    $core.double? cacheWrite,
  }) {
    final result = ModelCostConfig._();
    if (input != null) result.input = input;
    if (output != null) result.output = output;
    if (cacheRead != null) result.cacheRead = cacheRead;
    if (cacheWrite != null) result.cacheWrite = cacheWrite;
    return result;
  }

  ModelCostConfig._();

  factory ModelCostConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelCostConfig()..mergeFromBuffer(data, registry);
  factory ModelCostConfig.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelCostConfig()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModelCostConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ModelCostConfig.$_createMessage)
    ..aD(1, _omitFieldNames ? '' : 'input')
    ..aD(2, _omitFieldNames ? '' : 'output')
    ..aD(3, _omitFieldNames ? '' : 'cacheRead')
    ..aD(4, _omitFieldNames ? '' : 'cacheWrite')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelCostConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelCostConfig copyWith(void Function(ModelCostConfig) updates) =>
      super.copyWith((message) => updates(message as ModelCostConfig))
          as ModelCostConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModelCostConfig() / ModelCostConfig.new instead')
  static ModelCostConfig create() => ModelCostConfig._();
  static $pb.GeneratedMessage $_createMessage() => ModelCostConfig._();
  @$core.override
  ModelCostConfig createEmptyInstance() => ModelCostConfig._();
  @$core.pragma('dart2js:noInline')
  static ModelCostConfig getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModelCostConfig>(
          ModelCostConfig.$_createMessage);
  static ModelCostConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get input => $_getN(0);
  @$pb.TagNumber(1)
  set input($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInput() => $_has(0);
  @$pb.TagNumber(1)
  void clearInput() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get output => $_getN(1);
  @$pb.TagNumber(2)
  set output($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOutput() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutput() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get cacheRead => $_getN(2);
  @$pb.TagNumber(3)
  set cacheRead($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCacheRead() => $_has(2);
  @$pb.TagNumber(3)
  void clearCacheRead() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get cacheWrite => $_getN(3);
  @$pb.TagNumber(4)
  set cacheWrite($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCacheWrite() => $_has(3);
  @$pb.TagNumber(4)
  void clearCacheWrite() => $_clearField(4);
}

class ModelDefinition extends $pb.GeneratedMessage {
  factory ModelDefinition({
    $core.String? id,
    $core.String? name,
    $core.bool? reasoning,
    $core.Iterable<$core.String>? input,
    $fixnum.Int64? contextWindow,
    $fixnum.Int64? maxTokens,
    ModelCostConfig? cost,
    $core.String? api,
    $core.String? baseUrl,
    $core.Iterable<$core.String>? output,
    $core.bool? attachment,
    $core.bool? toolCall,
    $core.bool? structuredOutput,
    $core.Iterable<$core.String>? reasoningEfforts,
    $fixnum.Int64? inputLimit,
    $core.String? status,
    $core.String? canonicalId,
    $core.String? catalogRef,
    $core.String? matchSource,
    $fixnum.Int64? cachedContextWindow,
  }) {
    final result = ModelDefinition._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (reasoning != null) result.reasoning = reasoning;
    if (input != null) result.input.addAll(input);
    if (contextWindow != null) result.contextWindow = contextWindow;
    if (maxTokens != null) result.maxTokens = maxTokens;
    if (cost != null) result.cost = cost;
    if (api != null) result.api = api;
    if (baseUrl != null) result.baseUrl = baseUrl;
    if (output != null) result.output.addAll(output);
    if (attachment != null) result.attachment = attachment;
    if (toolCall != null) result.toolCall = toolCall;
    if (structuredOutput != null) result.structuredOutput = structuredOutput;
    if (reasoningEfforts != null)
      result.reasoningEfforts.addAll(reasoningEfforts);
    if (inputLimit != null) result.inputLimit = inputLimit;
    if (status != null) result.status = status;
    if (canonicalId != null) result.canonicalId = canonicalId;
    if (catalogRef != null) result.catalogRef = catalogRef;
    if (matchSource != null) result.matchSource = matchSource;
    if (cachedContextWindow != null)
      result.cachedContextWindow = cachedContextWindow;
    return result;
  }

  ModelDefinition._();

  factory ModelDefinition.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelDefinition()..mergeFromBuffer(data, registry);
  factory ModelDefinition.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelDefinition()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModelDefinition',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ModelDefinition.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOB(3, _omitFieldNames ? '' : 'reasoning')
    ..pPS(4, _omitFieldNames ? '' : 'input')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'contextWindow', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'maxTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<ModelCostConfig>(7, _omitFieldNames ? '' : 'cost',
        subBuilder: ModelCostConfig.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'api')
    ..aOS(9, _omitFieldNames ? '' : 'baseUrl')
    ..pPS(10, _omitFieldNames ? '' : 'output')
    ..aOB(11, _omitFieldNames ? '' : 'attachment')
    ..aOB(12, _omitFieldNames ? '' : 'toolCall')
    ..aOB(13, _omitFieldNames ? '' : 'structuredOutput')
    ..pPS(14, _omitFieldNames ? '' : 'reasoningEfforts')
    ..a<$fixnum.Int64>(
        15, _omitFieldNames ? '' : 'inputLimit', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(16, _omitFieldNames ? '' : 'status')
    ..aOS(17, _omitFieldNames ? '' : 'canonicalId')
    ..aOS(18, _omitFieldNames ? '' : 'catalogRef')
    ..aOS(19, _omitFieldNames ? '' : 'matchSource')
    ..a<$fixnum.Int64>(
        20, _omitFieldNames ? '' : 'cachedContextWindow', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelDefinition clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelDefinition copyWith(void Function(ModelDefinition) updates) =>
      super.copyWith((message) => updates(message as ModelDefinition))
          as ModelDefinition;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModelDefinition() / ModelDefinition.new instead')
  static ModelDefinition create() => ModelDefinition._();
  static $pb.GeneratedMessage $_createMessage() => ModelDefinition._();
  @$core.override
  ModelDefinition createEmptyInstance() => ModelDefinition._();
  @$core.pragma('dart2js:noInline')
  static ModelDefinition getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModelDefinition>(
          ModelDefinition.$_createMessage);
  static ModelDefinition? _defaultInstance;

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
  $core.bool get reasoning => $_getBF(2);
  @$pb.TagNumber(3)
  set reasoning($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReasoning() => $_has(2);
  @$pb.TagNumber(3)
  void clearReasoning() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get input => $_getList(3);

  @$pb.TagNumber(5)
  $fixnum.Int64 get contextWindow => $_getI64(4);
  @$pb.TagNumber(5)
  set contextWindow($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasContextWindow() => $_has(4);
  @$pb.TagNumber(5)
  void clearContextWindow() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get maxTokens => $_getI64(5);
  @$pb.TagNumber(6)
  set maxTokens($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMaxTokens() => $_has(5);
  @$pb.TagNumber(6)
  void clearMaxTokens() => $_clearField(6);

  @$pb.TagNumber(7)
  ModelCostConfig get cost => $_getN(6);
  @$pb.TagNumber(7)
  set cost(ModelCostConfig value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCost() => $_has(6);
  @$pb.TagNumber(7)
  void clearCost() => $_clearField(7);
  @$pb.TagNumber(7)
  ModelCostConfig ensureCost() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.String get api => $_getSZ(7);
  @$pb.TagNumber(8)
  set api($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasApi() => $_has(7);
  @$pb.TagNumber(8)
  void clearApi() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get baseUrl => $_getSZ(8);
  @$pb.TagNumber(9)
  set baseUrl($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasBaseUrl() => $_has(8);
  @$pb.TagNumber(9)
  void clearBaseUrl() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get output => $_getList(9);

  @$pb.TagNumber(11)
  $core.bool get attachment => $_getBF(10);
  @$pb.TagNumber(11)
  set attachment($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasAttachment() => $_has(10);
  @$pb.TagNumber(11)
  void clearAttachment() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get toolCall => $_getBF(11);
  @$pb.TagNumber(12)
  set toolCall($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasToolCall() => $_has(11);
  @$pb.TagNumber(12)
  void clearToolCall() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get structuredOutput => $_getBF(12);
  @$pb.TagNumber(13)
  set structuredOutput($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasStructuredOutput() => $_has(12);
  @$pb.TagNumber(13)
  void clearStructuredOutput() => $_clearField(13);

  @$pb.TagNumber(14)
  $pb.PbList<$core.String> get reasoningEfforts => $_getList(13);

  @$pb.TagNumber(15)
  $fixnum.Int64 get inputLimit => $_getI64(14);
  @$pb.TagNumber(15)
  set inputLimit($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(15)
  $core.bool hasInputLimit() => $_has(14);
  @$pb.TagNumber(15)
  void clearInputLimit() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get status => $_getSZ(15);
  @$pb.TagNumber(16)
  set status($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasStatus() => $_has(15);
  @$pb.TagNumber(16)
  void clearStatus() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get canonicalId => $_getSZ(16);
  @$pb.TagNumber(17)
  set canonicalId($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasCanonicalId() => $_has(16);
  @$pb.TagNumber(17)
  void clearCanonicalId() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get catalogRef => $_getSZ(17);
  @$pb.TagNumber(18)
  set catalogRef($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasCatalogRef() => $_has(17);
  @$pb.TagNumber(18)
  void clearCatalogRef() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get matchSource => $_getSZ(18);
  @$pb.TagNumber(19)
  set matchSource($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasMatchSource() => $_has(18);
  @$pb.TagNumber(19)
  void clearMatchSource() => $_clearField(19);

  @$pb.TagNumber(20)
  $fixnum.Int64 get cachedContextWindow => $_getI64(19);
  @$pb.TagNumber(20)
  set cachedContextWindow($fixnum.Int64 value) => $_setInt64(19, value);
  @$pb.TagNumber(20)
  $core.bool hasCachedContextWindow() => $_has(19);
  @$pb.TagNumber(20)
  void clearCachedContextWindow() => $_clearField(20);
}

class ModelMetadataQuery extends $pb.GeneratedMessage {
  factory ModelMetadataQuery({
    $core.String? providerId,
    $core.String? modelId,
    $core.String? accountId,
  }) {
    final result = ModelMetadataQuery._();
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  ModelMetadataQuery._();

  factory ModelMetadataQuery.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelMetadataQuery()..mergeFromBuffer(data, registry);
  factory ModelMetadataQuery.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelMetadataQuery()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModelMetadataQuery',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ModelMetadataQuery.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'modelId')
    ..aOS(3, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelMetadataQuery clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelMetadataQuery copyWith(void Function(ModelMetadataQuery) updates) =>
      super.copyWith((message) => updates(message as ModelMetadataQuery))
          as ModelMetadataQuery;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModelMetadataQuery() / ModelMetadataQuery.new instead')
  static ModelMetadataQuery create() => ModelMetadataQuery._();
  static $pb.GeneratedMessage $_createMessage() => ModelMetadataQuery._();
  @$core.override
  ModelMetadataQuery createEmptyInstance() => ModelMetadataQuery._();
  @$core.pragma('dart2js:noInline')
  static ModelMetadataQuery getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ModelMetadataQuery>(
          ModelMetadataQuery.$_createMessage);
  static ModelMetadataQuery? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelId => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelId() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get accountId => $_getSZ(2);
  @$pb.TagNumber(3)
  set accountId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountId() => $_clearField(3);
}

class ResolvedModelMetadata extends $pb.GeneratedMessage {
  factory ResolvedModelMetadata({
    $core.String? queryProviderId,
    $core.String? queryModelId,
    $core.bool? matched,
    $core.String? matchedProvider,
    ModelDefinition? model,
    $core.String? matchSource,
    $core.String? catalogRef,
    $core.Iterable<ModelCatalogCandidate>? candidates,
  }) {
    final result = ResolvedModelMetadata._();
    if (queryProviderId != null) result.queryProviderId = queryProviderId;
    if (queryModelId != null) result.queryModelId = queryModelId;
    if (matched != null) result.matched = matched;
    if (matchedProvider != null) result.matchedProvider = matchedProvider;
    if (model != null) result.model = model;
    if (matchSource != null) result.matchSource = matchSource;
    if (catalogRef != null) result.catalogRef = catalogRef;
    if (candidates != null) result.candidates.addAll(candidates);
    return result;
  }

  ResolvedModelMetadata._();

  factory ResolvedModelMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvedModelMetadata()..mergeFromBuffer(data, registry);
  factory ResolvedModelMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvedModelMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolvedModelMetadata',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResolvedModelMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'queryProviderId')
    ..aOS(2, _omitFieldNames ? '' : 'queryModelId')
    ..aOB(3, _omitFieldNames ? '' : 'matched')
    ..aOS(4, _omitFieldNames ? '' : 'matchedProvider')
    ..aOM<ModelDefinition>(5, _omitFieldNames ? '' : 'model',
        subBuilder: ModelDefinition.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'matchSource')
    ..aOS(7, _omitFieldNames ? '' : 'catalogRef')
    ..pPM<ModelCatalogCandidate>(8, _omitFieldNames ? '' : 'candidates',
        subBuilder: ModelCatalogCandidate.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvedModelMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvedModelMetadata copyWith(
          void Function(ResolvedModelMetadata) updates) =>
      super.copyWith((message) => updates(message as ResolvedModelMetadata))
          as ResolvedModelMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolvedModelMetadata() / ResolvedModelMetadata.new instead')
  static ResolvedModelMetadata create() => ResolvedModelMetadata._();
  static $pb.GeneratedMessage $_createMessage() => ResolvedModelMetadata._();
  @$core.override
  ResolvedModelMetadata createEmptyInstance() => ResolvedModelMetadata._();
  @$core.pragma('dart2js:noInline')
  static ResolvedModelMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolvedModelMetadata>(
          ResolvedModelMetadata.$_createMessage);
  static ResolvedModelMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get queryProviderId => $_getSZ(0);
  @$pb.TagNumber(1)
  set queryProviderId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQueryProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearQueryProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get queryModelId => $_getSZ(1);
  @$pb.TagNumber(2)
  set queryModelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasQueryModelId() => $_has(1);
  @$pb.TagNumber(2)
  void clearQueryModelId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get matched => $_getBF(2);
  @$pb.TagNumber(3)
  set matched($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMatched() => $_has(2);
  @$pb.TagNumber(3)
  void clearMatched() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get matchedProvider => $_getSZ(3);
  @$pb.TagNumber(4)
  set matchedProvider($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMatchedProvider() => $_has(3);
  @$pb.TagNumber(4)
  void clearMatchedProvider() => $_clearField(4);

  @$pb.TagNumber(5)
  ModelDefinition get model => $_getN(4);
  @$pb.TagNumber(5)
  set model(ModelDefinition value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasModel() => $_has(4);
  @$pb.TagNumber(5)
  void clearModel() => $_clearField(5);
  @$pb.TagNumber(5)
  ModelDefinition ensureModel() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.String get matchSource => $_getSZ(5);
  @$pb.TagNumber(6)
  set matchSource($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMatchSource() => $_has(5);
  @$pb.TagNumber(6)
  void clearMatchSource() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get catalogRef => $_getSZ(6);
  @$pb.TagNumber(7)
  set catalogRef($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCatalogRef() => $_has(6);
  @$pb.TagNumber(7)
  void clearCatalogRef() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<ModelCatalogCandidate> get candidates => $_getList(7);
}

class ResolveModelMetadataRequest extends $pb.GeneratedMessage {
  factory ResolveModelMetadataRequest({
    $core.Iterable<ModelMetadataQuery>? queries,
    $core.bool? refreshCatalog,
  }) {
    final result = ResolveModelMetadataRequest._();
    if (queries != null) result.queries.addAll(queries);
    if (refreshCatalog != null) result.refreshCatalog = refreshCatalog;
    return result;
  }

  ResolveModelMetadataRequest._();

  factory ResolveModelMetadataRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveModelMetadataRequest()..mergeFromBuffer(data, registry);
  factory ResolveModelMetadataRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveModelMetadataRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveModelMetadataRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResolveModelMetadataRequest.$_createMessage)
    ..pPM<ModelMetadataQuery>(1, _omitFieldNames ? '' : 'queries',
        subBuilder: ModelMetadataQuery.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'refreshCatalog')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveModelMetadataRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveModelMetadataRequest copyWith(
          void Function(ResolveModelMetadataRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ResolveModelMetadataRequest))
          as ResolveModelMetadataRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolveModelMetadataRequest() / ResolveModelMetadataRequest.new instead')
  static ResolveModelMetadataRequest create() =>
      ResolveModelMetadataRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ResolveModelMetadataRequest._();
  @$core.override
  ResolveModelMetadataRequest createEmptyInstance() =>
      ResolveModelMetadataRequest._();
  @$core.pragma('dart2js:noInline')
  static ResolveModelMetadataRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolveModelMetadataRequest>(
          ResolveModelMetadataRequest.$_createMessage);
  static ResolveModelMetadataRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ModelMetadataQuery> get queries => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get refreshCatalog => $_getBF(1);
  @$pb.TagNumber(2)
  set refreshCatalog($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRefreshCatalog() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefreshCatalog() => $_clearField(2);
}

class ResolveModelMetadataResponse extends $pb.GeneratedMessage {
  factory ResolveModelMetadataResponse({
    $core.Iterable<ResolvedModelMetadata>? results,
    $fixnum.Int64? catalogUpdatedUnixMs,
    $core.int? catalogModelCount,
    $core.String? catalogSource,
  }) {
    final result = ResolveModelMetadataResponse._();
    if (results != null) result.results.addAll(results);
    if (catalogUpdatedUnixMs != null)
      result.catalogUpdatedUnixMs = catalogUpdatedUnixMs;
    if (catalogModelCount != null) result.catalogModelCount = catalogModelCount;
    if (catalogSource != null) result.catalogSource = catalogSource;
    return result;
  }

  ResolveModelMetadataResponse._();

  factory ResolveModelMetadataResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveModelMetadataResponse()..mergeFromBuffer(data, registry);
  factory ResolveModelMetadataResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveModelMetadataResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveModelMetadataResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ResolveModelMetadataResponse.$_createMessage)
    ..pPM<ResolvedModelMetadata>(1, _omitFieldNames ? '' : 'results',
        subBuilder: ResolvedModelMetadata.$_createMessage)
    ..aInt64(2, _omitFieldNames ? '' : 'catalogUpdatedUnixMs')
    ..aI(3, _omitFieldNames ? '' : 'catalogModelCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'catalogSource')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveModelMetadataResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveModelMetadataResponse copyWith(
          void Function(ResolveModelMetadataResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ResolveModelMetadataResponse))
          as ResolveModelMetadataResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolveModelMetadataResponse() / ResolveModelMetadataResponse.new instead')
  static ResolveModelMetadataResponse create() =>
      ResolveModelMetadataResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ResolveModelMetadataResponse._();
  @$core.override
  ResolveModelMetadataResponse createEmptyInstance() =>
      ResolveModelMetadataResponse._();
  @$core.pragma('dart2js:noInline')
  static ResolveModelMetadataResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolveModelMetadataResponse>(
          ResolveModelMetadataResponse.$_createMessage);
  static ResolveModelMetadataResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ResolvedModelMetadata> get results => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get catalogUpdatedUnixMs => $_getI64(1);
  @$pb.TagNumber(2)
  set catalogUpdatedUnixMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCatalogUpdatedUnixMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearCatalogUpdatedUnixMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get catalogModelCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set catalogModelCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCatalogModelCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearCatalogModelCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get catalogSource => $_getSZ(3);
  @$pb.TagNumber(4)
  set catalogSource($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCatalogSource() => $_has(3);
  @$pb.TagNumber(4)
  void clearCatalogSource() => $_clearField(4);
}

/// ModelProviderSummary never exposes plaintext secrets or tokens.
class ModelProviderSummary extends $pb.GeneratedMessage {
  factory ModelProviderSummary({
    $core.String? providerId,
    $core.String? baseUrl,
    $core.String? api,
    $core.bool? authConfigured,
    $core.String? authType,
    $fixnum.Int64? authExpiresUnixMs,
    $core.Iterable<ModelDefinition>? models,
    $core.String? displayName,
    $core.String? presetId,
    $core.bool? authOptional,
    $core.String? authHint,
    $core.Iterable<$core.String>? customHeaderKeys,
  }) {
    final result = ModelProviderSummary._();
    if (providerId != null) result.providerId = providerId;
    if (baseUrl != null) result.baseUrl = baseUrl;
    if (api != null) result.api = api;
    if (authConfigured != null) result.authConfigured = authConfigured;
    if (authType != null) result.authType = authType;
    if (authExpiresUnixMs != null) result.authExpiresUnixMs = authExpiresUnixMs;
    if (models != null) result.models.addAll(models);
    if (displayName != null) result.displayName = displayName;
    if (presetId != null) result.presetId = presetId;
    if (authOptional != null) result.authOptional = authOptional;
    if (authHint != null) result.authHint = authHint;
    if (customHeaderKeys != null)
      result.customHeaderKeys.addAll(customHeaderKeys);
    return result;
  }

  ModelProviderSummary._();

  factory ModelProviderSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelProviderSummary()..mergeFromBuffer(data, registry);
  factory ModelProviderSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelProviderSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModelProviderSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ModelProviderSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'baseUrl')
    ..aOS(3, _omitFieldNames ? '' : 'api')
    ..aOB(4, _omitFieldNames ? '' : 'authConfigured')
    ..aOS(5, _omitFieldNames ? '' : 'authType')
    ..aInt64(6, _omitFieldNames ? '' : 'authExpiresUnixMs')
    ..pPM<ModelDefinition>(7, _omitFieldNames ? '' : 'models',
        subBuilder: ModelDefinition.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'displayName')
    ..aOS(9, _omitFieldNames ? '' : 'presetId')
    ..aOB(10, _omitFieldNames ? '' : 'authOptional')
    ..aOS(11, _omitFieldNames ? '' : 'authHint')
    ..pPS(12, _omitFieldNames ? '' : 'customHeaderKeys')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelProviderSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelProviderSummary copyWith(void Function(ModelProviderSummary) updates) =>
      super.copyWith((message) => updates(message as ModelProviderSummary))
          as ModelProviderSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ModelProviderSummary() / ModelProviderSummary.new instead')
  static ModelProviderSummary create() => ModelProviderSummary._();
  static $pb.GeneratedMessage $_createMessage() => ModelProviderSummary._();
  @$core.override
  ModelProviderSummary createEmptyInstance() => ModelProviderSummary._();
  @$core.pragma('dart2js:noInline')
  static ModelProviderSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ModelProviderSummary>(
          ModelProviderSummary.$_createMessage);
  static ModelProviderSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get baseUrl => $_getSZ(1);
  @$pb.TagNumber(2)
  set baseUrl($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBaseUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearBaseUrl() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get api => $_getSZ(2);
  @$pb.TagNumber(3)
  set api($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasApi() => $_has(2);
  @$pb.TagNumber(3)
  void clearApi() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get authConfigured => $_getBF(3);
  @$pb.TagNumber(4)
  set authConfigured($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthConfigured() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthConfigured() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get authType => $_getSZ(4);
  @$pb.TagNumber(5)
  set authType($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAuthType() => $_has(4);
  @$pb.TagNumber(5)
  void clearAuthType() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get authExpiresUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set authExpiresUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAuthExpiresUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearAuthExpiresUnixMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<ModelDefinition> get models => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get displayName => $_getSZ(7);
  @$pb.TagNumber(8)
  set displayName($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDisplayName() => $_has(7);
  @$pb.TagNumber(8)
  void clearDisplayName() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get presetId => $_getSZ(8);
  @$pb.TagNumber(9)
  set presetId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPresetId() => $_has(8);
  @$pb.TagNumber(9)
  void clearPresetId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get authOptional => $_getBF(9);
  @$pb.TagNumber(10)
  set authOptional($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasAuthOptional() => $_has(9);
  @$pb.TagNumber(10)
  void clearAuthOptional() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get authHint => $_getSZ(10);
  @$pb.TagNumber(11)
  set authHint($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasAuthHint() => $_has(10);
  @$pb.TagNumber(11)
  void clearAuthHint() => $_clearField(11);

  @$pb.TagNumber(12)
  $pb.PbList<$core.String> get customHeaderKeys => $_getList(11);
}

/// BambooCapabilitiesConfig controls platform built-in high-level AI capabilities powered by Bamboo.
class BambooCapabilitiesConfig extends $pb.GeneratedMessage {
  factory BambooCapabilitiesConfig({
    $core.bool? enabled,
    $core.String? providerId,
    $core.String? modelId,
    $core.String? thinkingLevel,
    $core.Iterable<$core.MapEntry<$core.String, $core.bool>>? features,
    $core.String? outputLocale,
  }) {
    final result = BambooCapabilitiesConfig._();
    if (enabled != null) result.enabled = enabled;
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    if (thinkingLevel != null) result.thinkingLevel = thinkingLevel;
    if (features != null) result.features.addEntries(features);
    if (outputLocale != null) result.outputLocale = outputLocale;
    return result;
  }

  BambooCapabilitiesConfig._();

  factory BambooCapabilitiesConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BambooCapabilitiesConfig()..mergeFromBuffer(data, registry);
  factory BambooCapabilitiesConfig.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BambooCapabilitiesConfig()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BambooCapabilitiesConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BambooCapabilitiesConfig.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aOS(2, _omitFieldNames ? '' : 'providerId')
    ..aOS(3, _omitFieldNames ? '' : 'modelId')
    ..aOS(4, _omitFieldNames ? '' : 'thinkingLevel')
    ..m<$core.String, $core.bool>(5, _omitFieldNames ? '' : 'features',
        entryClassName: 'BambooCapabilitiesConfig.FeaturesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OB,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOS(6, _omitFieldNames ? '' : 'outputLocale')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BambooCapabilitiesConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BambooCapabilitiesConfig copyWith(
          void Function(BambooCapabilitiesConfig) updates) =>
      super.copyWith((message) => updates(message as BambooCapabilitiesConfig))
          as BambooCapabilitiesConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BambooCapabilitiesConfig() / BambooCapabilitiesConfig.new instead')
  static BambooCapabilitiesConfig create() => BambooCapabilitiesConfig._();
  static $pb.GeneratedMessage $_createMessage() => BambooCapabilitiesConfig._();
  @$core.override
  BambooCapabilitiesConfig createEmptyInstance() =>
      BambooCapabilitiesConfig._();
  @$core.pragma('dart2js:noInline')
  static BambooCapabilitiesConfig getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BambooCapabilitiesConfig>(
          BambooCapabilitiesConfig.$_createMessage);
  static BambooCapabilitiesConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get providerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set providerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProviderId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProviderId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get modelId => $_getSZ(2);
  @$pb.TagNumber(3)
  set modelId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasModelId() => $_has(2);
  @$pb.TagNumber(3)
  void clearModelId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get thinkingLevel => $_getSZ(3);
  @$pb.TagNumber(4)
  set thinkingLevel($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasThinkingLevel() => $_has(3);
  @$pb.TagNumber(4)
  void clearThinkingLevel() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.bool> get features => $_getMap(4);

  @$pb.TagNumber(6)
  $core.String get outputLocale => $_getSZ(5);
  @$pb.TagNumber(6)
  set outputLocale($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOutputLocale() => $_has(5);
  @$pb.TagNumber(6)
  void clearOutputLocale() => $_clearField(6);
}

class HarnessConfigSummary extends $pb.GeneratedMessage {
  factory HarnessConfigSummary({
    $1.HarnessKind? kind,
    $core.bool? enabled,
    $core.String? binaryPath,
    $core.String? defaultPermissionMode,
    $core.bool? injectVerdorApi,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? options,
    $1.HarnessIsolationMode? isolationMode,
    $core.String? providerId,
    $core.String? defaultAccountId,
    $core.int? accountCount,
  }) {
    final result = HarnessConfigSummary._();
    if (kind != null) result.kind = kind;
    if (enabled != null) result.enabled = enabled;
    if (binaryPath != null) result.binaryPath = binaryPath;
    if (defaultPermissionMode != null)
      result.defaultPermissionMode = defaultPermissionMode;
    if (injectVerdorApi != null) result.injectVerdorApi = injectVerdorApi;
    if (options != null) result.options.addEntries(options);
    if (isolationMode != null) result.isolationMode = isolationMode;
    if (providerId != null) result.providerId = providerId;
    if (defaultAccountId != null) result.defaultAccountId = defaultAccountId;
    if (accountCount != null) result.accountCount = accountCount;
    return result;
  }

  HarnessConfigSummary._();

  factory HarnessConfigSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessConfigSummary()..mergeFromBuffer(data, registry);
  factory HarnessConfigSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessConfigSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessConfigSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessConfigSummary.$_createMessage)
    ..aE<$1.HarnessKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: $1.HarnessKind.values)
    ..aOB(2, _omitFieldNames ? '' : 'enabled')
    ..aOS(3, _omitFieldNames ? '' : 'binaryPath')
    ..aOS(4, _omitFieldNames ? '' : 'defaultPermissionMode')
    ..aOB(5, _omitFieldNames ? '' : 'injectVerdorApi')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'options',
        entryClassName: 'HarnessConfigSummary.OptionsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aE<$1.HarnessIsolationMode>(7, _omitFieldNames ? '' : 'isolationMode',
        enumValues: $1.HarnessIsolationMode.values)
    ..aOS(8, _omitFieldNames ? '' : 'providerId')
    ..aOS(9, _omitFieldNames ? '' : 'defaultAccountId')
    ..aI(10, _omitFieldNames ? '' : 'accountCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessConfigSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessConfigSummary copyWith(void Function(HarnessConfigSummary) updates) =>
      super.copyWith((message) => updates(message as HarnessConfigSummary))
          as HarnessConfigSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use HarnessConfigSummary() / HarnessConfigSummary.new instead')
  static HarnessConfigSummary create() => HarnessConfigSummary._();
  static $pb.GeneratedMessage $_createMessage() => HarnessConfigSummary._();
  @$core.override
  HarnessConfigSummary createEmptyInstance() => HarnessConfigSummary._();
  @$core.pragma('dart2js:noInline')
  static HarnessConfigSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HarnessConfigSummary>(
          HarnessConfigSummary.$_createMessage);
  static HarnessConfigSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $1.HarnessKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind($1.HarnessKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get enabled => $_getBF(1);
  @$pb.TagNumber(2)
  set enabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get binaryPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set binaryPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBinaryPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearBinaryPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get defaultPermissionMode => $_getSZ(3);
  @$pb.TagNumber(4)
  set defaultPermissionMode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDefaultPermissionMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearDefaultPermissionMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get injectVerdorApi => $_getBF(4);
  @$pb.TagNumber(5)
  set injectVerdorApi($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInjectVerdorApi() => $_has(4);
  @$pb.TagNumber(5)
  void clearInjectVerdorApi() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbMap<$core.String, $core.String> get options => $_getMap(5);

  @$pb.TagNumber(7)
  $1.HarnessIsolationMode get isolationMode => $_getN(6);
  @$pb.TagNumber(7)
  set isolationMode($1.HarnessIsolationMode value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasIsolationMode() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsolationMode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get providerId => $_getSZ(7);
  @$pb.TagNumber(8)
  set providerId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasProviderId() => $_has(7);
  @$pb.TagNumber(8)
  void clearProviderId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get defaultAccountId => $_getSZ(8);
  @$pb.TagNumber(9)
  set defaultAccountId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDefaultAccountId() => $_has(8);
  @$pb.TagNumber(9)
  void clearDefaultAccountId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get accountCount => $_getIZ(9);
  @$pb.TagNumber(10)
  set accountCount($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasAccountCount() => $_has(9);
  @$pb.TagNumber(10)
  void clearAccountCount() => $_clearField(10);
}

/// CustomAcpProviderSummary exposes non-secret metadata for a user-configured custom ACP provider.
class CustomAcpProviderSummary extends $pb.GeneratedMessage {
  factory CustomAcpProviderSummary({
    $core.String? providerId,
    $core.String? slug,
    $core.String? displayName,
    $core.String? command,
    $core.Iterable<$core.String>? args,
    $core.Iterable<$core.String>? envKeys,
    $core.bool? allowMultiplexing,
    $core.bool? enabled,
  }) {
    final result = CustomAcpProviderSummary._();
    if (providerId != null) result.providerId = providerId;
    if (slug != null) result.slug = slug;
    if (displayName != null) result.displayName = displayName;
    if (command != null) result.command = command;
    if (args != null) result.args.addAll(args);
    if (envKeys != null) result.envKeys.addAll(envKeys);
    if (allowMultiplexing != null) result.allowMultiplexing = allowMultiplexing;
    if (enabled != null) result.enabled = enabled;
    return result;
  }

  CustomAcpProviderSummary._();

  factory CustomAcpProviderSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomAcpProviderSummary()..mergeFromBuffer(data, registry);
  factory CustomAcpProviderSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomAcpProviderSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CustomAcpProviderSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CustomAcpProviderSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'slug')
    ..aOS(3, _omitFieldNames ? '' : 'displayName')
    ..aOS(4, _omitFieldNames ? '' : 'command')
    ..pPS(5, _omitFieldNames ? '' : 'args')
    ..pPS(6, _omitFieldNames ? '' : 'envKeys')
    ..aOB(7, _omitFieldNames ? '' : 'allowMultiplexing')
    ..aOB(8, _omitFieldNames ? '' : 'enabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomAcpProviderSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomAcpProviderSummary copyWith(
          void Function(CustomAcpProviderSummary) updates) =>
      super.copyWith((message) => updates(message as CustomAcpProviderSummary))
          as CustomAcpProviderSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CustomAcpProviderSummary() / CustomAcpProviderSummary.new instead')
  static CustomAcpProviderSummary create() => CustomAcpProviderSummary._();
  static $pb.GeneratedMessage $_createMessage() => CustomAcpProviderSummary._();
  @$core.override
  CustomAcpProviderSummary createEmptyInstance() =>
      CustomAcpProviderSummary._();
  @$core.pragma('dart2js:noInline')
  static CustomAcpProviderSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CustomAcpProviderSummary>(
          CustomAcpProviderSummary.$_createMessage);
  static CustomAcpProviderSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get slug => $_getSZ(1);
  @$pb.TagNumber(2)
  set slug($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlug() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlug() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get displayName => $_getSZ(2);
  @$pb.TagNumber(3)
  set displayName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDisplayName() => $_has(2);
  @$pb.TagNumber(3)
  void clearDisplayName() => $_clearField(3);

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
  $pb.PbList<$core.String> get envKeys => $_getList(5);

  @$pb.TagNumber(7)
  $core.bool get allowMultiplexing => $_getBF(6);
  @$pb.TagNumber(7)
  set allowMultiplexing($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAllowMultiplexing() => $_has(6);
  @$pb.TagNumber(7)
  void clearAllowMultiplexing() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get enabled => $_getBF(7);
  @$pb.TagNumber(8)
  set enabled($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasEnabled() => $_has(7);
  @$pb.TagNumber(8)
  void clearEnabled() => $_clearField(8);
}

/// BrowserAllowedDomains wraps repeated hostnames to provide explicit presence on Settings updates.
class BrowserAllowedDomains extends $pb.GeneratedMessage {
  factory BrowserAllowedDomains({
    $core.Iterable<$core.String>? hosts,
  }) {
    final result = BrowserAllowedDomains._();
    if (hosts != null) result.hosts.addAll(hosts);
    return result;
  }

  BrowserAllowedDomains._();

  factory BrowserAllowedDomains.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserAllowedDomains()..mergeFromBuffer(data, registry);
  factory BrowserAllowedDomains.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BrowserAllowedDomains()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BrowserAllowedDomains',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: BrowserAllowedDomains.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'hosts')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserAllowedDomains clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BrowserAllowedDomains copyWith(
          void Function(BrowserAllowedDomains) updates) =>
      super.copyWith((message) => updates(message as BrowserAllowedDomains))
          as BrowserAllowedDomains;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BrowserAllowedDomains() / BrowserAllowedDomains.new instead')
  static BrowserAllowedDomains create() => BrowserAllowedDomains._();
  static $pb.GeneratedMessage $_createMessage() => BrowserAllowedDomains._();
  @$core.override
  BrowserAllowedDomains createEmptyInstance() => BrowserAllowedDomains._();
  @$core.pragma('dart2js:noInline')
  static BrowserAllowedDomains getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BrowserAllowedDomains>(
          BrowserAllowedDomains.$_createMessage);
  static BrowserAllowedDomains? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get hosts => $_getList(0);
}

/// ComputerAllowedApps wraps repeated normalized app identifiers granted for autonomous Computer Use.
class ComputerAllowedApps extends $pb.GeneratedMessage {
  factory ComputerAllowedApps({
    $core.Iterable<$core.String>? appIds,
  }) {
    final result = ComputerAllowedApps._();
    if (appIds != null) result.appIds.addAll(appIds);
    return result;
  }

  ComputerAllowedApps._();

  factory ComputerAllowedApps.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerAllowedApps()..mergeFromBuffer(data, registry);
  factory ComputerAllowedApps.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComputerAllowedApps()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComputerAllowedApps',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ComputerAllowedApps.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'appIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerAllowedApps clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComputerAllowedApps copyWith(void Function(ComputerAllowedApps) updates) =>
      super.copyWith((message) => updates(message as ComputerAllowedApps))
          as ComputerAllowedApps;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ComputerAllowedApps() / ComputerAllowedApps.new instead')
  static ComputerAllowedApps create() => ComputerAllowedApps._();
  static $pb.GeneratedMessage $_createMessage() => ComputerAllowedApps._();
  @$core.override
  ComputerAllowedApps createEmptyInstance() => ComputerAllowedApps._();
  @$core.pragma('dart2js:noInline')
  static ComputerAllowedApps getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComputerAllowedApps>(
          ComputerAllowedApps.$_createMessage);
  static ComputerAllowedApps? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get appIds => $_getList(0);
}

/// DirectAdvertiseAddrs wraps repeated custom advertise addresses for explicit clear semantics.
class DirectAdvertiseAddrs extends $pb.GeneratedMessage {
  factory DirectAdvertiseAddrs({
    $core.Iterable<$core.String>? addrs,
  }) {
    final result = DirectAdvertiseAddrs._();
    if (addrs != null) result.addrs.addAll(addrs);
    return result;
  }

  DirectAdvertiseAddrs._();

  factory DirectAdvertiseAddrs.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectAdvertiseAddrs()..mergeFromBuffer(data, registry);
  factory DirectAdvertiseAddrs.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DirectAdvertiseAddrs()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DirectAdvertiseAddrs',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DirectAdvertiseAddrs.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'addrs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectAdvertiseAddrs clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DirectAdvertiseAddrs copyWith(void Function(DirectAdvertiseAddrs) updates) =>
      super.copyWith((message) => updates(message as DirectAdvertiseAddrs))
          as DirectAdvertiseAddrs;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DirectAdvertiseAddrs() / DirectAdvertiseAddrs.new instead')
  static DirectAdvertiseAddrs create() => DirectAdvertiseAddrs._();
  static $pb.GeneratedMessage $_createMessage() => DirectAdvertiseAddrs._();
  @$core.override
  DirectAdvertiseAddrs createEmptyInstance() => DirectAdvertiseAddrs._();
  @$core.pragma('dart2js:noInline')
  static DirectAdvertiseAddrs getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DirectAdvertiseAddrs>(
          DirectAdvertiseAddrs.$_createMessage);
  static DirectAdvertiseAddrs? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addrs => $_getList(0);
}

/// CustomDiscoveryDirs wraps repeated custom read-only discovery directories for explicit clear semantics (design/0087).
class CustomDiscoveryDirs extends $pb.GeneratedMessage {
  factory CustomDiscoveryDirs({
    $core.Iterable<$core.String>? dirs,
  }) {
    final result = CustomDiscoveryDirs._();
    if (dirs != null) result.dirs.addAll(dirs);
    return result;
  }

  CustomDiscoveryDirs._();

  factory CustomDiscoveryDirs.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomDiscoveryDirs()..mergeFromBuffer(data, registry);
  factory CustomDiscoveryDirs.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomDiscoveryDirs()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CustomDiscoveryDirs',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CustomDiscoveryDirs.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'dirs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomDiscoveryDirs clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomDiscoveryDirs copyWith(void Function(CustomDiscoveryDirs) updates) =>
      super.copyWith((message) => updates(message as CustomDiscoveryDirs))
          as CustomDiscoveryDirs;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CustomDiscoveryDirs() / CustomDiscoveryDirs.new instead')
  static CustomDiscoveryDirs create() => CustomDiscoveryDirs._();
  static $pb.GeneratedMessage $_createMessage() => CustomDiscoveryDirs._();
  @$core.override
  CustomDiscoveryDirs createEmptyInstance() => CustomDiscoveryDirs._();
  @$core.pragma('dart2js:noInline')
  static CustomDiscoveryDirs getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CustomDiscoveryDirs>(
          CustomDiscoveryDirs.$_createMessage);
  static CustomDiscoveryDirs? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get dirs => $_getList(0);
}

/// LocalMarketProvidersSummary exposes per-ecosystem local external marketplace discovery toggles (design/0087).
class LocalMarketProvidersSummary extends $pb.GeneratedMessage {
  factory LocalMarketProvidersSummary({
    $core.bool? claudeCode,
    $core.bool? codex,
  }) {
    final result = LocalMarketProvidersSummary._();
    if (claudeCode != null) result.claudeCode = claudeCode;
    if (codex != null) result.codex = codex;
    return result;
  }

  LocalMarketProvidersSummary._();

  factory LocalMarketProvidersSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LocalMarketProvidersSummary()..mergeFromBuffer(data, registry);
  factory LocalMarketProvidersSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LocalMarketProvidersSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LocalMarketProvidersSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LocalMarketProvidersSummary.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'claudeCode')
    ..aOB(2, _omitFieldNames ? '' : 'codex')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocalMarketProvidersSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocalMarketProvidersSummary copyWith(
          void Function(LocalMarketProvidersSummary) updates) =>
      super.copyWith(
              (message) => updates(message as LocalMarketProvidersSummary))
          as LocalMarketProvidersSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use LocalMarketProvidersSummary() / LocalMarketProvidersSummary.new instead')
  static LocalMarketProvidersSummary create() =>
      LocalMarketProvidersSummary._();
  static $pb.GeneratedMessage $_createMessage() =>
      LocalMarketProvidersSummary._();
  @$core.override
  LocalMarketProvidersSummary createEmptyInstance() =>
      LocalMarketProvidersSummary._();
  @$core.pragma('dart2js:noInline')
  static LocalMarketProvidersSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LocalMarketProvidersSummary>(
          LocalMarketProvidersSummary.$_createMessage);
  static LocalMarketProvidersSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get claudeCode => $_getBF(0);
  @$pb.TagNumber(1)
  set claudeCode($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClaudeCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearClaudeCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get codex => $_getBF(1);
  @$pb.TagNumber(2)
  set codex($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCodex() => $_has(1);
  @$pb.TagNumber(2)
  void clearCodex() => $_clearField(2);
}

/// LocalMarketProvidersPatch partially updates per-ecosystem local external marketplace discovery toggles (design/0087).
class LocalMarketProvidersPatch extends $pb.GeneratedMessage {
  factory LocalMarketProvidersPatch({
    $core.bool? claudeCode,
    $core.bool? codex,
  }) {
    final result = LocalMarketProvidersPatch._();
    if (claudeCode != null) result.claudeCode = claudeCode;
    if (codex != null) result.codex = codex;
    return result;
  }

  LocalMarketProvidersPatch._();

  factory LocalMarketProvidersPatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LocalMarketProvidersPatch()..mergeFromBuffer(data, registry);
  factory LocalMarketProvidersPatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LocalMarketProvidersPatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LocalMarketProvidersPatch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: LocalMarketProvidersPatch.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'claudeCode')
    ..aOB(2, _omitFieldNames ? '' : 'codex')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocalMarketProvidersPatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocalMarketProvidersPatch copyWith(
          void Function(LocalMarketProvidersPatch) updates) =>
      super.copyWith((message) => updates(message as LocalMarketProvidersPatch))
          as LocalMarketProvidersPatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use LocalMarketProvidersPatch() / LocalMarketProvidersPatch.new instead')
  static LocalMarketProvidersPatch create() => LocalMarketProvidersPatch._();
  static $pb.GeneratedMessage $_createMessage() =>
      LocalMarketProvidersPatch._();
  @$core.override
  LocalMarketProvidersPatch createEmptyInstance() =>
      LocalMarketProvidersPatch._();
  @$core.pragma('dart2js:noInline')
  static LocalMarketProvidersPatch getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LocalMarketProvidersPatch>(
          LocalMarketProvidersPatch.$_createMessage);
  static LocalMarketProvidersPatch? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get claudeCode => $_getBF(0);
  @$pb.TagNumber(1)
  set claudeCode($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClaudeCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearClaudeCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get codex => $_getBF(1);
  @$pb.TagNumber(2)
  set codex($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCodex() => $_has(1);
  @$pb.TagNumber(2)
  void clearCodex() => $_clearField(2);
}

/// EcosystemDiscoveryFlags exposes runtime standard-folder auto-discovery switches for one ecosystem (design/0087).
class EcosystemDiscoveryFlags extends $pb.GeneratedMessage {
  factory EcosystemDiscoveryFlags({
    $core.bool? enabled,
    $core.bool? skills,
    $core.bool? plugins,
    $core.bool? mcp,
  }) {
    final result = EcosystemDiscoveryFlags._();
    if (enabled != null) result.enabled = enabled;
    if (skills != null) result.skills = skills;
    if (plugins != null) result.plugins = plugins;
    if (mcp != null) result.mcp = mcp;
    return result;
  }

  EcosystemDiscoveryFlags._();

  factory EcosystemDiscoveryFlags.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EcosystemDiscoveryFlags()..mergeFromBuffer(data, registry);
  factory EcosystemDiscoveryFlags.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EcosystemDiscoveryFlags()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EcosystemDiscoveryFlags',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: EcosystemDiscoveryFlags.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aOB(2, _omitFieldNames ? '' : 'skills')
    ..aOB(3, _omitFieldNames ? '' : 'plugins')
    ..aOB(4, _omitFieldNames ? '' : 'mcp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EcosystemDiscoveryFlags clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EcosystemDiscoveryFlags copyWith(
          void Function(EcosystemDiscoveryFlags) updates) =>
      super.copyWith((message) => updates(message as EcosystemDiscoveryFlags))
          as EcosystemDiscoveryFlags;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EcosystemDiscoveryFlags() / EcosystemDiscoveryFlags.new instead')
  static EcosystemDiscoveryFlags create() => EcosystemDiscoveryFlags._();
  static $pb.GeneratedMessage $_createMessage() => EcosystemDiscoveryFlags._();
  @$core.override
  EcosystemDiscoveryFlags createEmptyInstance() => EcosystemDiscoveryFlags._();
  @$core.pragma('dart2js:noInline')
  static EcosystemDiscoveryFlags getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EcosystemDiscoveryFlags>(
          EcosystemDiscoveryFlags.$_createMessage);
  static EcosystemDiscoveryFlags? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get skills => $_getBF(1);
  @$pb.TagNumber(2)
  set skills($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSkills() => $_has(1);
  @$pb.TagNumber(2)
  void clearSkills() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get plugins => $_getBF(2);
  @$pb.TagNumber(3)
  set plugins($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPlugins() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlugins() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get mcp => $_getBF(3);
  @$pb.TagNumber(4)
  set mcp($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMcp() => $_has(3);
  @$pb.TagNumber(4)
  void clearMcp() => $_clearField(4);
}

/// EcosystemDiscoveryFlagsPatch partially updates runtime standard-folder switches for one ecosystem (design/0087).
class EcosystemDiscoveryFlagsPatch extends $pb.GeneratedMessage {
  factory EcosystemDiscoveryFlagsPatch({
    $core.bool? enabled,
    $core.bool? skills,
    $core.bool? plugins,
    $core.bool? mcp,
  }) {
    final result = EcosystemDiscoveryFlagsPatch._();
    if (enabled != null) result.enabled = enabled;
    if (skills != null) result.skills = skills;
    if (plugins != null) result.plugins = plugins;
    if (mcp != null) result.mcp = mcp;
    return result;
  }

  EcosystemDiscoveryFlagsPatch._();

  factory EcosystemDiscoveryFlagsPatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EcosystemDiscoveryFlagsPatch()..mergeFromBuffer(data, registry);
  factory EcosystemDiscoveryFlagsPatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EcosystemDiscoveryFlagsPatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EcosystemDiscoveryFlagsPatch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: EcosystemDiscoveryFlagsPatch.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aOB(2, _omitFieldNames ? '' : 'skills')
    ..aOB(3, _omitFieldNames ? '' : 'plugins')
    ..aOB(4, _omitFieldNames ? '' : 'mcp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EcosystemDiscoveryFlagsPatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EcosystemDiscoveryFlagsPatch copyWith(
          void Function(EcosystemDiscoveryFlagsPatch) updates) =>
      super.copyWith(
              (message) => updates(message as EcosystemDiscoveryFlagsPatch))
          as EcosystemDiscoveryFlagsPatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EcosystemDiscoveryFlagsPatch() / EcosystemDiscoveryFlagsPatch.new instead')
  static EcosystemDiscoveryFlagsPatch create() =>
      EcosystemDiscoveryFlagsPatch._();
  static $pb.GeneratedMessage $_createMessage() =>
      EcosystemDiscoveryFlagsPatch._();
  @$core.override
  EcosystemDiscoveryFlagsPatch createEmptyInstance() =>
      EcosystemDiscoveryFlagsPatch._();
  @$core.pragma('dart2js:noInline')
  static EcosystemDiscoveryFlagsPatch getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EcosystemDiscoveryFlagsPatch>(
          EcosystemDiscoveryFlagsPatch.$_createMessage);
  static EcosystemDiscoveryFlagsPatch? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get skills => $_getBF(1);
  @$pb.TagNumber(2)
  set skills($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSkills() => $_has(1);
  @$pb.TagNumber(2)
  void clearSkills() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get plugins => $_getBF(2);
  @$pb.TagNumber(3)
  set plugins($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPlugins() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlugins() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get mcp => $_getBF(3);
  @$pb.TagNumber(4)
  set mcp($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMcp() => $_has(3);
  @$pb.TagNumber(4)
  void clearMcp() => $_clearField(4);
}

/// MarketplaceSettingsSummary exposes Settings -> Marketplace configuration and live discovery counts (design/0087).
class MarketplaceSettingsSummary extends $pb.GeneratedMessage {
  factory MarketplaceSettingsSummary({
    $core.bool? pluginsEnabled,
    $core.bool? autoUseGlobal,
    $core.String? discoveryTrustMode,
    $core.bool? autoDiscoverWorkspace,
    $core.bool? builtinMarketEnabled,
    $core.bool? autoLocalMarkets,
    LocalMarketProvidersSummary? localMarketProviders,
    $core.bool? autoCheckUpdates,
    EcosystemDiscoveryFlags? agentsEcosystem,
    EcosystemDiscoveryFlags? claudeEcosystem,
    EcosystemDiscoveryFlags? codexEcosystem,
    $core.Iterable<$core.String>? customDiscoveryDirs,
    $1.MarketplaceLiveMetrics? liveMetrics,
  }) {
    final result = MarketplaceSettingsSummary._();
    if (pluginsEnabled != null) result.pluginsEnabled = pluginsEnabled;
    if (autoUseGlobal != null) result.autoUseGlobal = autoUseGlobal;
    if (discoveryTrustMode != null)
      result.discoveryTrustMode = discoveryTrustMode;
    if (autoDiscoverWorkspace != null)
      result.autoDiscoverWorkspace = autoDiscoverWorkspace;
    if (builtinMarketEnabled != null)
      result.builtinMarketEnabled = builtinMarketEnabled;
    if (autoLocalMarkets != null) result.autoLocalMarkets = autoLocalMarkets;
    if (localMarketProviders != null)
      result.localMarketProviders = localMarketProviders;
    if (autoCheckUpdates != null) result.autoCheckUpdates = autoCheckUpdates;
    if (agentsEcosystem != null) result.agentsEcosystem = agentsEcosystem;
    if (claudeEcosystem != null) result.claudeEcosystem = claudeEcosystem;
    if (codexEcosystem != null) result.codexEcosystem = codexEcosystem;
    if (customDiscoveryDirs != null)
      result.customDiscoveryDirs.addAll(customDiscoveryDirs);
    if (liveMetrics != null) result.liveMetrics = liveMetrics;
    return result;
  }

  MarketplaceSettingsSummary._();

  factory MarketplaceSettingsSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketplaceSettingsSummary()..mergeFromBuffer(data, registry);
  factory MarketplaceSettingsSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketplaceSettingsSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketplaceSettingsSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketplaceSettingsSummary.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'pluginsEnabled')
    ..aOB(2, _omitFieldNames ? '' : 'autoUseGlobal')
    ..aOS(3, _omitFieldNames ? '' : 'discoveryTrustMode')
    ..aOB(4, _omitFieldNames ? '' : 'autoDiscoverWorkspace')
    ..aOB(5, _omitFieldNames ? '' : 'builtinMarketEnabled')
    ..aOB(6, _omitFieldNames ? '' : 'autoLocalMarkets')
    ..aOM<LocalMarketProvidersSummary>(
        7, _omitFieldNames ? '' : 'localMarketProviders',
        subBuilder: LocalMarketProvidersSummary.$_createMessage)
    ..aOB(8, _omitFieldNames ? '' : 'autoCheckUpdates')
    ..aOM<EcosystemDiscoveryFlags>(9, _omitFieldNames ? '' : 'agentsEcosystem',
        subBuilder: EcosystemDiscoveryFlags.$_createMessage)
    ..aOM<EcosystemDiscoveryFlags>(10, _omitFieldNames ? '' : 'claudeEcosystem',
        subBuilder: EcosystemDiscoveryFlags.$_createMessage)
    ..aOM<EcosystemDiscoveryFlags>(11, _omitFieldNames ? '' : 'codexEcosystem',
        subBuilder: EcosystemDiscoveryFlags.$_createMessage)
    ..pPS(12, _omitFieldNames ? '' : 'customDiscoveryDirs')
    ..aOM<$1.MarketplaceLiveMetrics>(13, _omitFieldNames ? '' : 'liveMetrics',
        subBuilder: $1.MarketplaceLiveMetrics.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketplaceSettingsSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketplaceSettingsSummary copyWith(
          void Function(MarketplaceSettingsSummary) updates) =>
      super.copyWith(
              (message) => updates(message as MarketplaceSettingsSummary))
          as MarketplaceSettingsSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarketplaceSettingsSummary() / MarketplaceSettingsSummary.new instead')
  static MarketplaceSettingsSummary create() => MarketplaceSettingsSummary._();
  static $pb.GeneratedMessage $_createMessage() =>
      MarketplaceSettingsSummary._();
  @$core.override
  MarketplaceSettingsSummary createEmptyInstance() =>
      MarketplaceSettingsSummary._();
  @$core.pragma('dart2js:noInline')
  static MarketplaceSettingsSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarketplaceSettingsSummary>(
          MarketplaceSettingsSummary.$_createMessage);
  static MarketplaceSettingsSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get pluginsEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set pluginsEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginsEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginsEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get autoUseGlobal => $_getBF(1);
  @$pb.TagNumber(2)
  set autoUseGlobal($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAutoUseGlobal() => $_has(1);
  @$pb.TagNumber(2)
  void clearAutoUseGlobal() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get discoveryTrustMode => $_getSZ(2);
  @$pb.TagNumber(3)
  set discoveryTrustMode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDiscoveryTrustMode() => $_has(2);
  @$pb.TagNumber(3)
  void clearDiscoveryTrustMode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get autoDiscoverWorkspace => $_getBF(3);
  @$pb.TagNumber(4)
  set autoDiscoverWorkspace($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAutoDiscoverWorkspace() => $_has(3);
  @$pb.TagNumber(4)
  void clearAutoDiscoverWorkspace() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get builtinMarketEnabled => $_getBF(4);
  @$pb.TagNumber(5)
  set builtinMarketEnabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBuiltinMarketEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearBuiltinMarketEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get autoLocalMarkets => $_getBF(5);
  @$pb.TagNumber(6)
  set autoLocalMarkets($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAutoLocalMarkets() => $_has(5);
  @$pb.TagNumber(6)
  void clearAutoLocalMarkets() => $_clearField(6);

  @$pb.TagNumber(7)
  LocalMarketProvidersSummary get localMarketProviders => $_getN(6);
  @$pb.TagNumber(7)
  set localMarketProviders(LocalMarketProvidersSummary value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasLocalMarketProviders() => $_has(6);
  @$pb.TagNumber(7)
  void clearLocalMarketProviders() => $_clearField(7);
  @$pb.TagNumber(7)
  LocalMarketProvidersSummary ensureLocalMarketProviders() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.bool get autoCheckUpdates => $_getBF(7);
  @$pb.TagNumber(8)
  set autoCheckUpdates($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAutoCheckUpdates() => $_has(7);
  @$pb.TagNumber(8)
  void clearAutoCheckUpdates() => $_clearField(8);

  @$pb.TagNumber(9)
  EcosystemDiscoveryFlags get agentsEcosystem => $_getN(8);
  @$pb.TagNumber(9)
  set agentsEcosystem(EcosystemDiscoveryFlags value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasAgentsEcosystem() => $_has(8);
  @$pb.TagNumber(9)
  void clearAgentsEcosystem() => $_clearField(9);
  @$pb.TagNumber(9)
  EcosystemDiscoveryFlags ensureAgentsEcosystem() => $_ensure(8);

  @$pb.TagNumber(10)
  EcosystemDiscoveryFlags get claudeEcosystem => $_getN(9);
  @$pb.TagNumber(10)
  set claudeEcosystem(EcosystemDiscoveryFlags value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasClaudeEcosystem() => $_has(9);
  @$pb.TagNumber(10)
  void clearClaudeEcosystem() => $_clearField(10);
  @$pb.TagNumber(10)
  EcosystemDiscoveryFlags ensureClaudeEcosystem() => $_ensure(9);

  @$pb.TagNumber(11)
  EcosystemDiscoveryFlags get codexEcosystem => $_getN(10);
  @$pb.TagNumber(11)
  set codexEcosystem(EcosystemDiscoveryFlags value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasCodexEcosystem() => $_has(10);
  @$pb.TagNumber(11)
  void clearCodexEcosystem() => $_clearField(11);
  @$pb.TagNumber(11)
  EcosystemDiscoveryFlags ensureCodexEcosystem() => $_ensure(10);

  @$pb.TagNumber(12)
  $pb.PbList<$core.String> get customDiscoveryDirs => $_getList(11);

  @$pb.TagNumber(13)
  $1.MarketplaceLiveMetrics get liveMetrics => $_getN(12);
  @$pb.TagNumber(13)
  set liveMetrics($1.MarketplaceLiveMetrics value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasLiveMetrics() => $_has(12);
  @$pb.TagNumber(13)
  void clearLiveMetrics() => $_clearField(13);
  @$pb.TagNumber(13)
  $1.MarketplaceLiveMetrics ensureLiveMetrics() => $_ensure(12);
}

/// MarketplaceSettingsPatch partially updates Settings -> Marketplace configuration without zero-value overwrite (design/0087).
class MarketplaceSettingsPatch extends $pb.GeneratedMessage {
  factory MarketplaceSettingsPatch({
    $core.bool? pluginsEnabled,
    $core.bool? autoUseGlobal,
    $core.String? discoveryTrustMode,
    $core.bool? autoDiscoverWorkspace,
    $core.bool? builtinMarketEnabled,
    $core.bool? autoLocalMarkets,
    LocalMarketProvidersPatch? localMarketProviders,
    $core.bool? autoCheckUpdates,
    EcosystemDiscoveryFlagsPatch? agentsEcosystem,
    EcosystemDiscoveryFlagsPatch? claudeEcosystem,
    EcosystemDiscoveryFlagsPatch? codexEcosystem,
    CustomDiscoveryDirs? customDiscoveryDirs,
  }) {
    final result = MarketplaceSettingsPatch._();
    if (pluginsEnabled != null) result.pluginsEnabled = pluginsEnabled;
    if (autoUseGlobal != null) result.autoUseGlobal = autoUseGlobal;
    if (discoveryTrustMode != null)
      result.discoveryTrustMode = discoveryTrustMode;
    if (autoDiscoverWorkspace != null)
      result.autoDiscoverWorkspace = autoDiscoverWorkspace;
    if (builtinMarketEnabled != null)
      result.builtinMarketEnabled = builtinMarketEnabled;
    if (autoLocalMarkets != null) result.autoLocalMarkets = autoLocalMarkets;
    if (localMarketProviders != null)
      result.localMarketProviders = localMarketProviders;
    if (autoCheckUpdates != null) result.autoCheckUpdates = autoCheckUpdates;
    if (agentsEcosystem != null) result.agentsEcosystem = agentsEcosystem;
    if (claudeEcosystem != null) result.claudeEcosystem = claudeEcosystem;
    if (codexEcosystem != null) result.codexEcosystem = codexEcosystem;
    if (customDiscoveryDirs != null)
      result.customDiscoveryDirs = customDiscoveryDirs;
    return result;
  }

  MarketplaceSettingsPatch._();

  factory MarketplaceSettingsPatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketplaceSettingsPatch()..mergeFromBuffer(data, registry);
  factory MarketplaceSettingsPatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketplaceSettingsPatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketplaceSettingsPatch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: MarketplaceSettingsPatch.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'pluginsEnabled')
    ..aOB(2, _omitFieldNames ? '' : 'autoUseGlobal')
    ..aOS(3, _omitFieldNames ? '' : 'discoveryTrustMode')
    ..aOB(4, _omitFieldNames ? '' : 'autoDiscoverWorkspace')
    ..aOB(5, _omitFieldNames ? '' : 'builtinMarketEnabled')
    ..aOB(6, _omitFieldNames ? '' : 'autoLocalMarkets')
    ..aOM<LocalMarketProvidersPatch>(
        7, _omitFieldNames ? '' : 'localMarketProviders',
        subBuilder: LocalMarketProvidersPatch.$_createMessage)
    ..aOB(8, _omitFieldNames ? '' : 'autoCheckUpdates')
    ..aOM<EcosystemDiscoveryFlagsPatch>(
        9, _omitFieldNames ? '' : 'agentsEcosystem',
        subBuilder: EcosystemDiscoveryFlagsPatch.$_createMessage)
    ..aOM<EcosystemDiscoveryFlagsPatch>(
        10, _omitFieldNames ? '' : 'claudeEcosystem',
        subBuilder: EcosystemDiscoveryFlagsPatch.$_createMessage)
    ..aOM<EcosystemDiscoveryFlagsPatch>(
        11, _omitFieldNames ? '' : 'codexEcosystem',
        subBuilder: EcosystemDiscoveryFlagsPatch.$_createMessage)
    ..aOM<CustomDiscoveryDirs>(12, _omitFieldNames ? '' : 'customDiscoveryDirs',
        subBuilder: CustomDiscoveryDirs.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketplaceSettingsPatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketplaceSettingsPatch copyWith(
          void Function(MarketplaceSettingsPatch) updates) =>
      super.copyWith((message) => updates(message as MarketplaceSettingsPatch))
          as MarketplaceSettingsPatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarketplaceSettingsPatch() / MarketplaceSettingsPatch.new instead')
  static MarketplaceSettingsPatch create() => MarketplaceSettingsPatch._();
  static $pb.GeneratedMessage $_createMessage() => MarketplaceSettingsPatch._();
  @$core.override
  MarketplaceSettingsPatch createEmptyInstance() =>
      MarketplaceSettingsPatch._();
  @$core.pragma('dart2js:noInline')
  static MarketplaceSettingsPatch getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarketplaceSettingsPatch>(
          MarketplaceSettingsPatch.$_createMessage);
  static MarketplaceSettingsPatch? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get pluginsEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set pluginsEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginsEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginsEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get autoUseGlobal => $_getBF(1);
  @$pb.TagNumber(2)
  set autoUseGlobal($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAutoUseGlobal() => $_has(1);
  @$pb.TagNumber(2)
  void clearAutoUseGlobal() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get discoveryTrustMode => $_getSZ(2);
  @$pb.TagNumber(3)
  set discoveryTrustMode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDiscoveryTrustMode() => $_has(2);
  @$pb.TagNumber(3)
  void clearDiscoveryTrustMode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get autoDiscoverWorkspace => $_getBF(3);
  @$pb.TagNumber(4)
  set autoDiscoverWorkspace($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAutoDiscoverWorkspace() => $_has(3);
  @$pb.TagNumber(4)
  void clearAutoDiscoverWorkspace() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get builtinMarketEnabled => $_getBF(4);
  @$pb.TagNumber(5)
  set builtinMarketEnabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBuiltinMarketEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearBuiltinMarketEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get autoLocalMarkets => $_getBF(5);
  @$pb.TagNumber(6)
  set autoLocalMarkets($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAutoLocalMarkets() => $_has(5);
  @$pb.TagNumber(6)
  void clearAutoLocalMarkets() => $_clearField(6);

  @$pb.TagNumber(7)
  LocalMarketProvidersPatch get localMarketProviders => $_getN(6);
  @$pb.TagNumber(7)
  set localMarketProviders(LocalMarketProvidersPatch value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasLocalMarketProviders() => $_has(6);
  @$pb.TagNumber(7)
  void clearLocalMarketProviders() => $_clearField(7);
  @$pb.TagNumber(7)
  LocalMarketProvidersPatch ensureLocalMarketProviders() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.bool get autoCheckUpdates => $_getBF(7);
  @$pb.TagNumber(8)
  set autoCheckUpdates($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAutoCheckUpdates() => $_has(7);
  @$pb.TagNumber(8)
  void clearAutoCheckUpdates() => $_clearField(8);

  @$pb.TagNumber(9)
  EcosystemDiscoveryFlagsPatch get agentsEcosystem => $_getN(8);
  @$pb.TagNumber(9)
  set agentsEcosystem(EcosystemDiscoveryFlagsPatch value) =>
      $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasAgentsEcosystem() => $_has(8);
  @$pb.TagNumber(9)
  void clearAgentsEcosystem() => $_clearField(9);
  @$pb.TagNumber(9)
  EcosystemDiscoveryFlagsPatch ensureAgentsEcosystem() => $_ensure(8);

  @$pb.TagNumber(10)
  EcosystemDiscoveryFlagsPatch get claudeEcosystem => $_getN(9);
  @$pb.TagNumber(10)
  set claudeEcosystem(EcosystemDiscoveryFlagsPatch value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasClaudeEcosystem() => $_has(9);
  @$pb.TagNumber(10)
  void clearClaudeEcosystem() => $_clearField(10);
  @$pb.TagNumber(10)
  EcosystemDiscoveryFlagsPatch ensureClaudeEcosystem() => $_ensure(9);

  @$pb.TagNumber(11)
  EcosystemDiscoveryFlagsPatch get codexEcosystem => $_getN(10);
  @$pb.TagNumber(11)
  set codexEcosystem(EcosystemDiscoveryFlagsPatch value) =>
      $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasCodexEcosystem() => $_has(10);
  @$pb.TagNumber(11)
  void clearCodexEcosystem() => $_clearField(11);
  @$pb.TagNumber(11)
  EcosystemDiscoveryFlagsPatch ensureCodexEcosystem() => $_ensure(10);

  @$pb.TagNumber(12)
  CustomDiscoveryDirs get customDiscoveryDirs => $_getN(11);
  @$pb.TagNumber(12)
  set customDiscoveryDirs(CustomDiscoveryDirs value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasCustomDiscoveryDirs() => $_has(11);
  @$pb.TagNumber(12)
  void clearCustomDiscoveryDirs() => $_clearField(12);
  @$pb.TagNumber(12)
  CustomDiscoveryDirs ensureCustomDiscoveryDirs() => $_ensure(11);
}

class GetConfigSummaryRequest extends $pb.GeneratedMessage {
  factory GetConfigSummaryRequest() => GetConfigSummaryRequest._();

  GetConfigSummaryRequest._();

  factory GetConfigSummaryRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetConfigSummaryRequest()..mergeFromBuffer(data, registry);
  factory GetConfigSummaryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetConfigSummaryRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetConfigSummaryRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetConfigSummaryRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConfigSummaryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConfigSummaryRequest copyWith(
          void Function(GetConfigSummaryRequest) updates) =>
      super.copyWith((message) => updates(message as GetConfigSummaryRequest))
          as GetConfigSummaryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetConfigSummaryRequest() / GetConfigSummaryRequest.new instead')
  static GetConfigSummaryRequest create() => GetConfigSummaryRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetConfigSummaryRequest._();
  @$core.override
  GetConfigSummaryRequest createEmptyInstance() => GetConfigSummaryRequest._();
  @$core.pragma('dart2js:noInline')
  static GetConfigSummaryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetConfigSummaryRequest>(
          GetConfigSummaryRequest.$_createMessage);
  static GetConfigSummaryRequest? _defaultInstance;
}

/// GetConfigSummaryResponse strictly redacts all credentials and secrets.
class GetConfigSummaryResponse extends $pb.GeneratedMessage {
  factory GetConfigSummaryResponse({
    $core.String? defaultProvider,
    $core.String? defaultModel,
    $core.String? defaultThinkingLevel,
    $core.String? directListenAddr,
    $core.bool? directEnabled,
    $core.String? directCertSha256,
    $core.bool? directAuthConfigured,
    $core.String? hubEndpoint,
    $core.bool? hubAuthConfigured,
    $core.String? socketPath,
    $core.Iterable<ModelProviderSummary>? providers,
    $core.Iterable<HarnessConfigSummary>? harnesses,
    $1.InstructionSnapshotMeta? globalInstruction,
    BambooCapabilitiesConfig? bambooCapabilities,
    $core.String? updateChannel,
    $core.bool? allowRemoteUpdate,
    $core.int? maxRollbackCheckpoints,
    $core.bool? allowBrowserInternalCookies,
    $core.Iterable<CustomAcpProviderSummary>? customAcpProviders,
    $core.bool? bambooAssistanceSupported,
    $core.int? autoArchiveIdleDays,
    $core.int? archivedWorktreeMaxCount,
    $core.int? archivedWorktreeTtlDays,
    $core.bool? archiveSupported,
    $core.bool? mergeSteering,
    $core.bool? mergeFollowUp,
    $core.bool? browserUseEnabled,
    $core.bool? enableFullCdpAccess,
    BrowserAllowedDomains? browserUseAllowedDomains,
    $core.bool? computerUseEnabled,
    $core.bool? computerUseImagesEnabled,
    ComputerAllowedApps? computerUseAllowedApps,
    $core.Iterable<$core.String>? supportedPlatformCapabilities,
    $core.bool? automationEnabled,
    $core.bool? automationWebhookEnabled,
    $core.String? automationWebhookListenAddr,
    $core.int? automationMaxConcurrentRuns,
    $core.String? locale,
    $core.int? archiveSnapshotRetentionDays,
    $core.bool? archivePreviewSupported,
    $core.bool? directAutoEnabled,
    $core.bool? directAllowPublicWan,
    $core.bool? directAdvertiseEndpointsToHub,
    $core.bool? directLanBeaconEnabled,
    $core.Iterable<$core.String>? directAdvertiseAddrs,
    $core.String? directEffectiveListenAddr,
    MarketplaceSettingsSummary? marketplace,
    NetworkProxySettingsSummary? networkProxy,
  }) {
    final result = GetConfigSummaryResponse._();
    if (defaultProvider != null) result.defaultProvider = defaultProvider;
    if (defaultModel != null) result.defaultModel = defaultModel;
    if (defaultThinkingLevel != null)
      result.defaultThinkingLevel = defaultThinkingLevel;
    if (directListenAddr != null) result.directListenAddr = directListenAddr;
    if (directEnabled != null) result.directEnabled = directEnabled;
    if (directCertSha256 != null) result.directCertSha256 = directCertSha256;
    if (directAuthConfigured != null)
      result.directAuthConfigured = directAuthConfigured;
    if (hubEndpoint != null) result.hubEndpoint = hubEndpoint;
    if (hubAuthConfigured != null) result.hubAuthConfigured = hubAuthConfigured;
    if (socketPath != null) result.socketPath = socketPath;
    if (providers != null) result.providers.addAll(providers);
    if (harnesses != null) result.harnesses.addAll(harnesses);
    if (globalInstruction != null) result.globalInstruction = globalInstruction;
    if (bambooCapabilities != null)
      result.bambooCapabilities = bambooCapabilities;
    if (updateChannel != null) result.updateChannel = updateChannel;
    if (allowRemoteUpdate != null) result.allowRemoteUpdate = allowRemoteUpdate;
    if (maxRollbackCheckpoints != null)
      result.maxRollbackCheckpoints = maxRollbackCheckpoints;
    if (allowBrowserInternalCookies != null)
      result.allowBrowserInternalCookies = allowBrowserInternalCookies;
    if (customAcpProviders != null)
      result.customAcpProviders.addAll(customAcpProviders);
    if (bambooAssistanceSupported != null)
      result.bambooAssistanceSupported = bambooAssistanceSupported;
    if (autoArchiveIdleDays != null)
      result.autoArchiveIdleDays = autoArchiveIdleDays;
    if (archivedWorktreeMaxCount != null)
      result.archivedWorktreeMaxCount = archivedWorktreeMaxCount;
    if (archivedWorktreeTtlDays != null)
      result.archivedWorktreeTtlDays = archivedWorktreeTtlDays;
    if (archiveSupported != null) result.archiveSupported = archiveSupported;
    if (mergeSteering != null) result.mergeSteering = mergeSteering;
    if (mergeFollowUp != null) result.mergeFollowUp = mergeFollowUp;
    if (browserUseEnabled != null) result.browserUseEnabled = browserUseEnabled;
    if (enableFullCdpAccess != null)
      result.enableFullCdpAccess = enableFullCdpAccess;
    if (browserUseAllowedDomains != null)
      result.browserUseAllowedDomains = browserUseAllowedDomains;
    if (computerUseEnabled != null)
      result.computerUseEnabled = computerUseEnabled;
    if (computerUseImagesEnabled != null)
      result.computerUseImagesEnabled = computerUseImagesEnabled;
    if (computerUseAllowedApps != null)
      result.computerUseAllowedApps = computerUseAllowedApps;
    if (supportedPlatformCapabilities != null)
      result.supportedPlatformCapabilities
          .addAll(supportedPlatformCapabilities);
    if (automationEnabled != null) result.automationEnabled = automationEnabled;
    if (automationWebhookEnabled != null)
      result.automationWebhookEnabled = automationWebhookEnabled;
    if (automationWebhookListenAddr != null)
      result.automationWebhookListenAddr = automationWebhookListenAddr;
    if (automationMaxConcurrentRuns != null)
      result.automationMaxConcurrentRuns = automationMaxConcurrentRuns;
    if (locale != null) result.locale = locale;
    if (archiveSnapshotRetentionDays != null)
      result.archiveSnapshotRetentionDays = archiveSnapshotRetentionDays;
    if (archivePreviewSupported != null)
      result.archivePreviewSupported = archivePreviewSupported;
    if (directAutoEnabled != null) result.directAutoEnabled = directAutoEnabled;
    if (directAllowPublicWan != null)
      result.directAllowPublicWan = directAllowPublicWan;
    if (directAdvertiseEndpointsToHub != null)
      result.directAdvertiseEndpointsToHub = directAdvertiseEndpointsToHub;
    if (directLanBeaconEnabled != null)
      result.directLanBeaconEnabled = directLanBeaconEnabled;
    if (directAdvertiseAddrs != null)
      result.directAdvertiseAddrs.addAll(directAdvertiseAddrs);
    if (directEffectiveListenAddr != null)
      result.directEffectiveListenAddr = directEffectiveListenAddr;
    if (marketplace != null) result.marketplace = marketplace;
    if (networkProxy != null) result.networkProxy = networkProxy;
    return result;
  }

  GetConfigSummaryResponse._();

  factory GetConfigSummaryResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetConfigSummaryResponse()..mergeFromBuffer(data, registry);
  factory GetConfigSummaryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetConfigSummaryResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetConfigSummaryResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetConfigSummaryResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'defaultProvider')
    ..aOS(2, _omitFieldNames ? '' : 'defaultModel')
    ..aOS(3, _omitFieldNames ? '' : 'defaultThinkingLevel')
    ..aOS(4, _omitFieldNames ? '' : 'directListenAddr')
    ..aOB(5, _omitFieldNames ? '' : 'directEnabled')
    ..aOS(6, _omitFieldNames ? '' : 'directCertSha256')
    ..aOB(7, _omitFieldNames ? '' : 'directAuthConfigured')
    ..aOS(8, _omitFieldNames ? '' : 'hubEndpoint')
    ..aOB(9, _omitFieldNames ? '' : 'hubAuthConfigured')
    ..aOS(10, _omitFieldNames ? '' : 'socketPath')
    ..pPM<ModelProviderSummary>(11, _omitFieldNames ? '' : 'providers',
        subBuilder: ModelProviderSummary.$_createMessage)
    ..pPM<HarnessConfigSummary>(12, _omitFieldNames ? '' : 'harnesses',
        subBuilder: HarnessConfigSummary.$_createMessage)
    ..aOM<$1.InstructionSnapshotMeta>(
        13, _omitFieldNames ? '' : 'globalInstruction',
        subBuilder: $1.InstructionSnapshotMeta.$_createMessage)
    ..aOM<BambooCapabilitiesConfig>(
        14, _omitFieldNames ? '' : 'bambooCapabilities',
        subBuilder: BambooCapabilitiesConfig.$_createMessage)
    ..aOS(15, _omitFieldNames ? '' : 'updateChannel')
    ..aOB(16, _omitFieldNames ? '' : 'allowRemoteUpdate')
    ..aI(17, _omitFieldNames ? '' : 'maxRollbackCheckpoints',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(18, _omitFieldNames ? '' : 'allowBrowserInternalCookies')
    ..pPM<CustomAcpProviderSummary>(
        19, _omitFieldNames ? '' : 'customAcpProviders',
        subBuilder: CustomAcpProviderSummary.$_createMessage)
    ..aOB(20, _omitFieldNames ? '' : 'bambooAssistanceSupported')
    ..aI(21, _omitFieldNames ? '' : 'autoArchiveIdleDays',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(22, _omitFieldNames ? '' : 'archivedWorktreeMaxCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(23, _omitFieldNames ? '' : 'archivedWorktreeTtlDays',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(24, _omitFieldNames ? '' : 'archiveSupported')
    ..aOB(25, _omitFieldNames ? '' : 'mergeSteering')
    ..aOB(26, _omitFieldNames ? '' : 'mergeFollowUp')
    ..aOB(27, _omitFieldNames ? '' : 'browserUseEnabled')
    ..aOB(28, _omitFieldNames ? '' : 'enableFullCdpAccess')
    ..aOM<BrowserAllowedDomains>(
        29, _omitFieldNames ? '' : 'browserUseAllowedDomains',
        subBuilder: BrowserAllowedDomains.$_createMessage)
    ..aOB(30, _omitFieldNames ? '' : 'computerUseEnabled')
    ..aOB(31, _omitFieldNames ? '' : 'computerUseImagesEnabled')
    ..aOM<ComputerAllowedApps>(
        32, _omitFieldNames ? '' : 'computerUseAllowedApps',
        subBuilder: ComputerAllowedApps.$_createMessage)
    ..pPS(33, _omitFieldNames ? '' : 'supportedPlatformCapabilities')
    ..aOB(34, _omitFieldNames ? '' : 'automationEnabled')
    ..aOB(35, _omitFieldNames ? '' : 'automationWebhookEnabled')
    ..aOS(36, _omitFieldNames ? '' : 'automationWebhookListenAddr')
    ..aI(37, _omitFieldNames ? '' : 'automationMaxConcurrentRuns',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(38, _omitFieldNames ? '' : 'locale')
    ..aI(39, _omitFieldNames ? '' : 'archiveSnapshotRetentionDays',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(40, _omitFieldNames ? '' : 'archivePreviewSupported')
    ..aOB(41, _omitFieldNames ? '' : 'directAutoEnabled')
    ..aOB(42, _omitFieldNames ? '' : 'directAllowPublicWan')
    ..aOB(43, _omitFieldNames ? '' : 'directAdvertiseEndpointsToHub')
    ..aOB(44, _omitFieldNames ? '' : 'directLanBeaconEnabled')
    ..pPS(45, _omitFieldNames ? '' : 'directAdvertiseAddrs')
    ..aOS(46, _omitFieldNames ? '' : 'directEffectiveListenAddr')
    ..aOM<MarketplaceSettingsSummary>(47, _omitFieldNames ? '' : 'marketplace',
        subBuilder: MarketplaceSettingsSummary.$_createMessage)
    ..aOM<NetworkProxySettingsSummary>(
        48, _omitFieldNames ? '' : 'networkProxy',
        subBuilder: NetworkProxySettingsSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConfigSummaryResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConfigSummaryResponse copyWith(
          void Function(GetConfigSummaryResponse) updates) =>
      super.copyWith((message) => updates(message as GetConfigSummaryResponse))
          as GetConfigSummaryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetConfigSummaryResponse() / GetConfigSummaryResponse.new instead')
  static GetConfigSummaryResponse create() => GetConfigSummaryResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetConfigSummaryResponse._();
  @$core.override
  GetConfigSummaryResponse createEmptyInstance() =>
      GetConfigSummaryResponse._();
  @$core.pragma('dart2js:noInline')
  static GetConfigSummaryResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetConfigSummaryResponse>(
          GetConfigSummaryResponse.$_createMessage);
  static GetConfigSummaryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get defaultProvider => $_getSZ(0);
  @$pb.TagNumber(1)
  set defaultProvider($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDefaultProvider() => $_has(0);
  @$pb.TagNumber(1)
  void clearDefaultProvider() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get defaultModel => $_getSZ(1);
  @$pb.TagNumber(2)
  set defaultModel($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDefaultModel() => $_has(1);
  @$pb.TagNumber(2)
  void clearDefaultModel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get defaultThinkingLevel => $_getSZ(2);
  @$pb.TagNumber(3)
  set defaultThinkingLevel($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDefaultThinkingLevel() => $_has(2);
  @$pb.TagNumber(3)
  void clearDefaultThinkingLevel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get directListenAddr => $_getSZ(3);
  @$pb.TagNumber(4)
  set directListenAddr($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDirectListenAddr() => $_has(3);
  @$pb.TagNumber(4)
  void clearDirectListenAddr() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get directEnabled => $_getBF(4);
  @$pb.TagNumber(5)
  set directEnabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDirectEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearDirectEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get directCertSha256 => $_getSZ(5);
  @$pb.TagNumber(6)
  set directCertSha256($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDirectCertSha256() => $_has(5);
  @$pb.TagNumber(6)
  void clearDirectCertSha256() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get directAuthConfigured => $_getBF(6);
  @$pb.TagNumber(7)
  set directAuthConfigured($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDirectAuthConfigured() => $_has(6);
  @$pb.TagNumber(7)
  void clearDirectAuthConfigured() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get hubEndpoint => $_getSZ(7);
  @$pb.TagNumber(8)
  set hubEndpoint($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHubEndpoint() => $_has(7);
  @$pb.TagNumber(8)
  void clearHubEndpoint() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get hubAuthConfigured => $_getBF(8);
  @$pb.TagNumber(9)
  set hubAuthConfigured($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasHubAuthConfigured() => $_has(8);
  @$pb.TagNumber(9)
  void clearHubAuthConfigured() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get socketPath => $_getSZ(9);
  @$pb.TagNumber(10)
  set socketPath($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSocketPath() => $_has(9);
  @$pb.TagNumber(10)
  void clearSocketPath() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<ModelProviderSummary> get providers => $_getList(10);

  @$pb.TagNumber(12)
  $pb.PbList<HarnessConfigSummary> get harnesses => $_getList(11);

  @$pb.TagNumber(13)
  $1.InstructionSnapshotMeta get globalInstruction => $_getN(12);
  @$pb.TagNumber(13)
  set globalInstruction($1.InstructionSnapshotMeta value) =>
      $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasGlobalInstruction() => $_has(12);
  @$pb.TagNumber(13)
  void clearGlobalInstruction() => $_clearField(13);
  @$pb.TagNumber(13)
  $1.InstructionSnapshotMeta ensureGlobalInstruction() => $_ensure(12);

  @$pb.TagNumber(14)
  BambooCapabilitiesConfig get bambooCapabilities => $_getN(13);
  @$pb.TagNumber(14)
  set bambooCapabilities(BambooCapabilitiesConfig value) =>
      $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasBambooCapabilities() => $_has(13);
  @$pb.TagNumber(14)
  void clearBambooCapabilities() => $_clearField(14);
  @$pb.TagNumber(14)
  BambooCapabilitiesConfig ensureBambooCapabilities() => $_ensure(13);

  @$pb.TagNumber(15)
  $core.String get updateChannel => $_getSZ(14);
  @$pb.TagNumber(15)
  set updateChannel($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasUpdateChannel() => $_has(14);
  @$pb.TagNumber(15)
  void clearUpdateChannel() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get allowRemoteUpdate => $_getBF(15);
  @$pb.TagNumber(16)
  set allowRemoteUpdate($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasAllowRemoteUpdate() => $_has(15);
  @$pb.TagNumber(16)
  void clearAllowRemoteUpdate() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.int get maxRollbackCheckpoints => $_getIZ(16);
  @$pb.TagNumber(17)
  set maxRollbackCheckpoints($core.int value) => $_setUnsignedInt32(16, value);
  @$pb.TagNumber(17)
  $core.bool hasMaxRollbackCheckpoints() => $_has(16);
  @$pb.TagNumber(17)
  void clearMaxRollbackCheckpoints() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.bool get allowBrowserInternalCookies => $_getBF(17);
  @$pb.TagNumber(18)
  set allowBrowserInternalCookies($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(18)
  $core.bool hasAllowBrowserInternalCookies() => $_has(17);
  @$pb.TagNumber(18)
  void clearAllowBrowserInternalCookies() => $_clearField(18);

  @$pb.TagNumber(19)
  $pb.PbList<CustomAcpProviderSummary> get customAcpProviders => $_getList(18);

  /// Server capability only; individual features still require explicit opt-in.
  @$pb.TagNumber(20)
  $core.bool get bambooAssistanceSupported => $_getBF(19);
  @$pb.TagNumber(20)
  set bambooAssistanceSupported($core.bool value) => $_setBool(19, value);
  @$pb.TagNumber(20)
  $core.bool hasBambooAssistanceSupported() => $_has(19);
  @$pb.TagNumber(20)
  void clearBambooAssistanceSupported() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.int get autoArchiveIdleDays => $_getIZ(20);
  @$pb.TagNumber(21)
  set autoArchiveIdleDays($core.int value) => $_setUnsignedInt32(20, value);
  @$pb.TagNumber(21)
  $core.bool hasAutoArchiveIdleDays() => $_has(20);
  @$pb.TagNumber(21)
  void clearAutoArchiveIdleDays() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.int get archivedWorktreeMaxCount => $_getIZ(21);
  @$pb.TagNumber(22)
  set archivedWorktreeMaxCount($core.int value) =>
      $_setUnsignedInt32(21, value);
  @$pb.TagNumber(22)
  $core.bool hasArchivedWorktreeMaxCount() => $_has(21);
  @$pb.TagNumber(22)
  void clearArchivedWorktreeMaxCount() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.int get archivedWorktreeTtlDays => $_getIZ(22);
  @$pb.TagNumber(23)
  set archivedWorktreeTtlDays($core.int value) => $_setUnsignedInt32(22, value);
  @$pb.TagNumber(23)
  $core.bool hasArchivedWorktreeTtlDays() => $_has(22);
  @$pb.TagNumber(23)
  void clearArchivedWorktreeTtlDays() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.bool get archiveSupported => $_getBF(23);
  @$pb.TagNumber(24)
  set archiveSupported($core.bool value) => $_setBool(23, value);
  @$pb.TagNumber(24)
  $core.bool hasArchiveSupported() => $_has(23);
  @$pb.TagNumber(24)
  void clearArchiveSupported() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.bool get mergeSteering => $_getBF(24);
  @$pb.TagNumber(25)
  set mergeSteering($core.bool value) => $_setBool(24, value);
  @$pb.TagNumber(25)
  $core.bool hasMergeSteering() => $_has(24);
  @$pb.TagNumber(25)
  void clearMergeSteering() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.bool get mergeFollowUp => $_getBF(25);
  @$pb.TagNumber(26)
  set mergeFollowUp($core.bool value) => $_setBool(25, value);
  @$pb.TagNumber(26)
  $core.bool hasMergeFollowUp() => $_has(25);
  @$pb.TagNumber(26)
  void clearMergeFollowUp() => $_clearField(26);

  @$pb.TagNumber(27)
  $core.bool get browserUseEnabled => $_getBF(26);
  @$pb.TagNumber(27)
  set browserUseEnabled($core.bool value) => $_setBool(26, value);
  @$pb.TagNumber(27)
  $core.bool hasBrowserUseEnabled() => $_has(26);
  @$pb.TagNumber(27)
  void clearBrowserUseEnabled() => $_clearField(27);

  @$pb.TagNumber(28)
  $core.bool get enableFullCdpAccess => $_getBF(27);
  @$pb.TagNumber(28)
  set enableFullCdpAccess($core.bool value) => $_setBool(27, value);
  @$pb.TagNumber(28)
  $core.bool hasEnableFullCdpAccess() => $_has(27);
  @$pb.TagNumber(28)
  void clearEnableFullCdpAccess() => $_clearField(28);

  @$pb.TagNumber(29)
  BrowserAllowedDomains get browserUseAllowedDomains => $_getN(28);
  @$pb.TagNumber(29)
  set browserUseAllowedDomains(BrowserAllowedDomains value) =>
      $_setField(29, value);
  @$pb.TagNumber(29)
  $core.bool hasBrowserUseAllowedDomains() => $_has(28);
  @$pb.TagNumber(29)
  void clearBrowserUseAllowedDomains() => $_clearField(29);
  @$pb.TagNumber(29)
  BrowserAllowedDomains ensureBrowserUseAllowedDomains() => $_ensure(28);

  @$pb.TagNumber(30)
  $core.bool get computerUseEnabled => $_getBF(29);
  @$pb.TagNumber(30)
  set computerUseEnabled($core.bool value) => $_setBool(29, value);
  @$pb.TagNumber(30)
  $core.bool hasComputerUseEnabled() => $_has(29);
  @$pb.TagNumber(30)
  void clearComputerUseEnabled() => $_clearField(30);

  @$pb.TagNumber(31)
  $core.bool get computerUseImagesEnabled => $_getBF(30);
  @$pb.TagNumber(31)
  set computerUseImagesEnabled($core.bool value) => $_setBool(30, value);
  @$pb.TagNumber(31)
  $core.bool hasComputerUseImagesEnabled() => $_has(30);
  @$pb.TagNumber(31)
  void clearComputerUseImagesEnabled() => $_clearField(31);

  @$pb.TagNumber(32)
  ComputerAllowedApps get computerUseAllowedApps => $_getN(31);
  @$pb.TagNumber(32)
  set computerUseAllowedApps(ComputerAllowedApps value) =>
      $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasComputerUseAllowedApps() => $_has(31);
  @$pb.TagNumber(32)
  void clearComputerUseAllowedApps() => $_clearField(32);
  @$pb.TagNumber(32)
  ComputerAllowedApps ensureComputerUseAllowedApps() => $_ensure(31);

  /// Supported platform built-in capability feature keys wired on this daemon.
  @$pb.TagNumber(33)
  $pb.PbList<$core.String> get supportedPlatformCapabilities => $_getList(32);

  @$pb.TagNumber(34)
  $core.bool get automationEnabled => $_getBF(33);
  @$pb.TagNumber(34)
  set automationEnabled($core.bool value) => $_setBool(33, value);
  @$pb.TagNumber(34)
  $core.bool hasAutomationEnabled() => $_has(33);
  @$pb.TagNumber(34)
  void clearAutomationEnabled() => $_clearField(34);

  @$pb.TagNumber(35)
  $core.bool get automationWebhookEnabled => $_getBF(34);
  @$pb.TagNumber(35)
  set automationWebhookEnabled($core.bool value) => $_setBool(34, value);
  @$pb.TagNumber(35)
  $core.bool hasAutomationWebhookEnabled() => $_has(34);
  @$pb.TagNumber(35)
  void clearAutomationWebhookEnabled() => $_clearField(35);

  @$pb.TagNumber(36)
  $core.String get automationWebhookListenAddr => $_getSZ(35);
  @$pb.TagNumber(36)
  set automationWebhookListenAddr($core.String value) => $_setString(35, value);
  @$pb.TagNumber(36)
  $core.bool hasAutomationWebhookListenAddr() => $_has(35);
  @$pb.TagNumber(36)
  void clearAutomationWebhookListenAddr() => $_clearField(36);

  @$pb.TagNumber(37)
  $core.int get automationMaxConcurrentRuns => $_getIZ(36);
  @$pb.TagNumber(37)
  set automationMaxConcurrentRuns($core.int value) =>
      $_setUnsignedInt32(36, value);
  @$pb.TagNumber(37)
  $core.bool hasAutomationMaxConcurrentRuns() => $_has(36);
  @$pb.TagNumber(37)
  void clearAutomationMaxConcurrentRuns() => $_clearField(37);

  @$pb.TagNumber(38)
  $core.String get locale => $_getSZ(37);
  @$pb.TagNumber(38)
  set locale($core.String value) => $_setString(37, value);
  @$pb.TagNumber(38)
  $core.bool hasLocale() => $_has(37);
  @$pb.TagNumber(38)
  void clearLocale() => $_clearField(38);

  @$pb.TagNumber(39)
  $core.int get archiveSnapshotRetentionDays => $_getIZ(38);
  @$pb.TagNumber(39)
  set archiveSnapshotRetentionDays($core.int value) =>
      $_setUnsignedInt32(38, value);
  @$pb.TagNumber(39)
  $core.bool hasArchiveSnapshotRetentionDays() => $_has(38);
  @$pb.TagNumber(39)
  void clearArchiveSnapshotRetentionDays() => $_clearField(39);

  @$pb.TagNumber(40)
  $core.bool get archivePreviewSupported => $_getBF(39);
  @$pb.TagNumber(40)
  set archivePreviewSupported($core.bool value) => $_setBool(39, value);
  @$pb.TagNumber(40)
  $core.bool hasArchivePreviewSupported() => $_has(39);
  @$pb.TagNumber(40)
  void clearArchivePreviewSupported() => $_clearField(40);

  @$pb.TagNumber(41)
  $core.bool get directAutoEnabled => $_getBF(40);
  @$pb.TagNumber(41)
  set directAutoEnabled($core.bool value) => $_setBool(40, value);
  @$pb.TagNumber(41)
  $core.bool hasDirectAutoEnabled() => $_has(40);
  @$pb.TagNumber(41)
  void clearDirectAutoEnabled() => $_clearField(41);

  @$pb.TagNumber(42)
  $core.bool get directAllowPublicWan => $_getBF(41);
  @$pb.TagNumber(42)
  set directAllowPublicWan($core.bool value) => $_setBool(41, value);
  @$pb.TagNumber(42)
  $core.bool hasDirectAllowPublicWan() => $_has(41);
  @$pb.TagNumber(42)
  void clearDirectAllowPublicWan() => $_clearField(42);

  @$pb.TagNumber(43)
  $core.bool get directAdvertiseEndpointsToHub => $_getBF(42);
  @$pb.TagNumber(43)
  set directAdvertiseEndpointsToHub($core.bool value) => $_setBool(42, value);
  @$pb.TagNumber(43)
  $core.bool hasDirectAdvertiseEndpointsToHub() => $_has(42);
  @$pb.TagNumber(43)
  void clearDirectAdvertiseEndpointsToHub() => $_clearField(43);

  @$pb.TagNumber(44)
  $core.bool get directLanBeaconEnabled => $_getBF(43);
  @$pb.TagNumber(44)
  set directLanBeaconEnabled($core.bool value) => $_setBool(43, value);
  @$pb.TagNumber(44)
  $core.bool hasDirectLanBeaconEnabled() => $_has(43);
  @$pb.TagNumber(44)
  void clearDirectLanBeaconEnabled() => $_clearField(44);

  @$pb.TagNumber(45)
  $pb.PbList<$core.String> get directAdvertiseAddrs => $_getList(44);

  @$pb.TagNumber(46)
  $core.String get directEffectiveListenAddr => $_getSZ(45);
  @$pb.TagNumber(46)
  set directEffectiveListenAddr($core.String value) => $_setString(45, value);
  @$pb.TagNumber(46)
  $core.bool hasDirectEffectiveListenAddr() => $_has(45);
  @$pb.TagNumber(46)
  void clearDirectEffectiveListenAddr() => $_clearField(46);

  @$pb.TagNumber(47)
  MarketplaceSettingsSummary get marketplace => $_getN(46);
  @$pb.TagNumber(47)
  set marketplace(MarketplaceSettingsSummary value) => $_setField(47, value);
  @$pb.TagNumber(47)
  $core.bool hasMarketplace() => $_has(46);
  @$pb.TagNumber(47)
  void clearMarketplace() => $_clearField(47);
  @$pb.TagNumber(47)
  MarketplaceSettingsSummary ensureMarketplace() => $_ensure(46);

  @$pb.TagNumber(48)
  NetworkProxySettingsSummary get networkProxy => $_getN(47);
  @$pb.TagNumber(48)
  set networkProxy(NetworkProxySettingsSummary value) => $_setField(48, value);
  @$pb.TagNumber(48)
  $core.bool hasNetworkProxy() => $_has(47);
  @$pb.TagNumber(48)
  void clearNetworkProxy() => $_clearField(48);
  @$pb.TagNumber(48)
  NetworkProxySettingsSummary ensureNetworkProxy() => $_ensure(47);
}

class UpdateSettingsRequest extends $pb.GeneratedMessage {
  factory UpdateSettingsRequest({
    $core.String? defaultProvider,
    $core.String? defaultModel,
    $core.String? defaultThinkingLevel,
    $core.String? directListenAddr,
    $core.bool? directEnabled,
    $core.String? hubEndpoint,
    $core.String? socketPath,
    BambooCapabilitiesConfig? bambooCapabilities,
    $core.String? updateChannel,
    $core.int? maxRollbackCheckpoints,
    $core.bool? allowBrowserInternalCookies,
    $core.int? autoArchiveIdleDays,
    $core.int? archivedWorktreeMaxCount,
    $core.int? archivedWorktreeTtlDays,
    $core.bool? mergeSteering,
    $core.bool? mergeFollowUp,
    $core.bool? browserUseEnabled,
    $core.bool? enableFullCdpAccess,
    BrowserAllowedDomains? browserUseAllowedDomains,
    $core.bool? computerUseEnabled,
    $core.bool? computerUseImagesEnabled,
    ComputerAllowedApps? computerUseAllowedApps,
    $core.bool? automationEnabled,
    $core.bool? automationWebhookEnabled,
    $core.String? automationWebhookListenAddr,
    $core.int? automationMaxConcurrentRuns,
    $core.String? locale,
    $core.int? archiveSnapshotRetentionDays,
    $core.bool? directAutoEnabled,
    $core.bool? directAllowPublicWan,
    $core.bool? directAdvertiseEndpointsToHub,
    $core.bool? directLanBeaconEnabled,
    DirectAdvertiseAddrs? directAdvertiseAddrs,
    MarketplaceSettingsPatch? marketplace,
    NetworkProxySettingsPatch? networkProxy,
  }) {
    final result = UpdateSettingsRequest._();
    if (defaultProvider != null) result.defaultProvider = defaultProvider;
    if (defaultModel != null) result.defaultModel = defaultModel;
    if (defaultThinkingLevel != null)
      result.defaultThinkingLevel = defaultThinkingLevel;
    if (directListenAddr != null) result.directListenAddr = directListenAddr;
    if (directEnabled != null) result.directEnabled = directEnabled;
    if (hubEndpoint != null) result.hubEndpoint = hubEndpoint;
    if (socketPath != null) result.socketPath = socketPath;
    if (bambooCapabilities != null)
      result.bambooCapabilities = bambooCapabilities;
    if (updateChannel != null) result.updateChannel = updateChannel;
    if (maxRollbackCheckpoints != null)
      result.maxRollbackCheckpoints = maxRollbackCheckpoints;
    if (allowBrowserInternalCookies != null)
      result.allowBrowserInternalCookies = allowBrowserInternalCookies;
    if (autoArchiveIdleDays != null)
      result.autoArchiveIdleDays = autoArchiveIdleDays;
    if (archivedWorktreeMaxCount != null)
      result.archivedWorktreeMaxCount = archivedWorktreeMaxCount;
    if (archivedWorktreeTtlDays != null)
      result.archivedWorktreeTtlDays = archivedWorktreeTtlDays;
    if (mergeSteering != null) result.mergeSteering = mergeSteering;
    if (mergeFollowUp != null) result.mergeFollowUp = mergeFollowUp;
    if (browserUseEnabled != null) result.browserUseEnabled = browserUseEnabled;
    if (enableFullCdpAccess != null)
      result.enableFullCdpAccess = enableFullCdpAccess;
    if (browserUseAllowedDomains != null)
      result.browserUseAllowedDomains = browserUseAllowedDomains;
    if (computerUseEnabled != null)
      result.computerUseEnabled = computerUseEnabled;
    if (computerUseImagesEnabled != null)
      result.computerUseImagesEnabled = computerUseImagesEnabled;
    if (computerUseAllowedApps != null)
      result.computerUseAllowedApps = computerUseAllowedApps;
    if (automationEnabled != null) result.automationEnabled = automationEnabled;
    if (automationWebhookEnabled != null)
      result.automationWebhookEnabled = automationWebhookEnabled;
    if (automationWebhookListenAddr != null)
      result.automationWebhookListenAddr = automationWebhookListenAddr;
    if (automationMaxConcurrentRuns != null)
      result.automationMaxConcurrentRuns = automationMaxConcurrentRuns;
    if (locale != null) result.locale = locale;
    if (archiveSnapshotRetentionDays != null)
      result.archiveSnapshotRetentionDays = archiveSnapshotRetentionDays;
    if (directAutoEnabled != null) result.directAutoEnabled = directAutoEnabled;
    if (directAllowPublicWan != null)
      result.directAllowPublicWan = directAllowPublicWan;
    if (directAdvertiseEndpointsToHub != null)
      result.directAdvertiseEndpointsToHub = directAdvertiseEndpointsToHub;
    if (directLanBeaconEnabled != null)
      result.directLanBeaconEnabled = directLanBeaconEnabled;
    if (directAdvertiseAddrs != null)
      result.directAdvertiseAddrs = directAdvertiseAddrs;
    if (marketplace != null) result.marketplace = marketplace;
    if (networkProxy != null) result.networkProxy = networkProxy;
    return result;
  }

  UpdateSettingsRequest._();

  factory UpdateSettingsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSettingsRequest()..mergeFromBuffer(data, registry);
  factory UpdateSettingsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSettingsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateSettingsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateSettingsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'defaultProvider')
    ..aOS(2, _omitFieldNames ? '' : 'defaultModel')
    ..aOS(3, _omitFieldNames ? '' : 'defaultThinkingLevel')
    ..aOS(4, _omitFieldNames ? '' : 'directListenAddr')
    ..aOB(5, _omitFieldNames ? '' : 'directEnabled')
    ..aOS(6, _omitFieldNames ? '' : 'hubEndpoint')
    ..aOS(7, _omitFieldNames ? '' : 'socketPath')
    ..aOM<BambooCapabilitiesConfig>(
        8, _omitFieldNames ? '' : 'bambooCapabilities',
        subBuilder: BambooCapabilitiesConfig.$_createMessage)
    ..aOS(9, _omitFieldNames ? '' : 'updateChannel')
    ..aI(10, _omitFieldNames ? '' : 'maxRollbackCheckpoints',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(11, _omitFieldNames ? '' : 'allowBrowserInternalCookies')
    ..aI(12, _omitFieldNames ? '' : 'autoArchiveIdleDays',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(13, _omitFieldNames ? '' : 'archivedWorktreeMaxCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(14, _omitFieldNames ? '' : 'archivedWorktreeTtlDays',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(15, _omitFieldNames ? '' : 'mergeSteering')
    ..aOB(16, _omitFieldNames ? '' : 'mergeFollowUp')
    ..aOB(17, _omitFieldNames ? '' : 'browserUseEnabled')
    ..aOB(18, _omitFieldNames ? '' : 'enableFullCdpAccess')
    ..aOM<BrowserAllowedDomains>(
        19, _omitFieldNames ? '' : 'browserUseAllowedDomains',
        subBuilder: BrowserAllowedDomains.$_createMessage)
    ..aOB(20, _omitFieldNames ? '' : 'computerUseEnabled')
    ..aOB(21, _omitFieldNames ? '' : 'computerUseImagesEnabled')
    ..aOM<ComputerAllowedApps>(
        22, _omitFieldNames ? '' : 'computerUseAllowedApps',
        subBuilder: ComputerAllowedApps.$_createMessage)
    ..aOB(23, _omitFieldNames ? '' : 'automationEnabled')
    ..aOB(24, _omitFieldNames ? '' : 'automationWebhookEnabled')
    ..aOS(25, _omitFieldNames ? '' : 'automationWebhookListenAddr')
    ..aI(26, _omitFieldNames ? '' : 'automationMaxConcurrentRuns',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(27, _omitFieldNames ? '' : 'locale')
    ..aI(28, _omitFieldNames ? '' : 'archiveSnapshotRetentionDays',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(29, _omitFieldNames ? '' : 'directAutoEnabled')
    ..aOB(30, _omitFieldNames ? '' : 'directAllowPublicWan')
    ..aOB(31, _omitFieldNames ? '' : 'directAdvertiseEndpointsToHub')
    ..aOB(32, _omitFieldNames ? '' : 'directLanBeaconEnabled')
    ..aOM<DirectAdvertiseAddrs>(
        33, _omitFieldNames ? '' : 'directAdvertiseAddrs',
        subBuilder: DirectAdvertiseAddrs.$_createMessage)
    ..aOM<MarketplaceSettingsPatch>(34, _omitFieldNames ? '' : 'marketplace',
        subBuilder: MarketplaceSettingsPatch.$_createMessage)
    ..aOM<NetworkProxySettingsPatch>(35, _omitFieldNames ? '' : 'networkProxy',
        subBuilder: NetworkProxySettingsPatch.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSettingsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSettingsRequest copyWith(
          void Function(UpdateSettingsRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateSettingsRequest))
          as UpdateSettingsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateSettingsRequest() / UpdateSettingsRequest.new instead')
  static UpdateSettingsRequest create() => UpdateSettingsRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateSettingsRequest._();
  @$core.override
  UpdateSettingsRequest createEmptyInstance() => UpdateSettingsRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateSettingsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateSettingsRequest>(
          UpdateSettingsRequest.$_createMessage);
  static UpdateSettingsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get defaultProvider => $_getSZ(0);
  @$pb.TagNumber(1)
  set defaultProvider($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDefaultProvider() => $_has(0);
  @$pb.TagNumber(1)
  void clearDefaultProvider() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get defaultModel => $_getSZ(1);
  @$pb.TagNumber(2)
  set defaultModel($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDefaultModel() => $_has(1);
  @$pb.TagNumber(2)
  void clearDefaultModel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get defaultThinkingLevel => $_getSZ(2);
  @$pb.TagNumber(3)
  set defaultThinkingLevel($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDefaultThinkingLevel() => $_has(2);
  @$pb.TagNumber(3)
  void clearDefaultThinkingLevel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get directListenAddr => $_getSZ(3);
  @$pb.TagNumber(4)
  set directListenAddr($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDirectListenAddr() => $_has(3);
  @$pb.TagNumber(4)
  void clearDirectListenAddr() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get directEnabled => $_getBF(4);
  @$pb.TagNumber(5)
  set directEnabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDirectEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearDirectEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get hubEndpoint => $_getSZ(5);
  @$pb.TagNumber(6)
  set hubEndpoint($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHubEndpoint() => $_has(5);
  @$pb.TagNumber(6)
  void clearHubEndpoint() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get socketPath => $_getSZ(6);
  @$pb.TagNumber(7)
  set socketPath($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSocketPath() => $_has(6);
  @$pb.TagNumber(7)
  void clearSocketPath() => $_clearField(7);

  @$pb.TagNumber(8)
  BambooCapabilitiesConfig get bambooCapabilities => $_getN(7);
  @$pb.TagNumber(8)
  set bambooCapabilities(BambooCapabilitiesConfig value) =>
      $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasBambooCapabilities() => $_has(7);
  @$pb.TagNumber(8)
  void clearBambooCapabilities() => $_clearField(8);
  @$pb.TagNumber(8)
  BambooCapabilitiesConfig ensureBambooCapabilities() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.String get updateChannel => $_getSZ(8);
  @$pb.TagNumber(9)
  set updateChannel($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasUpdateChannel() => $_has(8);
  @$pb.TagNumber(9)
  void clearUpdateChannel() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get maxRollbackCheckpoints => $_getIZ(9);
  @$pb.TagNumber(10)
  set maxRollbackCheckpoints($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasMaxRollbackCheckpoints() => $_has(9);
  @$pb.TagNumber(10)
  void clearMaxRollbackCheckpoints() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get allowBrowserInternalCookies => $_getBF(10);
  @$pb.TagNumber(11)
  set allowBrowserInternalCookies($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasAllowBrowserInternalCookies() => $_has(10);
  @$pb.TagNumber(11)
  void clearAllowBrowserInternalCookies() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get autoArchiveIdleDays => $_getIZ(11);
  @$pb.TagNumber(12)
  set autoArchiveIdleDays($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasAutoArchiveIdleDays() => $_has(11);
  @$pb.TagNumber(12)
  void clearAutoArchiveIdleDays() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get archivedWorktreeMaxCount => $_getIZ(12);
  @$pb.TagNumber(13)
  set archivedWorktreeMaxCount($core.int value) =>
      $_setUnsignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasArchivedWorktreeMaxCount() => $_has(12);
  @$pb.TagNumber(13)
  void clearArchivedWorktreeMaxCount() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get archivedWorktreeTtlDays => $_getIZ(13);
  @$pb.TagNumber(14)
  set archivedWorktreeTtlDays($core.int value) => $_setUnsignedInt32(13, value);
  @$pb.TagNumber(14)
  $core.bool hasArchivedWorktreeTtlDays() => $_has(13);
  @$pb.TagNumber(14)
  void clearArchivedWorktreeTtlDays() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get mergeSteering => $_getBF(14);
  @$pb.TagNumber(15)
  set mergeSteering($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasMergeSteering() => $_has(14);
  @$pb.TagNumber(15)
  void clearMergeSteering() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get mergeFollowUp => $_getBF(15);
  @$pb.TagNumber(16)
  set mergeFollowUp($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasMergeFollowUp() => $_has(15);
  @$pb.TagNumber(16)
  void clearMergeFollowUp() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.bool get browserUseEnabled => $_getBF(16);
  @$pb.TagNumber(17)
  set browserUseEnabled($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(17)
  $core.bool hasBrowserUseEnabled() => $_has(16);
  @$pb.TagNumber(17)
  void clearBrowserUseEnabled() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.bool get enableFullCdpAccess => $_getBF(17);
  @$pb.TagNumber(18)
  set enableFullCdpAccess($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(18)
  $core.bool hasEnableFullCdpAccess() => $_has(17);
  @$pb.TagNumber(18)
  void clearEnableFullCdpAccess() => $_clearField(18);

  @$pb.TagNumber(19)
  BrowserAllowedDomains get browserUseAllowedDomains => $_getN(18);
  @$pb.TagNumber(19)
  set browserUseAllowedDomains(BrowserAllowedDomains value) =>
      $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasBrowserUseAllowedDomains() => $_has(18);
  @$pb.TagNumber(19)
  void clearBrowserUseAllowedDomains() => $_clearField(19);
  @$pb.TagNumber(19)
  BrowserAllowedDomains ensureBrowserUseAllowedDomains() => $_ensure(18);

  @$pb.TagNumber(20)
  $core.bool get computerUseEnabled => $_getBF(19);
  @$pb.TagNumber(20)
  set computerUseEnabled($core.bool value) => $_setBool(19, value);
  @$pb.TagNumber(20)
  $core.bool hasComputerUseEnabled() => $_has(19);
  @$pb.TagNumber(20)
  void clearComputerUseEnabled() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.bool get computerUseImagesEnabled => $_getBF(20);
  @$pb.TagNumber(21)
  set computerUseImagesEnabled($core.bool value) => $_setBool(20, value);
  @$pb.TagNumber(21)
  $core.bool hasComputerUseImagesEnabled() => $_has(20);
  @$pb.TagNumber(21)
  void clearComputerUseImagesEnabled() => $_clearField(21);

  @$pb.TagNumber(22)
  ComputerAllowedApps get computerUseAllowedApps => $_getN(21);
  @$pb.TagNumber(22)
  set computerUseAllowedApps(ComputerAllowedApps value) =>
      $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasComputerUseAllowedApps() => $_has(21);
  @$pb.TagNumber(22)
  void clearComputerUseAllowedApps() => $_clearField(22);
  @$pb.TagNumber(22)
  ComputerAllowedApps ensureComputerUseAllowedApps() => $_ensure(21);

  @$pb.TagNumber(23)
  $core.bool get automationEnabled => $_getBF(22);
  @$pb.TagNumber(23)
  set automationEnabled($core.bool value) => $_setBool(22, value);
  @$pb.TagNumber(23)
  $core.bool hasAutomationEnabled() => $_has(22);
  @$pb.TagNumber(23)
  void clearAutomationEnabled() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.bool get automationWebhookEnabled => $_getBF(23);
  @$pb.TagNumber(24)
  set automationWebhookEnabled($core.bool value) => $_setBool(23, value);
  @$pb.TagNumber(24)
  $core.bool hasAutomationWebhookEnabled() => $_has(23);
  @$pb.TagNumber(24)
  void clearAutomationWebhookEnabled() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.String get automationWebhookListenAddr => $_getSZ(24);
  @$pb.TagNumber(25)
  set automationWebhookListenAddr($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasAutomationWebhookListenAddr() => $_has(24);
  @$pb.TagNumber(25)
  void clearAutomationWebhookListenAddr() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.int get automationMaxConcurrentRuns => $_getIZ(25);
  @$pb.TagNumber(26)
  set automationMaxConcurrentRuns($core.int value) =>
      $_setUnsignedInt32(25, value);
  @$pb.TagNumber(26)
  $core.bool hasAutomationMaxConcurrentRuns() => $_has(25);
  @$pb.TagNumber(26)
  void clearAutomationMaxConcurrentRuns() => $_clearField(26);

  @$pb.TagNumber(27)
  $core.String get locale => $_getSZ(26);
  @$pb.TagNumber(27)
  set locale($core.String value) => $_setString(26, value);
  @$pb.TagNumber(27)
  $core.bool hasLocale() => $_has(26);
  @$pb.TagNumber(27)
  void clearLocale() => $_clearField(27);

  @$pb.TagNumber(28)
  $core.int get archiveSnapshotRetentionDays => $_getIZ(27);
  @$pb.TagNumber(28)
  set archiveSnapshotRetentionDays($core.int value) =>
      $_setUnsignedInt32(27, value);
  @$pb.TagNumber(28)
  $core.bool hasArchiveSnapshotRetentionDays() => $_has(27);
  @$pb.TagNumber(28)
  void clearArchiveSnapshotRetentionDays() => $_clearField(28);

  @$pb.TagNumber(29)
  $core.bool get directAutoEnabled => $_getBF(28);
  @$pb.TagNumber(29)
  set directAutoEnabled($core.bool value) => $_setBool(28, value);
  @$pb.TagNumber(29)
  $core.bool hasDirectAutoEnabled() => $_has(28);
  @$pb.TagNumber(29)
  void clearDirectAutoEnabled() => $_clearField(29);

  @$pb.TagNumber(30)
  $core.bool get directAllowPublicWan => $_getBF(29);
  @$pb.TagNumber(30)
  set directAllowPublicWan($core.bool value) => $_setBool(29, value);
  @$pb.TagNumber(30)
  $core.bool hasDirectAllowPublicWan() => $_has(29);
  @$pb.TagNumber(30)
  void clearDirectAllowPublicWan() => $_clearField(30);

  @$pb.TagNumber(31)
  $core.bool get directAdvertiseEndpointsToHub => $_getBF(30);
  @$pb.TagNumber(31)
  set directAdvertiseEndpointsToHub($core.bool value) => $_setBool(30, value);
  @$pb.TagNumber(31)
  $core.bool hasDirectAdvertiseEndpointsToHub() => $_has(30);
  @$pb.TagNumber(31)
  void clearDirectAdvertiseEndpointsToHub() => $_clearField(31);

  @$pb.TagNumber(32)
  $core.bool get directLanBeaconEnabled => $_getBF(31);
  @$pb.TagNumber(32)
  set directLanBeaconEnabled($core.bool value) => $_setBool(31, value);
  @$pb.TagNumber(32)
  $core.bool hasDirectLanBeaconEnabled() => $_has(31);
  @$pb.TagNumber(32)
  void clearDirectLanBeaconEnabled() => $_clearField(32);

  @$pb.TagNumber(33)
  DirectAdvertiseAddrs get directAdvertiseAddrs => $_getN(32);
  @$pb.TagNumber(33)
  set directAdvertiseAddrs(DirectAdvertiseAddrs value) => $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasDirectAdvertiseAddrs() => $_has(32);
  @$pb.TagNumber(33)
  void clearDirectAdvertiseAddrs() => $_clearField(33);
  @$pb.TagNumber(33)
  DirectAdvertiseAddrs ensureDirectAdvertiseAddrs() => $_ensure(32);

  @$pb.TagNumber(34)
  MarketplaceSettingsPatch get marketplace => $_getN(33);
  @$pb.TagNumber(34)
  set marketplace(MarketplaceSettingsPatch value) => $_setField(34, value);
  @$pb.TagNumber(34)
  $core.bool hasMarketplace() => $_has(33);
  @$pb.TagNumber(34)
  void clearMarketplace() => $_clearField(34);
  @$pb.TagNumber(34)
  MarketplaceSettingsPatch ensureMarketplace() => $_ensure(33);

  @$pb.TagNumber(35)
  NetworkProxySettingsPatch get networkProxy => $_getN(34);
  @$pb.TagNumber(35)
  set networkProxy(NetworkProxySettingsPatch value) => $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasNetworkProxy() => $_has(34);
  @$pb.TagNumber(35)
  void clearNetworkProxy() => $_clearField(35);
  @$pb.TagNumber(35)
  NetworkProxySettingsPatch ensureNetworkProxy() => $_ensure(34);
}

class UpdateSettingsResponse extends $pb.GeneratedMessage {
  factory UpdateSettingsResponse({
    GetConfigSummaryResponse? summary,
    $core.bool? applied,
    $fixnum.Int64? revision,
    $core.String? summaryWarning,
  }) {
    final result = UpdateSettingsResponse._();
    if (summary != null) result.summary = summary;
    if (applied != null) result.applied = applied;
    if (revision != null) result.revision = revision;
    if (summaryWarning != null) result.summaryWarning = summaryWarning;
    return result;
  }

  UpdateSettingsResponse._();

  factory UpdateSettingsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSettingsResponse()..mergeFromBuffer(data, registry);
  factory UpdateSettingsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateSettingsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateSettingsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateSettingsResponse.$_createMessage)
    ..aOM<GetConfigSummaryResponse>(1, _omitFieldNames ? '' : 'summary',
        subBuilder: GetConfigSummaryResponse.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'applied')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'summaryWarning')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSettingsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSettingsResponse copyWith(
          void Function(UpdateSettingsResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateSettingsResponse))
          as UpdateSettingsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateSettingsResponse() / UpdateSettingsResponse.new instead')
  static UpdateSettingsResponse create() => UpdateSettingsResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateSettingsResponse._();
  @$core.override
  UpdateSettingsResponse createEmptyInstance() => UpdateSettingsResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateSettingsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateSettingsResponse>(
          UpdateSettingsResponse.$_createMessage);
  static UpdateSettingsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GetConfigSummaryResponse get summary => $_getN(0);
  @$pb.TagNumber(1)
  set summary(GetConfigSummaryResponse value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSummary() => $_has(0);
  @$pb.TagNumber(1)
  void clearSummary() => $_clearField(1);
  @$pb.TagNumber(1)
  GetConfigSummaryResponse ensureSummary() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get applied => $_getBF(1);
  @$pb.TagNumber(2)
  set applied($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasApplied() => $_has(1);
  @$pb.TagNumber(2)
  void clearApplied() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get revision => $_getI64(2);
  @$pb.TagNumber(3)
  set revision($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearRevision() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get summaryWarning => $_getSZ(3);
  @$pb.TagNumber(4)
  set summaryWarning($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSummaryWarning() => $_has(3);
  @$pb.TagNumber(4)
  void clearSummaryWarning() => $_clearField(4);
}

class UpsertModelProviderRequest extends $pb.GeneratedMessage {
  factory UpsertModelProviderRequest({
    $core.String? providerId,
    $core.String? baseUrl,
    $core.String? api,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? headers,
    $core.Iterable<ModelDefinition>? models,
    $core.String? displayName,
    $core.String? presetId,
    $core.bool? authOptional,
    ApiKeyAuthInput? inlineApiKey,
  }) {
    final result = UpsertModelProviderRequest._();
    if (providerId != null) result.providerId = providerId;
    if (baseUrl != null) result.baseUrl = baseUrl;
    if (api != null) result.api = api;
    if (headers != null) result.headers.addEntries(headers);
    if (models != null) result.models.addAll(models);
    if (displayName != null) result.displayName = displayName;
    if (presetId != null) result.presetId = presetId;
    if (authOptional != null) result.authOptional = authOptional;
    if (inlineApiKey != null) result.inlineApiKey = inlineApiKey;
    return result;
  }

  UpsertModelProviderRequest._();

  factory UpsertModelProviderRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertModelProviderRequest()..mergeFromBuffer(data, registry);
  factory UpsertModelProviderRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertModelProviderRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertModelProviderRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertModelProviderRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'baseUrl')
    ..aOS(3, _omitFieldNames ? '' : 'api')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'headers',
        entryClassName: 'UpsertModelProviderRequest.HeadersEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..pPM<ModelDefinition>(5, _omitFieldNames ? '' : 'models',
        subBuilder: ModelDefinition.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'displayName')
    ..aOS(7, _omitFieldNames ? '' : 'presetId')
    ..aOB(8, _omitFieldNames ? '' : 'authOptional')
    ..aOM<ApiKeyAuthInput>(9, _omitFieldNames ? '' : 'inlineApiKey',
        subBuilder: ApiKeyAuthInput.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertModelProviderRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertModelProviderRequest copyWith(
          void Function(UpsertModelProviderRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertModelProviderRequest))
          as UpsertModelProviderRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertModelProviderRequest() / UpsertModelProviderRequest.new instead')
  static UpsertModelProviderRequest create() => UpsertModelProviderRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertModelProviderRequest._();
  @$core.override
  UpsertModelProviderRequest createEmptyInstance() =>
      UpsertModelProviderRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertModelProviderRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertModelProviderRequest>(
          UpsertModelProviderRequest.$_createMessage);
  static UpsertModelProviderRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get baseUrl => $_getSZ(1);
  @$pb.TagNumber(2)
  set baseUrl($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBaseUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearBaseUrl() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get api => $_getSZ(2);
  @$pb.TagNumber(3)
  set api($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasApi() => $_has(2);
  @$pb.TagNumber(3)
  void clearApi() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get headers => $_getMap(3);

  @$pb.TagNumber(5)
  $pb.PbList<ModelDefinition> get models => $_getList(4);

  @$pb.TagNumber(6)
  $core.String get displayName => $_getSZ(5);
  @$pb.TagNumber(6)
  set displayName($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDisplayName() => $_has(5);
  @$pb.TagNumber(6)
  void clearDisplayName() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get presetId => $_getSZ(6);
  @$pb.TagNumber(7)
  set presetId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPresetId() => $_has(6);
  @$pb.TagNumber(7)
  void clearPresetId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get authOptional => $_getBF(7);
  @$pb.TagNumber(8)
  set authOptional($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAuthOptional() => $_has(7);
  @$pb.TagNumber(8)
  void clearAuthOptional() => $_clearField(8);

  /// Optional inline API key persisted atomically AFTER provider validation succeeds (BUG 0115).
  @$pb.TagNumber(9)
  ApiKeyAuthInput get inlineApiKey => $_getN(8);
  @$pb.TagNumber(9)
  set inlineApiKey(ApiKeyAuthInput value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasInlineApiKey() => $_has(8);
  @$pb.TagNumber(9)
  void clearInlineApiKey() => $_clearField(9);
  @$pb.TagNumber(9)
  ApiKeyAuthInput ensureInlineApiKey() => $_ensure(8);
}

class UpsertModelProviderResponse extends $pb.GeneratedMessage {
  factory UpsertModelProviderResponse({
    ModelProviderSummary? provider,
  }) {
    final result = UpsertModelProviderResponse._();
    if (provider != null) result.provider = provider;
    return result;
  }

  UpsertModelProviderResponse._();

  factory UpsertModelProviderResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertModelProviderResponse()..mergeFromBuffer(data, registry);
  factory UpsertModelProviderResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertModelProviderResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertModelProviderResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertModelProviderResponse.$_createMessage)
    ..aOM<ModelProviderSummary>(1, _omitFieldNames ? '' : 'provider',
        subBuilder: ModelProviderSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertModelProviderResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertModelProviderResponse copyWith(
          void Function(UpsertModelProviderResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertModelProviderResponse))
          as UpsertModelProviderResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertModelProviderResponse() / UpsertModelProviderResponse.new instead')
  static UpsertModelProviderResponse create() =>
      UpsertModelProviderResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertModelProviderResponse._();
  @$core.override
  UpsertModelProviderResponse createEmptyInstance() =>
      UpsertModelProviderResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertModelProviderResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertModelProviderResponse>(
          UpsertModelProviderResponse.$_createMessage);
  static UpsertModelProviderResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ModelProviderSummary get provider => $_getN(0);
  @$pb.TagNumber(1)
  set provider(ModelProviderSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProvider() => $_has(0);
  @$pb.TagNumber(1)
  void clearProvider() => $_clearField(1);
  @$pb.TagNumber(1)
  ModelProviderSummary ensureProvider() => $_ensure(0);
}

class ApiKeyAuthInput extends $pb.GeneratedMessage {
  factory ApiKeyAuthInput({
    $core.String? apiKey,
  }) {
    final result = ApiKeyAuthInput._();
    if (apiKey != null) result.apiKey = apiKey;
    return result;
  }

  ApiKeyAuthInput._();

  factory ApiKeyAuthInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApiKeyAuthInput()..mergeFromBuffer(data, registry);
  factory ApiKeyAuthInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApiKeyAuthInput()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApiKeyAuthInput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ApiKeyAuthInput.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'apiKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApiKeyAuthInput clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApiKeyAuthInput copyWith(void Function(ApiKeyAuthInput) updates) =>
      super.copyWith((message) => updates(message as ApiKeyAuthInput))
          as ApiKeyAuthInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ApiKeyAuthInput() / ApiKeyAuthInput.new instead')
  static ApiKeyAuthInput create() => ApiKeyAuthInput._();
  static $pb.GeneratedMessage $_createMessage() => ApiKeyAuthInput._();
  @$core.override
  ApiKeyAuthInput createEmptyInstance() => ApiKeyAuthInput._();
  @$core.pragma('dart2js:noInline')
  static ApiKeyAuthInput getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ApiKeyAuthInput>(
          ApiKeyAuthInput.$_createMessage);
  static ApiKeyAuthInput? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get apiKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set apiKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApiKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearApiKey() => $_clearField(1);
}

class OAuthAuthInput extends $pb.GeneratedMessage {
  factory OAuthAuthInput({
    $core.String? accessToken,
    $core.String? refreshToken,
    $fixnum.Int64? expiresUnixMs,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? extra,
  }) {
    final result = OAuthAuthInput._();
    if (accessToken != null) result.accessToken = accessToken;
    if (refreshToken != null) result.refreshToken = refreshToken;
    if (expiresUnixMs != null) result.expiresUnixMs = expiresUnixMs;
    if (extra != null) result.extra.addEntries(extra);
    return result;
  }

  OAuthAuthInput._();

  factory OAuthAuthInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OAuthAuthInput()..mergeFromBuffer(data, registry);
  factory OAuthAuthInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OAuthAuthInput()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OAuthAuthInput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: OAuthAuthInput.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'accessToken')
    ..aOS(2, _omitFieldNames ? '' : 'refreshToken')
    ..aInt64(3, _omitFieldNames ? '' : 'expiresUnixMs')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'extra',
        entryClassName: 'OAuthAuthInput.ExtraEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OAuthAuthInput clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OAuthAuthInput copyWith(void Function(OAuthAuthInput) updates) =>
      super.copyWith((message) => updates(message as OAuthAuthInput))
          as OAuthAuthInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OAuthAuthInput() / OAuthAuthInput.new instead')
  static OAuthAuthInput create() => OAuthAuthInput._();
  static $pb.GeneratedMessage $_createMessage() => OAuthAuthInput._();
  @$core.override
  OAuthAuthInput createEmptyInstance() => OAuthAuthInput._();
  @$core.pragma('dart2js:noInline')
  static OAuthAuthInput getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OAuthAuthInput>(
          OAuthAuthInput.$_createMessage);
  static OAuthAuthInput? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get accessToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set accessToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccessToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccessToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get refreshToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set refreshToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRefreshToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefreshToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get expiresUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set expiresUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpiresUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpiresUnixMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get extra => $_getMap(3);
}

enum SetProviderAuthRequest_Auth { apiKey, oauth, notSet }

class SetProviderAuthRequest extends $pb.GeneratedMessage {
  factory SetProviderAuthRequest({
    $core.String? providerId,
    ApiKeyAuthInput? apiKey,
    OAuthAuthInput? oauth,
  }) {
    final result = SetProviderAuthRequest._();
    if (providerId != null) result.providerId = providerId;
    if (apiKey != null) result.apiKey = apiKey;
    if (oauth != null) result.oauth = oauth;
    return result;
  }

  SetProviderAuthRequest._();

  factory SetProviderAuthRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetProviderAuthRequest()..mergeFromBuffer(data, registry);
  factory SetProviderAuthRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetProviderAuthRequest()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SetProviderAuthRequest_Auth>
      _SetProviderAuthRequest_AuthByTag = {
    10: SetProviderAuthRequest_Auth.apiKey,
    11: SetProviderAuthRequest_Auth.oauth,
    0: SetProviderAuthRequest_Auth.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetProviderAuthRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetProviderAuthRequest.$_createMessage)
    ..oo(0, [10, 11])
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOM<ApiKeyAuthInput>(10, _omitFieldNames ? '' : 'apiKey',
        subBuilder: ApiKeyAuthInput.$_createMessage)
    ..aOM<OAuthAuthInput>(11, _omitFieldNames ? '' : 'oauth',
        subBuilder: OAuthAuthInput.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetProviderAuthRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetProviderAuthRequest copyWith(
          void Function(SetProviderAuthRequest) updates) =>
      super.copyWith((message) => updates(message as SetProviderAuthRequest))
          as SetProviderAuthRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetProviderAuthRequest() / SetProviderAuthRequest.new instead')
  static SetProviderAuthRequest create() => SetProviderAuthRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetProviderAuthRequest._();
  @$core.override
  SetProviderAuthRequest createEmptyInstance() => SetProviderAuthRequest._();
  @$core.pragma('dart2js:noInline')
  static SetProviderAuthRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetProviderAuthRequest>(
          SetProviderAuthRequest.$_createMessage);
  static SetProviderAuthRequest? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  SetProviderAuthRequest_Auth whichAuth() =>
      _SetProviderAuthRequest_AuthByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  void clearAuth() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(10)
  ApiKeyAuthInput get apiKey => $_getN(1);
  @$pb.TagNumber(10)
  set apiKey(ApiKeyAuthInput value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasApiKey() => $_has(1);
  @$pb.TagNumber(10)
  void clearApiKey() => $_clearField(10);
  @$pb.TagNumber(10)
  ApiKeyAuthInput ensureApiKey() => $_ensure(1);

  @$pb.TagNumber(11)
  OAuthAuthInput get oauth => $_getN(2);
  @$pb.TagNumber(11)
  set oauth(OAuthAuthInput value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasOauth() => $_has(2);
  @$pb.TagNumber(11)
  void clearOauth() => $_clearField(11);
  @$pb.TagNumber(11)
  OAuthAuthInput ensureOauth() => $_ensure(2);
}

class SetProviderAuthResponse extends $pb.GeneratedMessage {
  factory SetProviderAuthResponse({
    $core.String? providerId,
    $core.bool? authConfigured,
    $core.String? authType,
    $fixnum.Int64? authExpiresUnixMs,
    $core.String? authHint,
  }) {
    final result = SetProviderAuthResponse._();
    if (providerId != null) result.providerId = providerId;
    if (authConfigured != null) result.authConfigured = authConfigured;
    if (authType != null) result.authType = authType;
    if (authExpiresUnixMs != null) result.authExpiresUnixMs = authExpiresUnixMs;
    if (authHint != null) result.authHint = authHint;
    return result;
  }

  SetProviderAuthResponse._();

  factory SetProviderAuthResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetProviderAuthResponse()..mergeFromBuffer(data, registry);
  factory SetProviderAuthResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetProviderAuthResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetProviderAuthResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetProviderAuthResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOB(2, _omitFieldNames ? '' : 'authConfigured')
    ..aOS(3, _omitFieldNames ? '' : 'authType')
    ..aInt64(4, _omitFieldNames ? '' : 'authExpiresUnixMs')
    ..aOS(5, _omitFieldNames ? '' : 'authHint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetProviderAuthResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetProviderAuthResponse copyWith(
          void Function(SetProviderAuthResponse) updates) =>
      super.copyWith((message) => updates(message as SetProviderAuthResponse))
          as SetProviderAuthResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetProviderAuthResponse() / SetProviderAuthResponse.new instead')
  static SetProviderAuthResponse create() => SetProviderAuthResponse._();
  static $pb.GeneratedMessage $_createMessage() => SetProviderAuthResponse._();
  @$core.override
  SetProviderAuthResponse createEmptyInstance() => SetProviderAuthResponse._();
  @$core.pragma('dart2js:noInline')
  static SetProviderAuthResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetProviderAuthResponse>(
          SetProviderAuthResponse.$_createMessage);
  static SetProviderAuthResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get authConfigured => $_getBF(1);
  @$pb.TagNumber(2)
  set authConfigured($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAuthConfigured() => $_has(1);
  @$pb.TagNumber(2)
  void clearAuthConfigured() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get authType => $_getSZ(2);
  @$pb.TagNumber(3)
  set authType($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAuthType() => $_has(2);
  @$pb.TagNumber(3)
  void clearAuthType() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get authExpiresUnixMs => $_getI64(3);
  @$pb.TagNumber(4)
  set authExpiresUnixMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthExpiresUnixMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthExpiresUnixMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get authHint => $_getSZ(4);
  @$pb.TagNumber(5)
  set authHint($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAuthHint() => $_has(4);
  @$pb.TagNumber(5)
  void clearAuthHint() => $_clearField(5);
}

class DeleteProviderAuthRequest extends $pb.GeneratedMessage {
  factory DeleteProviderAuthRequest({
    $core.String? providerId,
  }) {
    final result = DeleteProviderAuthRequest._();
    if (providerId != null) result.providerId = providerId;
    return result;
  }

  DeleteProviderAuthRequest._();

  factory DeleteProviderAuthRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteProviderAuthRequest()..mergeFromBuffer(data, registry);
  factory DeleteProviderAuthRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteProviderAuthRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteProviderAuthRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteProviderAuthRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProviderAuthRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProviderAuthRequest copyWith(
          void Function(DeleteProviderAuthRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteProviderAuthRequest))
          as DeleteProviderAuthRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteProviderAuthRequest() / DeleteProviderAuthRequest.new instead')
  static DeleteProviderAuthRequest create() => DeleteProviderAuthRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteProviderAuthRequest._();
  @$core.override
  DeleteProviderAuthRequest createEmptyInstance() =>
      DeleteProviderAuthRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteProviderAuthRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteProviderAuthRequest>(
          DeleteProviderAuthRequest.$_createMessage);
  static DeleteProviderAuthRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);
}

class DeleteProviderAuthResponse extends $pb.GeneratedMessage {
  factory DeleteProviderAuthResponse({
    $core.bool? deleted,
  }) {
    final result = DeleteProviderAuthResponse._();
    if (deleted != null) result.deleted = deleted;
    return result;
  }

  DeleteProviderAuthResponse._();

  factory DeleteProviderAuthResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteProviderAuthResponse()..mergeFromBuffer(data, registry);
  factory DeleteProviderAuthResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteProviderAuthResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteProviderAuthResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteProviderAuthResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProviderAuthResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProviderAuthResponse copyWith(
          void Function(DeleteProviderAuthResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteProviderAuthResponse))
          as DeleteProviderAuthResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteProviderAuthResponse() / DeleteProviderAuthResponse.new instead')
  static DeleteProviderAuthResponse create() => DeleteProviderAuthResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteProviderAuthResponse._();
  @$core.override
  DeleteProviderAuthResponse createEmptyInstance() =>
      DeleteProviderAuthResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteProviderAuthResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteProviderAuthResponse>(
          DeleteProviderAuthResponse.$_createMessage);
  static DeleteProviderAuthResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);
}

class DeleteModelProviderRequest extends $pb.GeneratedMessage {
  factory DeleteModelProviderRequest({
    $core.String? providerId,
    $core.bool? deleteAuth,
  }) {
    final result = DeleteModelProviderRequest._();
    if (providerId != null) result.providerId = providerId;
    if (deleteAuth != null) result.deleteAuth = deleteAuth;
    return result;
  }

  DeleteModelProviderRequest._();

  factory DeleteModelProviderRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteModelProviderRequest()..mergeFromBuffer(data, registry);
  factory DeleteModelProviderRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteModelProviderRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteModelProviderRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteModelProviderRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOB(2, _omitFieldNames ? '' : 'deleteAuth')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteModelProviderRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteModelProviderRequest copyWith(
          void Function(DeleteModelProviderRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteModelProviderRequest))
          as DeleteModelProviderRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteModelProviderRequest() / DeleteModelProviderRequest.new instead')
  static DeleteModelProviderRequest create() => DeleteModelProviderRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteModelProviderRequest._();
  @$core.override
  DeleteModelProviderRequest createEmptyInstance() =>
      DeleteModelProviderRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteModelProviderRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteModelProviderRequest>(
          DeleteModelProviderRequest.$_createMessage);
  static DeleteModelProviderRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get deleteAuth => $_getBF(1);
  @$pb.TagNumber(2)
  set deleteAuth($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeleteAuth() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeleteAuth() => $_clearField(2);
}

class DeleteModelProviderResponse extends $pb.GeneratedMessage {
  factory DeleteModelProviderResponse({
    $core.bool? deleted,
    $core.bool? authDeleted,
    $core.bool? clearedDefaultChatModel,
    $core.bool? clearedCapabilityModel,
  }) {
    final result = DeleteModelProviderResponse._();
    if (deleted != null) result.deleted = deleted;
    if (authDeleted != null) result.authDeleted = authDeleted;
    if (clearedDefaultChatModel != null)
      result.clearedDefaultChatModel = clearedDefaultChatModel;
    if (clearedCapabilityModel != null)
      result.clearedCapabilityModel = clearedCapabilityModel;
    return result;
  }

  DeleteModelProviderResponse._();

  factory DeleteModelProviderResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteModelProviderResponse()..mergeFromBuffer(data, registry);
  factory DeleteModelProviderResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteModelProviderResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteModelProviderResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteModelProviderResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..aOB(2, _omitFieldNames ? '' : 'authDeleted')
    ..aOB(3, _omitFieldNames ? '' : 'clearedDefaultChatModel')
    ..aOB(4, _omitFieldNames ? '' : 'clearedCapabilityModel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteModelProviderResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteModelProviderResponse copyWith(
          void Function(DeleteModelProviderResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteModelProviderResponse))
          as DeleteModelProviderResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteModelProviderResponse() / DeleteModelProviderResponse.new instead')
  static DeleteModelProviderResponse create() =>
      DeleteModelProviderResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteModelProviderResponse._();
  @$core.override
  DeleteModelProviderResponse createEmptyInstance() =>
      DeleteModelProviderResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteModelProviderResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteModelProviderResponse>(
          DeleteModelProviderResponse.$_createMessage);
  static DeleteModelProviderResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get authDeleted => $_getBF(1);
  @$pb.TagNumber(2)
  set authDeleted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAuthDeleted() => $_has(1);
  @$pb.TagNumber(2)
  void clearAuthDeleted() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get clearedDefaultChatModel => $_getBF(2);
  @$pb.TagNumber(3)
  set clearedDefaultChatModel($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClearedDefaultChatModel() => $_has(2);
  @$pb.TagNumber(3)
  void clearClearedDefaultChatModel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get clearedCapabilityModel => $_getBF(3);
  @$pb.TagNumber(4)
  set clearedCapabilityModel($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasClearedCapabilityModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearClearedCapabilityModel() => $_clearField(4);
}

class TestProviderConnectionRequest extends $pb.GeneratedMessage {
  factory TestProviderConnectionRequest({
    $core.String? providerId,
    $core.String? modelId,
    $core.String? baseUrl,
    $core.String? api,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? headers,
    $core.String? ephemeralApiKey,
    $core.bool? authOptional,
  }) {
    final result = TestProviderConnectionRequest._();
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    if (baseUrl != null) result.baseUrl = baseUrl;
    if (api != null) result.api = api;
    if (headers != null) result.headers.addEntries(headers);
    if (ephemeralApiKey != null) result.ephemeralApiKey = ephemeralApiKey;
    if (authOptional != null) result.authOptional = authOptional;
    return result;
  }

  TestProviderConnectionRequest._();

  factory TestProviderConnectionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestProviderConnectionRequest()..mergeFromBuffer(data, registry);
  factory TestProviderConnectionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestProviderConnectionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TestProviderConnectionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TestProviderConnectionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'modelId')
    ..aOS(3, _omitFieldNames ? '' : 'baseUrl')
    ..aOS(4, _omitFieldNames ? '' : 'api')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'headers',
        entryClassName: 'TestProviderConnectionRequest.HeadersEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOS(6, _omitFieldNames ? '' : 'ephemeralApiKey')
    ..aOB(7, _omitFieldNames ? '' : 'authOptional')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestProviderConnectionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestProviderConnectionRequest copyWith(
          void Function(TestProviderConnectionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as TestProviderConnectionRequest))
          as TestProviderConnectionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TestProviderConnectionRequest() / TestProviderConnectionRequest.new instead')
  static TestProviderConnectionRequest create() =>
      TestProviderConnectionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      TestProviderConnectionRequest._();
  @$core.override
  TestProviderConnectionRequest createEmptyInstance() =>
      TestProviderConnectionRequest._();
  @$core.pragma('dart2js:noInline')
  static TestProviderConnectionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TestProviderConnectionRequest>(
          TestProviderConnectionRequest.$_createMessage);
  static TestProviderConnectionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelId => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelId() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get baseUrl => $_getSZ(2);
  @$pb.TagNumber(3)
  set baseUrl($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBaseUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearBaseUrl() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get api => $_getSZ(3);
  @$pb.TagNumber(4)
  set api($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasApi() => $_has(3);
  @$pb.TagNumber(4)
  void clearApi() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get headers => $_getMap(4);

  @$pb.TagNumber(6)
  $core.String get ephemeralApiKey => $_getSZ(5);
  @$pb.TagNumber(6)
  set ephemeralApiKey($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEphemeralApiKey() => $_has(5);
  @$pb.TagNumber(6)
  void clearEphemeralApiKey() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get authOptional => $_getBF(6);
  @$pb.TagNumber(7)
  set authOptional($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAuthOptional() => $_has(6);
  @$pb.TagNumber(7)
  void clearAuthOptional() => $_clearField(7);
}

class TestProviderConnectionResponse extends $pb.GeneratedMessage {
  factory TestProviderConnectionResponse({
    $core.bool? ok,
    $fixnum.Int64? latencyMs,
    $core.String? message,
  }) {
    final result = TestProviderConnectionResponse._();
    if (ok != null) result.ok = ok;
    if (latencyMs != null) result.latencyMs = latencyMs;
    if (message != null) result.message = message;
    return result;
  }

  TestProviderConnectionResponse._();

  factory TestProviderConnectionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestProviderConnectionResponse()..mergeFromBuffer(data, registry);
  factory TestProviderConnectionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestProviderConnectionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TestProviderConnectionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TestProviderConnectionResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aInt64(2, _omitFieldNames ? '' : 'latencyMs')
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestProviderConnectionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestProviderConnectionResponse copyWith(
          void Function(TestProviderConnectionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as TestProviderConnectionResponse))
          as TestProviderConnectionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TestProviderConnectionResponse() / TestProviderConnectionResponse.new instead')
  static TestProviderConnectionResponse create() =>
      TestProviderConnectionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      TestProviderConnectionResponse._();
  @$core.override
  TestProviderConnectionResponse createEmptyInstance() =>
      TestProviderConnectionResponse._();
  @$core.pragma('dart2js:noInline')
  static TestProviderConnectionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TestProviderConnectionResponse>(
          TestProviderConnectionResponse.$_createMessage);
  static TestProviderConnectionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get latencyMs => $_getI64(1);
  @$pb.TagNumber(2)
  set latencyMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatencyMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatencyMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);
}

class FetchProviderModelsRequest extends $pb.GeneratedMessage {
  factory FetchProviderModelsRequest({
    $core.String? providerId,
    $core.String? baseUrl,
    $core.String? api,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? headers,
    $core.String? ephemeralApiKey,
    $core.bool? authOptional,
  }) {
    final result = FetchProviderModelsRequest._();
    if (providerId != null) result.providerId = providerId;
    if (baseUrl != null) result.baseUrl = baseUrl;
    if (api != null) result.api = api;
    if (headers != null) result.headers.addEntries(headers);
    if (ephemeralApiKey != null) result.ephemeralApiKey = ephemeralApiKey;
    if (authOptional != null) result.authOptional = authOptional;
    return result;
  }

  FetchProviderModelsRequest._();

  factory FetchProviderModelsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FetchProviderModelsRequest()..mergeFromBuffer(data, registry);
  factory FetchProviderModelsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FetchProviderModelsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FetchProviderModelsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: FetchProviderModelsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'baseUrl')
    ..aOS(3, _omitFieldNames ? '' : 'api')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'headers',
        entryClassName: 'FetchProviderModelsRequest.HeadersEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOS(5, _omitFieldNames ? '' : 'ephemeralApiKey')
    ..aOB(6, _omitFieldNames ? '' : 'authOptional')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FetchProviderModelsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FetchProviderModelsRequest copyWith(
          void Function(FetchProviderModelsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as FetchProviderModelsRequest))
          as FetchProviderModelsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FetchProviderModelsRequest() / FetchProviderModelsRequest.new instead')
  static FetchProviderModelsRequest create() => FetchProviderModelsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      FetchProviderModelsRequest._();
  @$core.override
  FetchProviderModelsRequest createEmptyInstance() =>
      FetchProviderModelsRequest._();
  @$core.pragma('dart2js:noInline')
  static FetchProviderModelsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FetchProviderModelsRequest>(
          FetchProviderModelsRequest.$_createMessage);
  static FetchProviderModelsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get baseUrl => $_getSZ(1);
  @$pb.TagNumber(2)
  set baseUrl($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBaseUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearBaseUrl() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get api => $_getSZ(2);
  @$pb.TagNumber(3)
  set api($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasApi() => $_has(2);
  @$pb.TagNumber(3)
  void clearApi() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get headers => $_getMap(3);

  @$pb.TagNumber(5)
  $core.String get ephemeralApiKey => $_getSZ(4);
  @$pb.TagNumber(5)
  set ephemeralApiKey($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEphemeralApiKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearEphemeralApiKey() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get authOptional => $_getBF(5);
  @$pb.TagNumber(6)
  set authOptional($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAuthOptional() => $_has(5);
  @$pb.TagNumber(6)
  void clearAuthOptional() => $_clearField(6);
}

class FetchProviderModelsResponse extends $pb.GeneratedMessage {
  factory FetchProviderModelsResponse({
    $core.bool? ok,
    $core.bool? supportsModelListing,
    $core.String? message,
    $core.Iterable<ModelDefinition>? models,
  }) {
    final result = FetchProviderModelsResponse._();
    if (ok != null) result.ok = ok;
    if (supportsModelListing != null)
      result.supportsModelListing = supportsModelListing;
    if (message != null) result.message = message;
    if (models != null) result.models.addAll(models);
    return result;
  }

  FetchProviderModelsResponse._();

  factory FetchProviderModelsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FetchProviderModelsResponse()..mergeFromBuffer(data, registry);
  factory FetchProviderModelsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FetchProviderModelsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FetchProviderModelsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: FetchProviderModelsResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aOB(2, _omitFieldNames ? '' : 'supportsModelListing')
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..pPM<ModelDefinition>(4, _omitFieldNames ? '' : 'models',
        subBuilder: ModelDefinition.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FetchProviderModelsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FetchProviderModelsResponse copyWith(
          void Function(FetchProviderModelsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as FetchProviderModelsResponse))
          as FetchProviderModelsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FetchProviderModelsResponse() / FetchProviderModelsResponse.new instead')
  static FetchProviderModelsResponse create() =>
      FetchProviderModelsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      FetchProviderModelsResponse._();
  @$core.override
  FetchProviderModelsResponse createEmptyInstance() =>
      FetchProviderModelsResponse._();
  @$core.pragma('dart2js:noInline')
  static FetchProviderModelsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FetchProviderModelsResponse>(
          FetchProviderModelsResponse.$_createMessage);
  static FetchProviderModelsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get supportsModelListing => $_getBF(1);
  @$pb.TagNumber(2)
  set supportsModelListing($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSupportsModelListing() => $_has(1);
  @$pb.TagNumber(2)
  void clearSupportsModelListing() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<ModelDefinition> get models => $_getList(3);
}

class ProviderPreset extends $pb.GeneratedMessage {
  factory ProviderPreset({
    $core.String? presetId,
    $core.String? displayName,
    $core.String? defaultApi,
    $core.Iterable<$core.String>? supportedApis,
    $core.String? defaultBaseUrl,
    $core.String? suggestedEnvVar,
    $core.bool? authOptional,
    $core.bool? supportsModelListing,
  }) {
    final result = ProviderPreset._();
    if (presetId != null) result.presetId = presetId;
    if (displayName != null) result.displayName = displayName;
    if (defaultApi != null) result.defaultApi = defaultApi;
    if (supportedApis != null) result.supportedApis.addAll(supportedApis);
    if (defaultBaseUrl != null) result.defaultBaseUrl = defaultBaseUrl;
    if (suggestedEnvVar != null) result.suggestedEnvVar = suggestedEnvVar;
    if (authOptional != null) result.authOptional = authOptional;
    if (supportsModelListing != null)
      result.supportsModelListing = supportsModelListing;
    return result;
  }

  ProviderPreset._();

  factory ProviderPreset.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProviderPreset()..mergeFromBuffer(data, registry);
  factory ProviderPreset.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProviderPreset()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProviderPreset',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ProviderPreset.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'presetId')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'defaultApi')
    ..pPS(4, _omitFieldNames ? '' : 'supportedApis')
    ..aOS(5, _omitFieldNames ? '' : 'defaultBaseUrl')
    ..aOS(6, _omitFieldNames ? '' : 'suggestedEnvVar')
    ..aOB(7, _omitFieldNames ? '' : 'authOptional')
    ..aOB(8, _omitFieldNames ? '' : 'supportsModelListing')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProviderPreset clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProviderPreset copyWith(void Function(ProviderPreset) updates) =>
      super.copyWith((message) => updates(message as ProviderPreset))
          as ProviderPreset;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProviderPreset() / ProviderPreset.new instead')
  static ProviderPreset create() => ProviderPreset._();
  static $pb.GeneratedMessage $_createMessage() => ProviderPreset._();
  @$core.override
  ProviderPreset createEmptyInstance() => ProviderPreset._();
  @$core.pragma('dart2js:noInline')
  static ProviderPreset getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProviderPreset>(
          ProviderPreset.$_createMessage);
  static ProviderPreset? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get presetId => $_getSZ(0);
  @$pb.TagNumber(1)
  set presetId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPresetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPresetId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get defaultApi => $_getSZ(2);
  @$pb.TagNumber(3)
  set defaultApi($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDefaultApi() => $_has(2);
  @$pb.TagNumber(3)
  void clearDefaultApi() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get supportedApis => $_getList(3);

  @$pb.TagNumber(5)
  $core.String get defaultBaseUrl => $_getSZ(4);
  @$pb.TagNumber(5)
  set defaultBaseUrl($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDefaultBaseUrl() => $_has(4);
  @$pb.TagNumber(5)
  void clearDefaultBaseUrl() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get suggestedEnvVar => $_getSZ(5);
  @$pb.TagNumber(6)
  set suggestedEnvVar($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSuggestedEnvVar() => $_has(5);
  @$pb.TagNumber(6)
  void clearSuggestedEnvVar() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get authOptional => $_getBF(6);
  @$pb.TagNumber(7)
  set authOptional($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAuthOptional() => $_has(6);
  @$pb.TagNumber(7)
  void clearAuthOptional() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get supportsModelListing => $_getBF(7);
  @$pb.TagNumber(8)
  set supportsModelListing($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSupportsModelListing() => $_has(7);
  @$pb.TagNumber(8)
  void clearSupportsModelListing() => $_clearField(8);
}

class ListProviderPresetsRequest extends $pb.GeneratedMessage {
  factory ListProviderPresetsRequest() => ListProviderPresetsRequest._();

  ListProviderPresetsRequest._();

  factory ListProviderPresetsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListProviderPresetsRequest()..mergeFromBuffer(data, registry);
  factory ListProviderPresetsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListProviderPresetsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListProviderPresetsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListProviderPresetsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProviderPresetsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProviderPresetsRequest copyWith(
          void Function(ListProviderPresetsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListProviderPresetsRequest))
          as ListProviderPresetsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListProviderPresetsRequest() / ListProviderPresetsRequest.new instead')
  static ListProviderPresetsRequest create() => ListProviderPresetsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListProviderPresetsRequest._();
  @$core.override
  ListProviderPresetsRequest createEmptyInstance() =>
      ListProviderPresetsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListProviderPresetsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListProviderPresetsRequest>(
          ListProviderPresetsRequest.$_createMessage);
  static ListProviderPresetsRequest? _defaultInstance;
}

class ListProviderPresetsResponse extends $pb.GeneratedMessage {
  factory ListProviderPresetsResponse({
    $core.Iterable<ProviderPreset>? presets,
  }) {
    final result = ListProviderPresetsResponse._();
    if (presets != null) result.presets.addAll(presets);
    return result;
  }

  ListProviderPresetsResponse._();

  factory ListProviderPresetsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListProviderPresetsResponse()..mergeFromBuffer(data, registry);
  factory ListProviderPresetsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListProviderPresetsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListProviderPresetsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListProviderPresetsResponse.$_createMessage)
    ..pPM<ProviderPreset>(1, _omitFieldNames ? '' : 'presets',
        subBuilder: ProviderPreset.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProviderPresetsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProviderPresetsResponse copyWith(
          void Function(ListProviderPresetsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListProviderPresetsResponse))
          as ListProviderPresetsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListProviderPresetsResponse() / ListProviderPresetsResponse.new instead')
  static ListProviderPresetsResponse create() =>
      ListProviderPresetsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListProviderPresetsResponse._();
  @$core.override
  ListProviderPresetsResponse createEmptyInstance() =>
      ListProviderPresetsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListProviderPresetsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListProviderPresetsResponse>(
          ListProviderPresetsResponse.$_createMessage);
  static ListProviderPresetsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ProviderPreset> get presets => $_getList(0);
}

class McpToolSummary extends $pb.GeneratedMessage {
  factory McpToolSummary({
    $core.String? name,
    $core.String? description,
  }) {
    final result = McpToolSummary._();
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    return result;
  }

  McpToolSummary._();

  factory McpToolSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      McpToolSummary()..mergeFromBuffer(data, registry);
  factory McpToolSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      McpToolSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'McpToolSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: McpToolSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  McpToolSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  McpToolSummary copyWith(void Function(McpToolSummary) updates) =>
      super.copyWith((message) => updates(message as McpToolSummary))
          as McpToolSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use McpToolSummary() / McpToolSummary.new instead')
  static McpToolSummary create() => McpToolSummary._();
  static $pb.GeneratedMessage $_createMessage() => McpToolSummary._();
  @$core.override
  McpToolSummary createEmptyInstance() => McpToolSummary._();
  @$core.pragma('dart2js:noInline')
  static McpToolSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<McpToolSummary>(
          McpToolSummary.$_createMessage);
  static McpToolSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);
}

class McpServerSummary extends $pb.GeneratedMessage {
  factory McpServerSummary({
    $core.String? name,
    $core.String? transport,
    $core.String? target,
    $core.bool? connected,
    $core.int? toolCount,
    $core.String? lastError,
    $core.bool? enabled,
    $core.String? status,
    $core.String? originKind,
    $core.String? sourcePluginId,
    $core.Iterable<McpToolSummary>? tools,
    $core.String? originEcosystem,
    $core.String? originScope,
    $core.bool? readonlyExternal,
    $core.String? approvalState,
    $core.String? originKey,
    $core.String? sourceSha256,
    $core.Iterable<$core.String>? shadowedEcosystems,
  }) {
    final result = McpServerSummary._();
    if (name != null) result.name = name;
    if (transport != null) result.transport = transport;
    if (target != null) result.target = target;
    if (connected != null) result.connected = connected;
    if (toolCount != null) result.toolCount = toolCount;
    if (lastError != null) result.lastError = lastError;
    if (enabled != null) result.enabled = enabled;
    if (status != null) result.status = status;
    if (originKind != null) result.originKind = originKind;
    if (sourcePluginId != null) result.sourcePluginId = sourcePluginId;
    if (tools != null) result.tools.addAll(tools);
    if (originEcosystem != null) result.originEcosystem = originEcosystem;
    if (originScope != null) result.originScope = originScope;
    if (readonlyExternal != null) result.readonlyExternal = readonlyExternal;
    if (approvalState != null) result.approvalState = approvalState;
    if (originKey != null) result.originKey = originKey;
    if (sourceSha256 != null) result.sourceSha256 = sourceSha256;
    if (shadowedEcosystems != null)
      result.shadowedEcosystems.addAll(shadowedEcosystems);
    return result;
  }

  McpServerSummary._();

  factory McpServerSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      McpServerSummary()..mergeFromBuffer(data, registry);
  factory McpServerSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      McpServerSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'McpServerSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: McpServerSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'transport')
    ..aOS(3, _omitFieldNames ? '' : 'target')
    ..aOB(4, _omitFieldNames ? '' : 'connected')
    ..aI(5, _omitFieldNames ? '' : 'toolCount', fieldType: $pb.PbFieldType.OU3)
    ..aOS(6, _omitFieldNames ? '' : 'lastError')
    ..aOB(7, _omitFieldNames ? '' : 'enabled')
    ..aOS(8, _omitFieldNames ? '' : 'status')
    ..aOS(9, _omitFieldNames ? '' : 'originKind')
    ..aOS(10, _omitFieldNames ? '' : 'sourcePluginId')
    ..pPM<McpToolSummary>(11, _omitFieldNames ? '' : 'tools',
        subBuilder: McpToolSummary.$_createMessage)
    ..aOS(12, _omitFieldNames ? '' : 'originEcosystem')
    ..aOS(13, _omitFieldNames ? '' : 'originScope')
    ..aOB(14, _omitFieldNames ? '' : 'readonlyExternal')
    ..aOS(15, _omitFieldNames ? '' : 'approvalState')
    ..aOS(16, _omitFieldNames ? '' : 'originKey')
    ..aOS(17, _omitFieldNames ? '' : 'sourceSha256')
    ..pPS(18, _omitFieldNames ? '' : 'shadowedEcosystems')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  McpServerSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  McpServerSummary copyWith(void Function(McpServerSummary) updates) =>
      super.copyWith((message) => updates(message as McpServerSummary))
          as McpServerSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use McpServerSummary() / McpServerSummary.new instead')
  static McpServerSummary create() => McpServerSummary._();
  static $pb.GeneratedMessage $_createMessage() => McpServerSummary._();
  @$core.override
  McpServerSummary createEmptyInstance() => McpServerSummary._();
  @$core.pragma('dart2js:noInline')
  static McpServerSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<McpServerSummary>(
          McpServerSummary.$_createMessage);
  static McpServerSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get transport => $_getSZ(1);
  @$pb.TagNumber(2)
  set transport($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTransport() => $_has(1);
  @$pb.TagNumber(2)
  void clearTransport() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get target => $_getSZ(2);
  @$pb.TagNumber(3)
  set target($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTarget() => $_has(2);
  @$pb.TagNumber(3)
  void clearTarget() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get connected => $_getBF(3);
  @$pb.TagNumber(4)
  set connected($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasConnected() => $_has(3);
  @$pb.TagNumber(4)
  void clearConnected() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get toolCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set toolCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasToolCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearToolCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get lastError => $_getSZ(5);
  @$pb.TagNumber(6)
  set lastError($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLastError() => $_has(5);
  @$pb.TagNumber(6)
  void clearLastError() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get enabled => $_getBF(6);
  @$pb.TagNumber(7)
  set enabled($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEnabled() => $_has(6);
  @$pb.TagNumber(7)
  void clearEnabled() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get status => $_getSZ(7);
  @$pb.TagNumber(8)
  set status($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get originKind => $_getSZ(8);
  @$pb.TagNumber(9)
  set originKind($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasOriginKind() => $_has(8);
  @$pb.TagNumber(9)
  void clearOriginKind() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get sourcePluginId => $_getSZ(9);
  @$pb.TagNumber(10)
  set sourcePluginId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSourcePluginId() => $_has(9);
  @$pb.TagNumber(10)
  void clearSourcePluginId() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<McpToolSummary> get tools => $_getList(10);

  @$pb.TagNumber(12)
  $core.String get originEcosystem => $_getSZ(11);
  @$pb.TagNumber(12)
  set originEcosystem($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasOriginEcosystem() => $_has(11);
  @$pb.TagNumber(12)
  void clearOriginEcosystem() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get originScope => $_getSZ(12);
  @$pb.TagNumber(13)
  set originScope($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasOriginScope() => $_has(12);
  @$pb.TagNumber(13)
  void clearOriginScope() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get readonlyExternal => $_getBF(13);
  @$pb.TagNumber(14)
  set readonlyExternal($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasReadonlyExternal() => $_has(13);
  @$pb.TagNumber(14)
  void clearReadonlyExternal() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get approvalState => $_getSZ(14);
  @$pb.TagNumber(15)
  set approvalState($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasApprovalState() => $_has(14);
  @$pb.TagNumber(15)
  void clearApprovalState() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get originKey => $_getSZ(15);
  @$pb.TagNumber(16)
  set originKey($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasOriginKey() => $_has(15);
  @$pb.TagNumber(16)
  void clearOriginKey() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get sourceSha256 => $_getSZ(16);
  @$pb.TagNumber(17)
  set sourceSha256($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasSourceSha256() => $_has(16);
  @$pb.TagNumber(17)
  void clearSourceSha256() => $_clearField(17);

  @$pb.TagNumber(18)
  $pb.PbList<$core.String> get shadowedEcosystems => $_getList(17);
}

class ListMcpServersRequest extends $pb.GeneratedMessage {
  factory ListMcpServersRequest() => ListMcpServersRequest._();

  ListMcpServersRequest._();

  factory ListMcpServersRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMcpServersRequest()..mergeFromBuffer(data, registry);
  factory ListMcpServersRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMcpServersRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMcpServersRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListMcpServersRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMcpServersRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMcpServersRequest copyWith(
          void Function(ListMcpServersRequest) updates) =>
      super.copyWith((message) => updates(message as ListMcpServersRequest))
          as ListMcpServersRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListMcpServersRequest() / ListMcpServersRequest.new instead')
  static ListMcpServersRequest create() => ListMcpServersRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListMcpServersRequest._();
  @$core.override
  ListMcpServersRequest createEmptyInstance() => ListMcpServersRequest._();
  @$core.pragma('dart2js:noInline')
  static ListMcpServersRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMcpServersRequest>(
          ListMcpServersRequest.$_createMessage);
  static ListMcpServersRequest? _defaultInstance;
}

class ListMcpServersResponse extends $pb.GeneratedMessage {
  factory ListMcpServersResponse({
    $core.Iterable<McpServerSummary>? servers,
  }) {
    final result = ListMcpServersResponse._();
    if (servers != null) result.servers.addAll(servers);
    return result;
  }

  ListMcpServersResponse._();

  factory ListMcpServersResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMcpServersResponse()..mergeFromBuffer(data, registry);
  factory ListMcpServersResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMcpServersResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMcpServersResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListMcpServersResponse.$_createMessage)
    ..pPM<McpServerSummary>(1, _omitFieldNames ? '' : 'servers',
        subBuilder: McpServerSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMcpServersResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMcpServersResponse copyWith(
          void Function(ListMcpServersResponse) updates) =>
      super.copyWith((message) => updates(message as ListMcpServersResponse))
          as ListMcpServersResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListMcpServersResponse() / ListMcpServersResponse.new instead')
  static ListMcpServersResponse create() => ListMcpServersResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListMcpServersResponse._();
  @$core.override
  ListMcpServersResponse createEmptyInstance() => ListMcpServersResponse._();
  @$core.pragma('dart2js:noInline')
  static ListMcpServersResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMcpServersResponse>(
          ListMcpServersResponse.$_createMessage);
  static ListMcpServersResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<McpServerSummary> get servers => $_getList(0);
}

class UpsertMcpServerRequest extends $pb.GeneratedMessage {
  factory UpsertMcpServerRequest({
    $core.String? name,
    $core.String? transport,
    $core.String? command,
    $core.Iterable<$core.String>? args,
    $core.String? cwd,
    $core.String? url,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? headers,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? env,
    $core.Iterable<$core.String>? unsetEnvKeys,
    $core.Iterable<$core.String>? unsetHeaderKeys,
    $core.int? startupTimeoutSec,
    $core.int? toolTimeoutSec,
    $core.bool? enabled,
  }) {
    final result = UpsertMcpServerRequest._();
    if (name != null) result.name = name;
    if (transport != null) result.transport = transport;
    if (command != null) result.command = command;
    if (args != null) result.args.addAll(args);
    if (cwd != null) result.cwd = cwd;
    if (url != null) result.url = url;
    if (headers != null) result.headers.addEntries(headers);
    if (env != null) result.env.addEntries(env);
    if (unsetEnvKeys != null) result.unsetEnvKeys.addAll(unsetEnvKeys);
    if (unsetHeaderKeys != null) result.unsetHeaderKeys.addAll(unsetHeaderKeys);
    if (startupTimeoutSec != null) result.startupTimeoutSec = startupTimeoutSec;
    if (toolTimeoutSec != null) result.toolTimeoutSec = toolTimeoutSec;
    if (enabled != null) result.enabled = enabled;
    return result;
  }

  UpsertMcpServerRequest._();

  factory UpsertMcpServerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertMcpServerRequest()..mergeFromBuffer(data, registry);
  factory UpsertMcpServerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertMcpServerRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertMcpServerRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertMcpServerRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'transport')
    ..aOS(3, _omitFieldNames ? '' : 'command')
    ..pPS(4, _omitFieldNames ? '' : 'args')
    ..aOS(5, _omitFieldNames ? '' : 'cwd')
    ..aOS(6, _omitFieldNames ? '' : 'url')
    ..m<$core.String, $core.String>(7, _omitFieldNames ? '' : 'headers',
        entryClassName: 'UpsertMcpServerRequest.HeadersEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..m<$core.String, $core.String>(8, _omitFieldNames ? '' : 'env',
        entryClassName: 'UpsertMcpServerRequest.EnvEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..pPS(9, _omitFieldNames ? '' : 'unsetEnvKeys')
    ..pPS(10, _omitFieldNames ? '' : 'unsetHeaderKeys')
    ..aI(11, _omitFieldNames ? '' : 'startupTimeoutSec',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(12, _omitFieldNames ? '' : 'toolTimeoutSec',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(13, _omitFieldNames ? '' : 'enabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertMcpServerRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertMcpServerRequest copyWith(
          void Function(UpsertMcpServerRequest) updates) =>
      super.copyWith((message) => updates(message as UpsertMcpServerRequest))
          as UpsertMcpServerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertMcpServerRequest() / UpsertMcpServerRequest.new instead')
  static UpsertMcpServerRequest create() => UpsertMcpServerRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpsertMcpServerRequest._();
  @$core.override
  UpsertMcpServerRequest createEmptyInstance() => UpsertMcpServerRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertMcpServerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertMcpServerRequest>(
          UpsertMcpServerRequest.$_createMessage);
  static UpsertMcpServerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get transport => $_getSZ(1);
  @$pb.TagNumber(2)
  set transport($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTransport() => $_has(1);
  @$pb.TagNumber(2)
  void clearTransport() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get command => $_getSZ(2);
  @$pb.TagNumber(3)
  set command($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCommand() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommand() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get args => $_getList(3);

  @$pb.TagNumber(5)
  $core.String get cwd => $_getSZ(4);
  @$pb.TagNumber(5)
  set cwd($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCwd() => $_has(4);
  @$pb.TagNumber(5)
  void clearCwd() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get url => $_getSZ(5);
  @$pb.TagNumber(6)
  set url($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUrl() => $_has(5);
  @$pb.TagNumber(6)
  void clearUrl() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbMap<$core.String, $core.String> get headers => $_getMap(6);

  @$pb.TagNumber(8)
  $pb.PbMap<$core.String, $core.String> get env => $_getMap(7);

  @$pb.TagNumber(9)
  $pb.PbList<$core.String> get unsetEnvKeys => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get unsetHeaderKeys => $_getList(9);

  @$pb.TagNumber(11)
  $core.int get startupTimeoutSec => $_getIZ(10);
  @$pb.TagNumber(11)
  set startupTimeoutSec($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasStartupTimeoutSec() => $_has(10);
  @$pb.TagNumber(11)
  void clearStartupTimeoutSec() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get toolTimeoutSec => $_getIZ(11);
  @$pb.TagNumber(12)
  set toolTimeoutSec($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasToolTimeoutSec() => $_has(11);
  @$pb.TagNumber(12)
  void clearToolTimeoutSec() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get enabled => $_getBF(12);
  @$pb.TagNumber(13)
  set enabled($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasEnabled() => $_has(12);
  @$pb.TagNumber(13)
  void clearEnabled() => $_clearField(13);
}

class UpsertMcpServerResponse extends $pb.GeneratedMessage {
  factory UpsertMcpServerResponse({
    McpServerSummary? server,
  }) {
    final result = UpsertMcpServerResponse._();
    if (server != null) result.server = server;
    return result;
  }

  UpsertMcpServerResponse._();

  factory UpsertMcpServerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertMcpServerResponse()..mergeFromBuffer(data, registry);
  factory UpsertMcpServerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertMcpServerResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertMcpServerResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertMcpServerResponse.$_createMessage)
    ..aOM<McpServerSummary>(1, _omitFieldNames ? '' : 'server',
        subBuilder: McpServerSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertMcpServerResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertMcpServerResponse copyWith(
          void Function(UpsertMcpServerResponse) updates) =>
      super.copyWith((message) => updates(message as UpsertMcpServerResponse))
          as UpsertMcpServerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertMcpServerResponse() / UpsertMcpServerResponse.new instead')
  static UpsertMcpServerResponse create() => UpsertMcpServerResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpsertMcpServerResponse._();
  @$core.override
  UpsertMcpServerResponse createEmptyInstance() => UpsertMcpServerResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertMcpServerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertMcpServerResponse>(
          UpsertMcpServerResponse.$_createMessage);
  static UpsertMcpServerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  McpServerSummary get server => $_getN(0);
  @$pb.TagNumber(1)
  set server(McpServerSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasServer() => $_has(0);
  @$pb.TagNumber(1)
  void clearServer() => $_clearField(1);
  @$pb.TagNumber(1)
  McpServerSummary ensureServer() => $_ensure(0);
}

class DeleteMcpServerRequest extends $pb.GeneratedMessage {
  factory DeleteMcpServerRequest({
    $core.String? name,
  }) {
    final result = DeleteMcpServerRequest._();
    if (name != null) result.name = name;
    return result;
  }

  DeleteMcpServerRequest._();

  factory DeleteMcpServerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteMcpServerRequest()..mergeFromBuffer(data, registry);
  factory DeleteMcpServerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteMcpServerRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteMcpServerRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteMcpServerRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteMcpServerRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteMcpServerRequest copyWith(
          void Function(DeleteMcpServerRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteMcpServerRequest))
          as DeleteMcpServerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteMcpServerRequest() / DeleteMcpServerRequest.new instead')
  static DeleteMcpServerRequest create() => DeleteMcpServerRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteMcpServerRequest._();
  @$core.override
  DeleteMcpServerRequest createEmptyInstance() => DeleteMcpServerRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteMcpServerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteMcpServerRequest>(
          DeleteMcpServerRequest.$_createMessage);
  static DeleteMcpServerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);
}

class DeleteMcpServerResponse extends $pb.GeneratedMessage {
  factory DeleteMcpServerResponse({
    $core.bool? deleted,
    $core.String? name,
  }) {
    final result = DeleteMcpServerResponse._();
    if (deleted != null) result.deleted = deleted;
    if (name != null) result.name = name;
    return result;
  }

  DeleteMcpServerResponse._();

  factory DeleteMcpServerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteMcpServerResponse()..mergeFromBuffer(data, registry);
  factory DeleteMcpServerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteMcpServerResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteMcpServerResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteMcpServerResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteMcpServerResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteMcpServerResponse copyWith(
          void Function(DeleteMcpServerResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteMcpServerResponse))
          as DeleteMcpServerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteMcpServerResponse() / DeleteMcpServerResponse.new instead')
  static DeleteMcpServerResponse create() => DeleteMcpServerResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteMcpServerResponse._();
  @$core.override
  DeleteMcpServerResponse createEmptyInstance() => DeleteMcpServerResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteMcpServerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteMcpServerResponse>(
          DeleteMcpServerResponse.$_createMessage);
  static DeleteMcpServerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);
}

class SetMcpServerEnabledRequest extends $pb.GeneratedMessage {
  factory SetMcpServerEnabledRequest({
    $core.String? name,
    $core.bool? enabled,
  }) {
    final result = SetMcpServerEnabledRequest._();
    if (name != null) result.name = name;
    if (enabled != null) result.enabled = enabled;
    return result;
  }

  SetMcpServerEnabledRequest._();

  factory SetMcpServerEnabledRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMcpServerEnabledRequest()..mergeFromBuffer(data, registry);
  factory SetMcpServerEnabledRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMcpServerEnabledRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetMcpServerEnabledRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetMcpServerEnabledRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOB(2, _omitFieldNames ? '' : 'enabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMcpServerEnabledRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMcpServerEnabledRequest copyWith(
          void Function(SetMcpServerEnabledRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SetMcpServerEnabledRequest))
          as SetMcpServerEnabledRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetMcpServerEnabledRequest() / SetMcpServerEnabledRequest.new instead')
  static SetMcpServerEnabledRequest create() => SetMcpServerEnabledRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetMcpServerEnabledRequest._();
  @$core.override
  SetMcpServerEnabledRequest createEmptyInstance() =>
      SetMcpServerEnabledRequest._();
  @$core.pragma('dart2js:noInline')
  static SetMcpServerEnabledRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetMcpServerEnabledRequest>(
          SetMcpServerEnabledRequest.$_createMessage);
  static SetMcpServerEnabledRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get enabled => $_getBF(1);
  @$pb.TagNumber(2)
  set enabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnabled() => $_clearField(2);
}

class SetMcpServerEnabledResponse extends $pb.GeneratedMessage {
  factory SetMcpServerEnabledResponse({
    McpServerSummary? server,
  }) {
    final result = SetMcpServerEnabledResponse._();
    if (server != null) result.server = server;
    return result;
  }

  SetMcpServerEnabledResponse._();

  factory SetMcpServerEnabledResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMcpServerEnabledResponse()..mergeFromBuffer(data, registry);
  factory SetMcpServerEnabledResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMcpServerEnabledResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetMcpServerEnabledResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetMcpServerEnabledResponse.$_createMessage)
    ..aOM<McpServerSummary>(1, _omitFieldNames ? '' : 'server',
        subBuilder: McpServerSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMcpServerEnabledResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMcpServerEnabledResponse copyWith(
          void Function(SetMcpServerEnabledResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SetMcpServerEnabledResponse))
          as SetMcpServerEnabledResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetMcpServerEnabledResponse() / SetMcpServerEnabledResponse.new instead')
  static SetMcpServerEnabledResponse create() =>
      SetMcpServerEnabledResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetMcpServerEnabledResponse._();
  @$core.override
  SetMcpServerEnabledResponse createEmptyInstance() =>
      SetMcpServerEnabledResponse._();
  @$core.pragma('dart2js:noInline')
  static SetMcpServerEnabledResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetMcpServerEnabledResponse>(
          SetMcpServerEnabledResponse.$_createMessage);
  static SetMcpServerEnabledResponse? _defaultInstance;

  @$pb.TagNumber(1)
  McpServerSummary get server => $_getN(0);
  @$pb.TagNumber(1)
  set server(McpServerSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasServer() => $_has(0);
  @$pb.TagNumber(1)
  void clearServer() => $_clearField(1);
  @$pb.TagNumber(1)
  McpServerSummary ensureServer() => $_ensure(0);
}

class ReconnectMcpServerRequest extends $pb.GeneratedMessage {
  factory ReconnectMcpServerRequest({
    $core.String? name,
  }) {
    final result = ReconnectMcpServerRequest._();
    if (name != null) result.name = name;
    return result;
  }

  ReconnectMcpServerRequest._();

  factory ReconnectMcpServerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReconnectMcpServerRequest()..mergeFromBuffer(data, registry);
  factory ReconnectMcpServerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReconnectMcpServerRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReconnectMcpServerRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReconnectMcpServerRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReconnectMcpServerRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReconnectMcpServerRequest copyWith(
          void Function(ReconnectMcpServerRequest) updates) =>
      super.copyWith((message) => updates(message as ReconnectMcpServerRequest))
          as ReconnectMcpServerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReconnectMcpServerRequest() / ReconnectMcpServerRequest.new instead')
  static ReconnectMcpServerRequest create() => ReconnectMcpServerRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReconnectMcpServerRequest._();
  @$core.override
  ReconnectMcpServerRequest createEmptyInstance() =>
      ReconnectMcpServerRequest._();
  @$core.pragma('dart2js:noInline')
  static ReconnectMcpServerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReconnectMcpServerRequest>(
          ReconnectMcpServerRequest.$_createMessage);
  static ReconnectMcpServerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);
}

class ReconnectMcpServerResponse extends $pb.GeneratedMessage {
  factory ReconnectMcpServerResponse({
    McpServerSummary? server,
  }) {
    final result = ReconnectMcpServerResponse._();
    if (server != null) result.server = server;
    return result;
  }

  ReconnectMcpServerResponse._();

  factory ReconnectMcpServerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReconnectMcpServerResponse()..mergeFromBuffer(data, registry);
  factory ReconnectMcpServerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReconnectMcpServerResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReconnectMcpServerResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ReconnectMcpServerResponse.$_createMessage)
    ..aOM<McpServerSummary>(1, _omitFieldNames ? '' : 'server',
        subBuilder: McpServerSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReconnectMcpServerResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReconnectMcpServerResponse copyWith(
          void Function(ReconnectMcpServerResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ReconnectMcpServerResponse))
          as ReconnectMcpServerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReconnectMcpServerResponse() / ReconnectMcpServerResponse.new instead')
  static ReconnectMcpServerResponse create() => ReconnectMcpServerResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ReconnectMcpServerResponse._();
  @$core.override
  ReconnectMcpServerResponse createEmptyInstance() =>
      ReconnectMcpServerResponse._();
  @$core.pragma('dart2js:noInline')
  static ReconnectMcpServerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReconnectMcpServerResponse>(
          ReconnectMcpServerResponse.$_createMessage);
  static ReconnectMcpServerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  McpServerSummary get server => $_getN(0);
  @$pb.TagNumber(1)
  set server(McpServerSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasServer() => $_has(0);
  @$pb.TagNumber(1)
  void clearServer() => $_clearField(1);
  @$pb.TagNumber(1)
  McpServerSummary ensureServer() => $_ensure(0);
}

class UpdateHarnessConfigRequest extends $pb.GeneratedMessage {
  factory UpdateHarnessConfigRequest({
    $1.HarnessKind? kind,
    $core.bool? enabled,
    $core.String? binaryPath,
    $core.String? defaultPermissionMode,
    $core.bool? injectVerdorApi,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? options,
    $1.HarnessIsolationMode? isolationMode,
    $core.String? providerId,
  }) {
    final result = UpdateHarnessConfigRequest._();
    if (kind != null) result.kind = kind;
    if (enabled != null) result.enabled = enabled;
    if (binaryPath != null) result.binaryPath = binaryPath;
    if (defaultPermissionMode != null)
      result.defaultPermissionMode = defaultPermissionMode;
    if (injectVerdorApi != null) result.injectVerdorApi = injectVerdorApi;
    if (options != null) result.options.addEntries(options);
    if (isolationMode != null) result.isolationMode = isolationMode;
    if (providerId != null) result.providerId = providerId;
    return result;
  }

  UpdateHarnessConfigRequest._();

  factory UpdateHarnessConfigRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateHarnessConfigRequest()..mergeFromBuffer(data, registry);
  factory UpdateHarnessConfigRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateHarnessConfigRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateHarnessConfigRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateHarnessConfigRequest.$_createMessage)
    ..aE<$1.HarnessKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: $1.HarnessKind.values)
    ..aOB(2, _omitFieldNames ? '' : 'enabled')
    ..aOS(3, _omitFieldNames ? '' : 'binaryPath')
    ..aOS(4, _omitFieldNames ? '' : 'defaultPermissionMode')
    ..aOB(5, _omitFieldNames ? '' : 'injectVerdorApi')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'options',
        entryClassName: 'UpdateHarnessConfigRequest.OptionsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aE<$1.HarnessIsolationMode>(7, _omitFieldNames ? '' : 'isolationMode',
        enumValues: $1.HarnessIsolationMode.values)
    ..aOS(8, _omitFieldNames ? '' : 'providerId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateHarnessConfigRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateHarnessConfigRequest copyWith(
          void Function(UpdateHarnessConfigRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateHarnessConfigRequest))
          as UpdateHarnessConfigRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateHarnessConfigRequest() / UpdateHarnessConfigRequest.new instead')
  static UpdateHarnessConfigRequest create() => UpdateHarnessConfigRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateHarnessConfigRequest._();
  @$core.override
  UpdateHarnessConfigRequest createEmptyInstance() =>
      UpdateHarnessConfigRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateHarnessConfigRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateHarnessConfigRequest>(
          UpdateHarnessConfigRequest.$_createMessage);
  static UpdateHarnessConfigRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $1.HarnessKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind($1.HarnessKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get enabled => $_getBF(1);
  @$pb.TagNumber(2)
  set enabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get binaryPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set binaryPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBinaryPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearBinaryPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get defaultPermissionMode => $_getSZ(3);
  @$pb.TagNumber(4)
  set defaultPermissionMode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDefaultPermissionMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearDefaultPermissionMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get injectVerdorApi => $_getBF(4);
  @$pb.TagNumber(5)
  set injectVerdorApi($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInjectVerdorApi() => $_has(4);
  @$pb.TagNumber(5)
  void clearInjectVerdorApi() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbMap<$core.String, $core.String> get options => $_getMap(5);

  @$pb.TagNumber(7)
  $1.HarnessIsolationMode get isolationMode => $_getN(6);
  @$pb.TagNumber(7)
  set isolationMode($1.HarnessIsolationMode value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasIsolationMode() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsolationMode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get providerId => $_getSZ(7);
  @$pb.TagNumber(8)
  set providerId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasProviderId() => $_has(7);
  @$pb.TagNumber(8)
  void clearProviderId() => $_clearField(8);
}

class UpdateHarnessConfigResponse extends $pb.GeneratedMessage {
  factory UpdateHarnessConfigResponse({
    HarnessConfigSummary? harness,
  }) {
    final result = UpdateHarnessConfigResponse._();
    if (harness != null) result.harness = harness;
    return result;
  }

  UpdateHarnessConfigResponse._();

  factory UpdateHarnessConfigResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateHarnessConfigResponse()..mergeFromBuffer(data, registry);
  factory UpdateHarnessConfigResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateHarnessConfigResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateHarnessConfigResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateHarnessConfigResponse.$_createMessage)
    ..aOM<HarnessConfigSummary>(1, _omitFieldNames ? '' : 'harness',
        subBuilder: HarnessConfigSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateHarnessConfigResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateHarnessConfigResponse copyWith(
          void Function(UpdateHarnessConfigResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateHarnessConfigResponse))
          as UpdateHarnessConfigResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateHarnessConfigResponse() / UpdateHarnessConfigResponse.new instead')
  static UpdateHarnessConfigResponse create() =>
      UpdateHarnessConfigResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateHarnessConfigResponse._();
  @$core.override
  UpdateHarnessConfigResponse createEmptyInstance() =>
      UpdateHarnessConfigResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateHarnessConfigResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateHarnessConfigResponse>(
          UpdateHarnessConfigResponse.$_createMessage);
  static UpdateHarnessConfigResponse? _defaultInstance;

  @$pb.TagNumber(1)
  HarnessConfigSummary get harness => $_getN(0);
  @$pb.TagNumber(1)
  set harness(HarnessConfigSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHarness() => $_has(0);
  @$pb.TagNumber(1)
  void clearHarness() => $_clearField(1);
  @$pb.TagNumber(1)
  HarnessConfigSummary ensureHarness() => $_ensure(0);
}

class UpsertCustomAcpProviderRequest extends $pb.GeneratedMessage {
  factory UpsertCustomAcpProviderRequest({
    $core.String? slug,
    $core.String? displayName,
    $core.String? command,
    $core.Iterable<$core.String>? args,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? env,
    $core.Iterable<$core.String>? unsetEnvKeys,
    $core.bool? allowMultiplexing,
    $core.bool? enabled,
  }) {
    final result = UpsertCustomAcpProviderRequest._();
    if (slug != null) result.slug = slug;
    if (displayName != null) result.displayName = displayName;
    if (command != null) result.command = command;
    if (args != null) result.args.addAll(args);
    if (env != null) result.env.addEntries(env);
    if (unsetEnvKeys != null) result.unsetEnvKeys.addAll(unsetEnvKeys);
    if (allowMultiplexing != null) result.allowMultiplexing = allowMultiplexing;
    if (enabled != null) result.enabled = enabled;
    return result;
  }

  UpsertCustomAcpProviderRequest._();

  factory UpsertCustomAcpProviderRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertCustomAcpProviderRequest()..mergeFromBuffer(data, registry);
  factory UpsertCustomAcpProviderRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertCustomAcpProviderRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertCustomAcpProviderRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertCustomAcpProviderRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'slug')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'command')
    ..pPS(4, _omitFieldNames ? '' : 'args')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'env',
        entryClassName: 'UpsertCustomAcpProviderRequest.EnvEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..pPS(6, _omitFieldNames ? '' : 'unsetEnvKeys')
    ..aOB(7, _omitFieldNames ? '' : 'allowMultiplexing')
    ..aOB(8, _omitFieldNames ? '' : 'enabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertCustomAcpProviderRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertCustomAcpProviderRequest copyWith(
          void Function(UpsertCustomAcpProviderRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertCustomAcpProviderRequest))
          as UpsertCustomAcpProviderRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertCustomAcpProviderRequest() / UpsertCustomAcpProviderRequest.new instead')
  static UpsertCustomAcpProviderRequest create() =>
      UpsertCustomAcpProviderRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertCustomAcpProviderRequest._();
  @$core.override
  UpsertCustomAcpProviderRequest createEmptyInstance() =>
      UpsertCustomAcpProviderRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertCustomAcpProviderRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertCustomAcpProviderRequest>(
          UpsertCustomAcpProviderRequest.$_createMessage);
  static UpsertCustomAcpProviderRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get slug => $_getSZ(0);
  @$pb.TagNumber(1)
  set slug($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSlug() => $_has(0);
  @$pb.TagNumber(1)
  void clearSlug() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get command => $_getSZ(2);
  @$pb.TagNumber(3)
  set command($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCommand() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommand() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get args => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get env => $_getMap(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get unsetEnvKeys => $_getList(5);

  @$pb.TagNumber(7)
  $core.bool get allowMultiplexing => $_getBF(6);
  @$pb.TagNumber(7)
  set allowMultiplexing($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAllowMultiplexing() => $_has(6);
  @$pb.TagNumber(7)
  void clearAllowMultiplexing() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get enabled => $_getBF(7);
  @$pb.TagNumber(8)
  set enabled($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasEnabled() => $_has(7);
  @$pb.TagNumber(8)
  void clearEnabled() => $_clearField(8);
}

class UpsertCustomAcpProviderResponse extends $pb.GeneratedMessage {
  factory UpsertCustomAcpProviderResponse({
    CustomAcpProviderSummary? provider,
  }) {
    final result = UpsertCustomAcpProviderResponse._();
    if (provider != null) result.provider = provider;
    return result;
  }

  UpsertCustomAcpProviderResponse._();

  factory UpsertCustomAcpProviderResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertCustomAcpProviderResponse()..mergeFromBuffer(data, registry);
  factory UpsertCustomAcpProviderResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertCustomAcpProviderResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertCustomAcpProviderResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertCustomAcpProviderResponse.$_createMessage)
    ..aOM<CustomAcpProviderSummary>(1, _omitFieldNames ? '' : 'provider',
        subBuilder: CustomAcpProviderSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertCustomAcpProviderResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertCustomAcpProviderResponse copyWith(
          void Function(UpsertCustomAcpProviderResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertCustomAcpProviderResponse))
          as UpsertCustomAcpProviderResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertCustomAcpProviderResponse() / UpsertCustomAcpProviderResponse.new instead')
  static UpsertCustomAcpProviderResponse create() =>
      UpsertCustomAcpProviderResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertCustomAcpProviderResponse._();
  @$core.override
  UpsertCustomAcpProviderResponse createEmptyInstance() =>
      UpsertCustomAcpProviderResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertCustomAcpProviderResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertCustomAcpProviderResponse>(
          UpsertCustomAcpProviderResponse.$_createMessage);
  static UpsertCustomAcpProviderResponse? _defaultInstance;

  @$pb.TagNumber(1)
  CustomAcpProviderSummary get provider => $_getN(0);
  @$pb.TagNumber(1)
  set provider(CustomAcpProviderSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProvider() => $_has(0);
  @$pb.TagNumber(1)
  void clearProvider() => $_clearField(1);
  @$pb.TagNumber(1)
  CustomAcpProviderSummary ensureProvider() => $_ensure(0);
}

class DeleteCustomAcpProviderRequest extends $pb.GeneratedMessage {
  factory DeleteCustomAcpProviderRequest({
    $core.String? providerId,
  }) {
    final result = DeleteCustomAcpProviderRequest._();
    if (providerId != null) result.providerId = providerId;
    return result;
  }

  DeleteCustomAcpProviderRequest._();

  factory DeleteCustomAcpProviderRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCustomAcpProviderRequest()..mergeFromBuffer(data, registry);
  factory DeleteCustomAcpProviderRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCustomAcpProviderRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteCustomAcpProviderRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteCustomAcpProviderRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCustomAcpProviderRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCustomAcpProviderRequest copyWith(
          void Function(DeleteCustomAcpProviderRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteCustomAcpProviderRequest))
          as DeleteCustomAcpProviderRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteCustomAcpProviderRequest() / DeleteCustomAcpProviderRequest.new instead')
  static DeleteCustomAcpProviderRequest create() =>
      DeleteCustomAcpProviderRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteCustomAcpProviderRequest._();
  @$core.override
  DeleteCustomAcpProviderRequest createEmptyInstance() =>
      DeleteCustomAcpProviderRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteCustomAcpProviderRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteCustomAcpProviderRequest>(
          DeleteCustomAcpProviderRequest.$_createMessage);
  static DeleteCustomAcpProviderRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);
}

class DeleteCustomAcpProviderResponse extends $pb.GeneratedMessage {
  factory DeleteCustomAcpProviderResponse({
    $core.bool? deleted,
  }) {
    final result = DeleteCustomAcpProviderResponse._();
    if (deleted != null) result.deleted = deleted;
    return result;
  }

  DeleteCustomAcpProviderResponse._();

  factory DeleteCustomAcpProviderResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCustomAcpProviderResponse()..mergeFromBuffer(data, registry);
  factory DeleteCustomAcpProviderResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCustomAcpProviderResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteCustomAcpProviderResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteCustomAcpProviderResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCustomAcpProviderResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCustomAcpProviderResponse copyWith(
          void Function(DeleteCustomAcpProviderResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteCustomAcpProviderResponse))
          as DeleteCustomAcpProviderResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteCustomAcpProviderResponse() / DeleteCustomAcpProviderResponse.new instead')
  static DeleteCustomAcpProviderResponse create() =>
      DeleteCustomAcpProviderResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteCustomAcpProviderResponse._();
  @$core.override
  DeleteCustomAcpProviderResponse createEmptyInstance() =>
      DeleteCustomAcpProviderResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteCustomAcpProviderResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteCustomAcpProviderResponse>(
          DeleteCustomAcpProviderResponse.$_createMessage);
  static DeleteCustomAcpProviderResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);
}

class GetIdentityRequest extends $pb.GeneratedMessage {
  factory GetIdentityRequest() => GetIdentityRequest._();

  GetIdentityRequest._();

  factory GetIdentityRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetIdentityRequest()..mergeFromBuffer(data, registry);
  factory GetIdentityRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetIdentityRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetIdentityRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetIdentityRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetIdentityRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetIdentityRequest copyWith(void Function(GetIdentityRequest) updates) =>
      super.copyWith((message) => updates(message as GetIdentityRequest))
          as GetIdentityRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetIdentityRequest() / GetIdentityRequest.new instead')
  static GetIdentityRequest create() => GetIdentityRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetIdentityRequest._();
  @$core.override
  GetIdentityRequest createEmptyInstance() => GetIdentityRequest._();
  @$core.pragma('dart2js:noInline')
  static GetIdentityRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetIdentityRequest>(
          GetIdentityRequest.$_createMessage);
  static GetIdentityRequest? _defaultInstance;
}

class GetIdentityResponse extends $pb.GeneratedMessage {
  factory GetIdentityResponse({
    $core.String? daemonId,
    $core.String? hostHash,
    $core.String? hostname,
    $core.String? staticPublicKeyHex,
    $core.String? staticPublicKeyFingerprint,
    $core.String? directCertSha256,
  }) {
    final result = GetIdentityResponse._();
    if (daemonId != null) result.daemonId = daemonId;
    if (hostHash != null) result.hostHash = hostHash;
    if (hostname != null) result.hostname = hostname;
    if (staticPublicKeyHex != null)
      result.staticPublicKeyHex = staticPublicKeyHex;
    if (staticPublicKeyFingerprint != null)
      result.staticPublicKeyFingerprint = staticPublicKeyFingerprint;
    if (directCertSha256 != null) result.directCertSha256 = directCertSha256;
    return result;
  }

  GetIdentityResponse._();

  factory GetIdentityResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetIdentityResponse()..mergeFromBuffer(data, registry);
  factory GetIdentityResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetIdentityResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetIdentityResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetIdentityResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonId')
    ..aOS(2, _omitFieldNames ? '' : 'hostHash')
    ..aOS(3, _omitFieldNames ? '' : 'hostname')
    ..aOS(4, _omitFieldNames ? '' : 'staticPublicKeyHex')
    ..aOS(5, _omitFieldNames ? '' : 'staticPublicKeyFingerprint')
    ..aOS(6, _omitFieldNames ? '' : 'directCertSha256')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetIdentityResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetIdentityResponse copyWith(void Function(GetIdentityResponse) updates) =>
      super.copyWith((message) => updates(message as GetIdentityResponse))
          as GetIdentityResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetIdentityResponse() / GetIdentityResponse.new instead')
  static GetIdentityResponse create() => GetIdentityResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetIdentityResponse._();
  @$core.override
  GetIdentityResponse createEmptyInstance() => GetIdentityResponse._();
  @$core.pragma('dart2js:noInline')
  static GetIdentityResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetIdentityResponse>(
          GetIdentityResponse.$_createMessage);
  static GetIdentityResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonId => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get hostHash => $_getSZ(1);
  @$pb.TagNumber(2)
  set hostHash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHostHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearHostHash() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get hostname => $_getSZ(2);
  @$pb.TagNumber(3)
  set hostname($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHostname() => $_has(2);
  @$pb.TagNumber(3)
  void clearHostname() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get staticPublicKeyHex => $_getSZ(3);
  @$pb.TagNumber(4)
  set staticPublicKeyHex($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStaticPublicKeyHex() => $_has(3);
  @$pb.TagNumber(4)
  void clearStaticPublicKeyHex() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get staticPublicKeyFingerprint => $_getSZ(4);
  @$pb.TagNumber(5)
  set staticPublicKeyFingerprint($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStaticPublicKeyFingerprint() => $_has(4);
  @$pb.TagNumber(5)
  void clearStaticPublicKeyFingerprint() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get directCertSha256 => $_getSZ(5);
  @$pb.TagNumber(6)
  set directCertSha256($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDirectCertSha256() => $_has(5);
  @$pb.TagNumber(6)
  void clearDirectCertSha256() => $_clearField(6);
}

class DiagnosticCheck extends $pb.GeneratedMessage {
  factory DiagnosticCheck({
    $core.String? name,
    $core.String? status,
    $core.String? message,
  }) {
    final result = DiagnosticCheck._();
    if (name != null) result.name = name;
    if (status != null) result.status = status;
    if (message != null) result.message = message;
    return result;
  }

  DiagnosticCheck._();

  factory DiagnosticCheck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiagnosticCheck()..mergeFromBuffer(data, registry);
  factory DiagnosticCheck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiagnosticCheck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DiagnosticCheck',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DiagnosticCheck.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'status')
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiagnosticCheck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiagnosticCheck copyWith(void Function(DiagnosticCheck) updates) =>
      super.copyWith((message) => updates(message as DiagnosticCheck))
          as DiagnosticCheck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DiagnosticCheck() / DiagnosticCheck.new instead')
  static DiagnosticCheck create() => DiagnosticCheck._();
  static $pb.GeneratedMessage $_createMessage() => DiagnosticCheck._();
  @$core.override
  DiagnosticCheck createEmptyInstance() => DiagnosticCheck._();
  @$core.pragma('dart2js:noInline')
  static DiagnosticCheck getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DiagnosticCheck>(
          DiagnosticCheck.$_createMessage);
  static DiagnosticCheck? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get status => $_getSZ(1);
  @$pb.TagNumber(2)
  set status($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);
}

class GetDiagnosticsRequest extends $pb.GeneratedMessage {
  factory GetDiagnosticsRequest() => GetDiagnosticsRequest._();

  GetDiagnosticsRequest._();

  factory GetDiagnosticsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDiagnosticsRequest()..mergeFromBuffer(data, registry);
  factory GetDiagnosticsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDiagnosticsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDiagnosticsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetDiagnosticsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDiagnosticsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDiagnosticsRequest copyWith(
          void Function(GetDiagnosticsRequest) updates) =>
      super.copyWith((message) => updates(message as GetDiagnosticsRequest))
          as GetDiagnosticsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetDiagnosticsRequest() / GetDiagnosticsRequest.new instead')
  static GetDiagnosticsRequest create() => GetDiagnosticsRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetDiagnosticsRequest._();
  @$core.override
  GetDiagnosticsRequest createEmptyInstance() => GetDiagnosticsRequest._();
  @$core.pragma('dart2js:noInline')
  static GetDiagnosticsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetDiagnosticsRequest>(
          GetDiagnosticsRequest.$_createMessage);
  static GetDiagnosticsRequest? _defaultInstance;
}

class GetDiagnosticsResponse extends $pb.GeneratedMessage {
  factory GetDiagnosticsResponse({
    $core.String? daemonDir,
    $core.String? socketPath,
    $core.String? databasePath,
    $core.bool? databaseOk,
    $1.InstructionSource? instructionSource,
    $core.String? instructionPath,
    $core.String? instructionError,
    $core.Iterable<DiagnosticCheck>? checks,
  }) {
    final result = GetDiagnosticsResponse._();
    if (daemonDir != null) result.daemonDir = daemonDir;
    if (socketPath != null) result.socketPath = socketPath;
    if (databasePath != null) result.databasePath = databasePath;
    if (databaseOk != null) result.databaseOk = databaseOk;
    if (instructionSource != null) result.instructionSource = instructionSource;
    if (instructionPath != null) result.instructionPath = instructionPath;
    if (instructionError != null) result.instructionError = instructionError;
    if (checks != null) result.checks.addAll(checks);
    return result;
  }

  GetDiagnosticsResponse._();

  factory GetDiagnosticsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDiagnosticsResponse()..mergeFromBuffer(data, registry);
  factory GetDiagnosticsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDiagnosticsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDiagnosticsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetDiagnosticsResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'daemonDir')
    ..aOS(2, _omitFieldNames ? '' : 'socketPath')
    ..aOS(3, _omitFieldNames ? '' : 'databasePath')
    ..aOB(4, _omitFieldNames ? '' : 'databaseOk')
    ..aE<$1.InstructionSource>(5, _omitFieldNames ? '' : 'instructionSource',
        enumValues: $1.InstructionSource.values)
    ..aOS(6, _omitFieldNames ? '' : 'instructionPath')
    ..aOS(7, _omitFieldNames ? '' : 'instructionError')
    ..pPM<DiagnosticCheck>(8, _omitFieldNames ? '' : 'checks',
        subBuilder: DiagnosticCheck.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDiagnosticsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDiagnosticsResponse copyWith(
          void Function(GetDiagnosticsResponse) updates) =>
      super.copyWith((message) => updates(message as GetDiagnosticsResponse))
          as GetDiagnosticsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetDiagnosticsResponse() / GetDiagnosticsResponse.new instead')
  static GetDiagnosticsResponse create() => GetDiagnosticsResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetDiagnosticsResponse._();
  @$core.override
  GetDiagnosticsResponse createEmptyInstance() => GetDiagnosticsResponse._();
  @$core.pragma('dart2js:noInline')
  static GetDiagnosticsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetDiagnosticsResponse>(
          GetDiagnosticsResponse.$_createMessage);
  static GetDiagnosticsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get daemonDir => $_getSZ(0);
  @$pb.TagNumber(1)
  set daemonDir($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDaemonDir() => $_has(0);
  @$pb.TagNumber(1)
  void clearDaemonDir() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get socketPath => $_getSZ(1);
  @$pb.TagNumber(2)
  set socketPath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSocketPath() => $_has(1);
  @$pb.TagNumber(2)
  void clearSocketPath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get databasePath => $_getSZ(2);
  @$pb.TagNumber(3)
  set databasePath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDatabasePath() => $_has(2);
  @$pb.TagNumber(3)
  void clearDatabasePath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get databaseOk => $_getBF(3);
  @$pb.TagNumber(4)
  set databaseOk($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDatabaseOk() => $_has(3);
  @$pb.TagNumber(4)
  void clearDatabaseOk() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.InstructionSource get instructionSource => $_getN(4);
  @$pb.TagNumber(5)
  set instructionSource($1.InstructionSource value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasInstructionSource() => $_has(4);
  @$pb.TagNumber(5)
  void clearInstructionSource() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get instructionPath => $_getSZ(5);
  @$pb.TagNumber(6)
  set instructionPath($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInstructionPath() => $_has(5);
  @$pb.TagNumber(6)
  void clearInstructionPath() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get instructionError => $_getSZ(6);
  @$pb.TagNumber(7)
  set instructionError($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasInstructionError() => $_has(6);
  @$pb.TagNumber(7)
  void clearInstructionError() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<DiagnosticCheck> get checks => $_getList(7);
}

class ExportDiagnosticLogsRequest extends $pb.GeneratedMessage {
  factory ExportDiagnosticLogsRequest({
    $fixnum.Int64? sinceUnixMs,
    $core.int? maxTotalBytes,
    $core.bool? includePluginLogs,
    $core.bool? includeDiagnostics,
    $core.bool? maskHomeDir,
  }) {
    final result = ExportDiagnosticLogsRequest._();
    if (sinceUnixMs != null) result.sinceUnixMs = sinceUnixMs;
    if (maxTotalBytes != null) result.maxTotalBytes = maxTotalBytes;
    if (includePluginLogs != null) result.includePluginLogs = includePluginLogs;
    if (includeDiagnostics != null)
      result.includeDiagnostics = includeDiagnostics;
    if (maskHomeDir != null) result.maskHomeDir = maskHomeDir;
    return result;
  }

  ExportDiagnosticLogsRequest._();

  factory ExportDiagnosticLogsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportDiagnosticLogsRequest()..mergeFromBuffer(data, registry);
  factory ExportDiagnosticLogsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportDiagnosticLogsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExportDiagnosticLogsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ExportDiagnosticLogsRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'sinceUnixMs')
    ..aI(2, _omitFieldNames ? '' : 'maxTotalBytes',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(3, _omitFieldNames ? '' : 'includePluginLogs')
    ..aOB(4, _omitFieldNames ? '' : 'includeDiagnostics')
    ..aOB(5, _omitFieldNames ? '' : 'maskHomeDir')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportDiagnosticLogsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportDiagnosticLogsRequest copyWith(
          void Function(ExportDiagnosticLogsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ExportDiagnosticLogsRequest))
          as ExportDiagnosticLogsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExportDiagnosticLogsRequest() / ExportDiagnosticLogsRequest.new instead')
  static ExportDiagnosticLogsRequest create() =>
      ExportDiagnosticLogsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExportDiagnosticLogsRequest._();
  @$core.override
  ExportDiagnosticLogsRequest createEmptyInstance() =>
      ExportDiagnosticLogsRequest._();
  @$core.pragma('dart2js:noInline')
  static ExportDiagnosticLogsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExportDiagnosticLogsRequest>(
          ExportDiagnosticLogsRequest.$_createMessage);
  static ExportDiagnosticLogsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get sinceUnixMs => $_getI64(0);
  @$pb.TagNumber(1)
  set sinceUnixMs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSinceUnixMs() => $_has(0);
  @$pb.TagNumber(1)
  void clearSinceUnixMs() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get maxTotalBytes => $_getIZ(1);
  @$pb.TagNumber(2)
  set maxTotalBytes($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxTotalBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxTotalBytes() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get includePluginLogs => $_getBF(2);
  @$pb.TagNumber(3)
  set includePluginLogs($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludePluginLogs() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncludePluginLogs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get includeDiagnostics => $_getBF(3);
  @$pb.TagNumber(4)
  set includeDiagnostics($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIncludeDiagnostics() => $_has(3);
  @$pb.TagNumber(4)
  void clearIncludeDiagnostics() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get maskHomeDir => $_getBF(4);
  @$pb.TagNumber(5)
  set maskHomeDir($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaskHomeDir() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaskHomeDir() => $_clearField(5);
}

class DiagnosticLogFile extends $pb.GeneratedMessage {
  factory DiagnosticLogFile({
    $core.String? name,
    $core.String? content,
    $fixnum.Int64? originalBytes,
    $core.bool? truncated,
    $core.int? redactionCount,
    $fixnum.Int64? modifiedUnixMs,
  }) {
    final result = DiagnosticLogFile._();
    if (name != null) result.name = name;
    if (content != null) result.content = content;
    if (originalBytes != null) result.originalBytes = originalBytes;
    if (truncated != null) result.truncated = truncated;
    if (redactionCount != null) result.redactionCount = redactionCount;
    if (modifiedUnixMs != null) result.modifiedUnixMs = modifiedUnixMs;
    return result;
  }

  DiagnosticLogFile._();

  factory DiagnosticLogFile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiagnosticLogFile()..mergeFromBuffer(data, registry);
  factory DiagnosticLogFile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiagnosticLogFile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DiagnosticLogFile',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DiagnosticLogFile.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'content')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'originalBytes', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(4, _omitFieldNames ? '' : 'truncated')
    ..aI(5, _omitFieldNames ? '' : 'redactionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aInt64(6, _omitFieldNames ? '' : 'modifiedUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiagnosticLogFile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiagnosticLogFile copyWith(void Function(DiagnosticLogFile) updates) =>
      super.copyWith((message) => updates(message as DiagnosticLogFile))
          as DiagnosticLogFile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DiagnosticLogFile() / DiagnosticLogFile.new instead')
  static DiagnosticLogFile create() => DiagnosticLogFile._();
  static $pb.GeneratedMessage $_createMessage() => DiagnosticLogFile._();
  @$core.override
  DiagnosticLogFile createEmptyInstance() => DiagnosticLogFile._();
  @$core.pragma('dart2js:noInline')
  static DiagnosticLogFile getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DiagnosticLogFile>(
          DiagnosticLogFile.$_createMessage);
  static DiagnosticLogFile? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get content => $_getSZ(1);
  @$pb.TagNumber(2)
  set content($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get originalBytes => $_getI64(2);
  @$pb.TagNumber(3)
  set originalBytes($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOriginalBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearOriginalBytes() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get truncated => $_getBF(3);
  @$pb.TagNumber(4)
  set truncated($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTruncated() => $_has(3);
  @$pb.TagNumber(4)
  void clearTruncated() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get redactionCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set redactionCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRedactionCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearRedactionCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get modifiedUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set modifiedUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasModifiedUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearModifiedUnixMs() => $_clearField(6);
}

class ExportDiagnosticLogsResponse extends $pb.GeneratedMessage {
  factory ExportDiagnosticLogsResponse({
    $fixnum.Int64? generatedAtUnixMs,
    $core.String? daemonId,
    $core.String? daemonVersion,
    $core.String? daemonEpoch,
    $core.String? goos,
    $core.String? goarch,
    $core.Iterable<DiagnosticLogFile>? files,
    GetDiagnosticsResponse? diagnostics,
    $core.Iterable<$core.String>? warnings,
    $core.int? totalRedactionCount,
  }) {
    final result = ExportDiagnosticLogsResponse._();
    if (generatedAtUnixMs != null) result.generatedAtUnixMs = generatedAtUnixMs;
    if (daemonId != null) result.daemonId = daemonId;
    if (daemonVersion != null) result.daemonVersion = daemonVersion;
    if (daemonEpoch != null) result.daemonEpoch = daemonEpoch;
    if (goos != null) result.goos = goos;
    if (goarch != null) result.goarch = goarch;
    if (files != null) result.files.addAll(files);
    if (diagnostics != null) result.diagnostics = diagnostics;
    if (warnings != null) result.warnings.addAll(warnings);
    if (totalRedactionCount != null)
      result.totalRedactionCount = totalRedactionCount;
    return result;
  }

  ExportDiagnosticLogsResponse._();

  factory ExportDiagnosticLogsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportDiagnosticLogsResponse()..mergeFromBuffer(data, registry);
  factory ExportDiagnosticLogsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportDiagnosticLogsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExportDiagnosticLogsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ExportDiagnosticLogsResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'generatedAtUnixMs')
    ..aOS(2, _omitFieldNames ? '' : 'daemonId')
    ..aOS(3, _omitFieldNames ? '' : 'daemonVersion')
    ..aOS(4, _omitFieldNames ? '' : 'daemonEpoch')
    ..aOS(5, _omitFieldNames ? '' : 'goos')
    ..aOS(6, _omitFieldNames ? '' : 'goarch')
    ..pPM<DiagnosticLogFile>(7, _omitFieldNames ? '' : 'files',
        subBuilder: DiagnosticLogFile.$_createMessage)
    ..aOM<GetDiagnosticsResponse>(8, _omitFieldNames ? '' : 'diagnostics',
        subBuilder: GetDiagnosticsResponse.$_createMessage)
    ..pPS(9, _omitFieldNames ? '' : 'warnings')
    ..aI(10, _omitFieldNames ? '' : 'totalRedactionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportDiagnosticLogsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportDiagnosticLogsResponse copyWith(
          void Function(ExportDiagnosticLogsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ExportDiagnosticLogsResponse))
          as ExportDiagnosticLogsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExportDiagnosticLogsResponse() / ExportDiagnosticLogsResponse.new instead')
  static ExportDiagnosticLogsResponse create() =>
      ExportDiagnosticLogsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExportDiagnosticLogsResponse._();
  @$core.override
  ExportDiagnosticLogsResponse createEmptyInstance() =>
      ExportDiagnosticLogsResponse._();
  @$core.pragma('dart2js:noInline')
  static ExportDiagnosticLogsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExportDiagnosticLogsResponse>(
          ExportDiagnosticLogsResponse.$_createMessage);
  static ExportDiagnosticLogsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get generatedAtUnixMs => $_getI64(0);
  @$pb.TagNumber(1)
  set generatedAtUnixMs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGeneratedAtUnixMs() => $_has(0);
  @$pb.TagNumber(1)
  void clearGeneratedAtUnixMs() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get daemonId => $_getSZ(1);
  @$pb.TagNumber(2)
  set daemonId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDaemonId() => $_has(1);
  @$pb.TagNumber(2)
  void clearDaemonId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get daemonVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set daemonVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDaemonVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearDaemonVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get daemonEpoch => $_getSZ(3);
  @$pb.TagNumber(4)
  set daemonEpoch($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDaemonEpoch() => $_has(3);
  @$pb.TagNumber(4)
  void clearDaemonEpoch() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get goos => $_getSZ(4);
  @$pb.TagNumber(5)
  set goos($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGoos() => $_has(4);
  @$pb.TagNumber(5)
  void clearGoos() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get goarch => $_getSZ(5);
  @$pb.TagNumber(6)
  set goarch($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGoarch() => $_has(5);
  @$pb.TagNumber(6)
  void clearGoarch() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<DiagnosticLogFile> get files => $_getList(6);

  @$pb.TagNumber(8)
  GetDiagnosticsResponse get diagnostics => $_getN(7);
  @$pb.TagNumber(8)
  set diagnostics(GetDiagnosticsResponse value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasDiagnostics() => $_has(7);
  @$pb.TagNumber(8)
  void clearDiagnostics() => $_clearField(8);
  @$pb.TagNumber(8)
  GetDiagnosticsResponse ensureDiagnostics() => $_ensure(7);

  @$pb.TagNumber(9)
  $pb.PbList<$core.String> get warnings => $_getList(8);

  @$pb.TagNumber(10)
  $core.int get totalRedactionCount => $_getIZ(9);
  @$pb.TagNumber(10)
  set totalRedactionCount($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasTotalRedactionCount() => $_has(9);
  @$pb.TagNumber(10)
  void clearTotalRedactionCount() => $_clearField(10);
}

class HubRelayEndpointStatus extends $pb.GeneratedMessage {
  factory HubRelayEndpointStatus({
    $core.String? hubEndpoint,
    $core.bool? configured,
    $core.String? state,
    $core.String? lastReason,
    $core.String? tokenPrefix,
  }) {
    final result = HubRelayEndpointStatus._();
    if (hubEndpoint != null) result.hubEndpoint = hubEndpoint;
    if (configured != null) result.configured = configured;
    if (state != null) result.state = state;
    if (lastReason != null) result.lastReason = lastReason;
    if (tokenPrefix != null) result.tokenPrefix = tokenPrefix;
    return result;
  }

  HubRelayEndpointStatus._();

  factory HubRelayEndpointStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HubRelayEndpointStatus()..mergeFromBuffer(data, registry);
  factory HubRelayEndpointStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HubRelayEndpointStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HubRelayEndpointStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HubRelayEndpointStatus.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'hubEndpoint')
    ..aOB(2, _omitFieldNames ? '' : 'configured')
    ..aOS(3, _omitFieldNames ? '' : 'state')
    ..aOS(4, _omitFieldNames ? '' : 'lastReason')
    ..aOS(5, _omitFieldNames ? '' : 'tokenPrefix')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HubRelayEndpointStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HubRelayEndpointStatus copyWith(
          void Function(HubRelayEndpointStatus) updates) =>
      super.copyWith((message) => updates(message as HubRelayEndpointStatus))
          as HubRelayEndpointStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use HubRelayEndpointStatus() / HubRelayEndpointStatus.new instead')
  static HubRelayEndpointStatus create() => HubRelayEndpointStatus._();
  static $pb.GeneratedMessage $_createMessage() => HubRelayEndpointStatus._();
  @$core.override
  HubRelayEndpointStatus createEmptyInstance() => HubRelayEndpointStatus._();
  @$core.pragma('dart2js:noInline')
  static HubRelayEndpointStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HubRelayEndpointStatus>(
          HubRelayEndpointStatus.$_createMessage);
  static HubRelayEndpointStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get hubEndpoint => $_getSZ(0);
  @$pb.TagNumber(1)
  set hubEndpoint($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHubEndpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearHubEndpoint() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get configured => $_getBF(1);
  @$pb.TagNumber(2)
  set configured($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasConfigured() => $_has(1);
  @$pb.TagNumber(2)
  void clearConfigured() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get state => $_getSZ(2);
  @$pb.TagNumber(3)
  set state($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get lastReason => $_getSZ(3);
  @$pb.TagNumber(4)
  set lastReason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLastReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearLastReason() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get tokenPrefix => $_getSZ(4);
  @$pb.TagNumber(5)
  set tokenPrefix($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTokenPrefix() => $_has(4);
  @$pb.TagNumber(5)
  void clearTokenPrefix() => $_clearField(5);
}

class SetHubRelayConfigRequest extends $pb.GeneratedMessage {
  factory SetHubRelayConfigRequest({
    $core.String? hubEndpoint,
    $core.String? relayToken,
    $core.bool? clear_3,
    $core.String? replaceHubEndpoint,
  }) {
    final result = SetHubRelayConfigRequest._();
    if (hubEndpoint != null) result.hubEndpoint = hubEndpoint;
    if (relayToken != null) result.relayToken = relayToken;
    if (clear_3 != null) result.clear_3 = clear_3;
    if (replaceHubEndpoint != null)
      result.replaceHubEndpoint = replaceHubEndpoint;
    return result;
  }

  SetHubRelayConfigRequest._();

  factory SetHubRelayConfigRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetHubRelayConfigRequest()..mergeFromBuffer(data, registry);
  factory SetHubRelayConfigRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetHubRelayConfigRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetHubRelayConfigRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetHubRelayConfigRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'hubEndpoint')
    ..aOS(2, _omitFieldNames ? '' : 'relayToken')
    ..aOB(3, _omitFieldNames ? '' : 'clear')
    ..aOS(4, _omitFieldNames ? '' : 'replaceHubEndpoint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHubRelayConfigRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHubRelayConfigRequest copyWith(
          void Function(SetHubRelayConfigRequest) updates) =>
      super.copyWith((message) => updates(message as SetHubRelayConfigRequest))
          as SetHubRelayConfigRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetHubRelayConfigRequest() / SetHubRelayConfigRequest.new instead')
  static SetHubRelayConfigRequest create() => SetHubRelayConfigRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetHubRelayConfigRequest._();
  @$core.override
  SetHubRelayConfigRequest createEmptyInstance() =>
      SetHubRelayConfigRequest._();
  @$core.pragma('dart2js:noInline')
  static SetHubRelayConfigRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetHubRelayConfigRequest>(
          SetHubRelayConfigRequest.$_createMessage);
  static SetHubRelayConfigRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get hubEndpoint => $_getSZ(0);
  @$pb.TagNumber(1)
  set hubEndpoint($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHubEndpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearHubEndpoint() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get relayToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set relayToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRelayToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearRelayToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get clear_3 => $_getBF(2);
  @$pb.TagNumber(3)
  set clear_3($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClear_3() => $_has(2);
  @$pb.TagNumber(3)
  void clearClear_3() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get replaceHubEndpoint => $_getSZ(3);
  @$pb.TagNumber(4)
  set replaceHubEndpoint($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReplaceHubEndpoint() => $_has(3);
  @$pb.TagNumber(4)
  void clearReplaceHubEndpoint() => $_clearField(4);
}

class SetHubRelayConfigResponse extends $pb.GeneratedMessage {
  factory SetHubRelayConfigResponse({
    GetHubRelayStatusResponse? status,
  }) {
    final result = SetHubRelayConfigResponse._();
    if (status != null) result.status = status;
    return result;
  }

  SetHubRelayConfigResponse._();

  factory SetHubRelayConfigResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetHubRelayConfigResponse()..mergeFromBuffer(data, registry);
  factory SetHubRelayConfigResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetHubRelayConfigResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetHubRelayConfigResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetHubRelayConfigResponse.$_createMessage)
    ..aOM<GetHubRelayStatusResponse>(1, _omitFieldNames ? '' : 'status',
        subBuilder: GetHubRelayStatusResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHubRelayConfigResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHubRelayConfigResponse copyWith(
          void Function(SetHubRelayConfigResponse) updates) =>
      super.copyWith((message) => updates(message as SetHubRelayConfigResponse))
          as SetHubRelayConfigResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetHubRelayConfigResponse() / SetHubRelayConfigResponse.new instead')
  static SetHubRelayConfigResponse create() => SetHubRelayConfigResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetHubRelayConfigResponse._();
  @$core.override
  SetHubRelayConfigResponse createEmptyInstance() =>
      SetHubRelayConfigResponse._();
  @$core.pragma('dart2js:noInline')
  static SetHubRelayConfigResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetHubRelayConfigResponse>(
          SetHubRelayConfigResponse.$_createMessage);
  static SetHubRelayConfigResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GetHubRelayStatusResponse get status => $_getN(0);
  @$pb.TagNumber(1)
  set status(GetHubRelayStatusResponse value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);
  @$pb.TagNumber(1)
  GetHubRelayStatusResponse ensureStatus() => $_ensure(0);
}

class GetHubRelayStatusRequest extends $pb.GeneratedMessage {
  factory GetHubRelayStatusRequest() => GetHubRelayStatusRequest._();

  GetHubRelayStatusRequest._();

  factory GetHubRelayStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetHubRelayStatusRequest()..mergeFromBuffer(data, registry);
  factory GetHubRelayStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetHubRelayStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHubRelayStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetHubRelayStatusRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHubRelayStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHubRelayStatusRequest copyWith(
          void Function(GetHubRelayStatusRequest) updates) =>
      super.copyWith((message) => updates(message as GetHubRelayStatusRequest))
          as GetHubRelayStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetHubRelayStatusRequest() / GetHubRelayStatusRequest.new instead')
  static GetHubRelayStatusRequest create() => GetHubRelayStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetHubRelayStatusRequest._();
  @$core.override
  GetHubRelayStatusRequest createEmptyInstance() =>
      GetHubRelayStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static GetHubRelayStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHubRelayStatusRequest>(
          GetHubRelayStatusRequest.$_createMessage);
  static GetHubRelayStatusRequest? _defaultInstance;
}

class GetHubRelayStatusResponse extends $pb.GeneratedMessage {
  factory GetHubRelayStatusResponse({
    $core.bool? configured,
    $core.String? hubEndpoint,
    $core.String? state,
    $core.String? lastReason,
    $core.String? tokenPrefix,
    $core.Iterable<HubRelayEndpointStatus>? hubs,
  }) {
    final result = GetHubRelayStatusResponse._();
    if (configured != null) result.configured = configured;
    if (hubEndpoint != null) result.hubEndpoint = hubEndpoint;
    if (state != null) result.state = state;
    if (lastReason != null) result.lastReason = lastReason;
    if (tokenPrefix != null) result.tokenPrefix = tokenPrefix;
    if (hubs != null) result.hubs.addAll(hubs);
    return result;
  }

  GetHubRelayStatusResponse._();

  factory GetHubRelayStatusResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetHubRelayStatusResponse()..mergeFromBuffer(data, registry);
  factory GetHubRelayStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetHubRelayStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHubRelayStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetHubRelayStatusResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'configured')
    ..aOS(2, _omitFieldNames ? '' : 'hubEndpoint')
    ..aOS(3, _omitFieldNames ? '' : 'state')
    ..aOS(4, _omitFieldNames ? '' : 'lastReason')
    ..aOS(5, _omitFieldNames ? '' : 'tokenPrefix')
    ..pPM<HubRelayEndpointStatus>(6, _omitFieldNames ? '' : 'hubs',
        subBuilder: HubRelayEndpointStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHubRelayStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHubRelayStatusResponse copyWith(
          void Function(GetHubRelayStatusResponse) updates) =>
      super.copyWith((message) => updates(message as GetHubRelayStatusResponse))
          as GetHubRelayStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetHubRelayStatusResponse() / GetHubRelayStatusResponse.new instead')
  static GetHubRelayStatusResponse create() => GetHubRelayStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetHubRelayStatusResponse._();
  @$core.override
  GetHubRelayStatusResponse createEmptyInstance() =>
      GetHubRelayStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static GetHubRelayStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHubRelayStatusResponse>(
          GetHubRelayStatusResponse.$_createMessage);
  static GetHubRelayStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get configured => $_getBF(0);
  @$pb.TagNumber(1)
  set configured($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConfigured() => $_has(0);
  @$pb.TagNumber(1)
  void clearConfigured() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get hubEndpoint => $_getSZ(1);
  @$pb.TagNumber(2)
  set hubEndpoint($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHubEndpoint() => $_has(1);
  @$pb.TagNumber(2)
  void clearHubEndpoint() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get state => $_getSZ(2);
  @$pb.TagNumber(3)
  set state($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get lastReason => $_getSZ(3);
  @$pb.TagNumber(4)
  set lastReason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLastReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearLastReason() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get tokenPrefix => $_getSZ(4);
  @$pb.TagNumber(5)
  set tokenPrefix($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTokenPrefix() => $_has(4);
  @$pb.TagNumber(5)
  void clearTokenPrefix() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<HubRelayEndpointStatus> get hubs => $_getList(5);
}

class TestCapabilityModelRequest extends $pb.GeneratedMessage {
  factory TestCapabilityModelRequest({
    $core.String? providerId,
    $core.String? modelId,
  }) {
    final result = TestCapabilityModelRequest._();
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    return result;
  }

  TestCapabilityModelRequest._();

  factory TestCapabilityModelRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestCapabilityModelRequest()..mergeFromBuffer(data, registry);
  factory TestCapabilityModelRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestCapabilityModelRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TestCapabilityModelRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TestCapabilityModelRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'modelId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestCapabilityModelRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestCapabilityModelRequest copyWith(
          void Function(TestCapabilityModelRequest) updates) =>
      super.copyWith(
              (message) => updates(message as TestCapabilityModelRequest))
          as TestCapabilityModelRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TestCapabilityModelRequest() / TestCapabilityModelRequest.new instead')
  static TestCapabilityModelRequest create() => TestCapabilityModelRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      TestCapabilityModelRequest._();
  @$core.override
  TestCapabilityModelRequest createEmptyInstance() =>
      TestCapabilityModelRequest._();
  @$core.pragma('dart2js:noInline')
  static TestCapabilityModelRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TestCapabilityModelRequest>(
          TestCapabilityModelRequest.$_createMessage);
  static TestCapabilityModelRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelId => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelId() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelId() => $_clearField(2);
}

class TestCapabilityModelResponse extends $pb.GeneratedMessage {
  factory TestCapabilityModelResponse({
    $core.bool? ok,
    $fixnum.Int64? latencyMs,
    $core.String? providerId,
    $core.String? modelId,
    $core.String? errorCode,
    $core.String? message,
    $core.String? detail,
  }) {
    final result = TestCapabilityModelResponse._();
    if (ok != null) result.ok = ok;
    if (latencyMs != null) result.latencyMs = latencyMs;
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    if (errorCode != null) result.errorCode = errorCode;
    if (message != null) result.message = message;
    if (detail != null) result.detail = detail;
    return result;
  }

  TestCapabilityModelResponse._();

  factory TestCapabilityModelResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestCapabilityModelResponse()..mergeFromBuffer(data, registry);
  factory TestCapabilityModelResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestCapabilityModelResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TestCapabilityModelResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TestCapabilityModelResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aInt64(2, _omitFieldNames ? '' : 'latencyMs')
    ..aOS(3, _omitFieldNames ? '' : 'providerId')
    ..aOS(4, _omitFieldNames ? '' : 'modelId')
    ..aOS(5, _omitFieldNames ? '' : 'errorCode')
    ..aOS(6, _omitFieldNames ? '' : 'message')
    ..aOS(7, _omitFieldNames ? '' : 'detail')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestCapabilityModelResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestCapabilityModelResponse copyWith(
          void Function(TestCapabilityModelResponse) updates) =>
      super.copyWith(
              (message) => updates(message as TestCapabilityModelResponse))
          as TestCapabilityModelResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TestCapabilityModelResponse() / TestCapabilityModelResponse.new instead')
  static TestCapabilityModelResponse create() =>
      TestCapabilityModelResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      TestCapabilityModelResponse._();
  @$core.override
  TestCapabilityModelResponse createEmptyInstance() =>
      TestCapabilityModelResponse._();
  @$core.pragma('dart2js:noInline')
  static TestCapabilityModelResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TestCapabilityModelResponse>(
          TestCapabilityModelResponse.$_createMessage);
  static TestCapabilityModelResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get latencyMs => $_getI64(1);
  @$pb.TagNumber(2)
  set latencyMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatencyMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatencyMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get providerId => $_getSZ(2);
  @$pb.TagNumber(3)
  set providerId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProviderId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProviderId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get modelId => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelId() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get errorCode => $_getSZ(4);
  @$pb.TagNumber(5)
  set errorCode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasErrorCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearErrorCode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get message => $_getSZ(5);
  @$pb.TagNumber(6)
  set message($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMessage() => $_has(5);
  @$pb.TagNumber(6)
  void clearMessage() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get detail => $_getSZ(6);
  @$pb.TagNumber(7)
  set detail($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDetail() => $_has(6);
  @$pb.TagNumber(7)
  void clearDetail() => $_clearField(7);
}

class PlatformAIActivityEntry extends $pb.GeneratedMessage {
  factory PlatformAIActivityEntry({
    $core.String? id,
    $core.String? feature,
    $core.String? status,
    $core.String? trigger,
    $core.String? providerId,
    $core.String? modelId,
    $fixnum.Int64? latencyMs,
    $fixnum.Int64? inputTokens,
    $fixnum.Int64? outputTokens,
    $core.String? errorCode,
    $core.String? message,
    $fixnum.Int64? timestampUnixMs,
    $core.Iterable<$core.String>? includedFeatures,
  }) {
    final result = PlatformAIActivityEntry._();
    if (id != null) result.id = id;
    if (feature != null) result.feature = feature;
    if (status != null) result.status = status;
    if (trigger != null) result.trigger = trigger;
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    if (latencyMs != null) result.latencyMs = latencyMs;
    if (inputTokens != null) result.inputTokens = inputTokens;
    if (outputTokens != null) result.outputTokens = outputTokens;
    if (errorCode != null) result.errorCode = errorCode;
    if (message != null) result.message = message;
    if (timestampUnixMs != null) result.timestampUnixMs = timestampUnixMs;
    if (includedFeatures != null)
      result.includedFeatures.addAll(includedFeatures);
    return result;
  }

  PlatformAIActivityEntry._();

  factory PlatformAIActivityEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlatformAIActivityEntry()..mergeFromBuffer(data, registry);
  factory PlatformAIActivityEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlatformAIActivityEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlatformAIActivityEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: PlatformAIActivityEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'feature')
    ..aOS(3, _omitFieldNames ? '' : 'status')
    ..aOS(4, _omitFieldNames ? '' : 'trigger')
    ..aOS(5, _omitFieldNames ? '' : 'providerId')
    ..aOS(6, _omitFieldNames ? '' : 'modelId')
    ..aInt64(7, _omitFieldNames ? '' : 'latencyMs')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'inputTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'outputTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(10, _omitFieldNames ? '' : 'errorCode')
    ..aOS(11, _omitFieldNames ? '' : 'message')
    ..aInt64(12, _omitFieldNames ? '' : 'timestampUnixMs')
    ..pPS(13, _omitFieldNames ? '' : 'includedFeatures')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlatformAIActivityEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlatformAIActivityEntry copyWith(
          void Function(PlatformAIActivityEntry) updates) =>
      super.copyWith((message) => updates(message as PlatformAIActivityEntry))
          as PlatformAIActivityEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PlatformAIActivityEntry() / PlatformAIActivityEntry.new instead')
  static PlatformAIActivityEntry create() => PlatformAIActivityEntry._();
  static $pb.GeneratedMessage $_createMessage() => PlatformAIActivityEntry._();
  @$core.override
  PlatformAIActivityEntry createEmptyInstance() => PlatformAIActivityEntry._();
  @$core.pragma('dart2js:noInline')
  static PlatformAIActivityEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PlatformAIActivityEntry>(
          PlatformAIActivityEntry.$_createMessage);
  static PlatformAIActivityEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get feature => $_getSZ(1);
  @$pb.TagNumber(2)
  set feature($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFeature() => $_has(1);
  @$pb.TagNumber(2)
  void clearFeature() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get status => $_getSZ(2);
  @$pb.TagNumber(3)
  set status($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStatus() => $_has(2);
  @$pb.TagNumber(3)
  void clearStatus() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get trigger => $_getSZ(3);
  @$pb.TagNumber(4)
  set trigger($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTrigger() => $_has(3);
  @$pb.TagNumber(4)
  void clearTrigger() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get providerId => $_getSZ(4);
  @$pb.TagNumber(5)
  set providerId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProviderId() => $_has(4);
  @$pb.TagNumber(5)
  void clearProviderId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get modelId => $_getSZ(5);
  @$pb.TagNumber(6)
  set modelId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasModelId() => $_has(5);
  @$pb.TagNumber(6)
  void clearModelId() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get latencyMs => $_getI64(6);
  @$pb.TagNumber(7)
  set latencyMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLatencyMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearLatencyMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get inputTokens => $_getI64(7);
  @$pb.TagNumber(8)
  set inputTokens($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasInputTokens() => $_has(7);
  @$pb.TagNumber(8)
  void clearInputTokens() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get outputTokens => $_getI64(8);
  @$pb.TagNumber(9)
  set outputTokens($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasOutputTokens() => $_has(8);
  @$pb.TagNumber(9)
  void clearOutputTokens() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get errorCode => $_getSZ(9);
  @$pb.TagNumber(10)
  set errorCode($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasErrorCode() => $_has(9);
  @$pb.TagNumber(10)
  void clearErrorCode() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get message => $_getSZ(10);
  @$pb.TagNumber(11)
  set message($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasMessage() => $_has(10);
  @$pb.TagNumber(11)
  void clearMessage() => $_clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get timestampUnixMs => $_getI64(11);
  @$pb.TagNumber(12)
  set timestampUnixMs($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasTimestampUnixMs() => $_has(11);
  @$pb.TagNumber(12)
  void clearTimestampUnixMs() => $_clearField(12);

  /// 单次对话整理调用实际涵盖的子能力键名列表（供设置页展示对应中文子能力微标）。
  @$pb.TagNumber(13)
  $pb.PbList<$core.String> get includedFeatures => $_getList(12);
}

class GetPlatformAICapabilityStatusRequest extends $pb.GeneratedMessage {
  factory GetPlatformAICapabilityStatusRequest() =>
      GetPlatformAICapabilityStatusRequest._();

  GetPlatformAICapabilityStatusRequest._();

  factory GetPlatformAICapabilityStatusRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPlatformAICapabilityStatusRequest()..mergeFromBuffer(data, registry);
  factory GetPlatformAICapabilityStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPlatformAICapabilityStatusRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPlatformAICapabilityStatusRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetPlatformAICapabilityStatusRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPlatformAICapabilityStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPlatformAICapabilityStatusRequest copyWith(
          void Function(GetPlatformAICapabilityStatusRequest) updates) =>
      super.copyWith((message) =>
              updates(message as GetPlatformAICapabilityStatusRequest))
          as GetPlatformAICapabilityStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetPlatformAICapabilityStatusRequest() / GetPlatformAICapabilityStatusRequest.new instead')
  static GetPlatformAICapabilityStatusRequest create() =>
      GetPlatformAICapabilityStatusRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetPlatformAICapabilityStatusRequest._();
  @$core.override
  GetPlatformAICapabilityStatusRequest createEmptyInstance() =>
      GetPlatformAICapabilityStatusRequest._();
  @$core.pragma('dart2js:noInline')
  static GetPlatformAICapabilityStatusRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              GetPlatformAICapabilityStatusRequest>(
          GetPlatformAICapabilityStatusRequest.$_createMessage);
  static GetPlatformAICapabilityStatusRequest? _defaultInstance;
}

class GetPlatformAICapabilityStatusResponse extends $pb.GeneratedMessage {
  factory GetPlatformAICapabilityStatusResponse({
    $core.bool? enabled,
    $core.bool? modelReady,
    $core.String? providerId,
    $core.String? modelId,
    $core.Iterable<$core.String>? supportedFeatures,
    $core.Iterable<PlatformAIActivityEntry>? recentActivities,
  }) {
    final result = GetPlatformAICapabilityStatusResponse._();
    if (enabled != null) result.enabled = enabled;
    if (modelReady != null) result.modelReady = modelReady;
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    if (supportedFeatures != null)
      result.supportedFeatures.addAll(supportedFeatures);
    if (recentActivities != null)
      result.recentActivities.addAll(recentActivities);
    return result;
  }

  GetPlatformAICapabilityStatusResponse._();

  factory GetPlatformAICapabilityStatusResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPlatformAICapabilityStatusResponse()..mergeFromBuffer(data, registry);
  factory GetPlatformAICapabilityStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPlatformAICapabilityStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPlatformAICapabilityStatusResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance:
          GetPlatformAICapabilityStatusResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aOB(2, _omitFieldNames ? '' : 'modelReady')
    ..aOS(3, _omitFieldNames ? '' : 'providerId')
    ..aOS(4, _omitFieldNames ? '' : 'modelId')
    ..pPS(5, _omitFieldNames ? '' : 'supportedFeatures')
    ..pPM<PlatformAIActivityEntry>(6, _omitFieldNames ? '' : 'recentActivities',
        subBuilder: PlatformAIActivityEntry.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPlatformAICapabilityStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPlatformAICapabilityStatusResponse copyWith(
          void Function(GetPlatformAICapabilityStatusResponse) updates) =>
      super.copyWith((message) =>
              updates(message as GetPlatformAICapabilityStatusResponse))
          as GetPlatformAICapabilityStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetPlatformAICapabilityStatusResponse() / GetPlatformAICapabilityStatusResponse.new instead')
  static GetPlatformAICapabilityStatusResponse create() =>
      GetPlatformAICapabilityStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetPlatformAICapabilityStatusResponse._();
  @$core.override
  GetPlatformAICapabilityStatusResponse createEmptyInstance() =>
      GetPlatformAICapabilityStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static GetPlatformAICapabilityStatusResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              GetPlatformAICapabilityStatusResponse>(
          GetPlatformAICapabilityStatusResponse.$_createMessage);
  static GetPlatformAICapabilityStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get modelReady => $_getBF(1);
  @$pb.TagNumber(2)
  set modelReady($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelReady() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelReady() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get providerId => $_getSZ(2);
  @$pb.TagNumber(3)
  set providerId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProviderId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProviderId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get modelId => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelId() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelId() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get supportedFeatures => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<PlatformAIActivityEntry> get recentActivities => $_getList(5);
}

class ListHarnessAccountsRequest extends $pb.GeneratedMessage {
  factory ListHarnessAccountsRequest({
    $core.String? providerId,
  }) {
    final result = ListHarnessAccountsRequest._();
    if (providerId != null) result.providerId = providerId;
    return result;
  }

  ListHarnessAccountsRequest._();

  factory ListHarnessAccountsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHarnessAccountsRequest()..mergeFromBuffer(data, registry);
  factory ListHarnessAccountsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHarnessAccountsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListHarnessAccountsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListHarnessAccountsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHarnessAccountsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHarnessAccountsRequest copyWith(
          void Function(ListHarnessAccountsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListHarnessAccountsRequest))
          as ListHarnessAccountsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListHarnessAccountsRequest() / ListHarnessAccountsRequest.new instead')
  static ListHarnessAccountsRequest create() => ListHarnessAccountsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListHarnessAccountsRequest._();
  @$core.override
  ListHarnessAccountsRequest createEmptyInstance() =>
      ListHarnessAccountsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListHarnessAccountsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListHarnessAccountsRequest>(
          ListHarnessAccountsRequest.$_createMessage);
  static ListHarnessAccountsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);
}

class ListHarnessAccountsResponse extends $pb.GeneratedMessage {
  factory ListHarnessAccountsResponse({
    $core.String? providerId,
    $core.String? defaultAccountId,
    $core.Iterable<$1.HarnessAccountSummary>? accounts,
  }) {
    final result = ListHarnessAccountsResponse._();
    if (providerId != null) result.providerId = providerId;
    if (defaultAccountId != null) result.defaultAccountId = defaultAccountId;
    if (accounts != null) result.accounts.addAll(accounts);
    return result;
  }

  ListHarnessAccountsResponse._();

  factory ListHarnessAccountsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHarnessAccountsResponse()..mergeFromBuffer(data, registry);
  factory ListHarnessAccountsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHarnessAccountsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListHarnessAccountsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListHarnessAccountsResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'defaultAccountId')
    ..pPM<$1.HarnessAccountSummary>(3, _omitFieldNames ? '' : 'accounts',
        subBuilder: $1.HarnessAccountSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHarnessAccountsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHarnessAccountsResponse copyWith(
          void Function(ListHarnessAccountsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListHarnessAccountsResponse))
          as ListHarnessAccountsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListHarnessAccountsResponse() / ListHarnessAccountsResponse.new instead')
  static ListHarnessAccountsResponse create() =>
      ListHarnessAccountsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListHarnessAccountsResponse._();
  @$core.override
  ListHarnessAccountsResponse createEmptyInstance() =>
      ListHarnessAccountsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListHarnessAccountsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListHarnessAccountsResponse>(
          ListHarnessAccountsResponse.$_createMessage);
  static ListHarnessAccountsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get defaultAccountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set defaultAccountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDefaultAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearDefaultAccountId() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$1.HarnessAccountSummary> get accounts => $_getList(2);
}

class CreateHarnessAccountRequest extends $pb.GeneratedMessage {
  factory CreateHarnessAccountRequest({
    $core.String? providerId,
    $core.String? label,
    $1.HarnessAccountKind? kind,
    $core.String? authMode,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? env,
    $core.bool? copyModelsTemplate,
    $core.bool? setAsDefault,
  }) {
    final result = CreateHarnessAccountRequest._();
    if (providerId != null) result.providerId = providerId;
    if (label != null) result.label = label;
    if (kind != null) result.kind = kind;
    if (authMode != null) result.authMode = authMode;
    if (env != null) result.env.addEntries(env);
    if (copyModelsTemplate != null)
      result.copyModelsTemplate = copyModelsTemplate;
    if (setAsDefault != null) result.setAsDefault = setAsDefault;
    return result;
  }

  CreateHarnessAccountRequest._();

  factory CreateHarnessAccountRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateHarnessAccountRequest()..mergeFromBuffer(data, registry);
  factory CreateHarnessAccountRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateHarnessAccountRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateHarnessAccountRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateHarnessAccountRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aE<$1.HarnessAccountKind>(3, _omitFieldNames ? '' : 'kind',
        enumValues: $1.HarnessAccountKind.values)
    ..aOS(4, _omitFieldNames ? '' : 'authMode')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'env',
        entryClassName: 'CreateHarnessAccountRequest.EnvEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..aOB(6, _omitFieldNames ? '' : 'copyModelsTemplate')
    ..aOB(7, _omitFieldNames ? '' : 'setAsDefault')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateHarnessAccountRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateHarnessAccountRequest copyWith(
          void Function(CreateHarnessAccountRequest) updates) =>
      super.copyWith(
              (message) => updates(message as CreateHarnessAccountRequest))
          as CreateHarnessAccountRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateHarnessAccountRequest() / CreateHarnessAccountRequest.new instead')
  static CreateHarnessAccountRequest create() =>
      CreateHarnessAccountRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateHarnessAccountRequest._();
  @$core.override
  CreateHarnessAccountRequest createEmptyInstance() =>
      CreateHarnessAccountRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateHarnessAccountRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateHarnessAccountRequest>(
          CreateHarnessAccountRequest.$_createMessage);
  static CreateHarnessAccountRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.HarnessAccountKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind($1.HarnessAccountKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get authMode => $_getSZ(3);
  @$pb.TagNumber(4)
  set authMode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get env => $_getMap(4);

  @$pb.TagNumber(6)
  $core.bool get copyModelsTemplate => $_getBF(5);
  @$pb.TagNumber(6)
  set copyModelsTemplate($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCopyModelsTemplate() => $_has(5);
  @$pb.TagNumber(6)
  void clearCopyModelsTemplate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get setAsDefault => $_getBF(6);
  @$pb.TagNumber(7)
  set setAsDefault($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSetAsDefault() => $_has(6);
  @$pb.TagNumber(7)
  void clearSetAsDefault() => $_clearField(7);
}

class CreateHarnessAccountResponse extends $pb.GeneratedMessage {
  factory CreateHarnessAccountResponse({
    $1.HarnessAccountSummary? account,
  }) {
    final result = CreateHarnessAccountResponse._();
    if (account != null) result.account = account;
    return result;
  }

  CreateHarnessAccountResponse._();

  factory CreateHarnessAccountResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateHarnessAccountResponse()..mergeFromBuffer(data, registry);
  factory CreateHarnessAccountResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateHarnessAccountResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateHarnessAccountResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: CreateHarnessAccountResponse.$_createMessage)
    ..aOM<$1.HarnessAccountSummary>(1, _omitFieldNames ? '' : 'account',
        subBuilder: $1.HarnessAccountSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateHarnessAccountResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateHarnessAccountResponse copyWith(
          void Function(CreateHarnessAccountResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CreateHarnessAccountResponse))
          as CreateHarnessAccountResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateHarnessAccountResponse() / CreateHarnessAccountResponse.new instead')
  static CreateHarnessAccountResponse create() =>
      CreateHarnessAccountResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateHarnessAccountResponse._();
  @$core.override
  CreateHarnessAccountResponse createEmptyInstance() =>
      CreateHarnessAccountResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateHarnessAccountResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateHarnessAccountResponse>(
          CreateHarnessAccountResponse.$_createMessage);
  static CreateHarnessAccountResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.HarnessAccountSummary get account => $_getN(0);
  @$pb.TagNumber(1)
  set account($1.HarnessAccountSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAccount() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccount() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.HarnessAccountSummary ensureAccount() => $_ensure(0);
}

class UpdateHarnessAccountRequest extends $pb.GeneratedMessage {
  factory UpdateHarnessAccountRequest({
    $core.String? providerId,
    $core.String? accountId,
    $core.String? label,
    $core.bool? enabled,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? env,
    $core.Iterable<$core.String>? unsetEnvKeys,
  }) {
    final result = UpdateHarnessAccountRequest._();
    if (providerId != null) result.providerId = providerId;
    if (accountId != null) result.accountId = accountId;
    if (label != null) result.label = label;
    if (enabled != null) result.enabled = enabled;
    if (env != null) result.env.addEntries(env);
    if (unsetEnvKeys != null) result.unsetEnvKeys.addAll(unsetEnvKeys);
    return result;
  }

  UpdateHarnessAccountRequest._();

  factory UpdateHarnessAccountRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateHarnessAccountRequest()..mergeFromBuffer(data, registry);
  factory UpdateHarnessAccountRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateHarnessAccountRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateHarnessAccountRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateHarnessAccountRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'accountId')
    ..aOS(3, _omitFieldNames ? '' : 'label')
    ..aOB(4, _omitFieldNames ? '' : 'enabled')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'env',
        entryClassName: 'UpdateHarnessAccountRequest.EnvEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('verdor.core.v1'))
    ..pPS(6, _omitFieldNames ? '' : 'unsetEnvKeys')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateHarnessAccountRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateHarnessAccountRequest copyWith(
          void Function(UpdateHarnessAccountRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateHarnessAccountRequest))
          as UpdateHarnessAccountRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateHarnessAccountRequest() / UpdateHarnessAccountRequest.new instead')
  static UpdateHarnessAccountRequest create() =>
      UpdateHarnessAccountRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateHarnessAccountRequest._();
  @$core.override
  UpdateHarnessAccountRequest createEmptyInstance() =>
      UpdateHarnessAccountRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateHarnessAccountRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateHarnessAccountRequest>(
          UpdateHarnessAccountRequest.$_createMessage);
  static UpdateHarnessAccountRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get accountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set accountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccountId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get label => $_getSZ(2);
  @$pb.TagNumber(3)
  set label($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get enabled => $_getBF(3);
  @$pb.TagNumber(4)
  set enabled($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEnabled() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnabled() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get env => $_getMap(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get unsetEnvKeys => $_getList(5);
}

class UpdateHarnessAccountResponse extends $pb.GeneratedMessage {
  factory UpdateHarnessAccountResponse({
    $1.HarnessAccountSummary? account,
  }) {
    final result = UpdateHarnessAccountResponse._();
    if (account != null) result.account = account;
    return result;
  }

  UpdateHarnessAccountResponse._();

  factory UpdateHarnessAccountResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateHarnessAccountResponse()..mergeFromBuffer(data, registry);
  factory UpdateHarnessAccountResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateHarnessAccountResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateHarnessAccountResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpdateHarnessAccountResponse.$_createMessage)
    ..aOM<$1.HarnessAccountSummary>(1, _omitFieldNames ? '' : 'account',
        subBuilder: $1.HarnessAccountSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateHarnessAccountResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateHarnessAccountResponse copyWith(
          void Function(UpdateHarnessAccountResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateHarnessAccountResponse))
          as UpdateHarnessAccountResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateHarnessAccountResponse() / UpdateHarnessAccountResponse.new instead')
  static UpdateHarnessAccountResponse create() =>
      UpdateHarnessAccountResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateHarnessAccountResponse._();
  @$core.override
  UpdateHarnessAccountResponse createEmptyInstance() =>
      UpdateHarnessAccountResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateHarnessAccountResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateHarnessAccountResponse>(
          UpdateHarnessAccountResponse.$_createMessage);
  static UpdateHarnessAccountResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.HarnessAccountSummary get account => $_getN(0);
  @$pb.TagNumber(1)
  set account($1.HarnessAccountSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAccount() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccount() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.HarnessAccountSummary ensureAccount() => $_ensure(0);
}

class DeleteHarnessAccountRequest extends $pb.GeneratedMessage {
  factory DeleteHarnessAccountRequest({
    $core.String? providerId,
    $core.String? accountId,
    $core.bool? acknowledgeHistorySessions,
  }) {
    final result = DeleteHarnessAccountRequest._();
    if (providerId != null) result.providerId = providerId;
    if (accountId != null) result.accountId = accountId;
    if (acknowledgeHistorySessions != null)
      result.acknowledgeHistorySessions = acknowledgeHistorySessions;
    return result;
  }

  DeleteHarnessAccountRequest._();

  factory DeleteHarnessAccountRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteHarnessAccountRequest()..mergeFromBuffer(data, registry);
  factory DeleteHarnessAccountRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteHarnessAccountRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteHarnessAccountRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteHarnessAccountRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'accountId')
    ..aOB(3, _omitFieldNames ? '' : 'acknowledgeHistorySessions')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteHarnessAccountRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteHarnessAccountRequest copyWith(
          void Function(DeleteHarnessAccountRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteHarnessAccountRequest))
          as DeleteHarnessAccountRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteHarnessAccountRequest() / DeleteHarnessAccountRequest.new instead')
  static DeleteHarnessAccountRequest create() =>
      DeleteHarnessAccountRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteHarnessAccountRequest._();
  @$core.override
  DeleteHarnessAccountRequest createEmptyInstance() =>
      DeleteHarnessAccountRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteHarnessAccountRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteHarnessAccountRequest>(
          DeleteHarnessAccountRequest.$_createMessage);
  static DeleteHarnessAccountRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get accountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set accountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccountId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get acknowledgeHistorySessions => $_getBF(2);
  @$pb.TagNumber(3)
  set acknowledgeHistorySessions($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAcknowledgeHistorySessions() => $_has(2);
  @$pb.TagNumber(3)
  void clearAcknowledgeHistorySessions() => $_clearField(3);
}

class DeleteHarnessAccountResponse extends $pb.GeneratedMessage {
  factory DeleteHarnessAccountResponse({
    $core.bool? deleted,
    $core.String? fallbackDefaultAccountId,
    $core.int? affectedHistorySessionCount,
  }) {
    final result = DeleteHarnessAccountResponse._();
    if (deleted != null) result.deleted = deleted;
    if (fallbackDefaultAccountId != null)
      result.fallbackDefaultAccountId = fallbackDefaultAccountId;
    if (affectedHistorySessionCount != null)
      result.affectedHistorySessionCount = affectedHistorySessionCount;
    return result;
  }

  DeleteHarnessAccountResponse._();

  factory DeleteHarnessAccountResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteHarnessAccountResponse()..mergeFromBuffer(data, registry);
  factory DeleteHarnessAccountResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteHarnessAccountResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteHarnessAccountResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteHarnessAccountResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..aOS(2, _omitFieldNames ? '' : 'fallbackDefaultAccountId')
    ..aI(3, _omitFieldNames ? '' : 'affectedHistorySessionCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteHarnessAccountResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteHarnessAccountResponse copyWith(
          void Function(DeleteHarnessAccountResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteHarnessAccountResponse))
          as DeleteHarnessAccountResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteHarnessAccountResponse() / DeleteHarnessAccountResponse.new instead')
  static DeleteHarnessAccountResponse create() =>
      DeleteHarnessAccountResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteHarnessAccountResponse._();
  @$core.override
  DeleteHarnessAccountResponse createEmptyInstance() =>
      DeleteHarnessAccountResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteHarnessAccountResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteHarnessAccountResponse>(
          DeleteHarnessAccountResponse.$_createMessage);
  static DeleteHarnessAccountResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fallbackDefaultAccountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set fallbackDefaultAccountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFallbackDefaultAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearFallbackDefaultAccountId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get affectedHistorySessionCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set affectedHistorySessionCount($core.int value) =>
      $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAffectedHistorySessionCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAffectedHistorySessionCount() => $_clearField(3);
}

class SetDefaultHarnessAccountRequest extends $pb.GeneratedMessage {
  factory SetDefaultHarnessAccountRequest({
    $core.String? providerId,
    $core.String? accountId,
  }) {
    final result = SetDefaultHarnessAccountRequest._();
    if (providerId != null) result.providerId = providerId;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  SetDefaultHarnessAccountRequest._();

  factory SetDefaultHarnessAccountRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetDefaultHarnessAccountRequest()..mergeFromBuffer(data, registry);
  factory SetDefaultHarnessAccountRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetDefaultHarnessAccountRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetDefaultHarnessAccountRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetDefaultHarnessAccountRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetDefaultHarnessAccountRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetDefaultHarnessAccountRequest copyWith(
          void Function(SetDefaultHarnessAccountRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SetDefaultHarnessAccountRequest))
          as SetDefaultHarnessAccountRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetDefaultHarnessAccountRequest() / SetDefaultHarnessAccountRequest.new instead')
  static SetDefaultHarnessAccountRequest create() =>
      SetDefaultHarnessAccountRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetDefaultHarnessAccountRequest._();
  @$core.override
  SetDefaultHarnessAccountRequest createEmptyInstance() =>
      SetDefaultHarnessAccountRequest._();
  @$core.pragma('dart2js:noInline')
  static SetDefaultHarnessAccountRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetDefaultHarnessAccountRequest>(
          SetDefaultHarnessAccountRequest.$_createMessage);
  static SetDefaultHarnessAccountRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get accountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set accountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccountId() => $_clearField(2);
}

class SetDefaultHarnessAccountResponse extends $pb.GeneratedMessage {
  factory SetDefaultHarnessAccountResponse({
    $core.String? providerId,
    $core.String? defaultAccountId,
  }) {
    final result = SetDefaultHarnessAccountResponse._();
    if (providerId != null) result.providerId = providerId;
    if (defaultAccountId != null) result.defaultAccountId = defaultAccountId;
    return result;
  }

  SetDefaultHarnessAccountResponse._();

  factory SetDefaultHarnessAccountResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetDefaultHarnessAccountResponse()..mergeFromBuffer(data, registry);
  factory SetDefaultHarnessAccountResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetDefaultHarnessAccountResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetDefaultHarnessAccountResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SetDefaultHarnessAccountResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'defaultAccountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetDefaultHarnessAccountResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetDefaultHarnessAccountResponse copyWith(
          void Function(SetDefaultHarnessAccountResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SetDefaultHarnessAccountResponse))
          as SetDefaultHarnessAccountResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetDefaultHarnessAccountResponse() / SetDefaultHarnessAccountResponse.new instead')
  static SetDefaultHarnessAccountResponse create() =>
      SetDefaultHarnessAccountResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetDefaultHarnessAccountResponse._();
  @$core.override
  SetDefaultHarnessAccountResponse createEmptyInstance() =>
      SetDefaultHarnessAccountResponse._();
  @$core.pragma('dart2js:noInline')
  static SetDefaultHarnessAccountResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetDefaultHarnessAccountResponse>(
          SetDefaultHarnessAccountResponse.$_createMessage);
  static SetDefaultHarnessAccountResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get defaultAccountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set defaultAccountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDefaultAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearDefaultAccountId() => $_clearField(2);
}

class GetHarnessThirdPartyModelsRequest extends $pb.GeneratedMessage {
  factory GetHarnessThirdPartyModelsRequest({
    $core.String? providerId,
    $core.String? accountId,
  }) {
    final result = GetHarnessThirdPartyModelsRequest._();
    if (providerId != null) result.providerId = providerId;
    if (accountId != null) result.accountId = accountId;
    return result;
  }

  GetHarnessThirdPartyModelsRequest._();

  factory GetHarnessThirdPartyModelsRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetHarnessThirdPartyModelsRequest()..mergeFromBuffer(data, registry);
  factory GetHarnessThirdPartyModelsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetHarnessThirdPartyModelsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHarnessThirdPartyModelsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetHarnessThirdPartyModelsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'accountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHarnessThirdPartyModelsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHarnessThirdPartyModelsRequest copyWith(
          void Function(GetHarnessThirdPartyModelsRequest) updates) =>
      super.copyWith((message) =>
              updates(message as GetHarnessThirdPartyModelsRequest))
          as GetHarnessThirdPartyModelsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetHarnessThirdPartyModelsRequest() / GetHarnessThirdPartyModelsRequest.new instead')
  static GetHarnessThirdPartyModelsRequest create() =>
      GetHarnessThirdPartyModelsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetHarnessThirdPartyModelsRequest._();
  @$core.override
  GetHarnessThirdPartyModelsRequest createEmptyInstance() =>
      GetHarnessThirdPartyModelsRequest._();
  @$core.pragma('dart2js:noInline')
  static GetHarnessThirdPartyModelsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHarnessThirdPartyModelsRequest>(
          GetHarnessThirdPartyModelsRequest.$_createMessage);
  static GetHarnessThirdPartyModelsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get accountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set accountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccountId() => $_clearField(2);
}

class HarnessThirdPartyProviderEntry extends $pb.GeneratedMessage {
  factory HarnessThirdPartyProviderEntry({
    $core.String? id,
    $core.String? displayName,
    $core.String? baseUrl,
    $core.String? envKey,
    $core.String? wireApi,
    $core.bool? requiresOpenaiAuth,
    $core.bool? hasInlineToken,
    $core.String? inlineTokenHint,
    $core.String? inlineToken_9,
    $core.bool? clearInlineToken,
  }) {
    final result = HarnessThirdPartyProviderEntry._();
    if (id != null) result.id = id;
    if (displayName != null) result.displayName = displayName;
    if (baseUrl != null) result.baseUrl = baseUrl;
    if (envKey != null) result.envKey = envKey;
    if (wireApi != null) result.wireApi = wireApi;
    if (requiresOpenaiAuth != null)
      result.requiresOpenaiAuth = requiresOpenaiAuth;
    if (hasInlineToken != null) result.hasInlineToken = hasInlineToken;
    if (inlineTokenHint != null) result.inlineTokenHint = inlineTokenHint;
    if (inlineToken_9 != null) result.inlineToken_9 = inlineToken_9;
    if (clearInlineToken != null) result.clearInlineToken = clearInlineToken;
    return result;
  }

  HarnessThirdPartyProviderEntry._();

  factory HarnessThirdPartyProviderEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessThirdPartyProviderEntry()..mergeFromBuffer(data, registry);
  factory HarnessThirdPartyProviderEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessThirdPartyProviderEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessThirdPartyProviderEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessThirdPartyProviderEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'baseUrl')
    ..aOS(4, _omitFieldNames ? '' : 'envKey')
    ..aOS(5, _omitFieldNames ? '' : 'wireApi')
    ..aOB(6, _omitFieldNames ? '' : 'requiresOpenaiAuth')
    ..aOB(7, _omitFieldNames ? '' : 'hasInlineToken')
    ..aOS(8, _omitFieldNames ? '' : 'inlineTokenHint')
    ..aOS(9, _omitFieldNames ? '' : 'inlineToken')
    ..aOB(10, _omitFieldNames ? '' : 'clearInlineToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessThirdPartyProviderEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessThirdPartyProviderEntry copyWith(
          void Function(HarnessThirdPartyProviderEntry) updates) =>
      super.copyWith(
              (message) => updates(message as HarnessThirdPartyProviderEntry))
          as HarnessThirdPartyProviderEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use HarnessThirdPartyProviderEntry() / HarnessThirdPartyProviderEntry.new instead')
  static HarnessThirdPartyProviderEntry create() =>
      HarnessThirdPartyProviderEntry._();
  static $pb.GeneratedMessage $_createMessage() =>
      HarnessThirdPartyProviderEntry._();
  @$core.override
  HarnessThirdPartyProviderEntry createEmptyInstance() =>
      HarnessThirdPartyProviderEntry._();
  @$core.pragma('dart2js:noInline')
  static HarnessThirdPartyProviderEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HarnessThirdPartyProviderEntry>(
          HarnessThirdPartyProviderEntry.$_createMessage);
  static HarnessThirdPartyProviderEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get baseUrl => $_getSZ(2);
  @$pb.TagNumber(3)
  set baseUrl($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBaseUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearBaseUrl() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get envKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set envKey($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEnvKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnvKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get wireApi => $_getSZ(4);
  @$pb.TagNumber(5)
  set wireApi($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWireApi() => $_has(4);
  @$pb.TagNumber(5)
  void clearWireApi() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get requiresOpenaiAuth => $_getBF(5);
  @$pb.TagNumber(6)
  set requiresOpenaiAuth($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRequiresOpenaiAuth() => $_has(5);
  @$pb.TagNumber(6)
  void clearRequiresOpenaiAuth() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get hasInlineToken => $_getBF(6);
  @$pb.TagNumber(7)
  set hasInlineToken($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHasInlineToken() => $_has(6);
  @$pb.TagNumber(7)
  void clearHasInlineToken() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get inlineTokenHint => $_getSZ(7);
  @$pb.TagNumber(8)
  set inlineTokenHint($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasInlineTokenHint() => $_has(7);
  @$pb.TagNumber(8)
  void clearInlineTokenHint() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get inlineToken_9 => $_getSZ(8);
  @$pb.TagNumber(9)
  set inlineToken_9($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasInlineToken_9() => $_has(8);
  @$pb.TagNumber(9)
  void clearInlineToken_9() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get clearInlineToken => $_getBF(9);
  @$pb.TagNumber(10)
  set clearInlineToken($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasClearInlineToken() => $_has(9);
  @$pb.TagNumber(10)
  void clearClearInlineToken() => $_clearField(10);
}

class HarnessThirdPartyModelEntry extends $pb.GeneratedMessage {
  factory HarnessThirdPartyModelEntry({
    $core.String? modelId,
    $core.String? displayName,
    $core.String? providerId,
    $core.String? profileName,
    $core.bool? isDefault,
    $core.String? reasoningEffort,
    $core.String? description,
    $fixnum.Int64? contextWindow,
    $core.String? catalogRef,
    $core.String? matchSource,
    $fixnum.Int64? effectiveContextWindow,
    $core.String? cachedDisplayName,
  }) {
    final result = HarnessThirdPartyModelEntry._();
    if (modelId != null) result.modelId = modelId;
    if (displayName != null) result.displayName = displayName;
    if (providerId != null) result.providerId = providerId;
    if (profileName != null) result.profileName = profileName;
    if (isDefault != null) result.isDefault = isDefault;
    if (reasoningEffort != null) result.reasoningEffort = reasoningEffort;
    if (description != null) result.description = description;
    if (contextWindow != null) result.contextWindow = contextWindow;
    if (catalogRef != null) result.catalogRef = catalogRef;
    if (matchSource != null) result.matchSource = matchSource;
    if (effectiveContextWindow != null)
      result.effectiveContextWindow = effectiveContextWindow;
    if (cachedDisplayName != null) result.cachedDisplayName = cachedDisplayName;
    return result;
  }

  HarnessThirdPartyModelEntry._();

  factory HarnessThirdPartyModelEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessThirdPartyModelEntry()..mergeFromBuffer(data, registry);
  factory HarnessThirdPartyModelEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessThirdPartyModelEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessThirdPartyModelEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessThirdPartyModelEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'modelId')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'providerId')
    ..aOS(4, _omitFieldNames ? '' : 'profileName')
    ..aOB(5, _omitFieldNames ? '' : 'isDefault')
    ..aOS(6, _omitFieldNames ? '' : 'reasoningEffort')
    ..aOS(7, _omitFieldNames ? '' : 'description')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'contextWindow', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(9, _omitFieldNames ? '' : 'catalogRef')
    ..aOS(10, _omitFieldNames ? '' : 'matchSource')
    ..a<$fixnum.Int64>(11, _omitFieldNames ? '' : 'effectiveContextWindow',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(12, _omitFieldNames ? '' : 'cachedDisplayName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessThirdPartyModelEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessThirdPartyModelEntry copyWith(
          void Function(HarnessThirdPartyModelEntry) updates) =>
      super.copyWith(
              (message) => updates(message as HarnessThirdPartyModelEntry))
          as HarnessThirdPartyModelEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use HarnessThirdPartyModelEntry() / HarnessThirdPartyModelEntry.new instead')
  static HarnessThirdPartyModelEntry create() =>
      HarnessThirdPartyModelEntry._();
  static $pb.GeneratedMessage $_createMessage() =>
      HarnessThirdPartyModelEntry._();
  @$core.override
  HarnessThirdPartyModelEntry createEmptyInstance() =>
      HarnessThirdPartyModelEntry._();
  @$core.pragma('dart2js:noInline')
  static HarnessThirdPartyModelEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HarnessThirdPartyModelEntry>(
          HarnessThirdPartyModelEntry.$_createMessage);
  static HarnessThirdPartyModelEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get modelId => $_getSZ(0);
  @$pb.TagNumber(1)
  set modelId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModelId() => $_has(0);
  @$pb.TagNumber(1)
  void clearModelId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get providerId => $_getSZ(2);
  @$pb.TagNumber(3)
  set providerId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProviderId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProviderId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get profileName => $_getSZ(3);
  @$pb.TagNumber(4)
  set profileName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProfileName() => $_has(3);
  @$pb.TagNumber(4)
  void clearProfileName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isDefault => $_getBF(4);
  @$pb.TagNumber(5)
  set isDefault($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsDefault() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsDefault() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get reasoningEffort => $_getSZ(5);
  @$pb.TagNumber(6)
  set reasoningEffort($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReasoningEffort() => $_has(5);
  @$pb.TagNumber(6)
  void clearReasoningEffort() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(6);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(6);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get contextWindow => $_getI64(7);
  @$pb.TagNumber(8)
  set contextWindow($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasContextWindow() => $_has(7);
  @$pb.TagNumber(8)
  void clearContextWindow() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get catalogRef => $_getSZ(8);
  @$pb.TagNumber(9)
  set catalogRef($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCatalogRef() => $_has(8);
  @$pb.TagNumber(9)
  void clearCatalogRef() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get matchSource => $_getSZ(9);
  @$pb.TagNumber(10)
  set matchSource($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasMatchSource() => $_has(9);
  @$pb.TagNumber(10)
  void clearMatchSource() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get effectiveContextWindow => $_getI64(10);
  @$pb.TagNumber(11)
  set effectiveContextWindow($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasEffectiveContextWindow() => $_has(10);
  @$pb.TagNumber(11)
  void clearEffectiveContextWindow() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get cachedDisplayName => $_getSZ(11);
  @$pb.TagNumber(12)
  set cachedDisplayName($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCachedDisplayName() => $_has(11);
  @$pb.TagNumber(12)
  void clearCachedDisplayName() => $_clearField(12);
}

class ClaudeModelSlotOverrides extends $pb.GeneratedMessage {
  factory ClaudeModelSlotOverrides({
    $core.String? sonnetModel,
    $core.String? opusModel,
    $core.String? haikuModel,
    $core.String? smallFastModel,
    $core.String? customModelOption,
    $core.String? customModelOptionName,
  }) {
    final result = ClaudeModelSlotOverrides._();
    if (sonnetModel != null) result.sonnetModel = sonnetModel;
    if (opusModel != null) result.opusModel = opusModel;
    if (haikuModel != null) result.haikuModel = haikuModel;
    if (smallFastModel != null) result.smallFastModel = smallFastModel;
    if (customModelOption != null) result.customModelOption = customModelOption;
    if (customModelOptionName != null)
      result.customModelOptionName = customModelOptionName;
    return result;
  }

  ClaudeModelSlotOverrides._();

  factory ClaudeModelSlotOverrides.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClaudeModelSlotOverrides()..mergeFromBuffer(data, registry);
  factory ClaudeModelSlotOverrides.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClaudeModelSlotOverrides()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClaudeModelSlotOverrides',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ClaudeModelSlotOverrides.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sonnetModel')
    ..aOS(2, _omitFieldNames ? '' : 'opusModel')
    ..aOS(3, _omitFieldNames ? '' : 'haikuModel')
    ..aOS(4, _omitFieldNames ? '' : 'smallFastModel')
    ..aOS(5, _omitFieldNames ? '' : 'customModelOption')
    ..aOS(6, _omitFieldNames ? '' : 'customModelOptionName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClaudeModelSlotOverrides clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClaudeModelSlotOverrides copyWith(
          void Function(ClaudeModelSlotOverrides) updates) =>
      super.copyWith((message) => updates(message as ClaudeModelSlotOverrides))
          as ClaudeModelSlotOverrides;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ClaudeModelSlotOverrides() / ClaudeModelSlotOverrides.new instead')
  static ClaudeModelSlotOverrides create() => ClaudeModelSlotOverrides._();
  static $pb.GeneratedMessage $_createMessage() => ClaudeModelSlotOverrides._();
  @$core.override
  ClaudeModelSlotOverrides createEmptyInstance() =>
      ClaudeModelSlotOverrides._();
  @$core.pragma('dart2js:noInline')
  static ClaudeModelSlotOverrides getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClaudeModelSlotOverrides>(
          ClaudeModelSlotOverrides.$_createMessage);
  static ClaudeModelSlotOverrides? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sonnetModel => $_getSZ(0);
  @$pb.TagNumber(1)
  set sonnetModel($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSonnetModel() => $_has(0);
  @$pb.TagNumber(1)
  void clearSonnetModel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get opusModel => $_getSZ(1);
  @$pb.TagNumber(2)
  set opusModel($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOpusModel() => $_has(1);
  @$pb.TagNumber(2)
  void clearOpusModel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get haikuModel => $_getSZ(2);
  @$pb.TagNumber(3)
  set haikuModel($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHaikuModel() => $_has(2);
  @$pb.TagNumber(3)
  void clearHaikuModel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get smallFastModel => $_getSZ(3);
  @$pb.TagNumber(4)
  set smallFastModel($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSmallFastModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearSmallFastModel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get customModelOption => $_getSZ(4);
  @$pb.TagNumber(5)
  set customModelOption($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCustomModelOption() => $_has(4);
  @$pb.TagNumber(5)
  void clearCustomModelOption() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get customModelOptionName => $_getSZ(5);
  @$pb.TagNumber(6)
  set customModelOptionName($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCustomModelOptionName() => $_has(5);
  @$pb.TagNumber(6)
  void clearCustomModelOptionName() => $_clearField(6);
}

class HarnessThirdPartyModelsConfig extends $pb.GeneratedMessage {
  factory HarnessThirdPartyModelsConfig({
    $core.String? providerId,
    $core.String? accountId,
    $core.bool? supported,
    $core.String? configPath,
    $core.bool? configExists,
    $core.String? activeProviderId,
    $core.String? defaultModel,
    $core.Iterable<HarnessThirdPartyProviderEntry>? providers,
    $core.Iterable<HarnessThirdPartyModelEntry>? models,
    ClaudeModelSlotOverrides? claudeSlots,
    $core.String? authTokenEnvKey,
    $core.bool? readOnly,
    $core.String? warning,
  }) {
    final result = HarnessThirdPartyModelsConfig._();
    if (providerId != null) result.providerId = providerId;
    if (accountId != null) result.accountId = accountId;
    if (supported != null) result.supported = supported;
    if (configPath != null) result.configPath = configPath;
    if (configExists != null) result.configExists = configExists;
    if (activeProviderId != null) result.activeProviderId = activeProviderId;
    if (defaultModel != null) result.defaultModel = defaultModel;
    if (providers != null) result.providers.addAll(providers);
    if (models != null) result.models.addAll(models);
    if (claudeSlots != null) result.claudeSlots = claudeSlots;
    if (authTokenEnvKey != null) result.authTokenEnvKey = authTokenEnvKey;
    if (readOnly != null) result.readOnly = readOnly;
    if (warning != null) result.warning = warning;
    return result;
  }

  HarnessThirdPartyModelsConfig._();

  factory HarnessThirdPartyModelsConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessThirdPartyModelsConfig()..mergeFromBuffer(data, registry);
  factory HarnessThirdPartyModelsConfig.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HarnessThirdPartyModelsConfig()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HarnessThirdPartyModelsConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: HarnessThirdPartyModelsConfig.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'accountId')
    ..aOB(3, _omitFieldNames ? '' : 'supported')
    ..aOS(4, _omitFieldNames ? '' : 'configPath')
    ..aOB(5, _omitFieldNames ? '' : 'configExists')
    ..aOS(6, _omitFieldNames ? '' : 'activeProviderId')
    ..aOS(7, _omitFieldNames ? '' : 'defaultModel')
    ..pPM<HarnessThirdPartyProviderEntry>(8, _omitFieldNames ? '' : 'providers',
        subBuilder: HarnessThirdPartyProviderEntry.$_createMessage)
    ..pPM<HarnessThirdPartyModelEntry>(9, _omitFieldNames ? '' : 'models',
        subBuilder: HarnessThirdPartyModelEntry.$_createMessage)
    ..aOM<ClaudeModelSlotOverrides>(10, _omitFieldNames ? '' : 'claudeSlots',
        subBuilder: ClaudeModelSlotOverrides.$_createMessage)
    ..aOS(11, _omitFieldNames ? '' : 'authTokenEnvKey')
    ..aOB(12, _omitFieldNames ? '' : 'readOnly')
    ..aOS(13, _omitFieldNames ? '' : 'warning')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessThirdPartyModelsConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HarnessThirdPartyModelsConfig copyWith(
          void Function(HarnessThirdPartyModelsConfig) updates) =>
      super.copyWith(
              (message) => updates(message as HarnessThirdPartyModelsConfig))
          as HarnessThirdPartyModelsConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use HarnessThirdPartyModelsConfig() / HarnessThirdPartyModelsConfig.new instead')
  static HarnessThirdPartyModelsConfig create() =>
      HarnessThirdPartyModelsConfig._();
  static $pb.GeneratedMessage $_createMessage() =>
      HarnessThirdPartyModelsConfig._();
  @$core.override
  HarnessThirdPartyModelsConfig createEmptyInstance() =>
      HarnessThirdPartyModelsConfig._();
  @$core.pragma('dart2js:noInline')
  static HarnessThirdPartyModelsConfig getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HarnessThirdPartyModelsConfig>(
          HarnessThirdPartyModelsConfig.$_createMessage);
  static HarnessThirdPartyModelsConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get accountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set accountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccountId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get supported => $_getBF(2);
  @$pb.TagNumber(3)
  set supported($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSupported() => $_has(2);
  @$pb.TagNumber(3)
  void clearSupported() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get configPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set configPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasConfigPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearConfigPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get configExists => $_getBF(4);
  @$pb.TagNumber(5)
  set configExists($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasConfigExists() => $_has(4);
  @$pb.TagNumber(5)
  void clearConfigExists() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get activeProviderId => $_getSZ(5);
  @$pb.TagNumber(6)
  set activeProviderId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasActiveProviderId() => $_has(5);
  @$pb.TagNumber(6)
  void clearActiveProviderId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get defaultModel => $_getSZ(6);
  @$pb.TagNumber(7)
  set defaultModel($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDefaultModel() => $_has(6);
  @$pb.TagNumber(7)
  void clearDefaultModel() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<HarnessThirdPartyProviderEntry> get providers => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<HarnessThirdPartyModelEntry> get models => $_getList(8);

  @$pb.TagNumber(10)
  ClaudeModelSlotOverrides get claudeSlots => $_getN(9);
  @$pb.TagNumber(10)
  set claudeSlots(ClaudeModelSlotOverrides value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasClaudeSlots() => $_has(9);
  @$pb.TagNumber(10)
  void clearClaudeSlots() => $_clearField(10);
  @$pb.TagNumber(10)
  ClaudeModelSlotOverrides ensureClaudeSlots() => $_ensure(9);

  @$pb.TagNumber(11)
  $core.String get authTokenEnvKey => $_getSZ(10);
  @$pb.TagNumber(11)
  set authTokenEnvKey($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasAuthTokenEnvKey() => $_has(10);
  @$pb.TagNumber(11)
  void clearAuthTokenEnvKey() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get readOnly => $_getBF(11);
  @$pb.TagNumber(12)
  set readOnly($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasReadOnly() => $_has(11);
  @$pb.TagNumber(12)
  void clearReadOnly() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get warning => $_getSZ(12);
  @$pb.TagNumber(13)
  set warning($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasWarning() => $_has(12);
  @$pb.TagNumber(13)
  void clearWarning() => $_clearField(13);
}

class GetHarnessThirdPartyModelsResponse extends $pb.GeneratedMessage {
  factory GetHarnessThirdPartyModelsResponse({
    HarnessThirdPartyModelsConfig? config,
  }) {
    final result = GetHarnessThirdPartyModelsResponse._();
    if (config != null) result.config = config;
    return result;
  }

  GetHarnessThirdPartyModelsResponse._();

  factory GetHarnessThirdPartyModelsResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetHarnessThirdPartyModelsResponse()..mergeFromBuffer(data, registry);
  factory GetHarnessThirdPartyModelsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetHarnessThirdPartyModelsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHarnessThirdPartyModelsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: GetHarnessThirdPartyModelsResponse.$_createMessage)
    ..aOM<HarnessThirdPartyModelsConfig>(1, _omitFieldNames ? '' : 'config',
        subBuilder: HarnessThirdPartyModelsConfig.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHarnessThirdPartyModelsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHarnessThirdPartyModelsResponse copyWith(
          void Function(GetHarnessThirdPartyModelsResponse) updates) =>
      super.copyWith((message) =>
              updates(message as GetHarnessThirdPartyModelsResponse))
          as GetHarnessThirdPartyModelsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetHarnessThirdPartyModelsResponse() / GetHarnessThirdPartyModelsResponse.new instead')
  static GetHarnessThirdPartyModelsResponse create() =>
      GetHarnessThirdPartyModelsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetHarnessThirdPartyModelsResponse._();
  @$core.override
  GetHarnessThirdPartyModelsResponse createEmptyInstance() =>
      GetHarnessThirdPartyModelsResponse._();
  @$core.pragma('dart2js:noInline')
  static GetHarnessThirdPartyModelsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHarnessThirdPartyModelsResponse>(
          GetHarnessThirdPartyModelsResponse.$_createMessage);
  static GetHarnessThirdPartyModelsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  HarnessThirdPartyModelsConfig get config => $_getN(0);
  @$pb.TagNumber(1)
  set config(HarnessThirdPartyModelsConfig value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearConfig() => $_clearField(1);
  @$pb.TagNumber(1)
  HarnessThirdPartyModelsConfig ensureConfig() => $_ensure(0);
}

class SaveHarnessThirdPartyModelsRequest extends $pb.GeneratedMessage {
  factory SaveHarnessThirdPartyModelsRequest({
    $core.String? providerId,
    $core.String? accountId,
    $core.String? activeProviderId,
    $core.String? defaultModel,
    $core.Iterable<HarnessThirdPartyProviderEntry>? providers,
    $core.Iterable<HarnessThirdPartyModelEntry>? models,
    ClaudeModelSlotOverrides? claudeSlots,
    $core.String? authTokenEnvKey,
  }) {
    final result = SaveHarnessThirdPartyModelsRequest._();
    if (providerId != null) result.providerId = providerId;
    if (accountId != null) result.accountId = accountId;
    if (activeProviderId != null) result.activeProviderId = activeProviderId;
    if (defaultModel != null) result.defaultModel = defaultModel;
    if (providers != null) result.providers.addAll(providers);
    if (models != null) result.models.addAll(models);
    if (claudeSlots != null) result.claudeSlots = claudeSlots;
    if (authTokenEnvKey != null) result.authTokenEnvKey = authTokenEnvKey;
    return result;
  }

  SaveHarnessThirdPartyModelsRequest._();

  factory SaveHarnessThirdPartyModelsRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveHarnessThirdPartyModelsRequest()..mergeFromBuffer(data, registry);
  factory SaveHarnessThirdPartyModelsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveHarnessThirdPartyModelsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SaveHarnessThirdPartyModelsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SaveHarnessThirdPartyModelsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'providerId')
    ..aOS(2, _omitFieldNames ? '' : 'accountId')
    ..aOS(3, _omitFieldNames ? '' : 'activeProviderId')
    ..aOS(4, _omitFieldNames ? '' : 'defaultModel')
    ..pPM<HarnessThirdPartyProviderEntry>(5, _omitFieldNames ? '' : 'providers',
        subBuilder: HarnessThirdPartyProviderEntry.$_createMessage)
    ..pPM<HarnessThirdPartyModelEntry>(6, _omitFieldNames ? '' : 'models',
        subBuilder: HarnessThirdPartyModelEntry.$_createMessage)
    ..aOM<ClaudeModelSlotOverrides>(7, _omitFieldNames ? '' : 'claudeSlots',
        subBuilder: ClaudeModelSlotOverrides.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'authTokenEnvKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveHarnessThirdPartyModelsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveHarnessThirdPartyModelsRequest copyWith(
          void Function(SaveHarnessThirdPartyModelsRequest) updates) =>
      super.copyWith((message) =>
              updates(message as SaveHarnessThirdPartyModelsRequest))
          as SaveHarnessThirdPartyModelsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SaveHarnessThirdPartyModelsRequest() / SaveHarnessThirdPartyModelsRequest.new instead')
  static SaveHarnessThirdPartyModelsRequest create() =>
      SaveHarnessThirdPartyModelsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SaveHarnessThirdPartyModelsRequest._();
  @$core.override
  SaveHarnessThirdPartyModelsRequest createEmptyInstance() =>
      SaveHarnessThirdPartyModelsRequest._();
  @$core.pragma('dart2js:noInline')
  static SaveHarnessThirdPartyModelsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SaveHarnessThirdPartyModelsRequest>(
          SaveHarnessThirdPartyModelsRequest.$_createMessage);
  static SaveHarnessThirdPartyModelsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get providerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set providerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProviderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProviderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get accountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set accountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccountId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get activeProviderId => $_getSZ(2);
  @$pb.TagNumber(3)
  set activeProviderId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActiveProviderId() => $_has(2);
  @$pb.TagNumber(3)
  void clearActiveProviderId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get defaultModel => $_getSZ(3);
  @$pb.TagNumber(4)
  set defaultModel($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDefaultModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearDefaultModel() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<HarnessThirdPartyProviderEntry> get providers => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<HarnessThirdPartyModelEntry> get models => $_getList(5);

  @$pb.TagNumber(7)
  ClaudeModelSlotOverrides get claudeSlots => $_getN(6);
  @$pb.TagNumber(7)
  set claudeSlots(ClaudeModelSlotOverrides value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasClaudeSlots() => $_has(6);
  @$pb.TagNumber(7)
  void clearClaudeSlots() => $_clearField(7);
  @$pb.TagNumber(7)
  ClaudeModelSlotOverrides ensureClaudeSlots() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.String get authTokenEnvKey => $_getSZ(7);
  @$pb.TagNumber(8)
  set authTokenEnvKey($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAuthTokenEnvKey() => $_has(7);
  @$pb.TagNumber(8)
  void clearAuthTokenEnvKey() => $_clearField(8);
}

class SaveHarnessThirdPartyModelsResponse extends $pb.GeneratedMessage {
  factory SaveHarnessThirdPartyModelsResponse({
    HarnessThirdPartyModelsConfig? config,
  }) {
    final result = SaveHarnessThirdPartyModelsResponse._();
    if (config != null) result.config = config;
    return result;
  }

  SaveHarnessThirdPartyModelsResponse._();

  factory SaveHarnessThirdPartyModelsResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveHarnessThirdPartyModelsResponse()..mergeFromBuffer(data, registry);
  factory SaveHarnessThirdPartyModelsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveHarnessThirdPartyModelsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SaveHarnessThirdPartyModelsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SaveHarnessThirdPartyModelsResponse.$_createMessage)
    ..aOM<HarnessThirdPartyModelsConfig>(1, _omitFieldNames ? '' : 'config',
        subBuilder: HarnessThirdPartyModelsConfig.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveHarnessThirdPartyModelsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveHarnessThirdPartyModelsResponse copyWith(
          void Function(SaveHarnessThirdPartyModelsResponse) updates) =>
      super.copyWith((message) =>
              updates(message as SaveHarnessThirdPartyModelsResponse))
          as SaveHarnessThirdPartyModelsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SaveHarnessThirdPartyModelsResponse() / SaveHarnessThirdPartyModelsResponse.new instead')
  static SaveHarnessThirdPartyModelsResponse create() =>
      SaveHarnessThirdPartyModelsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SaveHarnessThirdPartyModelsResponse._();
  @$core.override
  SaveHarnessThirdPartyModelsResponse createEmptyInstance() =>
      SaveHarnessThirdPartyModelsResponse._();
  @$core.pragma('dart2js:noInline')
  static SaveHarnessThirdPartyModelsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              SaveHarnessThirdPartyModelsResponse>(
          SaveHarnessThirdPartyModelsResponse.$_createMessage);
  static SaveHarnessThirdPartyModelsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  HarnessThirdPartyModelsConfig get config => $_getN(0);
  @$pb.TagNumber(1)
  set config(HarnessThirdPartyModelsConfig value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearConfig() => $_clearField(1);
  @$pb.TagNumber(1)
  HarnessThirdPartyModelsConfig ensureConfig() => $_ensure(0);
}

class ModelCatalogCandidate extends $pb.GeneratedMessage {
  factory ModelCatalogCandidate({
    $core.String? catalogRef,
    $core.String? providerId,
    $core.String? modelId,
    $core.String? displayName,
    $fixnum.Int64? contextWindow,
    $fixnum.Int64? maxTokens,
    $core.bool? reasoning,
    $core.bool? attachment,
    $core.Iterable<$core.String>? input,
    $core.String? canonicalId,
    $core.String? matchReason,
  }) {
    final result = ModelCatalogCandidate._();
    if (catalogRef != null) result.catalogRef = catalogRef;
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    if (displayName != null) result.displayName = displayName;
    if (contextWindow != null) result.contextWindow = contextWindow;
    if (maxTokens != null) result.maxTokens = maxTokens;
    if (reasoning != null) result.reasoning = reasoning;
    if (attachment != null) result.attachment = attachment;
    if (input != null) result.input.addAll(input);
    if (canonicalId != null) result.canonicalId = canonicalId;
    if (matchReason != null) result.matchReason = matchReason;
    return result;
  }

  ModelCatalogCandidate._();

  factory ModelCatalogCandidate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelCatalogCandidate()..mergeFromBuffer(data, registry);
  factory ModelCatalogCandidate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelCatalogCandidate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModelCatalogCandidate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ModelCatalogCandidate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'catalogRef')
    ..aOS(2, _omitFieldNames ? '' : 'providerId')
    ..aOS(3, _omitFieldNames ? '' : 'modelId')
    ..aOS(4, _omitFieldNames ? '' : 'displayName')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'contextWindow', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'maxTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(7, _omitFieldNames ? '' : 'reasoning')
    ..aOB(8, _omitFieldNames ? '' : 'attachment')
    ..pPS(9, _omitFieldNames ? '' : 'input')
    ..aOS(10, _omitFieldNames ? '' : 'canonicalId')
    ..aOS(11, _omitFieldNames ? '' : 'matchReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelCatalogCandidate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelCatalogCandidate copyWith(
          void Function(ModelCatalogCandidate) updates) =>
      super.copyWith((message) => updates(message as ModelCatalogCandidate))
          as ModelCatalogCandidate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ModelCatalogCandidate() / ModelCatalogCandidate.new instead')
  static ModelCatalogCandidate create() => ModelCatalogCandidate._();
  static $pb.GeneratedMessage $_createMessage() => ModelCatalogCandidate._();
  @$core.override
  ModelCatalogCandidate createEmptyInstance() => ModelCatalogCandidate._();
  @$core.pragma('dart2js:noInline')
  static ModelCatalogCandidate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ModelCatalogCandidate>(
          ModelCatalogCandidate.$_createMessage);
  static ModelCatalogCandidate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get catalogRef => $_getSZ(0);
  @$pb.TagNumber(1)
  set catalogRef($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCatalogRef() => $_has(0);
  @$pb.TagNumber(1)
  void clearCatalogRef() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get providerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set providerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProviderId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProviderId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get modelId => $_getSZ(2);
  @$pb.TagNumber(3)
  set modelId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasModelId() => $_has(2);
  @$pb.TagNumber(3)
  void clearModelId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get displayName => $_getSZ(3);
  @$pb.TagNumber(4)
  set displayName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDisplayName() => $_has(3);
  @$pb.TagNumber(4)
  void clearDisplayName() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get contextWindow => $_getI64(4);
  @$pb.TagNumber(5)
  set contextWindow($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasContextWindow() => $_has(4);
  @$pb.TagNumber(5)
  void clearContextWindow() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get maxTokens => $_getI64(5);
  @$pb.TagNumber(6)
  set maxTokens($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMaxTokens() => $_has(5);
  @$pb.TagNumber(6)
  void clearMaxTokens() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get reasoning => $_getBF(6);
  @$pb.TagNumber(7)
  set reasoning($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReasoning() => $_has(6);
  @$pb.TagNumber(7)
  void clearReasoning() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get attachment => $_getBF(7);
  @$pb.TagNumber(8)
  set attachment($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAttachment() => $_has(7);
  @$pb.TagNumber(8)
  void clearAttachment() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<$core.String> get input => $_getList(8);

  @$pb.TagNumber(10)
  $core.String get canonicalId => $_getSZ(9);
  @$pb.TagNumber(10)
  set canonicalId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasCanonicalId() => $_has(9);
  @$pb.TagNumber(10)
  void clearCanonicalId() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get matchReason => $_getSZ(10);
  @$pb.TagNumber(11)
  set matchReason($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasMatchReason() => $_has(10);
  @$pb.TagNumber(11)
  void clearMatchReason() => $_clearField(11);
}

class ModelCatalogBinding extends $pb.GeneratedMessage {
  factory ModelCatalogBinding({
    $core.String? bindingId,
    $core.String? scopeProviderId,
    $core.String? accountId,
    $core.String? modelId,
    $core.String? displayName,
    $core.String? catalogRef,
    $fixnum.Int64? contextWindow,
    $fixnum.Int64? cachedContextWindow,
    $fixnum.Int64? cachedMaxTokens,
    $core.String? cachedDisplayName,
    $fixnum.Int64? updatedUnixMs,
    ModelDefinition? resolvedPreview,
  }) {
    final result = ModelCatalogBinding._();
    if (bindingId != null) result.bindingId = bindingId;
    if (scopeProviderId != null) result.scopeProviderId = scopeProviderId;
    if (accountId != null) result.accountId = accountId;
    if (modelId != null) result.modelId = modelId;
    if (displayName != null) result.displayName = displayName;
    if (catalogRef != null) result.catalogRef = catalogRef;
    if (contextWindow != null) result.contextWindow = contextWindow;
    if (cachedContextWindow != null)
      result.cachedContextWindow = cachedContextWindow;
    if (cachedMaxTokens != null) result.cachedMaxTokens = cachedMaxTokens;
    if (cachedDisplayName != null) result.cachedDisplayName = cachedDisplayName;
    if (updatedUnixMs != null) result.updatedUnixMs = updatedUnixMs;
    if (resolvedPreview != null) result.resolvedPreview = resolvedPreview;
    return result;
  }

  ModelCatalogBinding._();

  factory ModelCatalogBinding.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelCatalogBinding()..mergeFromBuffer(data, registry);
  factory ModelCatalogBinding.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelCatalogBinding()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModelCatalogBinding',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ModelCatalogBinding.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'bindingId')
    ..aOS(2, _omitFieldNames ? '' : 'scopeProviderId')
    ..aOS(3, _omitFieldNames ? '' : 'accountId')
    ..aOS(4, _omitFieldNames ? '' : 'modelId')
    ..aOS(5, _omitFieldNames ? '' : 'displayName')
    ..aOS(6, _omitFieldNames ? '' : 'catalogRef')
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'contextWindow', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'cachedContextWindow', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'cachedMaxTokens', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(10, _omitFieldNames ? '' : 'cachedDisplayName')
    ..aInt64(11, _omitFieldNames ? '' : 'updatedUnixMs')
    ..aOM<ModelDefinition>(12, _omitFieldNames ? '' : 'resolvedPreview',
        subBuilder: ModelDefinition.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelCatalogBinding clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelCatalogBinding copyWith(void Function(ModelCatalogBinding) updates) =>
      super.copyWith((message) => updates(message as ModelCatalogBinding))
          as ModelCatalogBinding;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ModelCatalogBinding() / ModelCatalogBinding.new instead')
  static ModelCatalogBinding create() => ModelCatalogBinding._();
  static $pb.GeneratedMessage $_createMessage() => ModelCatalogBinding._();
  @$core.override
  ModelCatalogBinding createEmptyInstance() => ModelCatalogBinding._();
  @$core.pragma('dart2js:noInline')
  static ModelCatalogBinding getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ModelCatalogBinding>(
          ModelCatalogBinding.$_createMessage);
  static ModelCatalogBinding? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get bindingId => $_getSZ(0);
  @$pb.TagNumber(1)
  set bindingId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBindingId() => $_has(0);
  @$pb.TagNumber(1)
  void clearBindingId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get scopeProviderId => $_getSZ(1);
  @$pb.TagNumber(2)
  set scopeProviderId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScopeProviderId() => $_has(1);
  @$pb.TagNumber(2)
  void clearScopeProviderId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get accountId => $_getSZ(2);
  @$pb.TagNumber(3)
  set accountId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get modelId => $_getSZ(3);
  @$pb.TagNumber(4)
  set modelId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModelId() => $_has(3);
  @$pb.TagNumber(4)
  void clearModelId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get displayName => $_getSZ(4);
  @$pb.TagNumber(5)
  set displayName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDisplayName() => $_has(4);
  @$pb.TagNumber(5)
  void clearDisplayName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get catalogRef => $_getSZ(5);
  @$pb.TagNumber(6)
  set catalogRef($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCatalogRef() => $_has(5);
  @$pb.TagNumber(6)
  void clearCatalogRef() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get contextWindow => $_getI64(6);
  @$pb.TagNumber(7)
  set contextWindow($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasContextWindow() => $_has(6);
  @$pb.TagNumber(7)
  void clearContextWindow() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get cachedContextWindow => $_getI64(7);
  @$pb.TagNumber(8)
  set cachedContextWindow($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCachedContextWindow() => $_has(7);
  @$pb.TagNumber(8)
  void clearCachedContextWindow() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get cachedMaxTokens => $_getI64(8);
  @$pb.TagNumber(9)
  set cachedMaxTokens($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCachedMaxTokens() => $_has(8);
  @$pb.TagNumber(9)
  void clearCachedMaxTokens() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get cachedDisplayName => $_getSZ(9);
  @$pb.TagNumber(10)
  set cachedDisplayName($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasCachedDisplayName() => $_has(9);
  @$pb.TagNumber(10)
  void clearCachedDisplayName() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get updatedUnixMs => $_getI64(10);
  @$pb.TagNumber(11)
  set updatedUnixMs($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasUpdatedUnixMs() => $_has(10);
  @$pb.TagNumber(11)
  void clearUpdatedUnixMs() => $_clearField(11);

  @$pb.TagNumber(12)
  ModelDefinition get resolvedPreview => $_getN(11);
  @$pb.TagNumber(12)
  set resolvedPreview(ModelDefinition value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasResolvedPreview() => $_has(11);
  @$pb.TagNumber(12)
  void clearResolvedPreview() => $_clearField(12);
  @$pb.TagNumber(12)
  ModelDefinition ensureResolvedPreview() => $_ensure(11);
}

class UnregisteredModelEntry extends $pb.GeneratedMessage {
  factory UnregisteredModelEntry({
    $core.String? modelId,
    $core.String? scopeProviderId,
    $core.String? accountId,
    $core.Iterable<$core.String>? sourceLabels,
    $core.Iterable<ModelCatalogCandidate>? recommended,
    $fixnum.Int64? lastSeenUnixMs,
  }) {
    final result = UnregisteredModelEntry._();
    if (modelId != null) result.modelId = modelId;
    if (scopeProviderId != null) result.scopeProviderId = scopeProviderId;
    if (accountId != null) result.accountId = accountId;
    if (sourceLabels != null) result.sourceLabels.addAll(sourceLabels);
    if (recommended != null) result.recommended.addAll(recommended);
    if (lastSeenUnixMs != null) result.lastSeenUnixMs = lastSeenUnixMs;
    return result;
  }

  UnregisteredModelEntry._();

  factory UnregisteredModelEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnregisteredModelEntry()..mergeFromBuffer(data, registry);
  factory UnregisteredModelEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnregisteredModelEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnregisteredModelEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UnregisteredModelEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'modelId')
    ..aOS(2, _omitFieldNames ? '' : 'scopeProviderId')
    ..aOS(3, _omitFieldNames ? '' : 'accountId')
    ..pPS(4, _omitFieldNames ? '' : 'sourceLabels')
    ..pPM<ModelCatalogCandidate>(5, _omitFieldNames ? '' : 'recommended',
        subBuilder: ModelCatalogCandidate.$_createMessage)
    ..aInt64(6, _omitFieldNames ? '' : 'lastSeenUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnregisteredModelEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnregisteredModelEntry copyWith(
          void Function(UnregisteredModelEntry) updates) =>
      super.copyWith((message) => updates(message as UnregisteredModelEntry))
          as UnregisteredModelEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UnregisteredModelEntry() / UnregisteredModelEntry.new instead')
  static UnregisteredModelEntry create() => UnregisteredModelEntry._();
  static $pb.GeneratedMessage $_createMessage() => UnregisteredModelEntry._();
  @$core.override
  UnregisteredModelEntry createEmptyInstance() => UnregisteredModelEntry._();
  @$core.pragma('dart2js:noInline')
  static UnregisteredModelEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnregisteredModelEntry>(
          UnregisteredModelEntry.$_createMessage);
  static UnregisteredModelEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get modelId => $_getSZ(0);
  @$pb.TagNumber(1)
  set modelId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModelId() => $_has(0);
  @$pb.TagNumber(1)
  void clearModelId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get scopeProviderId => $_getSZ(1);
  @$pb.TagNumber(2)
  set scopeProviderId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScopeProviderId() => $_has(1);
  @$pb.TagNumber(2)
  void clearScopeProviderId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get accountId => $_getSZ(2);
  @$pb.TagNumber(3)
  set accountId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountId() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get sourceLabels => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<ModelCatalogCandidate> get recommended => $_getList(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get lastSeenUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set lastSeenUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLastSeenUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearLastSeenUnixMs() => $_clearField(6);
}

class ListModelRegistryOverviewRequest extends $pb.GeneratedMessage {
  factory ListModelRegistryOverviewRequest() =>
      ListModelRegistryOverviewRequest._();

  ListModelRegistryOverviewRequest._();

  factory ListModelRegistryOverviewRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListModelRegistryOverviewRequest()..mergeFromBuffer(data, registry);
  factory ListModelRegistryOverviewRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListModelRegistryOverviewRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListModelRegistryOverviewRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListModelRegistryOverviewRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListModelRegistryOverviewRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListModelRegistryOverviewRequest copyWith(
          void Function(ListModelRegistryOverviewRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListModelRegistryOverviewRequest))
          as ListModelRegistryOverviewRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListModelRegistryOverviewRequest() / ListModelRegistryOverviewRequest.new instead')
  static ListModelRegistryOverviewRequest create() =>
      ListModelRegistryOverviewRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListModelRegistryOverviewRequest._();
  @$core.override
  ListModelRegistryOverviewRequest createEmptyInstance() =>
      ListModelRegistryOverviewRequest._();
  @$core.pragma('dart2js:noInline')
  static ListModelRegistryOverviewRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListModelRegistryOverviewRequest>(
          ListModelRegistryOverviewRequest.$_createMessage);
  static ListModelRegistryOverviewRequest? _defaultInstance;
}

class ListModelRegistryOverviewResponse extends $pb.GeneratedMessage {
  factory ListModelRegistryOverviewResponse({
    $core.Iterable<UnregisteredModelEntry>? unregistered,
    $core.Iterable<ModelCatalogBinding>? registered,
    $core.int? totalCatalogModels,
    $fixnum.Int64? catalogUpdatedUnixMs,
    $core.bool? catalogReady,
  }) {
    final result = ListModelRegistryOverviewResponse._();
    if (unregistered != null) result.unregistered.addAll(unregistered);
    if (registered != null) result.registered.addAll(registered);
    if (totalCatalogModels != null)
      result.totalCatalogModels = totalCatalogModels;
    if (catalogUpdatedUnixMs != null)
      result.catalogUpdatedUnixMs = catalogUpdatedUnixMs;
    if (catalogReady != null) result.catalogReady = catalogReady;
    return result;
  }

  ListModelRegistryOverviewResponse._();

  factory ListModelRegistryOverviewResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListModelRegistryOverviewResponse()..mergeFromBuffer(data, registry);
  factory ListModelRegistryOverviewResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListModelRegistryOverviewResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListModelRegistryOverviewResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ListModelRegistryOverviewResponse.$_createMessage)
    ..pPM<UnregisteredModelEntry>(1, _omitFieldNames ? '' : 'unregistered',
        subBuilder: UnregisteredModelEntry.$_createMessage)
    ..pPM<ModelCatalogBinding>(2, _omitFieldNames ? '' : 'registered',
        subBuilder: ModelCatalogBinding.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'totalCatalogModels',
        fieldType: $pb.PbFieldType.OU3)
    ..aInt64(4, _omitFieldNames ? '' : 'catalogUpdatedUnixMs')
    ..aOB(5, _omitFieldNames ? '' : 'catalogReady')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListModelRegistryOverviewResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListModelRegistryOverviewResponse copyWith(
          void Function(ListModelRegistryOverviewResponse) updates) =>
      super.copyWith((message) =>
              updates(message as ListModelRegistryOverviewResponse))
          as ListModelRegistryOverviewResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListModelRegistryOverviewResponse() / ListModelRegistryOverviewResponse.new instead')
  static ListModelRegistryOverviewResponse create() =>
      ListModelRegistryOverviewResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListModelRegistryOverviewResponse._();
  @$core.override
  ListModelRegistryOverviewResponse createEmptyInstance() =>
      ListModelRegistryOverviewResponse._();
  @$core.pragma('dart2js:noInline')
  static ListModelRegistryOverviewResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListModelRegistryOverviewResponse>(
          ListModelRegistryOverviewResponse.$_createMessage);
  static ListModelRegistryOverviewResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<UnregisteredModelEntry> get unregistered => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<ModelCatalogBinding> get registered => $_getList(1);

  @$pb.TagNumber(3)
  $core.int get totalCatalogModels => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalCatalogModels($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalCatalogModels() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalCatalogModels() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get catalogUpdatedUnixMs => $_getI64(3);
  @$pb.TagNumber(4)
  set catalogUpdatedUnixMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCatalogUpdatedUnixMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCatalogUpdatedUnixMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get catalogReady => $_getBF(4);
  @$pb.TagNumber(5)
  set catalogReady($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCatalogReady() => $_has(4);
  @$pb.TagNumber(5)
  void clearCatalogReady() => $_clearField(5);
}

class SearchModelCatalogRequest extends $pb.GeneratedMessage {
  factory SearchModelCatalogRequest({
    $core.String? query,
    $core.String? hintProviderId,
    $core.String? hintModelId,
    $core.int? limit,
  }) {
    final result = SearchModelCatalogRequest._();
    if (query != null) result.query = query;
    if (hintProviderId != null) result.hintProviderId = hintProviderId;
    if (hintModelId != null) result.hintModelId = hintModelId;
    if (limit != null) result.limit = limit;
    return result;
  }

  SearchModelCatalogRequest._();

  factory SearchModelCatalogRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchModelCatalogRequest()..mergeFromBuffer(data, registry);
  factory SearchModelCatalogRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchModelCatalogRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SearchModelCatalogRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SearchModelCatalogRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..aOS(2, _omitFieldNames ? '' : 'hintProviderId')
    ..aOS(3, _omitFieldNames ? '' : 'hintModelId')
    ..aI(4, _omitFieldNames ? '' : 'limit', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchModelCatalogRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchModelCatalogRequest copyWith(
          void Function(SearchModelCatalogRequest) updates) =>
      super.copyWith((message) => updates(message as SearchModelCatalogRequest))
          as SearchModelCatalogRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SearchModelCatalogRequest() / SearchModelCatalogRequest.new instead')
  static SearchModelCatalogRequest create() => SearchModelCatalogRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SearchModelCatalogRequest._();
  @$core.override
  SearchModelCatalogRequest createEmptyInstance() =>
      SearchModelCatalogRequest._();
  @$core.pragma('dart2js:noInline')
  static SearchModelCatalogRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SearchModelCatalogRequest>(
          SearchModelCatalogRequest.$_createMessage);
  static SearchModelCatalogRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get hintProviderId => $_getSZ(1);
  @$pb.TagNumber(2)
  set hintProviderId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHintProviderId() => $_has(1);
  @$pb.TagNumber(2)
  void clearHintProviderId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get hintModelId => $_getSZ(2);
  @$pb.TagNumber(3)
  set hintModelId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHintModelId() => $_has(2);
  @$pb.TagNumber(3)
  void clearHintModelId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get limit => $_getIZ(3);
  @$pb.TagNumber(4)
  set limit($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLimit() => $_has(3);
  @$pb.TagNumber(4)
  void clearLimit() => $_clearField(4);
}

class SearchModelCatalogResponse extends $pb.GeneratedMessage {
  factory SearchModelCatalogResponse({
    $core.Iterable<ModelCatalogCandidate>? recommended,
    $core.Iterable<ModelCatalogCandidate>? items,
    $core.int? totalCatalogModels,
    $fixnum.Int64? catalogUpdatedUnixMs,
    $core.bool? catalogReady,
  }) {
    final result = SearchModelCatalogResponse._();
    if (recommended != null) result.recommended.addAll(recommended);
    if (items != null) result.items.addAll(items);
    if (totalCatalogModels != null)
      result.totalCatalogModels = totalCatalogModels;
    if (catalogUpdatedUnixMs != null)
      result.catalogUpdatedUnixMs = catalogUpdatedUnixMs;
    if (catalogReady != null) result.catalogReady = catalogReady;
    return result;
  }

  SearchModelCatalogResponse._();

  factory SearchModelCatalogResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchModelCatalogResponse()..mergeFromBuffer(data, registry);
  factory SearchModelCatalogResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchModelCatalogResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SearchModelCatalogResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: SearchModelCatalogResponse.$_createMessage)
    ..pPM<ModelCatalogCandidate>(1, _omitFieldNames ? '' : 'recommended',
        subBuilder: ModelCatalogCandidate.$_createMessage)
    ..pPM<ModelCatalogCandidate>(2, _omitFieldNames ? '' : 'items',
        subBuilder: ModelCatalogCandidate.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'totalCatalogModels',
        fieldType: $pb.PbFieldType.OU3)
    ..aInt64(4, _omitFieldNames ? '' : 'catalogUpdatedUnixMs')
    ..aOB(5, _omitFieldNames ? '' : 'catalogReady')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchModelCatalogResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchModelCatalogResponse copyWith(
          void Function(SearchModelCatalogResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SearchModelCatalogResponse))
          as SearchModelCatalogResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SearchModelCatalogResponse() / SearchModelCatalogResponse.new instead')
  static SearchModelCatalogResponse create() => SearchModelCatalogResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SearchModelCatalogResponse._();
  @$core.override
  SearchModelCatalogResponse createEmptyInstance() =>
      SearchModelCatalogResponse._();
  @$core.pragma('dart2js:noInline')
  static SearchModelCatalogResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SearchModelCatalogResponse>(
          SearchModelCatalogResponse.$_createMessage);
  static SearchModelCatalogResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ModelCatalogCandidate> get recommended => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<ModelCatalogCandidate> get items => $_getList(1);

  @$pb.TagNumber(3)
  $core.int get totalCatalogModels => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalCatalogModels($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalCatalogModels() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalCatalogModels() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get catalogUpdatedUnixMs => $_getI64(3);
  @$pb.TagNumber(4)
  set catalogUpdatedUnixMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCatalogUpdatedUnixMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCatalogUpdatedUnixMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get catalogReady => $_getBF(4);
  @$pb.TagNumber(5)
  set catalogReady($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCatalogReady() => $_has(4);
  @$pb.TagNumber(5)
  void clearCatalogReady() => $_clearField(5);
}

class UpsertModelCatalogBindingRequest extends $pb.GeneratedMessage {
  factory UpsertModelCatalogBindingRequest({
    ModelCatalogBinding? binding,
  }) {
    final result = UpsertModelCatalogBindingRequest._();
    if (binding != null) result.binding = binding;
    return result;
  }

  UpsertModelCatalogBindingRequest._();

  factory UpsertModelCatalogBindingRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertModelCatalogBindingRequest()..mergeFromBuffer(data, registry);
  factory UpsertModelCatalogBindingRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertModelCatalogBindingRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertModelCatalogBindingRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertModelCatalogBindingRequest.$_createMessage)
    ..aOM<ModelCatalogBinding>(1, _omitFieldNames ? '' : 'binding',
        subBuilder: ModelCatalogBinding.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertModelCatalogBindingRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertModelCatalogBindingRequest copyWith(
          void Function(UpsertModelCatalogBindingRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertModelCatalogBindingRequest))
          as UpsertModelCatalogBindingRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertModelCatalogBindingRequest() / UpsertModelCatalogBindingRequest.new instead')
  static UpsertModelCatalogBindingRequest create() =>
      UpsertModelCatalogBindingRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertModelCatalogBindingRequest._();
  @$core.override
  UpsertModelCatalogBindingRequest createEmptyInstance() =>
      UpsertModelCatalogBindingRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertModelCatalogBindingRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertModelCatalogBindingRequest>(
          UpsertModelCatalogBindingRequest.$_createMessage);
  static UpsertModelCatalogBindingRequest? _defaultInstance;

  @$pb.TagNumber(1)
  ModelCatalogBinding get binding => $_getN(0);
  @$pb.TagNumber(1)
  set binding(ModelCatalogBinding value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBinding() => $_has(0);
  @$pb.TagNumber(1)
  void clearBinding() => $_clearField(1);
  @$pb.TagNumber(1)
  ModelCatalogBinding ensureBinding() => $_ensure(0);
}

class UpsertModelCatalogBindingResponse extends $pb.GeneratedMessage {
  factory UpsertModelCatalogBindingResponse({
    ModelCatalogBinding? binding,
  }) {
    final result = UpsertModelCatalogBindingResponse._();
    if (binding != null) result.binding = binding;
    return result;
  }

  UpsertModelCatalogBindingResponse._();

  factory UpsertModelCatalogBindingResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertModelCatalogBindingResponse()..mergeFromBuffer(data, registry);
  factory UpsertModelCatalogBindingResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertModelCatalogBindingResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertModelCatalogBindingResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: UpsertModelCatalogBindingResponse.$_createMessage)
    ..aOM<ModelCatalogBinding>(1, _omitFieldNames ? '' : 'binding',
        subBuilder: ModelCatalogBinding.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertModelCatalogBindingResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertModelCatalogBindingResponse copyWith(
          void Function(UpsertModelCatalogBindingResponse) updates) =>
      super.copyWith((message) =>
              updates(message as UpsertModelCatalogBindingResponse))
          as UpsertModelCatalogBindingResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertModelCatalogBindingResponse() / UpsertModelCatalogBindingResponse.new instead')
  static UpsertModelCatalogBindingResponse create() =>
      UpsertModelCatalogBindingResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertModelCatalogBindingResponse._();
  @$core.override
  UpsertModelCatalogBindingResponse createEmptyInstance() =>
      UpsertModelCatalogBindingResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertModelCatalogBindingResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertModelCatalogBindingResponse>(
          UpsertModelCatalogBindingResponse.$_createMessage);
  static UpsertModelCatalogBindingResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ModelCatalogBinding get binding => $_getN(0);
  @$pb.TagNumber(1)
  set binding(ModelCatalogBinding value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBinding() => $_has(0);
  @$pb.TagNumber(1)
  void clearBinding() => $_clearField(1);
  @$pb.TagNumber(1)
  ModelCatalogBinding ensureBinding() => $_ensure(0);
}

class DeleteModelCatalogBindingRequest extends $pb.GeneratedMessage {
  factory DeleteModelCatalogBindingRequest({
    $core.String? bindingId,
  }) {
    final result = DeleteModelCatalogBindingRequest._();
    if (bindingId != null) result.bindingId = bindingId;
    return result;
  }

  DeleteModelCatalogBindingRequest._();

  factory DeleteModelCatalogBindingRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteModelCatalogBindingRequest()..mergeFromBuffer(data, registry);
  factory DeleteModelCatalogBindingRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteModelCatalogBindingRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteModelCatalogBindingRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteModelCatalogBindingRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'bindingId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteModelCatalogBindingRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteModelCatalogBindingRequest copyWith(
          void Function(DeleteModelCatalogBindingRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteModelCatalogBindingRequest))
          as DeleteModelCatalogBindingRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteModelCatalogBindingRequest() / DeleteModelCatalogBindingRequest.new instead')
  static DeleteModelCatalogBindingRequest create() =>
      DeleteModelCatalogBindingRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteModelCatalogBindingRequest._();
  @$core.override
  DeleteModelCatalogBindingRequest createEmptyInstance() =>
      DeleteModelCatalogBindingRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteModelCatalogBindingRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteModelCatalogBindingRequest>(
          DeleteModelCatalogBindingRequest.$_createMessage);
  static DeleteModelCatalogBindingRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get bindingId => $_getSZ(0);
  @$pb.TagNumber(1)
  set bindingId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBindingId() => $_has(0);
  @$pb.TagNumber(1)
  void clearBindingId() => $_clearField(1);
}

class DeleteModelCatalogBindingResponse extends $pb.GeneratedMessage {
  factory DeleteModelCatalogBindingResponse({
    $core.bool? deleted,
  }) {
    final result = DeleteModelCatalogBindingResponse._();
    if (deleted != null) result.deleted = deleted;
    return result;
  }

  DeleteModelCatalogBindingResponse._();

  factory DeleteModelCatalogBindingResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteModelCatalogBindingResponse()..mergeFromBuffer(data, registry);
  factory DeleteModelCatalogBindingResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteModelCatalogBindingResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteModelCatalogBindingResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DeleteModelCatalogBindingResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteModelCatalogBindingResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteModelCatalogBindingResponse copyWith(
          void Function(DeleteModelCatalogBindingResponse) updates) =>
      super.copyWith((message) =>
              updates(message as DeleteModelCatalogBindingResponse))
          as DeleteModelCatalogBindingResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteModelCatalogBindingResponse() / DeleteModelCatalogBindingResponse.new instead')
  static DeleteModelCatalogBindingResponse create() =>
      DeleteModelCatalogBindingResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteModelCatalogBindingResponse._();
  @$core.override
  DeleteModelCatalogBindingResponse createEmptyInstance() =>
      DeleteModelCatalogBindingResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteModelCatalogBindingResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteModelCatalogBindingResponse>(
          DeleteModelCatalogBindingResponse.$_createMessage);
  static DeleteModelCatalogBindingResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);
}

/// ProxyEndpoint describes a single non-secret proxy server address (design/0089).
class ProxyEndpoint extends $pb.GeneratedMessage {
  factory ProxyEndpoint({
    $core.String? protocol,
    $core.String? host,
    $core.int? port,
  }) {
    final result = ProxyEndpoint._();
    if (protocol != null) result.protocol = protocol;
    if (host != null) result.host = host;
    if (port != null) result.port = port;
    return result;
  }

  ProxyEndpoint._();

  factory ProxyEndpoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProxyEndpoint()..mergeFromBuffer(data, registry);
  factory ProxyEndpoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProxyEndpoint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProxyEndpoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ProxyEndpoint.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'protocol')
    ..aOS(2, _omitFieldNames ? '' : 'host')
    ..aI(3, _omitFieldNames ? '' : 'port', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProxyEndpoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProxyEndpoint copyWith(void Function(ProxyEndpoint) updates) =>
      super.copyWith((message) => updates(message as ProxyEndpoint))
          as ProxyEndpoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProxyEndpoint() / ProxyEndpoint.new instead')
  static ProxyEndpoint create() => ProxyEndpoint._();
  static $pb.GeneratedMessage $_createMessage() => ProxyEndpoint._();
  @$core.override
  ProxyEndpoint createEmptyInstance() => ProxyEndpoint._();
  @$core.pragma('dart2js:noInline')
  static ProxyEndpoint getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProxyEndpoint>(
          ProxyEndpoint.$_createMessage);
  static ProxyEndpoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get protocol => $_getSZ(0);
  @$pb.TagNumber(1)
  set protocol($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocol() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocol() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get host => $_getSZ(1);
  @$pb.TagNumber(2)
  set host($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHost() => $_has(1);
  @$pb.TagNumber(2)
  void clearHost() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get port => $_getIZ(2);
  @$pb.TagNumber(3)
  set port($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPort() => $_has(2);
  @$pb.TagNumber(3)
  void clearPort() => $_clearField(3);
}

/// ProxyBypassList wraps repeated bypass rules for explicit clear semantics on Settings updates (design/0089).
class ProxyBypassList extends $pb.GeneratedMessage {
  factory ProxyBypassList({
    $core.Iterable<$core.String>? entries,
  }) {
    final result = ProxyBypassList._();
    if (entries != null) result.entries.addAll(entries);
    return result;
  }

  ProxyBypassList._();

  factory ProxyBypassList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProxyBypassList()..mergeFromBuffer(data, registry);
  factory ProxyBypassList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProxyBypassList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProxyBypassList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: ProxyBypassList.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'entries')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProxyBypassList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProxyBypassList copyWith(void Function(ProxyBypassList) updates) =>
      super.copyWith((message) => updates(message as ProxyBypassList))
          as ProxyBypassList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProxyBypassList() / ProxyBypassList.new instead')
  static ProxyBypassList create() => ProxyBypassList._();
  static $pb.GeneratedMessage $_createMessage() => ProxyBypassList._();
  @$core.override
  ProxyBypassList createEmptyInstance() => ProxyBypassList._();
  @$core.pragma('dart2js:noInline')
  static ProxyBypassList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProxyBypassList>(
          ProxyBypassList.$_createMessage);
  static ProxyBypassList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get entries => $_getList(0);
}

/// DetectedSystemProxySnapshot reports the detected OS/environment proxy state on this host (design/0089).
class DetectedSystemProxySnapshot extends $pb.GeneratedMessage {
  factory DetectedSystemProxySnapshot({
    $core.String? source,
    $core.bool? active,
    ProxyEndpoint? http,
    ProxyEndpoint? https,
    ProxyEndpoint? socks5,
    $core.Iterable<$core.String>? bypassEntries,
    $core.bool? pacDetected,
    $core.String? pacUrlRedacted,
    $fixnum.Int64? detectedAtUnixMs,
  }) {
    final result = DetectedSystemProxySnapshot._();
    if (source != null) result.source = source;
    if (active != null) result.active = active;
    if (http != null) result.http = http;
    if (https != null) result.https = https;
    if (socks5 != null) result.socks5 = socks5;
    if (bypassEntries != null) result.bypassEntries.addAll(bypassEntries);
    if (pacDetected != null) result.pacDetected = pacDetected;
    if (pacUrlRedacted != null) result.pacUrlRedacted = pacUrlRedacted;
    if (detectedAtUnixMs != null) result.detectedAtUnixMs = detectedAtUnixMs;
    return result;
  }

  DetectedSystemProxySnapshot._();

  factory DetectedSystemProxySnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetectedSystemProxySnapshot()..mergeFromBuffer(data, registry);
  factory DetectedSystemProxySnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetectedSystemProxySnapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetectedSystemProxySnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DetectedSystemProxySnapshot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'source')
    ..aOB(2, _omitFieldNames ? '' : 'active')
    ..aOM<ProxyEndpoint>(3, _omitFieldNames ? '' : 'http',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOM<ProxyEndpoint>(4, _omitFieldNames ? '' : 'https',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOM<ProxyEndpoint>(5, _omitFieldNames ? '' : 'socks5',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..pPS(6, _omitFieldNames ? '' : 'bypassEntries')
    ..aOB(7, _omitFieldNames ? '' : 'pacDetected')
    ..aOS(8, _omitFieldNames ? '' : 'pacUrlRedacted')
    ..aInt64(9, _omitFieldNames ? '' : 'detectedAtUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectedSystemProxySnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectedSystemProxySnapshot copyWith(
          void Function(DetectedSystemProxySnapshot) updates) =>
      super.copyWith(
              (message) => updates(message as DetectedSystemProxySnapshot))
          as DetectedSystemProxySnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DetectedSystemProxySnapshot() / DetectedSystemProxySnapshot.new instead')
  static DetectedSystemProxySnapshot create() =>
      DetectedSystemProxySnapshot._();
  static $pb.GeneratedMessage $_createMessage() =>
      DetectedSystemProxySnapshot._();
  @$core.override
  DetectedSystemProxySnapshot createEmptyInstance() =>
      DetectedSystemProxySnapshot._();
  @$core.pragma('dart2js:noInline')
  static DetectedSystemProxySnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetectedSystemProxySnapshot>(
          DetectedSystemProxySnapshot.$_createMessage);
  static DetectedSystemProxySnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get source => $_getSZ(0);
  @$pb.TagNumber(1)
  set source($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSource() => $_has(0);
  @$pb.TagNumber(1)
  void clearSource() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get active => $_getBF(1);
  @$pb.TagNumber(2)
  set active($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActive() => $_has(1);
  @$pb.TagNumber(2)
  void clearActive() => $_clearField(2);

  @$pb.TagNumber(3)
  ProxyEndpoint get http => $_getN(2);
  @$pb.TagNumber(3)
  set http(ProxyEndpoint value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasHttp() => $_has(2);
  @$pb.TagNumber(3)
  void clearHttp() => $_clearField(3);
  @$pb.TagNumber(3)
  ProxyEndpoint ensureHttp() => $_ensure(2);

  @$pb.TagNumber(4)
  ProxyEndpoint get https => $_getN(3);
  @$pb.TagNumber(4)
  set https(ProxyEndpoint value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasHttps() => $_has(3);
  @$pb.TagNumber(4)
  void clearHttps() => $_clearField(4);
  @$pb.TagNumber(4)
  ProxyEndpoint ensureHttps() => $_ensure(3);

  @$pb.TagNumber(5)
  ProxyEndpoint get socks5 => $_getN(4);
  @$pb.TagNumber(5)
  set socks5(ProxyEndpoint value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSocks5() => $_has(4);
  @$pb.TagNumber(5)
  void clearSocks5() => $_clearField(5);
  @$pb.TagNumber(5)
  ProxyEndpoint ensureSocks5() => $_ensure(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get bypassEntries => $_getList(5);

  @$pb.TagNumber(7)
  $core.bool get pacDetected => $_getBF(6);
  @$pb.TagNumber(7)
  set pacDetected($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPacDetected() => $_has(6);
  @$pb.TagNumber(7)
  void clearPacDetected() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get pacUrlRedacted => $_getSZ(7);
  @$pb.TagNumber(8)
  set pacUrlRedacted($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPacUrlRedacted() => $_has(7);
  @$pb.TagNumber(8)
  void clearPacUrlRedacted() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get detectedAtUnixMs => $_getI64(8);
  @$pb.TagNumber(9)
  set detectedAtUnixMs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDetectedAtUnixMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearDetectedAtUnixMs() => $_clearField(9);
}

/// NetworkProxySettingsSummary exposes redacted network proxy settings and effective state (design/0089).
class NetworkProxySettingsSummary extends $pb.GeneratedMessage {
  factory NetworkProxySettingsSummary({
    $core.String? mode,
    $core.bool? usePerProtocol,
    ProxyEndpoint? unified,
    ProxyEndpoint? http,
    ProxyEndpoint? https,
    ProxyEndpoint? socks5,
    $core.bool? authConfigured,
    $core.String? username,
    $core.bool? bypassPrivateRanges,
    $core.Iterable<$core.String>? bypassList,
    $core.bool? applyToHarnesses,
    $core.bool? applyToTerminal,
    $core.bool? localBridgeActive,
    $fixnum.Int64? generation,
    DetectedSystemProxySnapshot? detectedSystem,
    $fixnum.Int64? updatedAtUnixMs,
  }) {
    final result = NetworkProxySettingsSummary._();
    if (mode != null) result.mode = mode;
    if (usePerProtocol != null) result.usePerProtocol = usePerProtocol;
    if (unified != null) result.unified = unified;
    if (http != null) result.http = http;
    if (https != null) result.https = https;
    if (socks5 != null) result.socks5 = socks5;
    if (authConfigured != null) result.authConfigured = authConfigured;
    if (username != null) result.username = username;
    if (bypassPrivateRanges != null)
      result.bypassPrivateRanges = bypassPrivateRanges;
    if (bypassList != null) result.bypassList.addAll(bypassList);
    if (applyToHarnesses != null) result.applyToHarnesses = applyToHarnesses;
    if (applyToTerminal != null) result.applyToTerminal = applyToTerminal;
    if (localBridgeActive != null) result.localBridgeActive = localBridgeActive;
    if (generation != null) result.generation = generation;
    if (detectedSystem != null) result.detectedSystem = detectedSystem;
    if (updatedAtUnixMs != null) result.updatedAtUnixMs = updatedAtUnixMs;
    return result;
  }

  NetworkProxySettingsSummary._();

  factory NetworkProxySettingsSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NetworkProxySettingsSummary()..mergeFromBuffer(data, registry);
  factory NetworkProxySettingsSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NetworkProxySettingsSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NetworkProxySettingsSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: NetworkProxySettingsSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'mode')
    ..aOB(2, _omitFieldNames ? '' : 'usePerProtocol')
    ..aOM<ProxyEndpoint>(3, _omitFieldNames ? '' : 'unified',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOM<ProxyEndpoint>(4, _omitFieldNames ? '' : 'http',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOM<ProxyEndpoint>(5, _omitFieldNames ? '' : 'https',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOM<ProxyEndpoint>(6, _omitFieldNames ? '' : 'socks5',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOB(7, _omitFieldNames ? '' : 'authConfigured')
    ..aOS(8, _omitFieldNames ? '' : 'username')
    ..aOB(9, _omitFieldNames ? '' : 'bypassPrivateRanges')
    ..pPS(10, _omitFieldNames ? '' : 'bypassList')
    ..aOB(11, _omitFieldNames ? '' : 'applyToHarnesses')
    ..aOB(12, _omitFieldNames ? '' : 'applyToTerminal')
    ..aOB(13, _omitFieldNames ? '' : 'localBridgeActive')
    ..a<$fixnum.Int64>(
        14, _omitFieldNames ? '' : 'generation', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<DetectedSystemProxySnapshot>(
        15, _omitFieldNames ? '' : 'detectedSystem',
        subBuilder: DetectedSystemProxySnapshot.$_createMessage)
    ..aInt64(16, _omitFieldNames ? '' : 'updatedAtUnixMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NetworkProxySettingsSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NetworkProxySettingsSummary copyWith(
          void Function(NetworkProxySettingsSummary) updates) =>
      super.copyWith(
              (message) => updates(message as NetworkProxySettingsSummary))
          as NetworkProxySettingsSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NetworkProxySettingsSummary() / NetworkProxySettingsSummary.new instead')
  static NetworkProxySettingsSummary create() =>
      NetworkProxySettingsSummary._();
  static $pb.GeneratedMessage $_createMessage() =>
      NetworkProxySettingsSummary._();
  @$core.override
  NetworkProxySettingsSummary createEmptyInstance() =>
      NetworkProxySettingsSummary._();
  @$core.pragma('dart2js:noInline')
  static NetworkProxySettingsSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NetworkProxySettingsSummary>(
          NetworkProxySettingsSummary.$_createMessage);
  static NetworkProxySettingsSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mode => $_getSZ(0);
  @$pb.TagNumber(1)
  set mode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get usePerProtocol => $_getBF(1);
  @$pb.TagNumber(2)
  set usePerProtocol($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUsePerProtocol() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsePerProtocol() => $_clearField(2);

  @$pb.TagNumber(3)
  ProxyEndpoint get unified => $_getN(2);
  @$pb.TagNumber(3)
  set unified(ProxyEndpoint value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasUnified() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnified() => $_clearField(3);
  @$pb.TagNumber(3)
  ProxyEndpoint ensureUnified() => $_ensure(2);

  @$pb.TagNumber(4)
  ProxyEndpoint get http => $_getN(3);
  @$pb.TagNumber(4)
  set http(ProxyEndpoint value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasHttp() => $_has(3);
  @$pb.TagNumber(4)
  void clearHttp() => $_clearField(4);
  @$pb.TagNumber(4)
  ProxyEndpoint ensureHttp() => $_ensure(3);

  @$pb.TagNumber(5)
  ProxyEndpoint get https => $_getN(4);
  @$pb.TagNumber(5)
  set https(ProxyEndpoint value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasHttps() => $_has(4);
  @$pb.TagNumber(5)
  void clearHttps() => $_clearField(5);
  @$pb.TagNumber(5)
  ProxyEndpoint ensureHttps() => $_ensure(4);

  @$pb.TagNumber(6)
  ProxyEndpoint get socks5 => $_getN(5);
  @$pb.TagNumber(6)
  set socks5(ProxyEndpoint value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSocks5() => $_has(5);
  @$pb.TagNumber(6)
  void clearSocks5() => $_clearField(6);
  @$pb.TagNumber(6)
  ProxyEndpoint ensureSocks5() => $_ensure(5);

  @$pb.TagNumber(7)
  $core.bool get authConfigured => $_getBF(6);
  @$pb.TagNumber(7)
  set authConfigured($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAuthConfigured() => $_has(6);
  @$pb.TagNumber(7)
  void clearAuthConfigured() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get username => $_getSZ(7);
  @$pb.TagNumber(8)
  set username($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasUsername() => $_has(7);
  @$pb.TagNumber(8)
  void clearUsername() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get bypassPrivateRanges => $_getBF(8);
  @$pb.TagNumber(9)
  set bypassPrivateRanges($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasBypassPrivateRanges() => $_has(8);
  @$pb.TagNumber(9)
  void clearBypassPrivateRanges() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get bypassList => $_getList(9);

  @$pb.TagNumber(11)
  $core.bool get applyToHarnesses => $_getBF(10);
  @$pb.TagNumber(11)
  set applyToHarnesses($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasApplyToHarnesses() => $_has(10);
  @$pb.TagNumber(11)
  void clearApplyToHarnesses() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get applyToTerminal => $_getBF(11);
  @$pb.TagNumber(12)
  set applyToTerminal($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasApplyToTerminal() => $_has(11);
  @$pb.TagNumber(12)
  void clearApplyToTerminal() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get localBridgeActive => $_getBF(12);
  @$pb.TagNumber(13)
  set localBridgeActive($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasLocalBridgeActive() => $_has(12);
  @$pb.TagNumber(13)
  void clearLocalBridgeActive() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get generation => $_getI64(13);
  @$pb.TagNumber(14)
  set generation($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasGeneration() => $_has(13);
  @$pb.TagNumber(14)
  void clearGeneration() => $_clearField(14);

  @$pb.TagNumber(15)
  DetectedSystemProxySnapshot get detectedSystem => $_getN(14);
  @$pb.TagNumber(15)
  set detectedSystem(DetectedSystemProxySnapshot value) =>
      $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasDetectedSystem() => $_has(14);
  @$pb.TagNumber(15)
  void clearDetectedSystem() => $_clearField(15);
  @$pb.TagNumber(15)
  DetectedSystemProxySnapshot ensureDetectedSystem() => $_ensure(14);

  @$pb.TagNumber(16)
  $fixnum.Int64 get updatedAtUnixMs => $_getI64(15);
  @$pb.TagNumber(16)
  set updatedAtUnixMs($fixnum.Int64 value) => $_setInt64(15, value);
  @$pb.TagNumber(16)
  $core.bool hasUpdatedAtUnixMs() => $_has(15);
  @$pb.TagNumber(16)
  void clearUpdatedAtUnixMs() => $_clearField(16);
}

/// NetworkProxySettingsPatch partially updates network proxy settings without zero-value overwrite (design/0089).
class NetworkProxySettingsPatch extends $pb.GeneratedMessage {
  factory NetworkProxySettingsPatch({
    $core.String? mode,
    $core.bool? usePerProtocol,
    ProxyEndpoint? unified,
    ProxyEndpoint? http,
    ProxyEndpoint? https,
    ProxyEndpoint? socks5,
    $core.String? username,
    $core.String? password,
    $core.bool? clearAuth,
    $core.bool? bypassPrivateRanges,
    ProxyBypassList? bypassList,
    $core.bool? applyToHarnesses,
    $core.bool? applyToTerminal,
  }) {
    final result = NetworkProxySettingsPatch._();
    if (mode != null) result.mode = mode;
    if (usePerProtocol != null) result.usePerProtocol = usePerProtocol;
    if (unified != null) result.unified = unified;
    if (http != null) result.http = http;
    if (https != null) result.https = https;
    if (socks5 != null) result.socks5 = socks5;
    if (username != null) result.username = username;
    if (password != null) result.password = password;
    if (clearAuth != null) result.clearAuth = clearAuth;
    if (bypassPrivateRanges != null)
      result.bypassPrivateRanges = bypassPrivateRanges;
    if (bypassList != null) result.bypassList = bypassList;
    if (applyToHarnesses != null) result.applyToHarnesses = applyToHarnesses;
    if (applyToTerminal != null) result.applyToTerminal = applyToTerminal;
    return result;
  }

  NetworkProxySettingsPatch._();

  factory NetworkProxySettingsPatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NetworkProxySettingsPatch()..mergeFromBuffer(data, registry);
  factory NetworkProxySettingsPatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NetworkProxySettingsPatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NetworkProxySettingsPatch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: NetworkProxySettingsPatch.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'mode')
    ..aOB(2, _omitFieldNames ? '' : 'usePerProtocol')
    ..aOM<ProxyEndpoint>(3, _omitFieldNames ? '' : 'unified',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOM<ProxyEndpoint>(4, _omitFieldNames ? '' : 'http',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOM<ProxyEndpoint>(5, _omitFieldNames ? '' : 'https',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOM<ProxyEndpoint>(6, _omitFieldNames ? '' : 'socks5',
        subBuilder: ProxyEndpoint.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'username')
    ..aOS(8, _omitFieldNames ? '' : 'password')
    ..aOB(9, _omitFieldNames ? '' : 'clearAuth')
    ..aOB(10, _omitFieldNames ? '' : 'bypassPrivateRanges')
    ..aOM<ProxyBypassList>(11, _omitFieldNames ? '' : 'bypassList',
        subBuilder: ProxyBypassList.$_createMessage)
    ..aOB(12, _omitFieldNames ? '' : 'applyToHarnesses')
    ..aOB(13, _omitFieldNames ? '' : 'applyToTerminal')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NetworkProxySettingsPatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NetworkProxySettingsPatch copyWith(
          void Function(NetworkProxySettingsPatch) updates) =>
      super.copyWith((message) => updates(message as NetworkProxySettingsPatch))
          as NetworkProxySettingsPatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NetworkProxySettingsPatch() / NetworkProxySettingsPatch.new instead')
  static NetworkProxySettingsPatch create() => NetworkProxySettingsPatch._();
  static $pb.GeneratedMessage $_createMessage() =>
      NetworkProxySettingsPatch._();
  @$core.override
  NetworkProxySettingsPatch createEmptyInstance() =>
      NetworkProxySettingsPatch._();
  @$core.pragma('dart2js:noInline')
  static NetworkProxySettingsPatch getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NetworkProxySettingsPatch>(
          NetworkProxySettingsPatch.$_createMessage);
  static NetworkProxySettingsPatch? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mode => $_getSZ(0);
  @$pb.TagNumber(1)
  set mode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get usePerProtocol => $_getBF(1);
  @$pb.TagNumber(2)
  set usePerProtocol($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUsePerProtocol() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsePerProtocol() => $_clearField(2);

  @$pb.TagNumber(3)
  ProxyEndpoint get unified => $_getN(2);
  @$pb.TagNumber(3)
  set unified(ProxyEndpoint value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasUnified() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnified() => $_clearField(3);
  @$pb.TagNumber(3)
  ProxyEndpoint ensureUnified() => $_ensure(2);

  @$pb.TagNumber(4)
  ProxyEndpoint get http => $_getN(3);
  @$pb.TagNumber(4)
  set http(ProxyEndpoint value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasHttp() => $_has(3);
  @$pb.TagNumber(4)
  void clearHttp() => $_clearField(4);
  @$pb.TagNumber(4)
  ProxyEndpoint ensureHttp() => $_ensure(3);

  @$pb.TagNumber(5)
  ProxyEndpoint get https => $_getN(4);
  @$pb.TagNumber(5)
  set https(ProxyEndpoint value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasHttps() => $_has(4);
  @$pb.TagNumber(5)
  void clearHttps() => $_clearField(5);
  @$pb.TagNumber(5)
  ProxyEndpoint ensureHttps() => $_ensure(4);

  @$pb.TagNumber(6)
  ProxyEndpoint get socks5 => $_getN(5);
  @$pb.TagNumber(6)
  set socks5(ProxyEndpoint value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSocks5() => $_has(5);
  @$pb.TagNumber(6)
  void clearSocks5() => $_clearField(6);
  @$pb.TagNumber(6)
  ProxyEndpoint ensureSocks5() => $_ensure(5);

  @$pb.TagNumber(7)
  $core.String get username => $_getSZ(6);
  @$pb.TagNumber(7)
  set username($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUsername() => $_has(6);
  @$pb.TagNumber(7)
  void clearUsername() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get password => $_getSZ(7);
  @$pb.TagNumber(8)
  set password($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPassword() => $_has(7);
  @$pb.TagNumber(8)
  void clearPassword() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get clearAuth => $_getBF(8);
  @$pb.TagNumber(9)
  set clearAuth($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasClearAuth() => $_has(8);
  @$pb.TagNumber(9)
  void clearClearAuth() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get bypassPrivateRanges => $_getBF(9);
  @$pb.TagNumber(10)
  set bypassPrivateRanges($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasBypassPrivateRanges() => $_has(9);
  @$pb.TagNumber(10)
  void clearBypassPrivateRanges() => $_clearField(10);

  @$pb.TagNumber(11)
  ProxyBypassList get bypassList => $_getN(10);
  @$pb.TagNumber(11)
  set bypassList(ProxyBypassList value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasBypassList() => $_has(10);
  @$pb.TagNumber(11)
  void clearBypassList() => $_clearField(11);
  @$pb.TagNumber(11)
  ProxyBypassList ensureBypassList() => $_ensure(10);

  @$pb.TagNumber(12)
  $core.bool get applyToHarnesses => $_getBF(11);
  @$pb.TagNumber(12)
  set applyToHarnesses($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasApplyToHarnesses() => $_has(11);
  @$pb.TagNumber(12)
  void clearApplyToHarnesses() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get applyToTerminal => $_getBF(12);
  @$pb.TagNumber(13)
  set applyToTerminal($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasApplyToTerminal() => $_has(12);
  @$pb.TagNumber(13)
  void clearApplyToTerminal() => $_clearField(13);
}

class DetectSystemProxyRequest extends $pb.GeneratedMessage {
  factory DetectSystemProxyRequest({
    $core.bool? forceRefresh,
  }) {
    final result = DetectSystemProxyRequest._();
    if (forceRefresh != null) result.forceRefresh = forceRefresh;
    return result;
  }

  DetectSystemProxyRequest._();

  factory DetectSystemProxyRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetectSystemProxyRequest()..mergeFromBuffer(data, registry);
  factory DetectSystemProxyRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetectSystemProxyRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetectSystemProxyRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DetectSystemProxyRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'forceRefresh')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectSystemProxyRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectSystemProxyRequest copyWith(
          void Function(DetectSystemProxyRequest) updates) =>
      super.copyWith((message) => updates(message as DetectSystemProxyRequest))
          as DetectSystemProxyRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DetectSystemProxyRequest() / DetectSystemProxyRequest.new instead')
  static DetectSystemProxyRequest create() => DetectSystemProxyRequest._();
  static $pb.GeneratedMessage $_createMessage() => DetectSystemProxyRequest._();
  @$core.override
  DetectSystemProxyRequest createEmptyInstance() =>
      DetectSystemProxyRequest._();
  @$core.pragma('dart2js:noInline')
  static DetectSystemProxyRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetectSystemProxyRequest>(
          DetectSystemProxyRequest.$_createMessage);
  static DetectSystemProxyRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get forceRefresh => $_getBF(0);
  @$pb.TagNumber(1)
  set forceRefresh($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasForceRefresh() => $_has(0);
  @$pb.TagNumber(1)
  void clearForceRefresh() => $_clearField(1);
}

class DetectSystemProxyResponse extends $pb.GeneratedMessage {
  factory DetectSystemProxyResponse({
    DetectedSystemProxySnapshot? detected,
  }) {
    final result = DetectSystemProxyResponse._();
    if (detected != null) result.detected = detected;
    return result;
  }

  DetectSystemProxyResponse._();

  factory DetectSystemProxyResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetectSystemProxyResponse()..mergeFromBuffer(data, registry);
  factory DetectSystemProxyResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetectSystemProxyResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetectSystemProxyResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: DetectSystemProxyResponse.$_createMessage)
    ..aOM<DetectedSystemProxySnapshot>(1, _omitFieldNames ? '' : 'detected',
        subBuilder: DetectedSystemProxySnapshot.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectSystemProxyResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectSystemProxyResponse copyWith(
          void Function(DetectSystemProxyResponse) updates) =>
      super.copyWith((message) => updates(message as DetectSystemProxyResponse))
          as DetectSystemProxyResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DetectSystemProxyResponse() / DetectSystemProxyResponse.new instead')
  static DetectSystemProxyResponse create() => DetectSystemProxyResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DetectSystemProxyResponse._();
  @$core.override
  DetectSystemProxyResponse createEmptyInstance() =>
      DetectSystemProxyResponse._();
  @$core.pragma('dart2js:noInline')
  static DetectSystemProxyResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetectSystemProxyResponse>(
          DetectSystemProxyResponse.$_createMessage);
  static DetectSystemProxyResponse? _defaultInstance;

  @$pb.TagNumber(1)
  DetectedSystemProxySnapshot get detected => $_getN(0);
  @$pb.TagNumber(1)
  set detected(DetectedSystemProxySnapshot value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDetected() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetected() => $_clearField(1);
  @$pb.TagNumber(1)
  DetectedSystemProxySnapshot ensureDetected() => $_ensure(0);
}

class TestNetworkProxyRequest extends $pb.GeneratedMessage {
  factory TestNetworkProxyRequest({
    $core.String? targetUrl,
    NetworkProxySettingsPatch? draftOverride,
    $core.int? timeoutMs,
  }) {
    final result = TestNetworkProxyRequest._();
    if (targetUrl != null) result.targetUrl = targetUrl;
    if (draftOverride != null) result.draftOverride = draftOverride;
    if (timeoutMs != null) result.timeoutMs = timeoutMs;
    return result;
  }

  TestNetworkProxyRequest._();

  factory TestNetworkProxyRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestNetworkProxyRequest()..mergeFromBuffer(data, registry);
  factory TestNetworkProxyRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestNetworkProxyRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TestNetworkProxyRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TestNetworkProxyRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'targetUrl')
    ..aOM<NetworkProxySettingsPatch>(2, _omitFieldNames ? '' : 'draftOverride',
        subBuilder: NetworkProxySettingsPatch.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'timeoutMs', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestNetworkProxyRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestNetworkProxyRequest copyWith(
          void Function(TestNetworkProxyRequest) updates) =>
      super.copyWith((message) => updates(message as TestNetworkProxyRequest))
          as TestNetworkProxyRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TestNetworkProxyRequest() / TestNetworkProxyRequest.new instead')
  static TestNetworkProxyRequest create() => TestNetworkProxyRequest._();
  static $pb.GeneratedMessage $_createMessage() => TestNetworkProxyRequest._();
  @$core.override
  TestNetworkProxyRequest createEmptyInstance() => TestNetworkProxyRequest._();
  @$core.pragma('dart2js:noInline')
  static TestNetworkProxyRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TestNetworkProxyRequest>(
          TestNetworkProxyRequest.$_createMessage);
  static TestNetworkProxyRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get targetUrl => $_getSZ(0);
  @$pb.TagNumber(1)
  set targetUrl($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTargetUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearTargetUrl() => $_clearField(1);

  @$pb.TagNumber(2)
  NetworkProxySettingsPatch get draftOverride => $_getN(1);
  @$pb.TagNumber(2)
  set draftOverride(NetworkProxySettingsPatch value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDraftOverride() => $_has(1);
  @$pb.TagNumber(2)
  void clearDraftOverride() => $_clearField(2);
  @$pb.TagNumber(2)
  NetworkProxySettingsPatch ensureDraftOverride() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.int get timeoutMs => $_getIZ(2);
  @$pb.TagNumber(3)
  set timeoutMs($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimeoutMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimeoutMs() => $_clearField(3);
}

class TestNetworkProxyResponse extends $pb.GeneratedMessage {
  factory TestNetworkProxyResponse({
    $core.bool? ok,
    $fixnum.Int64? latencyMs,
    $core.int? httpStatus,
    $core.String? effectiveMode,
    $core.String? resolvedRoute,
    $core.String? errorReason,
    $core.String? message,
    $core.String? detail,
  }) {
    final result = TestNetworkProxyResponse._();
    if (ok != null) result.ok = ok;
    if (latencyMs != null) result.latencyMs = latencyMs;
    if (httpStatus != null) result.httpStatus = httpStatus;
    if (effectiveMode != null) result.effectiveMode = effectiveMode;
    if (resolvedRoute != null) result.resolvedRoute = resolvedRoute;
    if (errorReason != null) result.errorReason = errorReason;
    if (message != null) result.message = message;
    if (detail != null) result.detail = detail;
    return result;
  }

  TestNetworkProxyResponse._();

  factory TestNetworkProxyResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestNetworkProxyResponse()..mergeFromBuffer(data, registry);
  factory TestNetworkProxyResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TestNetworkProxyResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TestNetworkProxyResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'verdor.core.v1'),
      createEmptyInstance: TestNetworkProxyResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ok')
    ..aInt64(2, _omitFieldNames ? '' : 'latencyMs')
    ..aI(3, _omitFieldNames ? '' : 'httpStatus')
    ..aOS(4, _omitFieldNames ? '' : 'effectiveMode')
    ..aOS(5, _omitFieldNames ? '' : 'resolvedRoute')
    ..aOS(6, _omitFieldNames ? '' : 'errorReason')
    ..aOS(7, _omitFieldNames ? '' : 'message')
    ..aOS(8, _omitFieldNames ? '' : 'detail')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestNetworkProxyResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestNetworkProxyResponse copyWith(
          void Function(TestNetworkProxyResponse) updates) =>
      super.copyWith((message) => updates(message as TestNetworkProxyResponse))
          as TestNetworkProxyResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TestNetworkProxyResponse() / TestNetworkProxyResponse.new instead')
  static TestNetworkProxyResponse create() => TestNetworkProxyResponse._();
  static $pb.GeneratedMessage $_createMessage() => TestNetworkProxyResponse._();
  @$core.override
  TestNetworkProxyResponse createEmptyInstance() =>
      TestNetworkProxyResponse._();
  @$core.pragma('dart2js:noInline')
  static TestNetworkProxyResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TestNetworkProxyResponse>(
          TestNetworkProxyResponse.$_createMessage);
  static TestNetworkProxyResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ok => $_getBF(0);
  @$pb.TagNumber(1)
  set ok($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOk() => $_has(0);
  @$pb.TagNumber(1)
  void clearOk() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get latencyMs => $_getI64(1);
  @$pb.TagNumber(2)
  set latencyMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatencyMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatencyMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get httpStatus => $_getIZ(2);
  @$pb.TagNumber(3)
  set httpStatus($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHttpStatus() => $_has(2);
  @$pb.TagNumber(3)
  void clearHttpStatus() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get effectiveMode => $_getSZ(3);
  @$pb.TagNumber(4)
  set effectiveMode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEffectiveMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearEffectiveMode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get resolvedRoute => $_getSZ(4);
  @$pb.TagNumber(5)
  set resolvedRoute($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasResolvedRoute() => $_has(4);
  @$pb.TagNumber(5)
  void clearResolvedRoute() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get errorReason => $_getSZ(5);
  @$pb.TagNumber(6)
  set errorReason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasErrorReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearErrorReason() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get message => $_getSZ(6);
  @$pb.TagNumber(7)
  set message($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMessage() => $_has(6);
  @$pb.TagNumber(7)
  void clearMessage() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get detail => $_getSZ(7);
  @$pb.TagNumber(8)
  set detail($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDetail() => $_has(7);
  @$pb.TagNumber(8)
  void clearDetail() => $_clearField(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
