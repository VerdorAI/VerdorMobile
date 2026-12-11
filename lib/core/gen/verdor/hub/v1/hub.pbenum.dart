// This is a generated file - do not edit.
//
// Generated from verdor/hub/v1/hub.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// RegistrationMode 描述 Hub 实例允许账号注册的模式。
class RegistrationMode extends $pb.ProtobufEnum {
  static const RegistrationMode REGISTRATION_MODE_UNSPECIFIED =
      RegistrationMode._(
          0, _omitEnumNames ? '' : 'REGISTRATION_MODE_UNSPECIFIED');
  static const RegistrationMode REGISTRATION_MODE_OPEN =
      RegistrationMode._(1, _omitEnumNames ? '' : 'REGISTRATION_MODE_OPEN');
  static const RegistrationMode REGISTRATION_MODE_CLOSED_SINGLE_OWNER =
      RegistrationMode._(
          2, _omitEnumNames ? '' : 'REGISTRATION_MODE_CLOSED_SINGLE_OWNER');

  static const $core.List<RegistrationMode> values = <RegistrationMode>[
    REGISTRATION_MODE_UNSPECIFIED,
    REGISTRATION_MODE_OPEN,
    REGISTRATION_MODE_CLOSED_SINGLE_OWNER,
  ];

  static final $core.List<RegistrationMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static RegistrationMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RegistrationMode._(super.value, super.name);
}

/// MfaPolicy 描述 Hub 实例的二次验证（MFA）强制策略。
class MfaPolicy extends $pb.ProtobufEnum {
  static const MfaPolicy MFA_POLICY_UNSPECIFIED =
      MfaPolicy._(0, _omitEnumNames ? '' : 'MFA_POLICY_UNSPECIFIED');
  static const MfaPolicy MFA_POLICY_OPTIONAL =
      MfaPolicy._(1, _omitEnumNames ? '' : 'MFA_POLICY_OPTIONAL');
  static const MfaPolicy MFA_POLICY_REQUIRED =
      MfaPolicy._(2, _omitEnumNames ? '' : 'MFA_POLICY_REQUIRED');

  static const $core.List<MfaPolicy> values = <MfaPolicy>[
    MFA_POLICY_UNSPECIFIED,
    MFA_POLICY_OPTIONAL,
    MFA_POLICY_REQUIRED,
  ];

  static final $core.List<MfaPolicy?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static MfaPolicy? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MfaPolicy._(super.value, super.name);
}

/// MfaMethod 描述账号支持的二次验证方式。
class MfaMethod extends $pb.ProtobufEnum {
  static const MfaMethod MFA_METHOD_UNSPECIFIED =
      MfaMethod._(0, _omitEnumNames ? '' : 'MFA_METHOD_UNSPECIFIED');
  static const MfaMethod MFA_METHOD_TOTP =
      MfaMethod._(1, _omitEnumNames ? '' : 'MFA_METHOD_TOTP');
  static const MfaMethod MFA_METHOD_PASSKEY =
      MfaMethod._(2, _omitEnumNames ? '' : 'MFA_METHOD_PASSKEY');
  static const MfaMethod MFA_METHOD_RECOVERY_CODE =
      MfaMethod._(3, _omitEnumNames ? '' : 'MFA_METHOD_RECOVERY_CODE');

  static const $core.List<MfaMethod> values = <MfaMethod>[
    MFA_METHOD_UNSPECIFIED,
    MFA_METHOD_TOTP,
    MFA_METHOD_PASSKEY,
    MFA_METHOD_RECOVERY_CODE,
  ];

  static final $core.List<MfaMethod?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static MfaMethod? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MfaMethod._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
