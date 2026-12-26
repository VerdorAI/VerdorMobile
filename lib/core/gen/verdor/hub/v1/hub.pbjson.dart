// This is a generated file - do not edit.
//
// Generated from verdor/hub/v1/hub.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use registrationModeDescriptor instead')
const RegistrationMode$json = {
  '1': 'RegistrationMode',
  '2': [
    {'1': 'REGISTRATION_MODE_UNSPECIFIED', '2': 0},
    {'1': 'REGISTRATION_MODE_OPEN', '2': 1},
    {'1': 'REGISTRATION_MODE_CLOSED_SINGLE_OWNER', '2': 2},
  ],
};

/// Descriptor for `RegistrationMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List registrationModeDescriptor = $convert.base64Decode(
    'ChBSZWdpc3RyYXRpb25Nb2RlEiEKHVJFR0lTVFJBVElPTl9NT0RFX1VOU1BFQ0lGSUVEEAASGg'
    'oWUkVHSVNUUkFUSU9OX01PREVfT1BFThABEikKJVJFR0lTVFJBVElPTl9NT0RFX0NMT1NFRF9T'
    'SU5HTEVfT1dORVIQAg==');

@$core.Deprecated('Use mfaPolicyDescriptor instead')
const MfaPolicy$json = {
  '1': 'MfaPolicy',
  '2': [
    {'1': 'MFA_POLICY_UNSPECIFIED', '2': 0},
    {'1': 'MFA_POLICY_OPTIONAL', '2': 1},
    {'1': 'MFA_POLICY_REQUIRED', '2': 2},
  ],
};

/// Descriptor for `MfaPolicy`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List mfaPolicyDescriptor = $convert.base64Decode(
    'CglNZmFQb2xpY3kSGgoWTUZBX1BPTElDWV9VTlNQRUNJRklFRBAAEhcKE01GQV9QT0xJQ1lfT1'
    'BUSU9OQUwQARIXChNNRkFfUE9MSUNZX1JFUVVJUkVEEAI=');

@$core.Deprecated('Use mfaMethodDescriptor instead')
const MfaMethod$json = {
  '1': 'MfaMethod',
  '2': [
    {'1': 'MFA_METHOD_UNSPECIFIED', '2': 0},
    {'1': 'MFA_METHOD_TOTP', '2': 1},
    {'1': 'MFA_METHOD_PASSKEY', '2': 2},
    {'1': 'MFA_METHOD_RECOVERY_CODE', '2': 3},
  ],
};

/// Descriptor for `MfaMethod`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List mfaMethodDescriptor = $convert.base64Decode(
    'CglNZmFNZXRob2QSGgoWTUZBX01FVEhPRF9VTlNQRUNJRklFRBAAEhMKD01GQV9NRVRIT0RfVE'
    '9UUBABEhYKEk1GQV9NRVRIT0RfUEFTU0tFWRACEhwKGE1GQV9NRVRIT0RfUkVDT1ZFUllfQ09E'
    'RRAD');

@$core.Deprecated('Use getServerPolicyRequestDescriptor instead')
const GetServerPolicyRequest$json = {
  '1': 'GetServerPolicyRequest',
};

/// Descriptor for `GetServerPolicyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getServerPolicyRequestDescriptor =
    $convert.base64Decode('ChZHZXRTZXJ2ZXJQb2xpY3lSZXF1ZXN0');

@$core.Deprecated('Use getServerPolicyResponseDescriptor instead')
const GetServerPolicyResponse$json = {
  '1': 'GetServerPolicyResponse',
  '2': [
    {
      '1': 'registration_mode',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.hub.v1.RegistrationMode',
      '10': 'registrationMode'
    },
    {
      '1': 'owner_initialized',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'ownerInitialized'
    },
    {'1': 'hub_version', '3': 3, '4': 1, '5': 9, '10': 'hubVersion'},
    {
      '1': 'mfa_policy',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.verdor.hub.v1.MfaPolicy',
      '10': 'mfaPolicy'
    },
    {'1': 'passkey_enabled', '3': 5, '4': 1, '5': 8, '10': 'passkeyEnabled'},
    {'1': 'webauthn_rp_id', '3': 6, '4': 1, '5': 9, '10': 'webauthnRpId'},
  ],
};

/// Descriptor for `GetServerPolicyResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getServerPolicyResponseDescriptor = $convert.base64Decode(
    'ChdHZXRTZXJ2ZXJQb2xpY3lSZXNwb25zZRJMChFyZWdpc3RyYXRpb25fbW9kZRgBIAEoDjIfLn'
    'ZlcmRvci5odWIudjEuUmVnaXN0cmF0aW9uTW9kZVIQcmVnaXN0cmF0aW9uTW9kZRIrChFvd25l'
    'cl9pbml0aWFsaXplZBgCIAEoCFIQb3duZXJJbml0aWFsaXplZBIfCgtodWJfdmVyc2lvbhgDIA'
    'EoCVIKaHViVmVyc2lvbhI3CgptZmFfcG9saWN5GAQgASgOMhgudmVyZG9yLmh1Yi52MS5NZmFQ'
    'b2xpY3lSCW1mYVBvbGljeRInCg9wYXNza2V5X2VuYWJsZWQYBSABKAhSDnBhc3NrZXlFbmFibG'
    'VkEiQKDndlYmF1dGhuX3JwX2lkGAYgASgJUgx3ZWJhdXRoblJwSWQ=');

@$core.Deprecated('Use registerRequestDescriptor instead')
const RegisterRequest$json = {
  '1': 'RegisterRequest',
  '2': [
    {'1': 'username', '3': 1, '4': 1, '5': 9, '10': 'username'},
    {'1': 'password', '3': 2, '4': 1, '5': 9, '10': 'password'},
  ],
};

/// Descriptor for `RegisterRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registerRequestDescriptor = $convert.base64Decode(
    'Cg9SZWdpc3RlclJlcXVlc3QSGgoIdXNlcm5hbWUYASABKAlSCHVzZXJuYW1lEhoKCHBhc3N3b3'
    'JkGAIgASgJUghwYXNzd29yZA==');

@$core.Deprecated('Use loginRequestDescriptor instead')
const LoginRequest$json = {
  '1': 'LoginRequest',
  '2': [
    {'1': 'username', '3': 1, '4': 1, '5': 9, '10': 'username'},
    {'1': 'password', '3': 2, '4': 1, '5': 9, '10': 'password'},
  ],
};

/// Descriptor for `LoginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginRequestDescriptor = $convert.base64Decode(
    'CgxMb2dpblJlcXVlc3QSGgoIdXNlcm5hbWUYASABKAlSCHVzZXJuYW1lEhoKCHBhc3N3b3JkGA'
    'IgASgJUghwYXNzd29yZA==');

@$core.Deprecated('Use refreshTokenRequestDescriptor instead')
const RefreshTokenRequest$json = {
  '1': 'RefreshTokenRequest',
  '2': [
    {'1': 'refresh_token', '3': 1, '4': 1, '5': 9, '10': 'refreshToken'},
  ],
};

/// Descriptor for `RefreshTokenRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshTokenRequestDescriptor = $convert.base64Decode(
    'ChNSZWZyZXNoVG9rZW5SZXF1ZXN0EiMKDXJlZnJlc2hfdG9rZW4YASABKAlSDHJlZnJlc2hUb2'
    'tlbg==');

@$core.Deprecated('Use logoutRequestDescriptor instead')
const LogoutRequest$json = {
  '1': 'LogoutRequest',
  '2': [
    {'1': 'refresh_token', '3': 1, '4': 1, '5': 9, '10': 'refreshToken'},
  ],
};

/// Descriptor for `LogoutRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List logoutRequestDescriptor = $convert.base64Decode(
    'Cg1Mb2dvdXRSZXF1ZXN0EiMKDXJlZnJlc2hfdG9rZW4YASABKAlSDHJlZnJlc2hUb2tlbg==');

@$core.Deprecated('Use logoutResponseDescriptor instead')
const LogoutResponse$json = {
  '1': 'LogoutResponse',
};

/// Descriptor for `LogoutResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List logoutResponseDescriptor =
    $convert.base64Decode('Cg5Mb2dvdXRSZXNwb25zZQ==');

@$core.Deprecated('Use changePasswordRequestDescriptor instead')
const ChangePasswordRequest$json = {
  '1': 'ChangePasswordRequest',
  '2': [
    {'1': 'current_password', '3': 1, '4': 1, '5': 9, '10': 'currentPassword'},
    {'1': 'new_password', '3': 2, '4': 1, '5': 9, '10': 'newPassword'},
  ],
};

/// Descriptor for `ChangePasswordRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List changePasswordRequestDescriptor = $convert.base64Decode(
    'ChVDaGFuZ2VQYXNzd29yZFJlcXVlc3QSKQoQY3VycmVudF9wYXNzd29yZBgBIAEoCVIPY3Vycm'
    'VudFBhc3N3b3JkEiEKDG5ld19wYXNzd29yZBgCIAEoCVILbmV3UGFzc3dvcmQ=');

@$core.Deprecated('Use changePasswordResponseDescriptor instead')
const ChangePasswordResponse$json = {
  '1': 'ChangePasswordResponse',
};

/// Descriptor for `ChangePasswordResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List changePasswordResponseDescriptor =
    $convert.base64Decode('ChZDaGFuZ2VQYXNzd29yZFJlc3BvbnNl');

@$core.Deprecated('Use userProfileDescriptor instead')
const UserProfile$json = {
  '1': 'UserProfile',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'username', '3': 2, '4': 1, '5': 9, '10': 'username'},
    {'1': 'role', '3': 3, '4': 1, '5': 9, '10': 'role'},
  ],
};

/// Descriptor for `UserProfile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userProfileDescriptor = $convert.base64Decode(
    'CgtVc2VyUHJvZmlsZRIXCgd1c2VyX2lkGAEgASgJUgZ1c2VySWQSGgoIdXNlcm5hbWUYAiABKA'
    'lSCHVzZXJuYW1lEhIKBHJvbGUYAyABKAlSBHJvbGU=');

@$core.Deprecated('Use authTokensDescriptor instead')
const AuthTokens$json = {
  '1': 'AuthTokens',
  '2': [
    {'1': 'access_token', '3': 1, '4': 1, '5': 9, '10': 'accessToken'},
    {'1': 'access_expires_ms', '3': 2, '4': 1, '5': 3, '10': 'accessExpiresMs'},
    {'1': 'refresh_token', '3': 3, '4': 1, '5': 9, '10': 'refreshToken'},
    {
      '1': 'refresh_expires_ms',
      '3': 4,
      '4': 1,
      '5': 3,
      '10': 'refreshExpiresMs'
    },
    {
      '1': 'user',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.UserProfile',
      '10': 'user'
    },
  ],
};

/// Descriptor for `AuthTokens`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List authTokensDescriptor = $convert.base64Decode(
    'CgpBdXRoVG9rZW5zEiEKDGFjY2Vzc190b2tlbhgBIAEoCVILYWNjZXNzVG9rZW4SKgoRYWNjZX'
    'NzX2V4cGlyZXNfbXMYAiABKANSD2FjY2Vzc0V4cGlyZXNNcxIjCg1yZWZyZXNoX3Rva2VuGAMg'
    'ASgJUgxyZWZyZXNoVG9rZW4SLAoScmVmcmVzaF9leHBpcmVzX21zGAQgASgDUhByZWZyZXNoRX'
    'hwaXJlc01zEi4KBHVzZXIYBSABKAsyGi52ZXJkb3IuaHViLnYxLlVzZXJQcm9maWxlUgR1c2Vy');

@$core.Deprecated('Use registerResponseDescriptor instead')
const RegisterResponse$json = {
  '1': 'RegisterResponse',
  '2': [
    {
      '1': 'tokens',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.AuthTokens',
      '10': 'tokens'
    },
  ],
};

/// Descriptor for `RegisterResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registerResponseDescriptor = $convert.base64Decode(
    'ChBSZWdpc3RlclJlc3BvbnNlEjEKBnRva2VucxgBIAEoCzIZLnZlcmRvci5odWIudjEuQXV0aF'
    'Rva2Vuc1IGdG9rZW5z');

@$core.Deprecated('Use loginResponseDescriptor instead')
const LoginResponse$json = {
  '1': 'LoginResponse',
  '2': [
    {
      '1': 'tokens',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.AuthTokens',
      '10': 'tokens'
    },
    {'1': 'mfa_required', '3': 2, '4': 1, '5': 8, '10': 'mfaRequired'},
    {
      '1': 'mfa_setup_required',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'mfaSetupRequired'
    },
    {'1': 'mfa_token', '3': 4, '4': 1, '5': 9, '10': 'mfaToken'},
    {'1': 'mfa_expires_ms', '3': 5, '4': 1, '5': 3, '10': 'mfaExpiresMs'},
    {
      '1': 'available_methods',
      '3': 6,
      '4': 3,
      '5': 14,
      '6': '.verdor.hub.v1.MfaMethod',
      '10': 'availableMethods'
    },
  ],
};

/// Descriptor for `LoginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginResponseDescriptor = $convert.base64Decode(
    'Cg1Mb2dpblJlc3BvbnNlEjEKBnRva2VucxgBIAEoCzIZLnZlcmRvci5odWIudjEuQXV0aFRva2'
    'Vuc1IGdG9rZW5zEiEKDG1mYV9yZXF1aXJlZBgCIAEoCFILbWZhUmVxdWlyZWQSLAoSbWZhX3Nl'
    'dHVwX3JlcXVpcmVkGAMgASgIUhBtZmFTZXR1cFJlcXVpcmVkEhsKCW1mYV90b2tlbhgEIAEoCV'
    'IIbWZhVG9rZW4SJAoObWZhX2V4cGlyZXNfbXMYBSABKANSDG1mYUV4cGlyZXNNcxJFChFhdmFp'
    'bGFibGVfbWV0aG9kcxgGIAMoDjIYLnZlcmRvci5odWIudjEuTWZhTWV0aG9kUhBhdmFpbGFibG'
    'VNZXRob2Rz');

@$core.Deprecated('Use refreshTokenResponseDescriptor instead')
const RefreshTokenResponse$json = {
  '1': 'RefreshTokenResponse',
  '2': [
    {
      '1': 'tokens',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.AuthTokens',
      '10': 'tokens'
    },
  ],
};

/// Descriptor for `RefreshTokenResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshTokenResponseDescriptor = $convert.base64Decode(
    'ChRSZWZyZXNoVG9rZW5SZXNwb25zZRIxCgZ0b2tlbnMYASABKAsyGS52ZXJkb3IuaHViLnYxLk'
    'F1dGhUb2tlbnNSBnRva2Vucw==');

@$core.Deprecated('Use passkeyInfoDescriptor instead')
const PasskeyInfo$json = {
  '1': 'PasskeyInfo',
  '2': [
    {'1': 'passkey_id', '3': 1, '4': 1, '5': 9, '10': 'passkeyId'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'created_at_ms', '3': 3, '4': 1, '5': 3, '10': 'createdAtMs'},
    {'1': 'last_used_at_ms', '3': 4, '4': 1, '5': 3, '10': 'lastUsedAtMs'},
  ],
};

/// Descriptor for `PasskeyInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List passkeyInfoDescriptor = $convert.base64Decode(
    'CgtQYXNza2V5SW5mbxIdCgpwYXNza2V5X2lkGAEgASgJUglwYXNza2V5SWQSFAoFbGFiZWwYAi'
    'ABKAlSBWxhYmVsEiIKDWNyZWF0ZWRfYXRfbXMYAyABKANSC2NyZWF0ZWRBdE1zEiUKD2xhc3Rf'
    'dXNlZF9hdF9tcxgEIAEoA1IMbGFzdFVzZWRBdE1z');

@$core.Deprecated('Use getMfaStatusRequestDescriptor instead')
const GetMfaStatusRequest$json = {
  '1': 'GetMfaStatusRequest',
};

/// Descriptor for `GetMfaStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getMfaStatusRequestDescriptor =
    $convert.base64Decode('ChNHZXRNZmFTdGF0dXNSZXF1ZXN0');

@$core.Deprecated('Use getMfaStatusResponseDescriptor instead')
const GetMfaStatusResponse$json = {
  '1': 'GetMfaStatusResponse',
  '2': [
    {
      '1': 'mfa_policy',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.verdor.hub.v1.MfaPolicy',
      '10': 'mfaPolicy'
    },
    {'1': 'totp_enabled', '3': 2, '4': 1, '5': 8, '10': 'totpEnabled'},
    {'1': 'passkey_enabled', '3': 3, '4': 1, '5': 8, '10': 'passkeyEnabled'},
    {
      '1': 'passkeys',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.verdor.hub.v1.PasskeyInfo',
      '10': 'passkeys'
    },
    {
      '1': 'recovery_codes_remaining',
      '3': 5,
      '4': 1,
      '5': 5,
      '10': 'recoveryCodesRemaining'
    },
    {
      '1': 'available_methods',
      '3': 6,
      '4': 3,
      '5': 14,
      '6': '.verdor.hub.v1.MfaMethod',
      '10': 'availableMethods'
    },
  ],
};

/// Descriptor for `GetMfaStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getMfaStatusResponseDescriptor = $convert.base64Decode(
    'ChRHZXRNZmFTdGF0dXNSZXNwb25zZRI3CgptZmFfcG9saWN5GAEgASgOMhgudmVyZG9yLmh1Yi'
    '52MS5NZmFQb2xpY3lSCW1mYVBvbGljeRIhCgx0b3RwX2VuYWJsZWQYAiABKAhSC3RvdHBFbmFi'
    'bGVkEicKD3Bhc3NrZXlfZW5hYmxlZBgDIAEoCFIOcGFzc2tleUVuYWJsZWQSNgoIcGFzc2tleX'
    'MYBCADKAsyGi52ZXJkb3IuaHViLnYxLlBhc3NrZXlJbmZvUghwYXNza2V5cxI4ChhyZWNvdmVy'
    'eV9jb2Rlc19yZW1haW5pbmcYBSABKAVSFnJlY292ZXJ5Q29kZXNSZW1haW5pbmcSRQoRYXZhaW'
    'xhYmxlX21ldGhvZHMYBiADKA4yGC52ZXJkb3IuaHViLnYxLk1mYU1ldGhvZFIQYXZhaWxhYmxl'
    'TWV0aG9kcw==');

@$core.Deprecated('Use beginTotpEnrollRequestDescriptor instead')
const BeginTotpEnrollRequest$json = {
  '1': 'BeginTotpEnrollRequest',
};

/// Descriptor for `BeginTotpEnrollRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List beginTotpEnrollRequestDescriptor =
    $convert.base64Decode('ChZCZWdpblRvdHBFbnJvbGxSZXF1ZXN0');

@$core.Deprecated('Use beginTotpEnrollResponseDescriptor instead')
const BeginTotpEnrollResponse$json = {
  '1': 'BeginTotpEnrollResponse',
  '2': [
    {'1': 'secret_base32', '3': 1, '4': 1, '5': 9, '10': 'secretBase32'},
    {'1': 'otpauth_uri', '3': 2, '4': 1, '5': 9, '10': 'otpauthUri'},
    {'1': 'issuer', '3': 3, '4': 1, '5': 9, '10': 'issuer'},
    {'1': 'account_name', '3': 4, '4': 1, '5': 9, '10': 'accountName'},
  ],
};

/// Descriptor for `BeginTotpEnrollResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List beginTotpEnrollResponseDescriptor = $convert.base64Decode(
    'ChdCZWdpblRvdHBFbnJvbGxSZXNwb25zZRIjCg1zZWNyZXRfYmFzZTMyGAEgASgJUgxzZWNyZX'
    'RCYXNlMzISHwoLb3RwYXV0aF91cmkYAiABKAlSCm90cGF1dGhVcmkSFgoGaXNzdWVyGAMgASgJ'
    'UgZpc3N1ZXISIQoMYWNjb3VudF9uYW1lGAQgASgJUgthY2NvdW50TmFtZQ==');

@$core.Deprecated('Use confirmTotpEnrollRequestDescriptor instead')
const ConfirmTotpEnrollRequest$json = {
  '1': 'ConfirmTotpEnrollRequest',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `ConfirmTotpEnrollRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List confirmTotpEnrollRequestDescriptor =
    $convert.base64Decode(
        'ChhDb25maXJtVG90cEVucm9sbFJlcXVlc3QSEgoEY29kZRgBIAEoCVIEY29kZQ==');

@$core.Deprecated('Use confirmTotpEnrollResponseDescriptor instead')
const ConfirmTotpEnrollResponse$json = {
  '1': 'ConfirmTotpEnrollResponse',
  '2': [
    {
      '1': 'tokens',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.AuthTokens',
      '10': 'tokens'
    },
    {'1': 'recovery_codes', '3': 2, '4': 3, '5': 9, '10': 'recoveryCodes'},
  ],
};

/// Descriptor for `ConfirmTotpEnrollResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List confirmTotpEnrollResponseDescriptor = $convert.base64Decode(
    'ChlDb25maXJtVG90cEVucm9sbFJlc3BvbnNlEjEKBnRva2VucxgBIAEoCzIZLnZlcmRvci5odW'
    'IudjEuQXV0aFRva2Vuc1IGdG9rZW5zEiUKDnJlY292ZXJ5X2NvZGVzGAIgAygJUg1yZWNvdmVy'
    'eUNvZGVz');

@$core.Deprecated('Use disableTotpRequestDescriptor instead')
const DisableTotpRequest$json = {
  '1': 'DisableTotpRequest',
  '2': [
    {'1': 'current_password', '3': 1, '4': 1, '5': 9, '10': 'currentPassword'},
    {'1': 'totp_code', '3': 2, '4': 1, '5': 9, '10': 'totpCode'},
  ],
};

/// Descriptor for `DisableTotpRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List disableTotpRequestDescriptor = $convert.base64Decode(
    'ChJEaXNhYmxlVG90cFJlcXVlc3QSKQoQY3VycmVudF9wYXNzd29yZBgBIAEoCVIPY3VycmVudF'
    'Bhc3N3b3JkEhsKCXRvdHBfY29kZRgCIAEoCVIIdG90cENvZGU=');

@$core.Deprecated('Use disableTotpResponseDescriptor instead')
const DisableTotpResponse$json = {
  '1': 'DisableTotpResponse',
};

/// Descriptor for `DisableTotpResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List disableTotpResponseDescriptor =
    $convert.base64Decode('ChNEaXNhYmxlVG90cFJlc3BvbnNl');

@$core.Deprecated('Use verifyTotpRequestDescriptor instead')
const VerifyTotpRequest$json = {
  '1': 'VerifyTotpRequest',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `VerifyTotpRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List verifyTotpRequestDescriptor = $convert
    .base64Decode('ChFWZXJpZnlUb3RwUmVxdWVzdBISCgRjb2RlGAEgASgJUgRjb2Rl');

@$core.Deprecated('Use verifyTotpResponseDescriptor instead')
const VerifyTotpResponse$json = {
  '1': 'VerifyTotpResponse',
  '2': [
    {
      '1': 'tokens',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.AuthTokens',
      '10': 'tokens'
    },
  ],
};

/// Descriptor for `VerifyTotpResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List verifyTotpResponseDescriptor = $convert.base64Decode(
    'ChJWZXJpZnlUb3RwUmVzcG9uc2USMQoGdG9rZW5zGAEgASgLMhkudmVyZG9yLmh1Yi52MS5BdX'
    'RoVG9rZW5zUgZ0b2tlbnM=');

@$core.Deprecated('Use verifyRecoveryCodeRequestDescriptor instead')
const VerifyRecoveryCodeRequest$json = {
  '1': 'VerifyRecoveryCodeRequest',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `VerifyRecoveryCodeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List verifyRecoveryCodeRequestDescriptor =
    $convert.base64Decode(
        'ChlWZXJpZnlSZWNvdmVyeUNvZGVSZXF1ZXN0EhIKBGNvZGUYASABKAlSBGNvZGU=');

@$core.Deprecated('Use verifyRecoveryCodeResponseDescriptor instead')
const VerifyRecoveryCodeResponse$json = {
  '1': 'VerifyRecoveryCodeResponse',
  '2': [
    {
      '1': 'tokens',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.AuthTokens',
      '10': 'tokens'
    },
  ],
};

/// Descriptor for `VerifyRecoveryCodeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List verifyRecoveryCodeResponseDescriptor =
    $convert.base64Decode(
        'ChpWZXJpZnlSZWNvdmVyeUNvZGVSZXNwb25zZRIxCgZ0b2tlbnMYASABKAsyGS52ZXJkb3IuaH'
        'ViLnYxLkF1dGhUb2tlbnNSBnRva2Vucw==');

@$core.Deprecated('Use beginPasskeyRegisterRequestDescriptor instead')
const BeginPasskeyRegisterRequest$json = {
  '1': 'BeginPasskeyRegisterRequest',
  '2': [
    {'1': 'label', '3': 1, '4': 1, '5': 9, '10': 'label'},
  ],
};

/// Descriptor for `BeginPasskeyRegisterRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List beginPasskeyRegisterRequestDescriptor =
    $convert.base64Decode(
        'ChtCZWdpblBhc3NrZXlSZWdpc3RlclJlcXVlc3QSFAoFbGFiZWwYASABKAlSBWxhYmVs');

@$core.Deprecated('Use beginPasskeyRegisterResponseDescriptor instead')
const BeginPasskeyRegisterResponse$json = {
  '1': 'BeginPasskeyRegisterResponse',
  '2': [
    {'1': 'challenge_id', '3': 1, '4': 1, '5': 9, '10': 'challengeId'},
    {'1': 'options_json', '3': 2, '4': 1, '5': 9, '10': 'optionsJson'},
  ],
};

/// Descriptor for `BeginPasskeyRegisterResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List beginPasskeyRegisterResponseDescriptor =
    $convert.base64Decode(
        'ChxCZWdpblBhc3NrZXlSZWdpc3RlclJlc3BvbnNlEiEKDGNoYWxsZW5nZV9pZBgBIAEoCVILY2'
        'hhbGxlbmdlSWQSIQoMb3B0aW9uc19qc29uGAIgASgJUgtvcHRpb25zSnNvbg==');

@$core.Deprecated('Use finishPasskeyRegisterRequestDescriptor instead')
const FinishPasskeyRegisterRequest$json = {
  '1': 'FinishPasskeyRegisterRequest',
  '2': [
    {'1': 'challenge_id', '3': 1, '4': 1, '5': 9, '10': 'challengeId'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'credential_json', '3': 3, '4': 1, '5': 9, '10': 'credentialJson'},
  ],
};

/// Descriptor for `FinishPasskeyRegisterRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List finishPasskeyRegisterRequestDescriptor =
    $convert.base64Decode(
        'ChxGaW5pc2hQYXNza2V5UmVnaXN0ZXJSZXF1ZXN0EiEKDGNoYWxsZW5nZV9pZBgBIAEoCVILY2'
        'hhbGxlbmdlSWQSFAoFbGFiZWwYAiABKAlSBWxhYmVsEicKD2NyZWRlbnRpYWxfanNvbhgDIAEo'
        'CVIOY3JlZGVudGlhbEpzb24=');

@$core.Deprecated('Use finishPasskeyRegisterResponseDescriptor instead')
const FinishPasskeyRegisterResponse$json = {
  '1': 'FinishPasskeyRegisterResponse',
  '2': [
    {
      '1': 'passkey',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.PasskeyInfo',
      '10': 'passkey'
    },
    {
      '1': 'tokens',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.AuthTokens',
      '10': 'tokens'
    },
    {'1': 'recovery_codes', '3': 3, '4': 3, '5': 9, '10': 'recoveryCodes'},
  ],
};

/// Descriptor for `FinishPasskeyRegisterResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List finishPasskeyRegisterResponseDescriptor = $convert.base64Decode(
    'Ch1GaW5pc2hQYXNza2V5UmVnaXN0ZXJSZXNwb25zZRI0CgdwYXNza2V5GAEgASgLMhoudmVyZG'
    '9yLmh1Yi52MS5QYXNza2V5SW5mb1IHcGFzc2tleRIxCgZ0b2tlbnMYAiABKAsyGS52ZXJkb3Iu'
    'aHViLnYxLkF1dGhUb2tlbnNSBnRva2VucxIlCg5yZWNvdmVyeV9jb2RlcxgDIAMoCVINcmVjb3'
    'ZlcnlDb2Rlcw==');

@$core.Deprecated('Use beginPasskeyLoginRequestDescriptor instead')
const BeginPasskeyLoginRequest$json = {
  '1': 'BeginPasskeyLoginRequest',
};

/// Descriptor for `BeginPasskeyLoginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List beginPasskeyLoginRequestDescriptor =
    $convert.base64Decode('ChhCZWdpblBhc3NrZXlMb2dpblJlcXVlc3Q=');

@$core.Deprecated('Use beginPasskeyLoginResponseDescriptor instead')
const BeginPasskeyLoginResponse$json = {
  '1': 'BeginPasskeyLoginResponse',
  '2': [
    {'1': 'challenge_id', '3': 1, '4': 1, '5': 9, '10': 'challengeId'},
    {'1': 'options_json', '3': 2, '4': 1, '5': 9, '10': 'optionsJson'},
  ],
};

/// Descriptor for `BeginPasskeyLoginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List beginPasskeyLoginResponseDescriptor =
    $convert.base64Decode(
        'ChlCZWdpblBhc3NrZXlMb2dpblJlc3BvbnNlEiEKDGNoYWxsZW5nZV9pZBgBIAEoCVILY2hhbG'
        'xlbmdlSWQSIQoMb3B0aW9uc19qc29uGAIgASgJUgtvcHRpb25zSnNvbg==');

@$core.Deprecated('Use finishPasskeyLoginRequestDescriptor instead')
const FinishPasskeyLoginRequest$json = {
  '1': 'FinishPasskeyLoginRequest',
  '2': [
    {'1': 'challenge_id', '3': 1, '4': 1, '5': 9, '10': 'challengeId'},
    {'1': 'credential_json', '3': 2, '4': 1, '5': 9, '10': 'credentialJson'},
  ],
};

/// Descriptor for `FinishPasskeyLoginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List finishPasskeyLoginRequestDescriptor =
    $convert.base64Decode(
        'ChlGaW5pc2hQYXNza2V5TG9naW5SZXF1ZXN0EiEKDGNoYWxsZW5nZV9pZBgBIAEoCVILY2hhbG'
        'xlbmdlSWQSJwoPY3JlZGVudGlhbF9qc29uGAIgASgJUg5jcmVkZW50aWFsSnNvbg==');

@$core.Deprecated('Use finishPasskeyLoginResponseDescriptor instead')
const FinishPasskeyLoginResponse$json = {
  '1': 'FinishPasskeyLoginResponse',
  '2': [
    {
      '1': 'tokens',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.AuthTokens',
      '10': 'tokens'
    },
  ],
};

/// Descriptor for `FinishPasskeyLoginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List finishPasskeyLoginResponseDescriptor =
    $convert.base64Decode(
        'ChpGaW5pc2hQYXNza2V5TG9naW5SZXNwb25zZRIxCgZ0b2tlbnMYASABKAsyGS52ZXJkb3IuaH'
        'ViLnYxLkF1dGhUb2tlbnNSBnRva2Vucw==');

@$core.Deprecated('Use deletePasskeyRequestDescriptor instead')
const DeletePasskeyRequest$json = {
  '1': 'DeletePasskeyRequest',
  '2': [
    {'1': 'passkey_id', '3': 1, '4': 1, '5': 9, '10': 'passkeyId'},
  ],
};

/// Descriptor for `DeletePasskeyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deletePasskeyRequestDescriptor = $convert.base64Decode(
    'ChREZWxldGVQYXNza2V5UmVxdWVzdBIdCgpwYXNza2V5X2lkGAEgASgJUglwYXNza2V5SWQ=');

@$core.Deprecated('Use deletePasskeyResponseDescriptor instead')
const DeletePasskeyResponse$json = {
  '1': 'DeletePasskeyResponse',
};

/// Descriptor for `DeletePasskeyResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deletePasskeyResponseDescriptor =
    $convert.base64Decode('ChVEZWxldGVQYXNza2V5UmVzcG9uc2U=');

@$core.Deprecated('Use regenerateRecoveryCodesRequestDescriptor instead')
const RegenerateRecoveryCodesRequest$json = {
  '1': 'RegenerateRecoveryCodesRequest',
  '2': [
    {'1': 'current_password', '3': 1, '4': 1, '5': 9, '10': 'currentPassword'},
    {'1': 'totp_code', '3': 2, '4': 1, '5': 9, '10': 'totpCode'},
  ],
};

/// Descriptor for `RegenerateRecoveryCodesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List regenerateRecoveryCodesRequestDescriptor =
    $convert.base64Decode(
        'Ch5SZWdlbmVyYXRlUmVjb3ZlcnlDb2Rlc1JlcXVlc3QSKQoQY3VycmVudF9wYXNzd29yZBgBIA'
        'EoCVIPY3VycmVudFBhc3N3b3JkEhsKCXRvdHBfY29kZRgCIAEoCVIIdG90cENvZGU=');

@$core.Deprecated('Use regenerateRecoveryCodesResponseDescriptor instead')
const RegenerateRecoveryCodesResponse$json = {
  '1': 'RegenerateRecoveryCodesResponse',
  '2': [
    {'1': 'recovery_codes', '3': 1, '4': 3, '5': 9, '10': 'recoveryCodes'},
  ],
};

/// Descriptor for `RegenerateRecoveryCodesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List regenerateRecoveryCodesResponseDescriptor =
    $convert.base64Decode(
        'Ch9SZWdlbmVyYXRlUmVjb3ZlcnlDb2Rlc1Jlc3BvbnNlEiUKDnJlY292ZXJ5X2NvZGVzGAEgAy'
        'gJUg1yZWNvdmVyeUNvZGVz');

@$core.Deprecated('Use relayTokenInfoDescriptor instead')
const RelayTokenInfo$json = {
  '1': 'RelayTokenInfo',
  '2': [
    {'1': 'token_id', '3': 1, '4': 1, '5': 9, '10': 'tokenId'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'token_prefix', '3': 3, '4': 1, '5': 9, '10': 'tokenPrefix'},
    {'1': 'created_at_ms', '3': 4, '4': 1, '5': 3, '10': 'createdAtMs'},
    {'1': 'expires_at_ms', '3': 5, '4': 1, '5': 3, '10': 'expiresAtMs'},
    {'1': 'revoked_at_ms', '3': 6, '4': 1, '5': 3, '10': 'revokedAtMs'},
    {'1': 'last_used_at_ms', '3': 7, '4': 1, '5': 3, '10': 'lastUsedAtMs'},
  ],
};

/// Descriptor for `RelayTokenInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List relayTokenInfoDescriptor = $convert.base64Decode(
    'Cg5SZWxheVRva2VuSW5mbxIZCgh0b2tlbl9pZBgBIAEoCVIHdG9rZW5JZBIUCgVsYWJlbBgCIA'
    'EoCVIFbGFiZWwSIQoMdG9rZW5fcHJlZml4GAMgASgJUgt0b2tlblByZWZpeBIiCg1jcmVhdGVk'
    'X2F0X21zGAQgASgDUgtjcmVhdGVkQXRNcxIiCg1leHBpcmVzX2F0X21zGAUgASgDUgtleHBpcm'
    'VzQXRNcxIiCg1yZXZva2VkX2F0X21zGAYgASgDUgtyZXZva2VkQXRNcxIlCg9sYXN0X3VzZWRf'
    'YXRfbXMYByABKANSDGxhc3RVc2VkQXRNcw==');

@$core.Deprecated('Use listRelayTokensRequestDescriptor instead')
const ListRelayTokensRequest$json = {
  '1': 'ListRelayTokensRequest',
};

/// Descriptor for `ListRelayTokensRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listRelayTokensRequestDescriptor =
    $convert.base64Decode('ChZMaXN0UmVsYXlUb2tlbnNSZXF1ZXN0');

@$core.Deprecated('Use listRelayTokensResponseDescriptor instead')
const ListRelayTokensResponse$json = {
  '1': 'ListRelayTokensResponse',
  '2': [
    {
      '1': 'tokens',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.hub.v1.RelayTokenInfo',
      '10': 'tokens'
    },
  ],
};

/// Descriptor for `ListRelayTokensResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listRelayTokensResponseDescriptor =
    $convert.base64Decode(
        'ChdMaXN0UmVsYXlUb2tlbnNSZXNwb25zZRI1CgZ0b2tlbnMYASADKAsyHS52ZXJkb3IuaHViLn'
        'YxLlJlbGF5VG9rZW5JbmZvUgZ0b2tlbnM=');

@$core.Deprecated('Use revokeRelayTokenRequestDescriptor instead')
const RevokeRelayTokenRequest$json = {
  '1': 'RevokeRelayTokenRequest',
  '2': [
    {'1': 'token_id', '3': 1, '4': 1, '5': 9, '10': 'tokenId'},
  ],
};

/// Descriptor for `RevokeRelayTokenRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeRelayTokenRequestDescriptor =
    $convert.base64Decode(
        'ChdSZXZva2VSZWxheVRva2VuUmVxdWVzdBIZCgh0b2tlbl9pZBgBIAEoCVIHdG9rZW5JZA==');

@$core.Deprecated('Use revokeRelayTokenResponseDescriptor instead')
const RevokeRelayTokenResponse$json = {
  '1': 'RevokeRelayTokenResponse',
};

/// Descriptor for `RevokeRelayTokenResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeRelayTokenResponseDescriptor =
    $convert.base64Decode('ChhSZXZva2VSZWxheVRva2VuUmVzcG9uc2U=');

@$core.Deprecated('Use listMyNodesRequestDescriptor instead')
const ListMyNodesRequest$json = {
  '1': 'ListMyNodesRequest',
};

/// Descriptor for `ListMyNodesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMyNodesRequestDescriptor =
    $convert.base64Decode('ChJMaXN0TXlOb2Rlc1JlcXVlc3Q=');

@$core.Deprecated('Use directEndpointHintDescriptor instead')
const DirectEndpointHint$json = {
  '1': 'DirectEndpointHint',
  '2': [
    {'1': 'kind', '3': 1, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'addr', '3': 2, '4': 1, '5': 9, '10': 'addr'},
  ],
};

/// Descriptor for `DirectEndpointHint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List directEndpointHintDescriptor = $convert.base64Decode(
    'ChJEaXJlY3RFbmRwb2ludEhpbnQSEgoEa2luZBgBIAEoCVIEa2luZBISCgRhZGRyGAIgASgJUg'
    'RhZGRy');

@$core.Deprecated('Use nodeInfoDescriptor instead')
const NodeInfo$json = {
  '1': 'NodeInfo',
  '2': [
    {'1': 'daemon_id', '3': 1, '4': 1, '5': 9, '10': 'daemonId'},
    {'1': 'hostname', '3': 2, '4': 1, '5': 9, '10': 'hostname'},
    {'1': 'os_arch', '3': 3, '4': 1, '5': 9, '10': 'osArch'},
    {
      '1': 'daemon_static_pubkey',
      '3': 4,
      '4': 1,
      '5': 12,
      '10': 'daemonStaticPubkey'
    },
    {
      '1': 'pubkey_fingerprint',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'pubkeyFingerprint'
    },
    {'1': 'online', '3': 6, '4': 1, '5': 8, '10': 'online'},
    {'1': 'last_seen_unix_ms', '3': 7, '4': 1, '5': 3, '10': 'lastSeenUnixMs'},
    {'1': 'relay_token_id', '3': 8, '4': 1, '5': 9, '10': 'relayTokenId'},
    {
      '1': 'direct_endpoints',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.verdor.hub.v1.DirectEndpointHint',
      '10': 'directEndpoints'
    },
    {
      '1': 'direct_cert_sha256',
      '3': 10,
      '4': 1,
      '5': 9,
      '10': 'directCertSha256'
    },
    {'1': 'direct_meta_ts_ms', '3': 11, '4': 1, '5': 3, '10': 'directMetaTsMs'},
    {'1': 'direct_meta_sig', '3': 12, '4': 1, '5': 12, '10': 'directMetaSig'},
  ],
};

/// Descriptor for `NodeInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List nodeInfoDescriptor = $convert.base64Decode(
    'CghOb2RlSW5mbxIbCglkYWVtb25faWQYASABKAlSCGRhZW1vbklkEhoKCGhvc3RuYW1lGAIgAS'
    'gJUghob3N0bmFtZRIXCgdvc19hcmNoGAMgASgJUgZvc0FyY2gSMAoUZGFlbW9uX3N0YXRpY19w'
    'dWJrZXkYBCABKAxSEmRhZW1vblN0YXRpY1B1YmtleRItChJwdWJrZXlfZmluZ2VycHJpbnQYBS'
    'ABKAlSEXB1YmtleUZpbmdlcnByaW50EhYKBm9ubGluZRgGIAEoCFIGb25saW5lEikKEWxhc3Rf'
    'c2Vlbl91bml4X21zGAcgASgDUg5sYXN0U2VlblVuaXhNcxIkCg5yZWxheV90b2tlbl9pZBgIIA'
    'EoCVIMcmVsYXlUb2tlbklkEkwKEGRpcmVjdF9lbmRwb2ludHMYCSADKAsyIS52ZXJkb3IuaHVi'
    'LnYxLkRpcmVjdEVuZHBvaW50SGludFIPZGlyZWN0RW5kcG9pbnRzEiwKEmRpcmVjdF9jZXJ0X3'
    'NoYTI1NhgKIAEoCVIQZGlyZWN0Q2VydFNoYTI1NhIpChFkaXJlY3RfbWV0YV90c19tcxgLIAEo'
    'A1IOZGlyZWN0TWV0YVRzTXMSJgoPZGlyZWN0X21ldGFfc2lnGAwgASgMUg1kaXJlY3RNZXRhU2'
    'ln');

@$core.Deprecated('Use listMyNodesResponseDescriptor instead')
const ListMyNodesResponse$json = {
  '1': 'ListMyNodesResponse',
  '2': [
    {
      '1': 'nodes',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.hub.v1.NodeInfo',
      '10': 'nodes'
    },
  ],
};

/// Descriptor for `ListMyNodesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMyNodesResponseDescriptor = $convert.base64Decode(
    'ChNMaXN0TXlOb2Rlc1Jlc3BvbnNlEi0KBW5vZGVzGAEgAygLMhcudmVyZG9yLmh1Yi52MS5Ob2'
    'RlSW5mb1IFbm9kZXM=');

@$core.Deprecated('Use removeMyNodeRequestDescriptor instead')
const RemoveMyNodeRequest$json = {
  '1': 'RemoveMyNodeRequest',
  '2': [
    {'1': 'daemon_id', '3': 1, '4': 1, '5': 9, '10': 'daemonId'},
  ],
};

/// Descriptor for `RemoveMyNodeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeMyNodeRequestDescriptor =
    $convert.base64Decode(
        'ChNSZW1vdmVNeU5vZGVSZXF1ZXN0EhsKCWRhZW1vbl9pZBgBIAEoCVIIZGFlbW9uSWQ=');

@$core.Deprecated('Use removeMyNodeResponseDescriptor instead')
const RemoveMyNodeResponse$json = {
  '1': 'RemoveMyNodeResponse',
};

/// Descriptor for `RemoveMyNodeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeMyNodeResponseDescriptor =
    $convert.base64Decode('ChRSZW1vdmVNeU5vZGVSZXNwb25zZQ==');

@$core.Deprecated('Use openRelaySessionRequestDescriptor instead')
const OpenRelaySessionRequest$json = {
  '1': 'OpenRelaySessionRequest',
  '2': [
    {'1': 'daemon_id', '3': 1, '4': 1, '5': 9, '10': 'daemonId'},
  ],
};

/// Descriptor for `OpenRelaySessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List openRelaySessionRequestDescriptor =
    $convert.base64Decode(
        'ChdPcGVuUmVsYXlTZXNzaW9uUmVxdWVzdBIbCglkYWVtb25faWQYASABKAlSCGRhZW1vbklk');

@$core.Deprecated('Use openRelaySessionResponseDescriptor instead')
const OpenRelaySessionResponse$json = {
  '1': 'OpenRelaySessionResponse',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'client_ticket', '3': 2, '4': 1, '5': 9, '10': 'clientTicket'},
    {
      '1': 'daemon_static_pubkey',
      '3': 3,
      '4': 1,
      '5': 12,
      '10': 'daemonStaticPubkey'
    },
    {
      '1': 'pubkey_fingerprint',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'pubkeyFingerprint'
    },
    {'1': 'relay_ws_path', '3': 5, '4': 1, '5': 9, '10': 'relayWsPath'},
    {
      '1': 'expires_at_unix_ms',
      '3': 6,
      '4': 1,
      '5': 3,
      '10': 'expiresAtUnixMs'
    },
  ],
};

/// Descriptor for `OpenRelaySessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List openRelaySessionResponseDescriptor = $convert.base64Decode(
    'ChhPcGVuUmVsYXlTZXNzaW9uUmVzcG9uc2USHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbk'
    'lkEiMKDWNsaWVudF90aWNrZXQYAiABKAlSDGNsaWVudFRpY2tldBIwChRkYWVtb25fc3RhdGlj'
    'X3B1YmtleRgDIAEoDFISZGFlbW9uU3RhdGljUHVia2V5Ei0KEnB1YmtleV9maW5nZXJwcmludB'
    'gEIAEoCVIRcHVia2V5RmluZ2VycHJpbnQSIgoNcmVsYXlfd3NfcGF0aBgFIAEoCVILcmVsYXlX'
    'c1BhdGgSKwoSZXhwaXJlc19hdF91bml4X21zGAYgASgDUg9leHBpcmVzQXRVbml4TXM=');

@$core.Deprecated('Use daemonPairingLinkInfoDescriptor instead')
const DaemonPairingLinkInfo$json = {
  '1': 'DaemonPairingLinkInfo',
  '2': [
    {'1': 'link_id', '3': 1, '4': 1, '5': 9, '10': 'linkId'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'code_prefix', '3': 3, '4': 1, '5': 9, '10': 'codePrefix'},
    {'1': 'created_at_ms', '3': 4, '4': 1, '5': 3, '10': 'createdAtMs'},
    {'1': 'expires_at_ms', '3': 5, '4': 1, '5': 3, '10': 'expiresAtMs'},
    {'1': 'consumed_at_ms', '3': 6, '4': 1, '5': 3, '10': 'consumedAtMs'},
    {'1': 'revoked_at_ms', '3': 7, '4': 1, '5': 3, '10': 'revokedAtMs'},
    {'1': 'issued_token_id', '3': 8, '4': 1, '5': 9, '10': 'issuedTokenId'},
  ],
};

/// Descriptor for `DaemonPairingLinkInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List daemonPairingLinkInfoDescriptor = $convert.base64Decode(
    'ChVEYWVtb25QYWlyaW5nTGlua0luZm8SFwoHbGlua19pZBgBIAEoCVIGbGlua0lkEhQKBWxhYm'
    'VsGAIgASgJUgVsYWJlbBIfCgtjb2RlX3ByZWZpeBgDIAEoCVIKY29kZVByZWZpeBIiCg1jcmVh'
    'dGVkX2F0X21zGAQgASgDUgtjcmVhdGVkQXRNcxIiCg1leHBpcmVzX2F0X21zGAUgASgDUgtleH'
    'BpcmVzQXRNcxIkCg5jb25zdW1lZF9hdF9tcxgGIAEoA1IMY29uc3VtZWRBdE1zEiIKDXJldm9r'
    'ZWRfYXRfbXMYByABKANSC3Jldm9rZWRBdE1zEiYKD2lzc3VlZF90b2tlbl9pZBgIIAEoCVINaX'
    'NzdWVkVG9rZW5JZA==');

@$core.Deprecated('Use createDaemonPairingLinkRequestDescriptor instead')
const CreateDaemonPairingLinkRequest$json = {
  '1': 'CreateDaemonPairingLinkRequest',
  '2': [
    {'1': 'label', '3': 1, '4': 1, '5': 9, '10': 'label'},
    {'1': 'ttl_sec', '3': 2, '4': 1, '5': 3, '10': 'ttlSec'},
  ],
};

/// Descriptor for `CreateDaemonPairingLinkRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createDaemonPairingLinkRequestDescriptor =
    $convert.base64Decode(
        'Ch5DcmVhdGVEYWVtb25QYWlyaW5nTGlua1JlcXVlc3QSFAoFbGFiZWwYASABKAlSBWxhYmVsEh'
        'cKB3R0bF9zZWMYAiABKANSBnR0bFNlYw==');

@$core.Deprecated('Use createDaemonPairingLinkResponseDescriptor instead')
const CreateDaemonPairingLinkResponse$json = {
  '1': 'CreateDaemonPairingLinkResponse',
  '2': [
    {
      '1': 'link',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.DaemonPairingLinkInfo',
      '10': 'link'
    },
    {'1': 'plaintext_code', '3': 2, '4': 1, '5': 9, '10': 'plaintextCode'},
  ],
};

/// Descriptor for `CreateDaemonPairingLinkResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createDaemonPairingLinkResponseDescriptor =
    $convert.base64Decode(
        'Ch9DcmVhdGVEYWVtb25QYWlyaW5nTGlua1Jlc3BvbnNlEjgKBGxpbmsYASABKAsyJC52ZXJkb3'
        'IuaHViLnYxLkRhZW1vblBhaXJpbmdMaW5rSW5mb1IEbGluaxIlCg5wbGFpbnRleHRfY29kZRgC'
        'IAEoCVINcGxhaW50ZXh0Q29kZQ==');

@$core.Deprecated('Use listDaemonPairingLinksRequestDescriptor instead')
const ListDaemonPairingLinksRequest$json = {
  '1': 'ListDaemonPairingLinksRequest',
};

/// Descriptor for `ListDaemonPairingLinksRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDaemonPairingLinksRequestDescriptor =
    $convert.base64Decode('Ch1MaXN0RGFlbW9uUGFpcmluZ0xpbmtzUmVxdWVzdA==');

@$core.Deprecated('Use listDaemonPairingLinksResponseDescriptor instead')
const ListDaemonPairingLinksResponse$json = {
  '1': 'ListDaemonPairingLinksResponse',
  '2': [
    {
      '1': 'links',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.hub.v1.DaemonPairingLinkInfo',
      '10': 'links'
    },
  ],
};

/// Descriptor for `ListDaemonPairingLinksResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDaemonPairingLinksResponseDescriptor =
    $convert.base64Decode(
        'Ch5MaXN0RGFlbW9uUGFpcmluZ0xpbmtzUmVzcG9uc2USOgoFbGlua3MYASADKAsyJC52ZXJkb3'
        'IuaHViLnYxLkRhZW1vblBhaXJpbmdMaW5rSW5mb1IFbGlua3M=');

@$core.Deprecated('Use revokeDaemonPairingLinkRequestDescriptor instead')
const RevokeDaemonPairingLinkRequest$json = {
  '1': 'RevokeDaemonPairingLinkRequest',
  '2': [
    {'1': 'link_id', '3': 1, '4': 1, '5': 9, '10': 'linkId'},
  ],
};

/// Descriptor for `RevokeDaemonPairingLinkRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeDaemonPairingLinkRequestDescriptor =
    $convert.base64Decode(
        'Ch5SZXZva2VEYWVtb25QYWlyaW5nTGlua1JlcXVlc3QSFwoHbGlua19pZBgBIAEoCVIGbGlua0'
        'lk');

@$core.Deprecated('Use revokeDaemonPairingLinkResponseDescriptor instead')
const RevokeDaemonPairingLinkResponse$json = {
  '1': 'RevokeDaemonPairingLinkResponse',
};

/// Descriptor for `RevokeDaemonPairingLinkResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeDaemonPairingLinkResponseDescriptor =
    $convert.base64Decode('Ch9SZXZva2VEYWVtb25QYWlyaW5nTGlua1Jlc3BvbnNl');

@$core.Deprecated('Use exchangeDaemonPairingKeyRequestDescriptor instead')
const ExchangeDaemonPairingKeyRequest$json = {
  '1': 'ExchangeDaemonPairingKeyRequest',
  '2': [
    {'1': 'pairing_code', '3': 1, '4': 1, '5': 9, '10': 'pairingCode'},
    {'1': 'daemon_id', '3': 2, '4': 1, '5': 9, '10': 'daemonId'},
    {'1': 'hostname', '3': 3, '4': 1, '5': 9, '10': 'hostname'},
    {'1': 'os_arch', '3': 4, '4': 1, '5': 9, '10': 'osArch'},
    {'1': 'label', '3': 5, '4': 1, '5': 9, '10': 'label'},
  ],
};

/// Descriptor for `ExchangeDaemonPairingKeyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List exchangeDaemonPairingKeyRequestDescriptor =
    $convert.base64Decode(
        'Ch9FeGNoYW5nZURhZW1vblBhaXJpbmdLZXlSZXF1ZXN0EiEKDHBhaXJpbmdfY29kZRgBIAEoCV'
        'ILcGFpcmluZ0NvZGUSGwoJZGFlbW9uX2lkGAIgASgJUghkYWVtb25JZBIaCghob3N0bmFtZRgD'
        'IAEoCVIIaG9zdG5hbWUSFwoHb3NfYXJjaBgEIAEoCVIGb3NBcmNoEhQKBWxhYmVsGAUgASgJUg'
        'VsYWJlbA==');

@$core.Deprecated('Use exchangeDaemonPairingKeyResponseDescriptor instead')
const ExchangeDaemonPairingKeyResponse$json = {
  '1': 'ExchangeDaemonPairingKeyResponse',
  '2': [
    {'1': 'relay_token', '3': 1, '4': 1, '5': 9, '10': 'relayToken'},
    {
      '1': 'token',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.verdor.hub.v1.RelayTokenInfo',
      '10': 'token'
    },
    {'1': 'hub_version', '3': 3, '4': 1, '5': 9, '10': 'hubVersion'},
    {'1': 'username', '3': 4, '4': 1, '5': 9, '10': 'username'},
  ],
};

/// Descriptor for `ExchangeDaemonPairingKeyResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List exchangeDaemonPairingKeyResponseDescriptor =
    $convert.base64Decode(
        'CiBFeGNoYW5nZURhZW1vblBhaXJpbmdLZXlSZXNwb25zZRIfCgtyZWxheV90b2tlbhgBIAEoCV'
        'IKcmVsYXlUb2tlbhIzCgV0b2tlbhgCIAEoCzIdLnZlcmRvci5odWIudjEuUmVsYXlUb2tlbklu'
        'Zm9SBXRva2VuEh8KC2h1Yl92ZXJzaW9uGAMgASgJUgpodWJWZXJzaW9uEhoKCHVzZXJuYW1lGA'
        'QgASgJUgh1c2VybmFtZQ==');

@$core.Deprecated('Use oAuthGrantInfoDescriptor instead')
const OAuthGrantInfo$json = {
  '1': 'OAuthGrantInfo',
  '2': [
    {'1': 'grant_id', '3': 1, '4': 1, '5': 9, '10': 'grantId'},
    {'1': 'client_id', '3': 2, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'device_name', '3': 3, '4': 1, '5': 9, '10': 'deviceName'},
    {'1': 'platform', '3': 4, '4': 1, '5': 9, '10': 'platform'},
    {'1': 'scope', '3': 5, '4': 1, '5': 9, '10': 'scope'},
    {'1': 'created_at_ms', '3': 6, '4': 1, '5': 3, '10': 'createdAtMs'},
    {'1': 'last_used_at_ms', '3': 7, '4': 1, '5': 3, '10': 'lastUsedAtMs'},
    {'1': 'revoked_at_ms', '3': 8, '4': 1, '5': 3, '10': 'revokedAtMs'},
  ],
};

/// Descriptor for `OAuthGrantInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oAuthGrantInfoDescriptor = $convert.base64Decode(
    'Cg5PQXV0aEdyYW50SW5mbxIZCghncmFudF9pZBgBIAEoCVIHZ3JhbnRJZBIbCgljbGllbnRfaW'
    'QYAiABKAlSCGNsaWVudElkEh8KC2RldmljZV9uYW1lGAMgASgJUgpkZXZpY2VOYW1lEhoKCHBs'
    'YXRmb3JtGAQgASgJUghwbGF0Zm9ybRIUCgVzY29wZRgFIAEoCVIFc2NvcGUSIgoNY3JlYXRlZF'
    '9hdF9tcxgGIAEoA1ILY3JlYXRlZEF0TXMSJQoPbGFzdF91c2VkX2F0X21zGAcgASgDUgxsYXN0'
    'VXNlZEF0TXMSIgoNcmV2b2tlZF9hdF9tcxgIIAEoA1ILcmV2b2tlZEF0TXM=');

@$core.Deprecated('Use createOAuthAuthorizationCodeRequestDescriptor instead')
const CreateOAuthAuthorizationCodeRequest$json = {
  '1': 'CreateOAuthAuthorizationCodeRequest',
  '2': [
    {'1': 'client_id', '3': 1, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'redirect_uri', '3': 2, '4': 1, '5': 9, '10': 'redirectUri'},
    {'1': 'code_challenge', '3': 3, '4': 1, '5': 9, '10': 'codeChallenge'},
    {
      '1': 'code_challenge_method',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'codeChallengeMethod'
    },
    {'1': 'state', '3': 5, '4': 1, '5': 9, '10': 'state'},
    {'1': 'scope', '3': 6, '4': 1, '5': 9, '10': 'scope'},
    {'1': 'device_name', '3': 7, '4': 1, '5': 9, '10': 'deviceName'},
  ],
};

/// Descriptor for `CreateOAuthAuthorizationCodeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createOAuthAuthorizationCodeRequestDescriptor =
    $convert.base64Decode(
        'CiNDcmVhdGVPQXV0aEF1dGhvcml6YXRpb25Db2RlUmVxdWVzdBIbCgljbGllbnRfaWQYASABKA'
        'lSCGNsaWVudElkEiEKDHJlZGlyZWN0X3VyaRgCIAEoCVILcmVkaXJlY3RVcmkSJQoOY29kZV9j'
        'aGFsbGVuZ2UYAyABKAlSDWNvZGVDaGFsbGVuZ2USMgoVY29kZV9jaGFsbGVuZ2VfbWV0aG9kGA'
        'QgASgJUhNjb2RlQ2hhbGxlbmdlTWV0aG9kEhQKBXN0YXRlGAUgASgJUgVzdGF0ZRIUCgVzY29w'
        'ZRgGIAEoCVIFc2NvcGUSHwoLZGV2aWNlX25hbWUYByABKAlSCmRldmljZU5hbWU=');

@$core.Deprecated('Use createOAuthAuthorizationCodeResponseDescriptor instead')
const CreateOAuthAuthorizationCodeResponse$json = {
  '1': 'CreateOAuthAuthorizationCodeResponse',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
    {'1': 'redirect_to', '3': 2, '4': 1, '5': 9, '10': 'redirectTo'},
    {'1': 'expires_at_ms', '3': 3, '4': 1, '5': 3, '10': 'expiresAtMs'},
  ],
};

/// Descriptor for `CreateOAuthAuthorizationCodeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createOAuthAuthorizationCodeResponseDescriptor =
    $convert.base64Decode(
        'CiRDcmVhdGVPQXV0aEF1dGhvcml6YXRpb25Db2RlUmVzcG9uc2USEgoEY29kZRgBIAEoCVIEY2'
        '9kZRIfCgtyZWRpcmVjdF90bxgCIAEoCVIKcmVkaXJlY3RUbxIiCg1leHBpcmVzX2F0X21zGAMg'
        'ASgDUgtleHBpcmVzQXRNcw==');

@$core.Deprecated('Use listOAuthGrantsRequestDescriptor instead')
const ListOAuthGrantsRequest$json = {
  '1': 'ListOAuthGrantsRequest',
};

/// Descriptor for `ListOAuthGrantsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listOAuthGrantsRequestDescriptor =
    $convert.base64Decode('ChZMaXN0T0F1dGhHcmFudHNSZXF1ZXN0');

@$core.Deprecated('Use listOAuthGrantsResponseDescriptor instead')
const ListOAuthGrantsResponse$json = {
  '1': 'ListOAuthGrantsResponse',
  '2': [
    {
      '1': 'grants',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.verdor.hub.v1.OAuthGrantInfo',
      '10': 'grants'
    },
  ],
};

/// Descriptor for `ListOAuthGrantsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listOAuthGrantsResponseDescriptor =
    $convert.base64Decode(
        'ChdMaXN0T0F1dGhHcmFudHNSZXNwb25zZRI1CgZncmFudHMYASADKAsyHS52ZXJkb3IuaHViLn'
        'YxLk9BdXRoR3JhbnRJbmZvUgZncmFudHM=');

@$core.Deprecated('Use revokeOAuthGrantRequestDescriptor instead')
const RevokeOAuthGrantRequest$json = {
  '1': 'RevokeOAuthGrantRequest',
  '2': [
    {'1': 'grant_id', '3': 1, '4': 1, '5': 9, '10': 'grantId'},
  ],
};

/// Descriptor for `RevokeOAuthGrantRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeOAuthGrantRequestDescriptor =
    $convert.base64Decode(
        'ChdSZXZva2VPQXV0aEdyYW50UmVxdWVzdBIZCghncmFudF9pZBgBIAEoCVIHZ3JhbnRJZA==');

@$core.Deprecated('Use revokeOAuthGrantResponseDescriptor instead')
const RevokeOAuthGrantResponse$json = {
  '1': 'RevokeOAuthGrantResponse',
};

/// Descriptor for `RevokeOAuthGrantResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeOAuthGrantResponseDescriptor =
    $convert.base64Decode('ChhSZXZva2VPQXV0aEdyYW50UmVzcG9uc2U=');
