# 安全策略（Security Policy）

**简体中文** · [English](./SECURITY.en.md)

**幽篁（Verdor）移动三端客户端（VerdorMobile）** 遵循 **端到端零知识加密**、**首次使用信任强钉扎（TOFU）**、**硬件级安全存储** 与 **移动端零外部代码执行** 基线，严防会话正文、访问令牌或宿主机高危操作指令在网络传输或本地持久化环节泄露与被篡改。

## 移动端安全底线

1. **零知识中继与端到端加密**：经 `VerdorHub` 中继接入远端电脑时，强制在单条 WebSocket Binary 信道上建立纯 Dart `Noise_NK_25519_ChaChaPoly_SHA256`（Prologue `verdor-relay-v1`）+ `Yamux v0` 多路复用加密隧道；中继服务器仅转发密文帧，无法解密任何会话正文、代码变更或终端流；
2. **直连 TLS 强指纹钉扎与 TOFU 变更阻断**：
   - 直连模式（`DirectTls`）强制校验远端 X.509 证书 DER 的 SHA-256 指纹（`cert_sha256`），并通过一次性配对码（`vpair_*`）首次换取持久直连凭证（`vdir_*`）；
   - 中继模式首次连接钉扎远端 `VerdorDaemon` 静态 X25519 公钥 SHA-256 指纹；一旦远端证书或公钥指纹发生变更，立即中止握手并弹出高危阻断视图（`TofuMismatchBlockView`）交由人工核对，严禁静默放行；
3. **OAuth2 PKCE 与魔术链白名单**：
   - `VerdorHub` 账号授权采用 RFC 7636 OAuth2 Authorization Code + PKCE（`S256`）与恒定时间 `state` 校验，授权码与刷新令牌严禁写入日志；
   - 所有扫码结果与外部 `verdor://` 深度链接均须经 `VerdorMagicLinkParser` 执行 `2,048` 字节长度上限、控制字符拦截与白名单校验，并显式拦截 `verdor://hub/pair` 防止移动端误消耗宿主机一次性绑定码；
4. **系统级硬件安全存储与生物识别门控**：
   - 登录会话、刷新令牌、直连 Bearer 凭证与 TOFU 公钥指纹统一交由三端系统级安全存储托管——iOS `Keychain`（`kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`）、Android `AndroidKeyStore`（AES-256-GCM）、HarmonyOS NEXT `@kit.AssetStoreKit` 托管 32 字节主密钥 + `@kit.ArkData` AES-256-GCM 密文封包；
   - 高危审批（如终端执行、文件写入、删除或推送操作）须经系统生物识别（Face ID·Touch ID / 原生 `BiometricPrompt` / `@kit.UserAuthenticationKit`）二次确认，设备不支持、未录入或用户取消时一律返回拒绝，严禁假通过；锁屏与系统实况胶囊默认脱敏，不展示明文代码与路径；
5. **移动端零本地执行与无 WebView 沙箱边界**：严禁在移动端运行本地 `VerdorDaemon`、本地 Git CLI、嵌入式第三方插件 HTML WebView、`.wasm` 运行时或 `eval`，所有扩展卡片仅通过安全白名单声明式模型（SDUI）渲染。

## 如何负责任地报告安全漏洞

如果你在 `VerdorMobile`（含 Dart 传输/状态层或 iOS / Android / HarmonyOS 原生桥接代码）中发现端到端加密缺陷、TOFU/TLS 钉扎绕过、生物识别绕过、安全存储泄露、深链注入或敏感信息暴露等安全问题，**请勿在公开 Issue 或 Pull Request 中披露利用细节**。

请通过以下私密渠道联系我们：

1. **GitHub Security Advisories（推荐）**：在 [VerdorMobile Security 页面](https://github.com/VerdorAI/VerdorMobile/security/advisories/new) 发起私密报告；
2. **安全响应邮箱**：发送详情至 <gm@x-lf.cn>（邮件主题建议以 `[VerdorMobile Security]` 开头）。

我们将在 **72 小时内** 确认收到报告，核实后优先安排修复并同步发布安全公告。
