<!-- init-deep:synced@8bedd4a -->

# lib/transport · 知识索引

## 概述

实现移动端全部网络传输与安全信道：直连 TLS 证书指纹钉扎与 Bearer 鉴权、`VerdorHub` OAuth2 PKCE 授权与控制面 Happy Eyeballs 并发回退、纯 Dart `Noise_NK_25519_ChaChaPoly_SHA256` + `Yamux v0` 零知识多路复用隧道、TOFU 公钥钉扎以及统一 `verdor.core.v1` gRPC 通道工厂。

## 目录结构

```text
lib/transport/
├── transport_contracts.dart      # ConnectionRouteMode、EndpointProfile、TunnelTransport、TofuTrustStore、DirectCredentialStore
├── device_connection_manager.dart# DeviceConnectionManager 与 ActiveDaemonConnection（双路线拨号、vpair_->vdir_ 换票、RTT 实测与 Hub 连接池）
├── direct_tls_connector.dart     # DirectTlsConnector（dart:io SecureSocket + cert_sha256 强钉扎）
├── grpc_channel_factory.dart     # GrpcChannelFactory、TunnelClientTransportConnector、DirectBearerAuthInterceptor
├── hub_oauth_service.dart        # HubOAuthService、HubSessionRecord、PendingOAuthRequest、OAuthPkcePair（RFC 7636 S256）
├── hub_relay_client.dart         # HubRelayClient（gRPC h2 + Connect HTTP/1.1 220ms 并发竞速回退与 Keep-Alive 复用）
├── noise_nk_session.dart         # NoiseRelayConstants、NoiseCipherState、NoiseTransportPair、NoiseNkHandshake
├── yamux_codec.dart              # YamuxProtocol、YamuxFrame、YamuxStream、YamuxSession（高优控制队列 + 25s/45s 保活 + O(N) 读缓冲）
├── pure_dart_e2ee_tunnel.dart    # PureDartE2eeTunnel（WSS + TOFU + Noise NK + Yamux + 背压排空熔断 + 断链回调）
└── ffi_e2ee_tunnel_stub.dart     # FfiE2eeTunnelStub（预留 Rust dart:ffi 退出槽位，一期未启用）
```

## 导航指南

| 任务 | 位置 | 说明 |
| --- | --- | --- |
| 修改直连 TLS 指纹校验或 Bearer 换票流程 | `direct_tls_connector.dart` / `device_connection_manager.dart` | `cert_sha256` DER 摘要比对、`vpair_*` 首次调用 `IssueDirectCredential` 换 `vdir_*` 持久令牌 |
| 排查或调整 Noise NK 线协议握手与加解密 | `noise_nk_session.dart` | 冻结常量 `Noise_NK_25519_ChaChaPoly_SHA256`、`verdor-relay-v1`、单帧明文上限 `65519B` |
| 排查 Yamux 断流、背压、窗控或 RTT 采样 | `yamux_codec.dart` / `pure_dart_e2ee_tunnel.dart` | `BUG 0184` 核心防线：串行写链、高优控制帧插队、`25s/45s` 保活、`addStream` + `30s` 排空超时 |
| 排查隧道上的 gRPC 断连或空闲回收 | `grpc_channel_factory.dart` | `TunnelClientTransportConnector` 单订阅流背压与 `idleTimeout: null` 配置 |
| 修改 VerdorHub OAuth2 登录或令牌刷新 | `hub_oauth_service.dart` | 公开客户端 `verdor-mobile`、`verdor://oauth/callback` 深链与 `127.0.0.1` 回环回调 |
| 排查 Hub 控制面反代兼容（HTTP/1.1 vs h2） | `hub_relay_client.dart` | `220ms` 领跑后并发发 Connect JSON，命中后持久化偏好免冷启惩罚 |
| 管理 TOFU 公钥钉扎与直连凭据持久化 | `transport_contracts.dart` | `TofuTrustStore.verifyOrPin`（不匹配即抛 `trustPinMismatch`）与 `DirectCredentialStore` 双键索引 |

## 约定

- **单通道零协议分叉**：直连 TLS 与 Hub E2EE 隧道均经 `GrpcChannelFactory` 封装为标准 `ClientTransportConnectorChannel`，上层 `data/` 与 `features/` 统一走 `verdor.core.v1` gRPC Stub。
- **TOFU 不可静默放行**：`TofuTrustStore.verifyOrPin` 与 `DirectTlsConnector.verifyCertificate` 发现指纹变更时必须立刻中止连接并抛出 `VerdorErrorKind.trustPinMismatch`，仅在用户人工确认后调用 `rePinAfterUserConfirm`。
- **线协议冻结常量（与 Go `VerdorDaemon` / Rust `VerdorCLI` 对齐）**：Noise 协议名 `Noise_NK_25519_ChaChaPoly_SHA256`、Prologue `verdor-relay-v1`、单帧明文 `<= 65519B`、1:1 WebSocket Binary 帧无长度前缀；Yamux v0 12B 大端头、初始窗 `256 KiB`、单流最大窗 `8 MiB`、单帧负载 `<= 32 KiB`、客户端奇数流 ID。
- **BUG 0184 稳定性硬约定**：
  - 隧道 `WebSocket` 严禁开启 `ws.pingInterval`（防弱网背压期触发服务端 `coder/websocket` `writeControl(5s)` 锁冲突误杀），统一由 Yamux `25s` 间隔 / `45s` 超时错峰保活；
  - 隧道与直连 `ClientTransportConnectorChannel` 必须设 `idleTimeout: null`，避免 `package:grpc` 默认 5 分钟空闲误杀活跃流；
  - `TunnelClientTransportConnector` 禁止对 `stream.incoming` 调用 `asBroadcastStream()`，保留单订阅背压且避免首包丢失；
  - `PureDartE2eeTunnel` 在 `msg2` 已收但 `readMessage2` 异步派生密钥期间必须暂存早到密文帧并按序排空，禁止丢帧致 Noise Nonce 失步；
  - 面向用户展示的 `latencyMs` 必须取建连后的纯净 Yamux Ping 或二次直连探测 RTT，严禁混入冷启动建连耗时（`connectDurationMs` 仅作诊断）。
- **凭据脱敏与安全隔离**：`EndpointProfile.toJson()` 严禁落盘明文直连令牌（独立存 `DirectCredentialStore`）；`HubSessionRecord.toString()` 严格脱敏。

## 反模式

- 在 `PureDartE2eeTunnel` 中恢复 `ws.pingInterval`，导致弱网下大输出流触发中继断链。
- 在 `YamuxStream` 中允许窗口恢复后多协程并发写 `Data` 帧，撕裂上层 HTTP/2 帧头。
- 用 `BytesBuilder.takeBytes()` 在循环中重复拷贝入站字节流（退化为 $O(N^2)$，必须保留 `_ChunkedByteBuffer`）。
- 每次请求新建未复用的 `HubRelayClient` 或 `HttpClient`，引入多余 TCP+TLS 握手开销与连接泄漏。
- 在生产代码直接启用未实现的 `FfiE2eeTunnelStub` 或引入 `dart_libp2p`（违反 `spec/0013`）。

## 调试路径

1. **复现 Noise / Yamux 协议与竞态问题**：优先运行纯 Dart 毫秒级单测 `dart test test/unit/transport/`（覆盖 `noise_yamux_poc_test.dart`、`e2ee_handshake_race_test.dart`、`bug_0184_yamux_and_rtt_test.dart`、`hub_oauth_pkce_test.dart`）。
2. **复现端到端 gRPC + E2EE / Direct TLS 问题**：运行 `dart test test/integration/grpc_e2ee_tunnel_test.dart test/integration/direct_tls_bearer_auth_test.dart`。
3. **定位「假在线」或频繁重连**：依次检查 `PureDartE2eeTunnel.isConnected`、`onDisconnected` 触发原因（WebSocket 关闭 / 解密失败 / `drainTimeout` 30s 超时 / Yamux `keepAliveTimeout` 45s 超时）以及 `DeviceConnectionManager` 透传回调。
4. **排查 Hub 登录与反代超时**：检查 `HubRelayClient` 的 `connectRaceDelay`（默认 `220ms`）与 `seedConnectPreferredHubs` 缓存是否生效；OAuth 回调核对 `HubOAuthService.extractAuthorizationCode` 的恒定时间 `state` 校验与 `redirect_uri` 一致性。
