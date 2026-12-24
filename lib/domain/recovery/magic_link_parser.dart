/// `verdor://` 系统魔术地址与扫码载荷白名单校验器（纯 Dart，严禁导入 Flutter）。
///
/// 依据 `design/0047` 与 `spec/0019`：
/// - 强制执行 `2,048` 字节最大长度与非法控制字符拦截；
/// - 仅放行 `verdor://oauth/callback`、`verdor://connect?mode=direct&...` 与
///   `verdor://hub/login?hub=...`；
/// - 明确拦截 `verdor://hub/pair`（含 `vhubn_` 宿主机一次性绑定码），
///   防止移动端误消耗导致宿主机绑定失效。
library;

/// 魔术地址解析结果密封基类。
sealed class ParsedVerdorMagicLink {
  /// 构造解析结果。
  const ParsedVerdorMagicLink();
}

/// OAuth2 PKCE 授权回调链接（`verdor://oauth/callback?...`）。
final class OAuthCallbackMagicLink extends ParsedVerdorMagicLink {
  /// 构造 OAuth 回调结果。
  const OAuthCallbackMagicLink({required this.rawUri});

  /// 原始完整回调 URI。
  final String rawUri;
}

/// 直连电脑配对链接（`verdor://connect?mode=direct&endpoint=...&fingerprint=...`）。
final class DirectConnectMagicLink extends ParsedVerdorMagicLink {
  /// 构造直连配对结果。
  const DirectConnectMagicLink({
    required this.endpoint,
    required this.fingerprint,
    required this.label,
  });

  /// 目标电脑 `host:port` 地址。
  final String endpoint;

  /// 目标电脑 TLS 证书或公钥 SHA-256 指纹。
  final String fingerprint;

  /// 可选设备展示名。
  final String label;
}

/// 幽篁中继登录引导链接（`verdor://hub/login?hub=https://...`）。
final class HubLoginMagicLink extends ParsedVerdorMagicLink {
  /// 构造中继登录引导结果。
  const HubLoginMagicLink({required this.hubUrl});

  /// 校验通过的 HTTPS 中继地址。
  final String hubUrl;
}

/// 显式拦截的宿主机一次性节点绑定码（`verdor://hub/pair`）。
final class BlockedHubPairMagicLink extends ParsedVerdorMagicLink {
  /// 构造被拦截结果。
  const BlockedHubPairMagicLink({required this.reason});

  /// 面向用户的友好中文提示。
  final String reason;
}

/// 非法或不受支持的链接。
final class InvalidMagicLink extends ParsedVerdorMagicLink {
  /// 构造非法链接结果。
  const InvalidMagicLink({required this.reason});

  /// 面向用户的中文错误说明。
  final String reason;
}

/// `verdor://` 魔术地址与二维码载荷校验器。
class VerdorMagicLinkParser {
  /// 单条 URI 允许的最大字节长度（对齐 `design/0047` 防 DoS 上限）。
  static const int maxUriLength = 2048;

  /// 校验并解析外部深链或二维码扫描到的 [rawInput]。
  static ParsedVerdorMagicLink parse(String rawInput) {
    final trimmed = rawInput.trim();
    if (trimmed.isEmpty) {
      return const InvalidMagicLink(reason: '未识别到有效链接内容。');
    }
    if (trimmed.length > maxUriLength) {
      return const InvalidMagicLink(reason: '链接长度超出安全上限，已拒绝解析。');
    }
    if (RegExp(r'[\x00-\x1F\x7F]').hasMatch(trimmed)) {
      return const InvalidMagicLink(reason: '链接包含非法控制字符，已拦截。');
    }

    final uri = Uri.tryParse(trimmed);
    if (uri == null || uri.scheme.toLowerCase() != 'verdor') {
      return const InvalidMagicLink(
        reason: '仅支持幽篁官方 verdor:// 链接或配对地址。',
      );
    }

    final host = uri.host.toLowerCase();
    final path = uri.path.toLowerCase();

    if (host == 'oauth' && path == '/callback') {
      return OAuthCallbackMagicLink(rawUri: trimmed);
    }

    if (host == 'hub' && path == '/pair') {
      return const BlockedHubPairMagicLink(
        reason: '该二维码仅供电脑端绑定中继节点使用，请勿在手机端扫描，以免一次性配对码失效。',
      );
    }

    if (host == 'hub' && path == '/login') {
      final hubRaw = (uri.queryParameters['hub'] ?? '').trim();
      final hubUri = Uri.tryParse(hubRaw);
      if (hubUri == null ||
          (hubUri.scheme != 'https' && hubUri.scheme != 'http') ||
          hubUri.host.isEmpty) {
        return const InvalidMagicLink(reason: '中继服务器地址格式无效。');
      }
      return HubLoginMagicLink(hubUrl: hubUri.origin);
    }

    if (host == 'connect') {
      final mode = (uri.queryParameters['mode'] ?? 'direct').trim().toLowerCase();
      if (mode != 'direct') {
        return const InvalidMagicLink(reason: '暂仅支持直连模式配对链接。');
      }
      final endpoint = (uri.queryParameters['endpoint'] ?? '').trim();
      final fingerprint =
          (uri.queryParameters['fingerprint'] ?? uri.queryParameters['fp'] ?? '')
              .trim();
      final label = (uri.queryParameters['label'] ?? '').trim();
      if (endpoint.isEmpty || !endpoint.contains(':')) {
        return const InvalidMagicLink(reason: '直连地址缺少有效的主机与端口信息。');
      }
      return DirectConnectMagicLink(
        endpoint: endpoint,
        fingerprint: fingerprint,
        label: label.isNotEmpty ? label : endpoint.split(':').first,
      );
    }

    return const InvalidMagicLink(reason: '暂不支持该类型的幽篁链接。');
  }
}
