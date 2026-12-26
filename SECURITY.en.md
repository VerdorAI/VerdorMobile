# Security Policy

[简体中文](./SECURITY.md) · **English**

The **Verdor Mobile Tri-Platform Client (`VerdorMobile`)** adheres to **end-to-end zero-knowledge encryption**, **strict Trust-On-First-Use (TOFU) pinning**, **hardware-backed secure storage**, and **zero external code execution on mobile**, protecting session transcripts, access tokens, and high-risk host approvals across network transport and local persistence.

## Mobile Security Baseline

1. **Zero-Knowledge Relay & End-to-End Encryption**: Connecting to a remote host through `VerdorHub` establishes a pure-Dart `Noise_NK_25519_ChaChaPoly_SHA256` (prologue `verdor-relay-v1`) + `Yamux v0` multiplexed encrypted tunnel over a single WebSocket Binary channel. Relay servers forward ciphertext frames only and cannot decrypt session content, code diffs, or terminal streams.
2. **Direct TLS Fingerprint Pinning & Hard TOFU Mismatch Blocking**:
   - Direct mode (`DirectTls`) mandates X.509 certificate DER SHA-256 fingerprint verification (`cert_sha256`) and exchanges one-time pairing codes (`vpair_*`) for persistent direct credentials (`vdir_*`) on first connection;
   - Relay mode pins the remote `VerdorDaemon`'s static X25519 public-key SHA-256 fingerprint on first connect. Any subsequent certificate or public-key change immediately aborts the handshake and presents a high-severity blocking screen (`TofuMismatchBlockView`) requiring explicit human verification — silent bypass is forbidden.
3. **OAuth2 PKCE & Magic-Link Allowlisting**:
   - `VerdorHub` authentication uses RFC 7636 OAuth2 Authorization Code + PKCE (`S256`) with constant-time `state` verification; authorization codes and refresh tokens are never logged;
   - All scanned QR payloads and external `verdor://` deep links pass through `VerdorMagicLinkParser` with a `2,048`-byte cap, control-character filtering, allowlist validation, and explicit rejection of `verdor://hub/pair` so mobile devices cannot accidentally consume a host's one-time bind code.
4. **OS Hardware Secure Storage & Biometric Gating**:
   - Login sessions, refresh tokens, direct Bearer credentials, and TOFU public-key fingerprints are delegated exclusively to platform secure storage: iOS `Keychain` (`kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`), Android `AndroidKeyStore` (AES-256-GCM), and HarmonyOS NEXT `@kit.AssetStoreKit` 32-byte master key + `@kit.ArkData` AES-256-GCM envelope encryption;
   - High-risk approvals (terminal execution, file writes, deletions, or pushes) require OS biometric confirmation (Face ID / Touch ID, native `BiometricPrompt`, or `@kit.UserAuthenticationKit`). Unsupported devices, unenrolled biometrics, or user cancellation always return denial (never fake approval). Lock-screen and live-activity capsules redact plaintext code and paths by default.
5. **Zero Local Execution & No Embedded WebView Sandbox**: Running a local `VerdorDaemon`, local Git CLI, embedded third-party plugin HTML WebViews, `.wasm` runtimes, or `eval` on mobile is strictly prohibited; extension cards render solely via allowlisted declarative SDUI models.

## Responsible Vulnerability Disclosure

If you discover an end-to-end encryption flaw, TOFU/TLS pinning bypass, biometric bypass, secure-storage leak, deep-link injection, or sensitive-data exposure in `VerdorMobile` (across Dart transport/state layers or iOS / Android / HarmonyOS native bridges), **please do not disclose exploit details in a public Issue or Pull Request**.

Please contact us privately through either channel:

1. **GitHub Security Advisories (Recommended)**: Open a private report at the [VerdorMobile Security Advisories page](https://github.com/VerdorAI/VerdorMobile/security/advisories/new);
2. **Security Response Email**: Send details to <gm@x-lf.cn> (preferably with `[VerdorMobile Security]` in the subject line).

We will acknowledge receipt within **72 hours**, prioritize remediation once verified, and publish a security advisory accordingly.
