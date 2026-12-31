/// 真实设备通道生命周期管理：按 [EndpointProfile] 拨通直连 TLS 或 Hub E2EE 隧道并测量真实 RTT。
///
/// 依据 `design/0004`、`design/0018` 与 `BUG 0184`：
/// - 严格拆分冷启动建连总耗时（[ActiveDaemonConnection.connectDurationMs]，仅作诊断）
///   与面向用户展示的真实网络往返时延（[ActiveDaemonConnection.latencyMs]，由隧道建通后的
///   纯净 Yamux Ping 或已建连直连探测测得）；
/// - 按 `hubUrl` 复用长生命周期 [HubRelayClient]，消除每次拨号重建控制面 TCP+TLS 握手开销；
/// - 将底层隧道的周期性 RTT 采样与意外断链回调透传至上层状态机，消除「假在线」。
library;

import 'dart:async';

import 'package:crypto/crypto.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:grpc/service_api.dart' as grpc_api;
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/transport/direct_tls_connector.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/hub_relay_client.dart';
import 'package:verdor_mobile/transport/pure_dart_e2ee_tunnel.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

/// 已验证连通的活跃远端电脑通道句柄。
class ActiveDaemonConnection {
  /// 构造活跃连接句柄。
  const ActiveDaemonConnection({
    required this.profile,
    required this.channel,
    required this.daemonVersion,
    required this.latencyMs,
    this.connectDurationMs = 0,
    this.daemonCapabilities = const <String>[],
    this.tunnel,
  });

  /// 对应的目标设备档案。
  final EndpointProfile profile;

  /// 供 `verdor.core.v1` 仓储复用的统一 gRPC 通道。
  final grpc_api.ClientChannel channel;

  /// 目标电脑 Daemon 版本号。
  final String daemonVersion;

  /// 真实网络往返延迟（毫秒，中继由纯净 Yamux Ping 测得，直连由已建连轻量探测测得）。
  final int latencyMs;

  /// 冷启动全流程建连总耗时（毫秒，含 OAuth/票据/反向拨号/握手，仅用于诊断）。
  final int connectDurationMs;

  /// 目标电脑在 `NodeService.Handshake` 中协商声明的能力列表（如 `session_plans.v1`）。
  final List<String> daemonCapabilities;

  /// 若走中继路线，持有加密隧道以便统一关闭回收与存活判定。
  final TunnelTransport? tunnel;

  /// 当前远端 Daemon 是否在握手中声明支持服务端权威执行计划（`design/0075`）。
  bool get supportsServerPlans =>
      GrpcNodeRepository.supportsServerPlans(daemonCapabilities);

  /// 当前远端 Daemon 是否在握手中声明支持快捷终端执行（`design/0104`）。
  bool get supportsQuickShell =>
      GrpcNodeRepository.supportsQuickShell(daemonCapabilities);

  /// 当前底层通道是否仍存活（中继路径精准检查底层隧道状态）。
  bool get isTransportAlive => tunnel == null || tunnel!.isConnected;

  /// 释放底层 gRPC 通道与中继隧道。
  Future<void> dispose() async {
    try {
      await channel.terminate();
    } catch (_) {}
    final activeTunnel = tunnel;
    if (activeTunnel != null) {
      await activeTunnel.close();
    }
  }
}

/// 统一设备拨号管理器（屏蔽直连 TLS 钉扎与 Hub 零知识隧道差异，并复用 Hub 控制面客户端）。
class DeviceConnectionManager {
  /// 构造设备拨号管理器。
  DeviceConnectionManager({
    required this.trustStore,
    required this.oauthService,
    DirectCredentialStore? credentialStore,
    this.hubClientFactory,
    this.keepAliveInterval = YamuxProtocol.defaultKeepAliveInterval,
    this.keepAliveTimeout = YamuxProtocol.defaultKeepAliveTimeout,
  }) : credentialStore =
           credentialStore ?? DirectCredentialStore(trustStore.storage);

  /// TOFU 公钥信任库。
  final TofuTrustStore trustStore;

  /// 直连 TLS Bearer 令牌与一次性配对码安全存储库。
  final DirectCredentialStore credentialStore;

  /// Hub OAuth2 令牌与 URL 辅助服务。
  final HubOAuthService oauthService;

  /// 中继隧道 Yamux 保活间隔（默认 25 秒）。
  final Duration keepAliveInterval;

  /// 中继隧道单次 Yamux Ping 超时上限（默认 45 秒）。
  final Duration keepAliveTimeout;

  /// 可选 `HubRelayClient` 构造覆写（测试注入自定义控制面客户端使用）。
  final HubRelayClient Function(String hubUrl)? hubClientFactory;
  final Map<String, HubRelayClient> _pooledHubClients =
      <String, HubRelayClient>{};

  /// 获取按归一化 `hubUrl` 复用的长生命周期 [HubRelayClient]。
  HubRelayClient obtainHubClient(String hubUrl) {
    final normalized = HubOAuthService.normalizeHubUri(hubUrl).toString();
    final existing = _pooledHubClients[normalized];
    if (existing != null) {
      return existing;
    }
    final created =
        hubClientFactory?.call(normalized) ??
        HubRelayClient.connect(normalized);
    _pooledHubClients[normalized] = created;
    return created;
  }

  /// 拨通目标 [profile] 并完成真实 RTT 测量与 `NodeService.Handshake` 握手验证。
  Future<ActiveDaemonConnection> connect({
    required EndpointProfile profile,
    HubSessionRecord? hubSession,
    Future<void> Function(HubSessionRecord updated)? onHubSessionRefreshed,
    void Function(int rttMs)? onPingRtt,
    void Function(Object? reason)? onDisconnected,
    String clientId = 'verdor-mobile',
    String clientDeviceName = '幽篁移动端',
    String? directBearerToken,
  }) async {
    final connectSw = Stopwatch()..start();

    if (profile.routeMode == ConnectionRouteMode.directTls) {
      final initialToken =
          (directBearerToken != null && directBearerToken.trim().isNotEmpty)
          ? directBearerToken.trim()
          : ((await credentialStore.readToken(
                  daemonId: profile.daemonId,
                  endpoint: profile.endpoint,
                ))?.trim() ??
                '');
      if (initialToken.isEmpty) {
        throw const VerdorError(
          kind: VerdorErrorKind.unauthorized,
          userMessage: '缺少直连访问凭证，请在电脑端复制配对码或重新扫描配对二维码。',
        );
      }

      var currentToken = initialToken;
      var wasPairCode = initialToken.startsWith('vpair_');
      final (host, port) = _parseHostPort(profile.endpoint);
      final channel = GrpcChannelFactory.createDirectTlsChannel(
        host: host,
        port: port,
        expectedCertSha256: profile.pinnedFingerprintHex,
        bearerTokenProvider: () => currentToken,
      );
      try {
        final nodeRepo = GrpcNodeRepository(channel);
        if (wasPairCode) {
          final issued = await nodeRepo
              .issueDirectCredential(
                clientId: clientId,
                deviceName: clientDeviceName,
              )
              .timeout(const Duration(seconds: 12));
          final exchangedToken = issued.bearerToken.trim();
          if (exchangedToken.isEmpty) {
            throw const VerdorError(
              kind: VerdorErrorKind.unauthorized,
              userMessage: '一次性配对码兑换未成功，请在电脑端重新生成配对二维码后重试。',
            );
          }
          currentToken = exchangedToken;
          wasPairCode = false;
          await credentialStore.writeToken(
            daemonId: profile.daemonId,
            endpoint: profile.endpoint,
            token: exchangedToken,
            credentialId: issued.credentialId,
          );
        } else if (directBearerToken != null &&
            directBearerToken.trim().isNotEmpty) {
          await credentialStore.writeToken(
            daemonId: profile.daemonId,
            endpoint: profile.endpoint,
            token: currentToken,
          );
        }

        final resp = await nodeRepo
            .handshake(clientId: clientId)
            .timeout(const Duration(seconds: 12));
        if (resp.daemonId.trim().isNotEmpty &&
            resp.daemonId.trim() != profile.daemonId) {
          await credentialStore.writeToken(
            daemonId: resp.daemonId.trim(),
            endpoint: profile.endpoint,
            token: currentToken,
          );
        }
        // 在已建好的 TLS + HTTP/2 连接上补测一次纯净 RPC 往返 RTT，剔除冷启动握手耗时。
        final rttSw = Stopwatch()..start();
        var rttMs = connectSw.elapsedMilliseconds;
        try {
          await nodeRepo
              .handshake(clientId: clientId)
              .timeout(const Duration(seconds: 4));
          rttSw.stop();
          rttMs = rttSw.elapsedMilliseconds;
        } catch (_) {
          rttSw.stop();
        }
        connectSw.stop();
        return ActiveDaemonConnection(
          profile: profile,
          channel: channel,
          daemonVersion: resp.daemonVersion,
          latencyMs: rttMs,
          connectDurationMs: connectSw.elapsedMilliseconds,
          daemonCapabilities: List<String>.unmodifiable(resp.capabilities),
        );
      } on VerdorError {
        await channel.shutdown();
        rethrow;
      } on grpc.GrpcError catch (e) {
        await channel.shutdown();
        if (e.code == grpc.StatusCode.unauthenticated ||
            e.code == grpc.StatusCode.permissionDenied) {
          throw VerdorError(
            kind: VerdorErrorKind.unauthorized,
            userMessage: wasPairCode
                ? '一次性配对码无效或已过期，请在电脑端重新生成配对二维码。'
                : '直连访问凭证无效或已被撤销，请重新扫码配对或更新访问凭证。',
            detail: '${e.codeName}: ${e.message}',
          );
        }
        throw VerdorError(
          kind: VerdorErrorKind.network,
          userMessage: '无法与直连电脑建立服务通信，请确认电脑端服务在线后重试。',
          detail: '${e.codeName}: ${e.message}',
        );
      } catch (_) {
        await channel.shutdown();
        rethrow;
      }
    }

    // 中继隧道路径：复用 Hub 控制面 -> OpenRelaySession -> TOFU -> Noise NK + Yamux -> 纯净 Ping RTT -> Handshake
    if (hubSession == null) {
      throw const VerdorError(
        kind: VerdorErrorKind.unauthorized,
        userMessage: '请先登录幽篁中继账号，再连接名下电脑。',
      );
    }

    var activeSession = hubSession;
    if (activeSession.isAccessExpiringSoon) {
      activeSession = await oauthService.refreshOAuthSession(activeSession);
      if (onHubSessionRefreshed != null) {
        await onHubSessionRefreshed(activeSession);
      }
    }

    final hubClient = obtainHubClient(activeSession.hubUrl);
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
      keepAliveInterval: keepAliveInterval,
      keepAliveTimeout: keepAliveTimeout,
      onPingRtt: onPingRtt,
      onDisconnected: onDisconnected,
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
        expectedPinSha256:
            expectedPin.length == sha256.convert(const <int>[]).bytes.length
            ? expectedPin
            : const <int>[],
      );
    } catch (_) {
      await tunnel.close();
      rethrow;
    }

    // 隧道已就绪，通过单次纯净 Yamux Ping 测量真实往返 RTT（不含 OAuth/反向拨号/Noise 握手耗时）。
    late final int measuredRttMs;
    try {
      measuredRttMs = await tunnel.measureRtt(
        timeout: const Duration(seconds: 10),
      );
    } catch (_) {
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
      connectSw.stop();
      return ActiveDaemonConnection(
        profile: profile,
        channel: channel,
        daemonVersion: resp.daemonVersion,
        latencyMs: measuredRttMs,
        connectDurationMs: connectSw.elapsedMilliseconds,
        daemonCapabilities: List<String>.unmodifiable(resp.capabilities),
        tunnel: tunnel,
      );
    } catch (_) {
      await channel.shutdown();
      await tunnel.close();
      rethrow;
    }
  }

  /// 释放全部缓存的 Hub 控制面客户端资源。
  Future<void> dispose() async {
    final clients = _pooledHubClients.values.toList(growable: false);
    _pooledHubClients.clear();
    for (final c in clients) {
      try {
        await c.close();
      } catch (_) {}
    }
  }

  // ==============================
  // 私有地址与指纹解析辅助
  // ==============================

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
