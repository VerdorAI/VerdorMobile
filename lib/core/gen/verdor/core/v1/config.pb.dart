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
}

class ModelMetadataQuery extends $pb.GeneratedMessage {
  factory ModelMetadataQuery({
    $core.String? providerId,
    $core.String? modelId,
  }) {
    final result = ModelMetadataQuery._();
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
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
}

class ResolvedModelMetadata extends $pb.GeneratedMessage {
  factory ResolvedModelMetadata({
    $core.String? queryProviderId,
    $core.String? queryModelId,
    $core.bool? matched,
    $core.String? matchedProvider,
    ModelDefinition? model,
  }) {
    final result = ResolvedModelMetadata._();
    if (queryProviderId != null) result.queryProviderId = queryProviderId;
    if (queryModelId != null) result.queryModelId = queryModelId;
    if (matched != null) result.matched = matched;
    if (matchedProvider != null) result.matchedProvider = matchedProvider;
    if (model != null) result.model = model;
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
  }) {
    final result = BambooCapabilitiesConfig._();
    if (enabled != null) result.enabled = enabled;
    if (providerId != null) result.providerId = providerId;
    if (modelId != null) result.modelId = modelId;
    if (thinkingLevel != null) result.thinkingLevel = thinkingLevel;
    if (features != null) result.features.addEntries(features);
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
}

class UpdateSettingsResponse extends $pb.GeneratedMessage {
  factory UpdateSettingsResponse({
    GetConfigSummaryResponse? summary,
  }) {
    final result = UpdateSettingsResponse._();
    if (summary != null) result.summary = summary;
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

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
