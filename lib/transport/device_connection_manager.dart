/// 真实设备通道生命周期管理：按 [EndpointProfile] 拨通直连 TLS 或 Hub E2EE 隧道并验证握手。
library;

import 'dart:async';

import 'package:crypto/crypto.dart';
import 'package:grpc/service_api.dart' as grpc_api;
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/transport/direct_tls_connector.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/hub_relay_client.dart';
import 'package:verdor_mobile/transport/pure_dart_e2ee_tunnel.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

/// 已验证连通的活跃远端电脑通道句柄。
class ActiveDaemonConnection {
  /// 构造活跃连接句柄。
  const ActiveDaemonConnection({
    required this.profile,
    required this.channel,
    required this.daemonVersion,
    required this.latencyMs,
    this.tunnel,
  });

  /// 对应的目标设备档案。
  final EndpointProfile profile;

  /// 供 `verdor.core.v1` 仓储复用的统一 gRPC 通道。
  final grpc_api.ClientChannel channel;

  /// 目标电脑 Daemon 版本号。
  final String daemonVersion;

  /// 首次握手测得的往返延迟（毫秒）。
  final int latencyMs;

  /// 若走中继路线，持有加密隧道以便统一关闭回收。
  final TunnelTransport? tunnel;

  /// 释放底层 gRPC 通道与中继隧道。
  Future<void> dispose() async {
    try {
      await channel.shutdown();
    } catch (_) {}
    final activeTunnel = tunnel;
    if (activeTunnel != null) {
      await activeTunnel.close();
    }
  }
}

/// 统一设备拨号管理器（屏蔽直连 TLS 钉扎与 Hub 零知识隧道差异）。
class DeviceConnectionManager {
  /// 构造设备拨号管理器。
  DeviceConnectionManager({
    required this.trustStore,
    required this.oauthService,
  });

  /// TOFU 公钥信任库。
  final TofuTrustStore trustStore;

  /// Hub OAuth2 令牌与 URL 辅助服务。
  final HubOAuthService oauthService;

  /// 拨通目标 [profile] 并完成 `NodeService.Handshake` 握手验证。
  Future<ActiveDaemonConnection> connect({
    required EndpointProfile profile,
    HubSessionRecord? hubSession,
    Future<void> Function(HubSessionRecord updated)? onHubSessionRefreshed,
    String clientId = 'verdor-mobile',
  }) async {
    final sw = Stopwatch()..start();

    if (profile.routeMode == ConnectionRouteMode.directTls) {
      final (host, port) = _parseHostPort(profile.endpoint);
      final channel = GrpcChannelFactory.createDirectTlsChannel(
        host: host,
        port: port,
        expectedCertSha256: profile.pinnedFingerprintHex,
      );
      try {
        final nodeRepo = GrpcNodeRepository(channel);
        final resp = await nodeRepo
            .handshake(clientId: clientId)
            .timeout(const Duration(seconds: 12));
        sw.stop();
        return ActiveDaemonConnection(
          profile: profile,
          channel: channel,
          daemonVersion: resp.daemonVersion,
          latencyMs: sw.elapsedMilliseconds,
        );
      } catch (_) {
        await channel.shutdown();
        rethrow;
      }
    }

    // 中继隧道路径：确保 Hub 凭据有效 -> OpenRelaySession -> TOFU 钉扎 -> Noise NK + Yamux -> Handshake
    if (hubSession == null) {
      throw const VerdorError(
        kind: VerdorErrorKind.unauthorized,
        userMessage: '请先登录幽篁中继账号，再连接名下电脑。',
      );
    }

    var activeSession = hubSession;
    final hubClient = HubRelayClient.connect(activeSession.hubUrl);
    try {
      if (activeSession.isAccessExpiringSoon) {
        activeSession = await oauthService.refreshOAuthSession(activeSession);
        if (onHubSessionRefreshed != null) {
          await onHubSessionRefreshed(activeSession);
        }
      }

      final relay = await hubClient.openRelaySession(
        accessToken: activeSession.accessToken,
        daemonId: profile.daemonId,
      );
      if (relay.clientTicket.isEmpty || relay.daemonStaticPubkey.length != 32) {
        throw const VerdorError(
          kind: VerdorErrorKind.network,
          userMessage: '中继节点暂未就绪，请确认对应电脑在线后重试。',
        );
      }

      final wsUri = HubOAuthService.deriveRelayWsUri(
        hubEndpoint: activeSession.hubUrl,
        relayWsPath: relay.relayWsPath.isEmpty
            ? '/bridge/v1/relay/client'
            : relay.relayWsPath,
        clientTicket: relay.clientTicket,
      );

      final tunnel = PureDartE2eeTunnel(
        daemonId: profile.daemonId,
        trustStore: trustStore,
      );

      final expectedPin = profile.pinnedFingerprintHex.isNotEmpty
          ? _hexToBytesOrEmpty(
              DirectTlsConnector.normalizeHexFingerprint(
                profile.pinnedFingerprintHex,
              ),
            )
          : const <int>[];

      try {
        await tunnel.connect(
          relayWssUri: wsUri,
          daemonStaticPubkey: relay.daemonStaticPubkey,
          expectedPinSha256: expectedPin.length == sha256.convert(const <int>[]).bytes.length
              ? expectedPin
              : const <int>[],
        );
      } catch (e) {
        await tunnel.close();
        rethrow;
      }

      final channel = GrpcChannelFactory.createTunnelChannel(
        tunnel: tunnel,
        authority: '${profile.daemonId}.verdor.tunnel',
      );
      try {
        final nodeRepo = GrpcNodeRepository(channel);
        final resp = await nodeRepo
            .handshake(clientId: clientId)
            .timeout(const Duration(seconds: 15));
        sw.stop();
        return ActiveDaemonConnection(
          profile: profile,
          channel: channel,
          daemonVersion: resp.daemonVersion,
          latencyMs: sw.elapsedMilliseconds,
          tunnel: tunnel,
        );
      } catch (_) {
        await channel.shutdown();
        await tunnel.close();
        rethrow;
      }
    } finally {
      await hubClient.close();
    }
  }

  static (String host, int port) _parseHostPort(String endpoint) {
    final trimmed = endpoint.trim();
    if (trimmed.startsWith('[')) {
      final closeIdx = trimmed.indexOf(']');
      if (closeIdx > 1 &&
          closeIdx + 2 < trimmed.length &&
          trimmed[closeIdx + 1] == ':') {
        final host = trimmed.substring(1, closeIdx);
        final port = int.tryParse(trimmed.substring(closeIdx + 2)) ?? 4820;
        return (host, port);
      }
    }
    final colonIdx = trimmed.lastIndexOf(':');
    if (colonIdx <= 0) {
      return (trimmed, 4820);
    }
    final host = trimmed.substring(0, colonIdx).trim();
    final port = int.tryParse(trimmed.substring(colonIdx + 1).trim()) ?? 4820;
    return (host, port);
  }

  static List<int> _hexToBytesOrEmpty(String hex) {
    if (hex.length != 64) {
      return const <int>[];
    }
    final out = <int>[];
    for (var i = 0; i < hex.length; i += 2) {
      final byteVal = int.tryParse(hex.substring(i, i + 2), radix: 16);
      if (byteVal == null) {
        return const <int>[];
      }
      out.add(byteVal);
    }
    return out;
  }
}
