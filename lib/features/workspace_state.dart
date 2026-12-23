/// 移动端真实工作区 Riverpod v3 状态机（零模拟数据）。
///
/// 依据 `design/0018`、`design/0033` 与 `spec/0013`：
/// - 启动阶段强制核查安全存储中是否存在有效 `VerdorHub` OAuth2 会话或已配对直连主机；
/// - 未登录时显式引导进入 `VerdorHub` OAuth2（PKCE S256）或直连配对，绝不填充虚假演示数据；
/// - 连接成功后全量驱动 `verdor.core.v1` 节点握手、项目列举、会话快照、流式增量订阅、
///   跨端互斥审批、Git Diff / 目录浏览与后台 PTY 终端。
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/background.pb.dart'
    as bgv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pb.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pb.dart'
    as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pb.dart'
    as wsv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/recovery/session_recovery.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/platform/method_channel_ports.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/hub_relay_client.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

/// 远端设备连接阶段枚举。
enum DeviceConnectionStatus {
  /// 尚未连接任何电脑。
  disconnected,

  /// 正在拨通 TLS 钉扎或 Hub E2EE 加密隧道。
  connecting,

  /// 已完成 `NodeService.Handshake` 校验并实时在线。
  connected,

  /// 连接失败或凭据失效。
  error,
}

/// TOFU 公钥或证书指纹变更待人工裁决载荷。
class TofuChallenge {
  /// 构造指纹变更待裁决模型。
  const TofuChallenge({
    required this.daemonId,
    required this.deviceName,
    required this.expectedFingerprint,
    required this.observedFingerprint,
  });

  /// 目标远端设备唯一 ID。
  final String daemonId;

  /// 目标设备展示名称。
  final String deviceName;

  /// 本地之前记录的指纹。
  final String expectedFingerprint;

  /// 本次握手收到的新指纹。
  final String observedFingerprint;
}

/// 移动端全局真实交互状态快照。
class MobileWorkspaceState {
  /// 构造真实工作区状态快照（初始全为空态，由安全存储与真实 RPC 水合）。
  const MobileWorkspaceState({
    this.isBootstrapping = true,
    this.hubSession,
    this.lastHubUrl = 'https://hub.verdor.dev',
    this.pendingOAuth,
    this.mfaChallengeToken,
    this.mfaPendingUsername,
    this.mfaPendingHubUrl,
    this.authBusy = false,
    this.authError,
    this.devices = const <EndpointProfile>[],
    this.activeDeviceId = '',
    this.connectionStatus = DeviceConnectionStatus.disconnected,
    this.connectionError,
    this.pendingTofuChallenge,
    this.projects = const <projv1.ProjectSummary>[],
    this.sessions = const <SessionSummary>[],
    this.activeSessionId = '',
    this.activeWorkspaceRoot = '',
    this.timeline = const <TimelineItem>[],
    this.approvals = const <PendingApproval>[],
    this.changedFiles = const <DiffFileModel>[],
    this.directoryEntries = const <wsv1.DirectoryEntry>[],
    this.currentRelativeDir = '',
    this.previewFilePath,
    this.previewFileContent,
    this.liveCards = const <SduiCardModel>[],
    this.terminalLines = const <String>[],
    this.activeTerminalTaskId,
    this.inspectorLoading = false,
    this.isSendingPrompt = false,
    this.biometricRequiredForHighRisk = true,
    this.followSystemTheme = true,
    this.lastRecoveryBanner,
    this.activeTurnRunning = false,
  });

  /// 是否正在读取本地安全存储并还原启动态。
  final bool isBootstrapping;

  /// 当前已登录的 `VerdorHub` 会话凭证（为空代表未登录中继账号）。
  final HubSessionRecord? hubSession;

  /// 最近填写过的 Hub 服务器地址。
  final String lastHubUrl;

  /// 正在等待浏览器回调兑换的 OAuth2 PKCE 授权上下文。
  final PendingOAuthRequest? pendingOAuth;

  /// 账密备选登录触发 MFA 二步验证时的受限临时票据。
  final String? mfaChallengeToken;

  /// 等待 MFA 验证的用户名。
  final String? mfaPendingUsername;

  /// 等待 MFA 验证的目标 Hub 地址。
  final String? mfaPendingHubUrl;

  /// Hub 登录/节点刷新请求是否正在进行中。
  final bool authBusy;

  /// 最近一次认证或节点同步可读中文错误提示。
  final String? authError;

  /// 已汇总的远端设备列表（来自 Hub 节点目录 + 本地手动直连主机）。
  final List<EndpointProfile> devices;

  /// 当前选中的远端设备 ID。
  final String activeDeviceId;

  /// 当前选中设备的链路状态。
  final DeviceConnectionStatus connectionStatus;

  /// 当前连接或指令执行的可读中文错误提示。
  final String? connectionError;

  /// 检测到设备公钥/证书指纹变化时阻塞弹窗所需的真实比对数据。
  final TofuChallenge? pendingTofuChallenge;

  /// 当前已连电脑上的已登记项目列表。
  final List<projv1.ProjectSummary> projects;

  /// 当前设备下真实拉取的会话摘要列表。
  final List<SessionSummary> sessions;

  /// 当前选中的会话 ID。
  final String activeSessionId;

  /// 当前会话或选中工作区的宿主机根路径。
  final String activeWorkspaceRoot;

  /// 当前会话的真实时间线节点。
  final List<TimelineItem> timeline;

  /// 跨会话待决与已决审批队列。
  final List<PendingApproval> approvals;

  /// 工作区 Git 真实变更 Diff 列表。
  final List<DiffFileModel> changedFiles;

  /// 工作区目录浏览条目列表。
  final List<wsv1.DirectoryEntry> directoryEntries;

  /// 工作区文件浏览器当前相对目录。
  final String currentRelativeDir;

  /// 正在预览的工作区文件相对路径。
  final String? previewFilePath;

  /// 正在预览的文件文本内容。
  final String? previewFileContent;

  /// 后台实况任务卡片列表。
  final List<SduiCardModel> liveCards;

  /// 真实远端终端 / 后台任务输出缓冲行。
  final List<String> terminalLines;

  /// 当前挂载输出流的后台任务或交互 PTY ID。
  final String? activeTerminalTaskId;

  /// 工作区抽屉是否正在刷新远端数据。
  final bool inspectorLoading;

  /// 是否正在发送用户消息或回退操作。
  final bool isSendingPrompt;

  /// 高危审批是否启用系统生物识别确认。
  final bool biometricRequiredForHighRisk;

  /// 外观是否跟随系统深浅色。
  final bool followSystemTheme;

  /// 切回前台触发自动续传后的轻提示文案。
  final String? lastRecoveryBanner;

  /// 当前会话是否正在执行推理回合。
  final bool activeTurnRunning;

  /// 当前是否尚未登录 Hub 且无任何本地直连设备（用于首屏展示 OAuth2 登录门户）。
  bool get needsHubLogin =>
      !isBootstrapping && hubSession == null && devices.isEmpty;

  /// 当前活跃设备档案（无设备时返回 `null`）。
  EndpointProfile? get activeDevice {
    if (devices.isEmpty) {
      return null;
    }
    for (final d in devices) {
      if (d.daemonId == activeDeviceId) {
        return d;
      }
    }
    return devices.first;
  }

  /// 当前活跃会话摘要（无会话时返回 `null`）。
  SessionSummary? get activeSession {
    if (sessions.isEmpty || activeSessionId.isEmpty) {
      return null;
    }
    for (final s in sessions) {
      if (s.sessionId == activeSessionId) {
        return s;
      }
    }
    return null;
  }

  /// 待用户拍板的审批数量。
  int get pendingApprovalCount => ApprovalCoordinator.countPending(approvals);

  /// 生成局部更新后的新快照。
  MobileWorkspaceState copyWith({
    bool? isBootstrapping,
    HubSessionRecord? hubSession,
    bool clearHubSession = false,
    String? lastHubUrl,
    PendingOAuthRequest? pendingOAuth,
    bool clearPendingOAuth = false,
    String? mfaChallengeToken,
    String? mfaPendingUsername,
    String? mfaPendingHubUrl,
    bool clearMfa = false,
    bool? authBusy,
    String? authError,
    bool clearAuthError = false,
    List<EndpointProfile>? devices,
    String? activeDeviceId,
    DeviceConnectionStatus? connectionStatus,
    String? connectionError,
    bool clearConnectionError = false,
    TofuChallenge? pendingTofuChallenge,
    bool clearTofuChallenge = false,
    List<projv1.ProjectSummary>? projects,
    List<SessionSummary>? sessions,
    String? activeSessionId,
    String? activeWorkspaceRoot,
    List<TimelineItem>? timeline,
    List<PendingApproval>? approvals,
    List<DiffFileModel>? changedFiles,
    List<wsv1.DirectoryEntry>? directoryEntries,
    String? currentRelativeDir,
    String? previewFilePath,
    String? previewFileContent,
    bool clearPreviewFile = false,
    List<SduiCardModel>? liveCards,
    List<String>? terminalLines,
    String? activeTerminalTaskId,
    bool clearTerminalTaskId = false,
    bool? inspectorLoading,
    bool? isSendingPrompt,
    bool? biometricRequiredForHighRisk,
    bool? followSystemTheme,
    String? lastRecoveryBanner,
    bool clearRecoveryBanner = false,
    bool? activeTurnRunning,
  }) {
    return MobileWorkspaceState(
      isBootstrapping: isBootstrapping ?? this.isBootstrapping,
      hubSession: clearHubSession ? null : (hubSession ?? this.hubSession),
      lastHubUrl: lastHubUrl ?? this.lastHubUrl,
      pendingOAuth: clearPendingOAuth
          ? null
          : (pendingOAuth ?? this.pendingOAuth),
      mfaChallengeToken: clearMfa
          ? null
          : (mfaChallengeToken ?? this.mfaChallengeToken),
      mfaPendingUsername: clearMfa
          ? null
          : (mfaPendingUsername ?? this.mfaPendingUsername),
      mfaPendingHubUrl: clearMfa
          ? null
          : (mfaPendingHubUrl ?? this.mfaPendingHubUrl),
      authBusy: authBusy ?? this.authBusy,
      authError: clearAuthError ? null : (authError ?? this.authError),
      devices: devices ?? this.devices,
      activeDeviceId: activeDeviceId ?? this.activeDeviceId,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      connectionError: clearConnectionError
          ? null
          : (connectionError ?? this.connectionError),
      pendingTofuChallenge: clearTofuChallenge
          ? null
          : (pendingTofuChallenge ?? this.pendingTofuChallenge),
      projects: projects ?? this.projects,
      sessions: sessions ?? this.sessions,
      activeSessionId: activeSessionId ?? this.activeSessionId,
      activeWorkspaceRoot: activeWorkspaceRoot ?? this.activeWorkspaceRoot,
      timeline: timeline ?? this.timeline,
      approvals: approvals ?? this.approvals,
      changedFiles: changedFiles ?? this.changedFiles,
      directoryEntries: directoryEntries ?? this.directoryEntries,
      currentRelativeDir: currentRelativeDir ?? this.currentRelativeDir,
      previewFilePath: clearPreviewFile
          ? null
          : (previewFilePath ?? this.previewFilePath),
      previewFileContent: clearPreviewFile
          ? null
          : (previewFileContent ?? this.previewFileContent),
      liveCards: liveCards ?? this.liveCards,
      terminalLines: terminalLines ?? this.terminalLines,
      activeTerminalTaskId: clearTerminalTaskId
          ? null
          : (activeTerminalTaskId ?? this.activeTerminalTaskId),
      inspectorLoading: inspectorLoading ?? this.inspectorLoading,
      isSendingPrompt: isSendingPrompt ?? this.isSendingPrompt,
      biometricRequiredForHighRisk:
          biometricRequiredForHighRisk ?? this.biometricRequiredForHighRisk,
      followSystemTheme: followSystemTheme ?? this.followSystemTheme,
      lastRecoveryBanner: clearRecoveryBanner
          ? null
          : (lastRecoveryBanner ?? this.lastRecoveryBanner),
      activeTurnRunning: activeTurnRunning ?? this.activeTurnRunning,
    );
  }
}

/// 移动端环境依赖容器（支持单测/Widget 测试注入自定义存储、端口与连接器）。
class MobileRuntimeServices {
  /// 构造运行时依赖，缺省装配三端原生 `MethodChannel` 与真实网络传输。
  factory MobileRuntimeServices.production() {
    final storage = MethodChannelSecureStorage();
    final oauth = HubOAuthService();
    final trust = TofuTrustStore(storage);
    return MobileRuntimeServices(
      storage: storage,
      biometric: const MethodChannelBiometricPort(),
      systemLink: MethodChannelSystemLinkPort(),
      oauthService: oauth,
      trustStore: trust,
      connectionManager: DeviceConnectionManager(
        trustStore: trust,
        oauthService: oauth,
      ),
    );
  }

  /// 自定义构造运行时依赖（供测试环境复用）。
  const MobileRuntimeServices({
    required this.storage,
    required this.biometric,
    required this.systemLink,
    required this.oauthService,
    required this.trustStore,
    required this.connectionManager,
    this.hubClientFactory,
  });

  /// 安全存储端口。
  final SecureStoragePort storage;

  /// 系统生物识别端口。
  final BiometricPort biometric;

  /// 系统浏览器唤起与深度链接端口。
  final SystemLinkPort systemLink;

  /// Hub OAuth2 服务。
  final HubOAuthService oauthService;

  /// TOFU 公钥信任库。
  final TofuTrustStore trustStore;

  /// 真实设备拨号管理器。
  final DeviceConnectionManager connectionManager;

  /// 可选 `HubRelayClient` 构造覆写（测试用）。
  final HubRelayClient Function(String hubUrl)? hubClientFactory;
}

/// 移动端真实工作区主控制器。
class MobileWorkspaceNotifier extends Notifier<MobileWorkspaceState> {
  static const String _keyHubSession = 'verdor.mobile.hub_session.v1';
  static const String _keyPendingOAuth = 'verdor.mobile.pending_oauth.v1';
  static const String _keyDirectDevices = 'verdor.mobile.direct_devices.v1';
  static const String _keyLastHubUrl = 'verdor.mobile.last_hub_url.v1';
  static const String _keyPrefs = 'verdor.mobile.prefs.v1';

  late MobileRuntimeServices _services;
  List<EndpointProfile> _directDevices = <EndpointProfile>[];
  List<EndpointProfile> _hubDevices = <EndpointProfile>[];

  ActiveDaemonConnection? _activeConnection;
  GrpcNodeRepository? _nodeRepo;
  GrpcSessionRepository? _sessionRepo;
  GrpcNoticeRepository? _noticeRepo;
  GrpcWorkspaceRepository? _workspaceRepo;

  StreamSubscription<String>? _deepLinkSub;
  StreamSubscription<noticev1.NoticeFrame>? _noticeSub;
  StreamSubscription<sessionv1.SessionServerFrame>? _sessionWatchSub;
  StreamSubscription<String>? _terminalSub;
  int _lastSessionSeq = 0;

  @override
  MobileWorkspaceState build() {
    _services = ref.watch(mobileRuntimeServicesProvider);
    ref.onDispose(_disposeResources);
    unawaited(bootstrap());
    return const MobileWorkspaceState(isBootstrapping: true);
  }

  /// 初始化：恢复本地加密会话与直连档案、绑定 Deep Link 回调，并拉取真实节点与会话。
  Future<void> bootstrap() async {
    try {
      final prefsJson = await _services.storage.read(_keyPrefs);
      var biometricReq = true;
      var followSysTheme = true;
      if (prefsJson != null && prefsJson.isNotEmpty) {
        final prefsMap = jsonDecode(prefsJson) as Map<String, dynamic>;
        biometricReq = prefsMap['biometricRequiredForHighRisk'] as bool? ?? true;
        followSysTheme = prefsMap['followSystemTheme'] as bool? ?? true;
      }

      final savedHubUrl =
          (await _services.storage.read(_keyLastHubUrl))?.trim() ?? '';
      final directRaw = await _services.storage.read(_keyDirectDevices);
      if (directRaw != null && directRaw.isNotEmpty) {
        final decoded = jsonDecode(directRaw) as List<dynamic>;
        _directDevices = decoded
            .whereType<Map<String, dynamic>>()
            .map(EndpointProfile.fromJson)
            .where((d) => d.daemonId.isNotEmpty && d.endpoint.isNotEmpty)
            .toList(growable: false);
      }

      HubSessionRecord? hubSession;
      final sessionRaw = await _services.storage.read(_keyHubSession);
      if (sessionRaw != null && sessionRaw.isNotEmpty) {
        final parsed = HubSessionRecord.fromJson(
          jsonDecode(sessionRaw) as Map<String, dynamic>,
        );
        if (parsed.hubUrl.isNotEmpty && !parsed.isRefreshExpired) {
          hubSession = parsed;
        }
      }

      PendingOAuthRequest? pendingOAuth;
      final pendingRaw = await _services.storage.read(_keyPendingOAuth);
      if (pendingRaw != null && pendingRaw.isNotEmpty) {
        final parsed = PendingOAuthRequest.fromJson(
          jsonDecode(pendingRaw) as Map<String, dynamic>,
        );
        // 超过 10 分钟的陈旧授权请求自动失效清理。
        if (parsed.hubUrl.isNotEmpty &&
            DateTime.now().millisecondsSinceEpoch - parsed.createdAtMs <
                10 * 60 * 1000) {
          pendingOAuth = parsed;
        } else {
          await _services.storage.delete(_keyPendingOAuth);
        }
      }

      if (!ref.mounted) {
        return;
      }
      _updateState((s) => s.copyWith(
        isBootstrapping: false,
        hubSession: hubSession,
        lastHubUrl: savedHubUrl.isNotEmpty
            ? savedHubUrl
            : (hubSession?.hubUrl ?? 'https://hub.verdor.dev'),
        pendingOAuth: pendingOAuth,
        devices: _mergeDevices(),
        biometricRequiredForHighRisk: biometricReq,
        followSystemTheme: followSysTheme,
      ));

      await _deepLinkSub?.cancel();
      _deepLinkSub = _services.systemLink.onDeepLink.listen((rawUri) {
        unawaited(_handleIncomingDeepLink(rawUri));
      });
      final initialLink = await _services.systemLink.getInitialDeepLink();
      if (!ref.mounted) {
        return;
      }
      if (initialLink != null && initialLink.isNotEmpty) {
        await _handleIncomingDeepLink(initialLink);
        return;
      }

      if (state.hubSession != null) {
        await refreshHubNodes(autoConnectFirst: true);
      } else if (_directDevices.isNotEmpty) {
        await connectToDevice(_directDevices.first.daemonId);
      }
    } catch (_) {
      if (ref.mounted) {
        _updateState((s) => s.copyWith(isBootstrapping: false));
      }
    }
  }

  // ==========================================================================
  // 真实 VerdorHub OAuth2 (PKCE S256) 与备选账密登录
  // ==========================================================================

  /// 启动浏览器 `VerdorHub` OAuth2（PKCE S256）授权流程。
  Future<void> startHubOAuthLogin({
    required String hubUrlInput,
    bool useLoopbackCallback = false,
  }) async {
    _updateState((s) => s.copyWith(
      authBusy: true,
      clearAuthError: true,
      clearMfa: true,
    ));
    try {
      final normalized = HubOAuthService.normalizeHubUri(hubUrlInput).toString();
      await _services.storage.write(_keyLastHubUrl, normalized);

      final pending = await _services.oauthService.prepareAuthorization(
        hubInput: normalized,
        useLoopbackCallback: useLoopbackCallback,
        onLoopbackCode: (code) {
          unawaited(completeHubOAuthWithInput(code));
        },
        onLoopbackError: (err) {
          _updateState((s) => s.copyWith(authBusy: false, authError: err.userMessage));
        },
      );
      await _services.storage.write(
        _keyPendingOAuth,
        jsonEncode(pending.toJson()),
      );

      _updateState((s) => s.copyWith(
        authBusy: false,
        lastHubUrl: normalized,
        pendingOAuth: pending,
      ));

      await _services.systemLink.openExternalUrl(pending.authorizeUrl);
    } on VerdorError catch (e) {
      _updateState((s) => s.copyWith(authBusy: false, authError: e.userMessage));
    } catch (e) {
      _updateState((s) => s.copyWith(
        authBusy: false,
        authError: '发起授权登录失败：$e',
      ));
    }
  }

  /// 收到 `verdor://oauth/callback` 深链或用户手动粘贴的回调 URL / 授权码后，完成兑换并拉取电脑节点。
  Future<void> completeHubOAuthWithInput(String rawCallbackOrCode) async {
    final pending = state.pendingOAuth;
    if (pending == null) {
      _updateState((s) => s.copyWith(authError: '当前没有进行中的授权请求，请重新发起登录。'));
      return;
    }

    _updateState((s) => s.copyWith(authBusy: true, clearAuthError: true));
    try {
      final code = _services.oauthService.extractAuthorizationCode(
        rawInput: rawCallbackOrCode,
        expectedState: pending.state,
      );
      final session = await _services.oauthService.exchangeAuthorizationCode(
        pending: pending,
        code: code,
      );
      await _services.storage.delete(_keyPendingOAuth);
      await _services.oauthService.stopLoopbackListener();
      await _persistHubSession(session);

      _updateState((s) => s.copyWith(
        authBusy: false,
        hubSession: session,
        clearPendingOAuth: true,
        clearAuthError: true,
      ));
      await refreshHubNodes(autoConnectFirst: true);
    } on VerdorError catch (e) {
      _updateState((s) => s.copyWith(authBusy: false, authError: e.userMessage));
    } catch (e) {
      _updateState((s) => s.copyWith(
        authBusy: false,
        authError: '兑换授权凭据失败：$e',
      ));
    }
  }

  /// 取消当前等待中的 OAuth2 授权请求并关闭本地回环监听。
  Future<void> cancelPendingOAuth() async {
    await _services.oauthService.stopLoopbackListener();
    await _services.storage.delete(_keyPendingOAuth);
    _updateState((s) => s.copyWith(clearPendingOAuth: true, authBusy: false));
  }

  /// 备选方式：使用账号密码直接登录 `VerdorHub`（支持 MFA 二步验证）。
  Future<void> loginHubWithPassword({
    required String hubUrlInput,
    required String username,
    required String password,
  }) async {
    if (username.trim().isEmpty || password.isEmpty) {
      _updateState((s) => s.copyWith(authError: '请输入账号和密码。'));
      return;
    }
    _updateState((s) => s.copyWith(
      authBusy: true,
      clearAuthError: true,
      clearMfa: true,
    ));

    HubRelayClient? client;
    try {
      final normalized = HubOAuthService.normalizeHubUri(hubUrlInput).toString();
      await _services.storage.write(_keyLastHubUrl, normalized);
      client = _openHubClient(normalized);
      final resp = await client.login(
        username: username.trim(),
        password: password,
      );

      if (resp.mfaRequired || resp.mfaSetupRequired) {
        if (resp.mfaSetupRequired && !resp.mfaRequired) {
          _updateState((s) => s.copyWith(
            authBusy: false,
            authError: '您的账号要求先在网页控制台绑定两步验证器（或改用浏览器 OAuth2 登录）。',
          ));
          return;
        }
        _updateState((s) => s.copyWith(
          authBusy: false,
          lastHubUrl: normalized,
          mfaChallengeToken: resp.mfaToken,
          mfaPendingUsername: username.trim(),
          mfaPendingHubUrl: normalized,
        ));
        return;
      }

      final record = HubSessionRecord(
        hubUrl: normalized,
        username: resp.tokens.user.username.isNotEmpty
            ? resp.tokens.user.username
            : username.trim(),
        accessToken: resp.tokens.accessToken,
        accessExpiresMs: resp.tokens.accessExpiresMs.toInt(),
        refreshToken: resp.tokens.refreshToken,
        refreshExpiresMs: resp.tokens.refreshExpiresMs.toInt(),
        userId: resp.tokens.user.userId,
        role: resp.tokens.user.role,
        authKind: HubAuthKind.password,
      );
      await _persistHubSession(record);
      _updateState((s) => s.copyWith(
        authBusy: false,
        lastHubUrl: normalized,
        hubSession: record,
        clearMfa: true,
      ));
      await refreshHubNodes(autoConnectFirst: true);
    } on VerdorError catch (e) {
      _updateState((s) => s.copyWith(authBusy: false, authError: e.userMessage));
    } catch (e) {
      _updateState((s) => s.copyWith(authBusy: false, authError: '登录失败：$e'));
    } finally {
      await client?.close();
    }
  }

  /// 提交 6 位 TOTP 动态码完成账密登录二步验证。
  Future<void> submitHubMfaCode(String totpCode) async {
    final token = state.mfaChallengeToken;
    final hubUrl = state.mfaPendingHubUrl;
    if (token == null || hubUrl == null) {
      return;
    }
    _updateState((s) => s.copyWith(authBusy: true, clearAuthError: true));
    HubRelayClient? client;
    try {
      client = _openHubClient(hubUrl);
      final tokens = await client.verifyTotp(
        mfaToken: token,
        code: totpCode.trim(),
      );
      final record = HubSessionRecord(
        hubUrl: hubUrl,
        username: tokens.user.username.isNotEmpty
            ? tokens.user.username
            : (state.mfaPendingUsername ?? ''),
        accessToken: tokens.accessToken,
        accessExpiresMs: tokens.accessExpiresMs.toInt(),
        refreshToken: tokens.refreshToken,
        refreshExpiresMs: tokens.refreshExpiresMs.toInt(),
        userId: tokens.user.userId,
        role: tokens.user.role,
        authKind: HubAuthKind.password,
      );
      await _persistHubSession(record);
      _updateState((s) => s.copyWith(
        authBusy: false,
        hubSession: record,
        clearMfa: true,
      ));
      await refreshHubNodes(autoConnectFirst: true);
    } on VerdorError catch (e) {
      _updateState((s) => s.copyWith(authBusy: false, authError: e.userMessage));
    } catch (e) {
      _updateState((s) => s.copyWith(authBusy: false, authError: '动态码校验失败：$e'));
    } finally {
      await client?.close();
    }
  }

  /// 退出 `VerdorHub` 登录并清理本地授权凭证与当前中继连接。
  Future<void> logoutHub() async {
    final current = state.hubSession;
    if (current != null) {
      await _services.oauthService.revokeSessionBestEffort(current);
    }
    await _services.storage.delete(_keyHubSession);
    _hubDevices = <EndpointProfile>[];

    final currentDev = state.activeDevice;
    if (currentDev == null ||
        currentDev.routeMode == ConnectionRouteMode.hubZkRelay) {
      await _teardownActiveConnection();
      _updateState((s) => s.copyWith(
        clearHubSession: true,
        clearMfa: true,
        devices: _mergeDevices(),
        activeDeviceId: _directDevices.isNotEmpty
            ? _directDevices.first.daemonId
            : '',
        connectionStatus: DeviceConnectionStatus.disconnected,
        sessions: const <SessionSummary>[],
        activeSessionId: '',
        timeline: const <TimelineItem>[],
        approvals: const <PendingApproval>[],
        changedFiles: const <DiffFileModel>[],
        liveCards: const <SduiCardModel>[],
        terminalLines: const <String>[],
      ));
      if (_directDevices.isNotEmpty) {
        await connectToDevice(_directDevices.first.daemonId);
      }
      return;
    }

    _updateState((s) => s.copyWith(
      clearHubSession: true,
      clearMfa: true,
      devices: _mergeDevices(),
    ));
  }

  /// 从已登录 `VerdorHub` 拉取账号名下全部真实注册电脑节点。
  Future<void> refreshHubNodes({bool autoConnectFirst = false}) async {
    var session = state.hubSession;
    if (session == null) {
      return;
    }

    _updateState((s) => s.copyWith(authBusy: true, clearAuthError: true));
    HubRelayClient? client;
    try {
      session = await _ensureValidHubSession(session);
      client = _openHubClient(session.hubUrl);
      final nodes = await client.listMyNodes(accessToken: session.accessToken);
      if (!ref.mounted) {
        return;
      }
      _hubDevices = nodes
          .map(
            (n) => EndpointProfile(
              daemonId: n.daemonId,
              displayName: n.hostname.isNotEmpty ? n.hostname : n.daemonId,
              routeMode: ConnectionRouteMode.hubZkRelay,
              endpoint: session!.hubUrl,
              pinnedFingerprintHex: n.pubkeyFingerprint,
              online: n.online,
              osArch: n.osArch,
            ),
          )
          .toList(growable: false);

      final merged = _mergeDevices();
      var targetId = state.activeDeviceId;
      if (targetId.isEmpty || !merged.any((d) => d.daemonId == targetId)) {
        final onlineFirst = merged.where((d) => d.online).toList();
        targetId = onlineFirst.isNotEmpty
            ? onlineFirst.first.daemonId
            : (merged.isNotEmpty ? merged.first.daemonId : '');
      }

      _updateState((s) => s.copyWith(
        authBusy: false,
        hubSession: session,
        devices: merged,
        activeDeviceId: targetId,
      ));

      if (autoConnectFirst &&
          targetId.isNotEmpty &&
          state.connectionStatus != DeviceConnectionStatus.connected) {
        final target = merged.firstWhere((d) => d.daemonId == targetId);
        if (target.online) {
          await connectToDevice(targetId);
        }
      }
    } on VerdorError catch (e) {
      if (e.kind == VerdorErrorKind.unauthorized) {
        await _services.storage.delete(_keyHubSession);
        _hubDevices = <EndpointProfile>[];
        _updateState((s) => s.copyWith(
          authBusy: false,
          clearHubSession: true,
          devices: _mergeDevices(),
          authError: e.userMessage,
        ));
      } else {
        _updateState((s) => s.copyWith(authBusy: false, authError: e.userMessage));
      }
    } catch (e) {
      _updateState((s) => s.copyWith(authBusy: false, authError: '同步设备目录失败：$e'));
    } finally {
      await client?.close();
    }
  }

  // ==========================================================================
  // 设备配对、真实隧道/直连握手与 TOFU 指纹变更人工确认
  // ==========================================================================

  /// 切换当前活跃电脑并立即发起真实连接。
  Future<void> selectDevice(String daemonId) async {
    if (daemonId.isEmpty) {
      return;
    }
    if (daemonId == state.activeDeviceId &&
        state.connectionStatus == DeviceConnectionStatus.connected) {
      return;
    }
    await connectToDevice(daemonId);
  }

  /// 新增一台直连 TLS 电脑并立即尝试握手连接。
  Future<void> addDevice(EndpointProfile profile) async {
    _directDevices = <EndpointProfile>[
      ..._directDevices.where((d) => d.daemonId != profile.daemonId),
      profile,
    ];
    await _persistDirectDevices();
    _updateState((s) => s.copyWith(
      devices: _mergeDevices(),
      activeDeviceId: profile.daemonId,
    ));
    await connectToDevice(profile.daemonId);
  }

  /// 移除本地保存的一台直连主机。
  Future<void> removeDirectDevice(String daemonId) async {
    _directDevices = _directDevices
        .where((d) => d.daemonId != daemonId)
        .toList(growable: false);
    await _persistDirectDevices();
    if (state.activeDeviceId == daemonId) {
      await _teardownActiveConnection();
    }
    final merged = _mergeDevices();
    _updateState((s) => s.copyWith(
      devices: merged,
      activeDeviceId: merged.isNotEmpty ? merged.first.daemonId : '',
      connectionStatus: state.activeDeviceId == daemonId
          ? DeviceConnectionStatus.disconnected
          : state.connectionStatus,
    ));
  }

  /// 拨通目标 [daemonId]（直连 TLS 或 Hub E2EE 隧道），握手并同步会话/通知流。
  Future<void> connectToDevice(String daemonId) async {
    final profile = _findDevice(daemonId);
    if (profile == null) {
      return;
    }

    await _teardownActiveConnection();
    _updateState((s) => s.copyWith(
      activeDeviceId: daemonId,
      connectionStatus: DeviceConnectionStatus.connecting,
      clearConnectionError: true,
      clearTofuChallenge: true,
      sessions: const <SessionSummary>[],
      activeSessionId: '',
      timeline: const <TimelineItem>[],
      changedFiles: const <DiffFileModel>[],
      liveCards: const <SduiCardModel>[],
      terminalLines: const <String>[],
    ));

    try {
      final conn = await _services.connectionManager.connect(
        profile: profile,
        hubSession: state.hubSession,
        onHubSessionRefreshed: (updated) async {
          await _persistHubSession(updated);
          _updateState((s) => s.copyWith(hubSession: updated));
        },
      );

      _activeConnection = conn;
      _nodeRepo = GrpcNodeRepository(conn.channel);
      _sessionRepo = GrpcSessionRepository(conn.channel);
      _noticeRepo = GrpcNoticeRepository(conn.channel);
      _workspaceRepo = GrpcWorkspaceRepository(conn.channel);

      // 更新该设备的实时测速延迟。
      _updateDeviceLatency(daemonId, conn.latencyMs);

      final projects = await _safeListProjects();
      final sessions = await _sessionRepo!.listSessions(deviceId: daemonId);
      if (!ref.mounted) {
        return;
      }
      final defaultRoot = sessions.isNotEmpty
          ? sessions.first.workspaceRoot
          : (projects.isNotEmpty ? _resolveProjectRoot(projects.first) : '');

      _updateState((s) => s.copyWith(
        connectionStatus: DeviceConnectionStatus.connected,
        devices: _mergeDevices(),
        projects: projects,
        sessions: sessions,
        activeWorkspaceRoot: defaultRoot,
        clearConnectionError: true,
      ));

      _startNoticeStream();

      if (sessions.isNotEmpty) {
        await selectSession(sessions.first.sessionId);
      }
    } on VerdorError catch (e) {
      if (e.kind == VerdorErrorKind.trustPinMismatch) {
        _updateState((s) => s.copyWith(
          connectionStatus: DeviceConnectionStatus.error,
          connectionError: e.userMessage,
          pendingTofuChallenge: TofuChallenge(
            daemonId: e.daemonId ?? profile.daemonId,
            deviceName: profile.displayName,
            expectedFingerprint: e.expectedFingerprint ?? profile.pinnedFingerprintHex,
            observedFingerprint: e.observedFingerprint ?? '未知新指纹',
          ),
        ));
        return;
      }
      if (e.kind == VerdorErrorKind.unauthorized &&
          profile.routeMode == ConnectionRouteMode.hubZkRelay) {
        _updateState((s) => s.copyWith(
          connectionStatus: DeviceConnectionStatus.error,
          connectionError: e.userMessage,
          authError: e.userMessage,
        ));
        return;
      }
      _updateState((s) => s.copyWith(
        connectionStatus: DeviceConnectionStatus.error,
        connectionError: e.userMessage,
      ));
    } catch (e) {
      _updateState((s) => s.copyWith(
        connectionStatus: DeviceConnectionStatus.error,
        connectionError: '连接电脑失败：$e',
      ));
    }
  }

  /// 人工核验安全指纹无误后重新信任指定设备的新指纹并立即重连。
  Future<void> confirmTofuNewFingerprint() async {
    final challenge = state.pendingTofuChallenge;
    if (challenge == null) {
      return;
    }

    final cleanHex = challenge.observedFingerprint.replaceAll(
      RegExp(r'[^0-9a-fA-F]'),
      '',
    );
    // 兼容十六进制指纹写入 TOFU 存储或直连档案。
    if (cleanHex.length == 64) {
      final bytes = <int>[];
      for (var i = 0; i < 64; i += 2) {
        bytes.add(int.parse(cleanHex.substring(i, i + 2), radix: 16));
      }
      await _services.trustStore.rePinAfterUserConfirm(
        daemonId: challenge.daemonId,
        confirmedSha256: bytes,
      );
    }
    _directDevices = _directDevices
        .map(
          (d) => d.daemonId == challenge.daemonId
              ? EndpointProfile(
                  daemonId: d.daemonId,
                  displayName: d.displayName,
                  routeMode: d.routeMode,
                  endpoint: d.endpoint,
                  pinnedFingerprintHex: challenge.observedFingerprint,
                  projectCount: d.projectCount,
                )
              : d,
        )
        .toList(growable: false);
    await _persistDirectDevices();

    final targetId = state.activeDeviceId;
    _updateState((s) => s.copyWith(
      clearTofuChallenge: true,
      devices: _mergeDevices(),
    ));
    if (targetId.isNotEmpty) {
      await connectToDevice(targetId);
    }
  }

  /// 拒绝信任已变更指纹，保持阻断拦截并关闭提示框。
  void abortTofuChallenge() {
    _updateState((s) => s.copyWith(clearTofuChallenge: true));
  }

  // ==========================================================================
  // 真实会话、流式事件、跨端审批与工作区/终端控制
  // ==========================================================================

  /// 切换活跃会话：拉取全量快照并开启 `WatchSession` 增量订阅。
  Future<void> selectSession(String sessionId) async {
    final repo = _sessionRepo;
    if (repo == null || sessionId.isEmpty) {
      return;
    }

    await _sessionWatchSub?.cancel();
    _sessionWatchSub = null;
    _lastSessionSeq = 0;

    _updateState((s) => s.copyWith(
      activeSessionId: sessionId,
      clearPreviewFile: true,
      clearConnectionError: true,
    ));

    try {
      final deviceName = state.activeDevice?.displayName ?? '我的电脑';
      final snapshot = await repo.getSessionSnapshot(
        sessionId: sessionId,
        deviceName: deviceName,
      );
      _lastSessionSeq = snapshot.latestSeq;

      final mergedApprovals = _mergeSessionApprovals(
        sessionId: sessionId,
        incoming: snapshot.approvals,
      );
      final root = snapshot.workspaceRoot.isNotEmpty
          ? snapshot.workspaceRoot
          : state.activeWorkspaceRoot;

      _updateState((s) => s.copyWith(
        activeSessionId: sessionId,
        activeWorkspaceRoot: root,
        timeline: snapshot.timeline,
        approvals: mergedApprovals,
        activeTurnRunning:
            state.activeSession?.isRunning ?? false,
      ));

      _startSessionWatch(sessionId: sessionId, afterSeq: _lastSessionSeq);
    } on VerdorError catch (e) {
      _updateState((s) => s.copyWith(connectionError: e.userMessage));
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '读取对话记录失败：$e'));
    }
  }

  /// 在当前连接的电脑上新建真实会话并自动切换进入。
  Future<String?> createNewSession({
    String? workspaceRoot,
    String title = '',
  }) async {
    final repo = _sessionRepo;
    if (repo == null) {
      _updateState((s) => s.copyWith(connectionError: '请先连接一台在线电脑后再新建对话。'));
      return null;
    }
    var root = (workspaceRoot ?? state.activeWorkspaceRoot).trim();
    if (root.isEmpty && state.projects.isNotEmpty) {
      root = _resolveProjectRoot(state.projects.first);
    }
    if (root.isEmpty) {
      _updateState((s) => s.copyWith(connectionError: '远端电脑暂无可用工作区，请先在桌面端打开一个项目目录。'));
      return null;
    }

    try {
      final created = await repo.createSession(
        deviceId: state.activeDeviceId,
        workspaceRoot: root,
        title: title,
      );
      _updateState((s) => s.copyWith(
        sessions: <SessionSummary>[created, ...state.sessions],
        activeWorkspaceRoot: created.workspaceRoot,
      ));
      await selectSession(created.sessionId);
      return created.sessionId;
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '新建对话失败：$e'));
      return null;
    }
  }

  /// 发送用户消息到远端电脑真实执行。
  Future<void> sendUserMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return;
    }
    final repo = _sessionRepo;
    if (repo == null) {
      _updateState((s) => s.copyWith(connectionError: '尚未连接远端电脑，无法发送消息。'));
      return;
    }

    var targetSessionId = state.activeSessionId;
    if (targetSessionId.isEmpty || targetSessionId == 'new') {
      final createdId = await createNewSession();
      if (createdId == null) {
        return;
      }
      targetSessionId = createdId;
    }

    _updateState((s) => s.copyWith(isSendingPrompt: true, clearConnectionError: true));
    final cmdId = 'mob-${DateTime.now().microsecondsSinceEpoch}';
    try {
      await repo.submitPrompt(
        sessionId: targetSessionId,
        clientCmdId: cmdId,
        prompt: trimmed,
      );
      final optimisticSeq =
          TimelineReducer.latestSeq(state.timeline) + 1;
      _updateState((s) => s.copyWith(
        isSendingPrompt: false,
        activeTurnRunning: true,
        timeline: TimelineReducer.merge(state.timeline, <TimelineItem>[
          UserMessageItem(
            seq: optimisticSeq,
            id: cmdId,
            text: trimmed,
          ),
        ]),
      ));
    } catch (e) {
      _updateState((s) => s.copyWith(
        isSendingPrompt: false,
        connectionError: '发送指令失败：$e',
      ));
    }
  }

  /// 对指定待决审批项执行真实生物识别（按需）+ `ResolveApprovalCommand` 裁决。
  Future<void> decideApproval(
    String approvalId, {
    required bool allow,
    bool allowAlways = false,
  }) async {
    final repo = _sessionRepo;
    PendingApproval? target;
    for (final a in state.approvals) {
      if (a.approvalId == approvalId) {
        target = a;
        break;
      }
    }
    if (target == null) {
      return;
    }

    if (allow &&
        (target.requiresBiometric || state.biometricRequiredForHighRisk)) {
      final canBio = await _services.biometric.canAuthenticate();
      if (canBio) {
        final passed = await _services.biometric.authenticate(
          reason: '确认允许在「${target.deviceName}」执行：${target.title}',
        );
        if (!passed) {
          _updateState((s) => s.copyWith(connectionError: '未通过身份验证，已保持待确认状态。'));
          return;
        }
      }
    }

    final previous = state.approvals;
    _updateState((s) => s.copyWith(
      approvals: ApprovalCoordinator.applyLocalDecision(
        state.approvals,
        approvalId: approvalId,
        allow: allow,
      ),
    ));

    if (repo == null) {
      return;
    }
    try {
      await repo.resolveApproval(
        sessionId: target.sessionId,
        clientCmdId: 'appr-${DateTime.now().microsecondsSinceEpoch}',
        approvalId: approvalId,
        allow: allow,
        allowAlways: allowAlways,
      );
    } catch (e) {
      _updateState((s) => s.copyWith(
        approvals: previous,
        connectionError: '提交审批裁决失败：$e',
      ));
    }
  }

  /// 刷新真实工作区状态（Git Diff、当前目录文件列表、后台任务与交互终端流）。
  Future<void> loadWorkspaceInspector() async {
    final ws = _workspaceRepo;
    final root = state.activeWorkspaceRoot;
    if (ws == null || root.isEmpty) {
      return;
    }

    _updateState((s) => s.copyWith(inspectorLoading: true));
    try {
      final results = await Future.wait<dynamic>(<Future<dynamic>>[
        ws.getGitStatus(root).catchError((_) => wsv1.GetGitStatusResponse()),
        ws
            .listDirectory(
              workspaceRoot: root,
              relativeDir: state.currentRelativeDir,
            )
            .catchError((_) => const <wsv1.DirectoryEntry>[]),
        ws
            .listBackgroundTasks(
              sessionId: state.activeSessionId,
              workspaceRoot: root,
            )
            .catchError((_) => const <bgv1.BackgroundTaskSummary>[]),
      ]);

      final gitResp = results[0] as wsv1.GetGitStatusResponse;
      final dirEntries = results[1] as List<wsv1.DirectoryEntry>;
      final bgTasks = results[2] as List<bgv1.BackgroundTaskSummary>;

      final diffs = <DiffFileModel>[];
      for (final change in gitResp.changes.take(12)) {
        if (change.isBinary) {
          diffs.add(
            DiffFileModel(
              fileName: change.path.split('/').last,
              relativePath: change.path,
              additions: change.additions,
              deletions: change.deletions,
              lines: const <DiffLineModel>[],
            ),
          );
          continue;
        }
        try {
          diffs.add(
            await ws.getFileDiff(
              workspaceRoot: root,
              relativePath: change.path,
            ),
          );
        } catch (_) {}
      }

      final liveCards = bgTasks
          .map(
            (t) => SduiCardModel(
              id: t.taskId,
              title: t.title.isNotEmpty ? t.title : t.command,
              progressPercent:
                  t.status == commonv1.TaskStatus.TASK_STATUS_RUNNING
                  ? 65
                  : 100,
              metrics: <SduiMetric>[
                SduiMetric(
                  label: '状态',
                  value: t.status == commonv1.TaskStatus.TASK_STATUS_RUNNING
                      ? '运行中'
                      : '已结束 (${t.exitCode})',
                ),
                SduiMetric(label: '类型', value: t.kind),
              ],
              logLines: <String>[if (t.command.isNotEmpty) '\$ ${t.command}'],
            ),
          )
          .toList(growable: false);

      _updateState((s) => s.copyWith(
        inspectorLoading: false,
        changedFiles: diffs,
        directoryEntries: dirEntries,
        liveCards: liveCards,
      ));

      if (bgTasks.isNotEmpty &&
          state.activeTerminalTaskId != bgTasks.first.taskId) {
        _attachTerminalTask(bgTasks.first.taskId);
      }
    } catch (e) {
      _updateState((s) => s.copyWith(
        inspectorLoading: false,
        connectionError: '读取工作区信息失败：$e',
      ));
    }
  }

  /// 进入远端工作区子目录或返回上级目录。
  Future<void> browseDirectory(String relativeDir) async {
    final ws = _workspaceRepo;
    final root = state.activeWorkspaceRoot;
    if (ws == null || root.isEmpty) {
      return;
    }
    _updateState((s) => s.copyWith(
      inspectorLoading: true,
      currentRelativeDir: relativeDir,
      clearPreviewFile: true,
    ));
    try {
      final entries = await ws.listDirectory(
        workspaceRoot: root,
        relativeDir: relativeDir,
      );
      _updateState((s) => s.copyWith(
        inspectorLoading: false,
        directoryEntries: entries,
      ));
    } catch (e) {
      _updateState((s) => s.copyWith(
        inspectorLoading: false,
        connectionError: '读取目录失败：$e',
      ));
    }
  }

  /// 读取并预览远端工作区文件正文。
  Future<void> readWorkspaceFile(String relativePath) async {
    final ws = _workspaceRepo;
    final root = state.activeWorkspaceRoot;
    if (ws == null || root.isEmpty) {
      return;
    }
    _updateState((s) => s.copyWith(inspectorLoading: true));
    try {
      final resp = await ws.readWorkspaceFile(
        workspaceRoot: root,
        relativePath: relativePath,
      );
      _updateState((s) => s.copyWith(
        inspectorLoading: false,
        previewFilePath: relativePath,
        previewFileContent: resp.isBinary
            ? '（二进制文件，共 ${resp.totalBytes} 字节）'
            : resp.textContent,
      ));
    } catch (e) {
      _updateState((s) => s.copyWith(
        inspectorLoading: false,
        connectionError: '读取文件失败：$e',
      ));
    }
  }

  /// 关闭当前正在预览的文件。
  void closePreviewFile() {
    _updateState((s) => s.copyWith(clearPreviewFile: true));
  }

  /// 在远端电脑新建交互式用户终端并订阅实时输出。
  Future<void> createAndAttachTerminal() async {
    final ws = _workspaceRepo;
    final root = state.activeWorkspaceRoot;
    if (ws == null || root.isEmpty) {
      return;
    }
    try {
      final task = await ws.createUserTerminal(workspaceRoot: root);
      _updateState((s) => s.copyWith(
        terminalLines: <String>['[已开启远端终端 ${task.title}]'],
      ));
      _attachTerminalTask(task.taskId);
      await loadWorkspaceInspector();
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '打开远端终端失败：$e'));
    }
  }

  /// 向当前挂载的远端交互终端发送命令行指令。
  Future<void> sendTerminalCommand(String command) async {
    final ws = _workspaceRepo;
    final taskId = state.activeTerminalTaskId;
    if (ws == null || taskId == null || command.trim().isEmpty) {
      return;
    }
    try {
      await ws.writePtyInput(taskId: taskId, input: '$command\n');
    } catch (e) {
      _updateState((s) => s.copyWith(connectionError: '发送终端命令失败：$e'));
    }
  }

  /// 执行真实三模态会话/工作区回退。
  Future<void> rollbackSession(RollbackMode mode, {int steps = 1}) async {
    final repo = _sessionRepo;
    final sessionId = state.activeSessionId;
    if (repo == null || sessionId.isEmpty) {
      return;
    }
    _updateState((s) => s.copyWith(isSendingPrompt: true));
    try {
      await repo.rollback(sessionId: sessionId, mode: mode, steps: steps);
      _updateState((s) => s.copyWith(isSendingPrompt: false));
      await selectSession(sessionId);
    } catch (e) {
      _updateState((s) => s.copyWith(
        isSendingPrompt: false,
        connectionError: '执行回退失败：$e',
      ));
    }
  }

  /// 切回前台时调用 [SessionRecoveryCoordinator] 决定增量补流或重建连接。
  Future<void> handleAppResumed() async {
    final sessionId = state.activeSessionId;
    final deviceId = state.activeDeviceId;
    if (deviceId.isEmpty) {
      return;
    }
    final transportAlive =
        _activeConnection != null &&
        state.connectionStatus == DeviceConnectionStatus.connected;
    final plan = SessionRecoveryCoordinator.plan(
      localLatestSeq: TimelineReducer.latestSeq(state.timeline),
      transportAlive: transportAlive,
      streamGapReported: false,
    );

    if (plan.mustReconnectTransport) {
      await connectToDevice(deviceId);
      _updateState((s) => s.copyWith(lastRecoveryBanner: '已重新连接电脑并同步进度'));
      return;
    }

    if (sessionId.isNotEmpty && _sessionRepo != null) {
      _updateState((s) => s.copyWith(
        lastRecoveryBanner: plan.kind == RecoveryActionKind.resumeFromSeq
            ? '已自动续传至最新对话进度'
            : '已重新同步完整对话记录',
      ));
      if (plan.kind == RecoveryActionKind.fetchFullSnapshot) {
        await selectSession(sessionId);
      } else {
        _startSessionWatch(sessionId: sessionId, afterSeq: plan.afterSeq);
      }
    }
  }

  /// 关闭切回前台续传提示条。
  void dismissRecoveryBanner() {
    _updateState((s) => s.copyWith(clearRecoveryBanner: true));
  }

  /// 切换高危操作生物识别确认开关。
  Future<void> setBiometricRequired(bool value) async {
    _updateState((s) => s.copyWith(biometricRequiredForHighRisk: value));
    await _persistPrefs();
  }

  /// 切换外观是否跟随系统深浅色。
  Future<void> setFollowSystemTheme(bool value) async {
    _updateState((s) => s.copyWith(followSystemTheme: value));
    await _persistPrefs();
  }

  // ==========================================================================
  // 私有内部流订阅、持久化与生命周期回收
  // ==========================================================================

  Future<void> _handleIncomingDeepLink(String rawUri) async {
    final uri = Uri.tryParse(rawUri.trim());
    if (uri == null || uri.scheme.toLowerCase() != 'verdor') {
      return;
    }
    if (uri.host.toLowerCase() == 'oauth' && uri.path == '/callback') {
      await completeHubOAuthWithInput(rawUri);
    }
  }

  void _startNoticeStream() {
    final noticeRepo = _noticeRepo;
    if (noticeRepo == null) {
      return;
    }
    unawaited(_noticeSub?.cancel());
    _noticeSub = noticeRepo.watchNotices().listen(
      (frame) {
        switch (frame.whichPayload()) {
          case noticev1.NoticeFrame_Payload.approvalPending:
            final p = frame.approvalPending;
            final exists = state.approvals.any(
              (a) => a.approvalId == p.approvalId,
            );
            if (!exists) {
              final next = PendingApproval(
                approvalId: p.approvalId,
                sessionId: p.sessionId,
                deviceName: state.activeDevice?.displayName ?? '我的电脑',
                projectName: p.subagentTitle.isNotEmpty
                    ? p.subagentTitle
                    : p.toolName,
                title: p.summary.isNotEmpty ? p.summary : '确认执行 ${p.toolName}',
                commandPreview: p.toolName,
              );
              _updateState((s) => s.copyWith(
                approvals: <PendingApproval>[next, ...state.approvals],
              ));
            }
          case noticev1.NoticeFrame_Payload.approvalResolved:
            final r = frame.approvalResolved;
            _updateState((s) => s.copyWith(
              approvals: ApprovalCoordinator.applyRemoteResolution(
                state.approvals,
                approvalId: r.approvalId,
                resolvedByDevice: r.resolvedByClientId.isNotEmpty
                    ? r.resolvedByClientId
                    : '其他已登录终端',
              ),
            ));
          case noticev1.NoticeFrame_Payload.sessionChanged:
            unawaited(_refreshSessionsSilently());
          case noticev1.NoticeFrame_Payload.workspaceFsChanged:
          case noticev1.NoticeFrame_Payload.backgroundTask:
          case noticev1.NoticeFrame_Payload.heartbeat:
          case noticev1.NoticeFrame_Payload.daemonStatus:
          case noticev1.NoticeFrame_Payload.pluginStateChanged:
          case noticev1.NoticeFrame_Payload.pluginUiEffect:
          case noticev1.NoticeFrame_Payload.pluginViewPatched:
          case noticev1.NoticeFrame_Payload.repoDescription:
          case noticev1.NoticeFrame_Payload.repoRenameProposal:
          case noticev1.NoticeFrame_Payload.projectTopologyChanged:
          case noticev1.NoticeFrame_Payload.subSessionChanged:
          case noticev1.NoticeFrame_Payload.daemonUpdate:
          case noticev1.NoticeFrame_Payload.quotaThreshold:
          case noticev1.NoticeFrame_Payload.noticeGap:
          case noticev1.NoticeFrame_Payload.configChanged:
          case noticev1.NoticeFrame_Payload.harnessCatalogChanged:
          case noticev1.NoticeFrame_Payload.repoLibraryChanged:
          case noticev1.NoticeFrame_Payload.browserControlState:
          case noticev1.NoticeFrame_Payload.pluginActionApproval:
          case noticev1.NoticeFrame_Payload.computerControlState:
          case noticev1.NoticeFrame_Payload.sessionRightSideChanged:
          case noticev1.NoticeFrame_Payload.automationChanged:
          case noticev1.NoticeFrame_Payload.artifactChanged:
          case noticev1.NoticeFrame_Payload.notSet:
            break;
        }
      },
      onError: (_) {},
    );
  }

  void _startSessionWatch({required String sessionId, required int afterSeq}) {
    final repo = _sessionRepo;
    if (repo == null) {
      return;
    }
    unawaited(_sessionWatchSub?.cancel());
    _sessionWatchSub = repo
        .watchSession(sessionId: sessionId, afterSeq: afterSeq)
        .listen(
          (frame) => _applySessionFrame(sessionId, frame),
          onError: (Object err) {
            if (_disposed || !ref.mounted) {
              return;
            }
            if (err is VerdorError && err.kind == VerdorErrorKind.streamGap) {
              unawaited(selectSession(sessionId));
            }
          },
          cancelOnError: true,
        );
  }

  void _applySessionFrame(
    String sessionId,
    sessionv1.SessionServerFrame frame,
  ) {
    if (frame.sessionId.isNotEmpty && frame.sessionId != state.activeSessionId) {
      return;
    }
    final seq = frame.seq.toInt();
    if (seq > _lastSessionSeq) {
      _lastSessionSeq = seq;
    }

    switch (frame.whichEvent()) {
      case sessionv1.SessionServerFrame_Event.userTurnCommitted:
        final u = frame.userTurnCommitted;
        final existingIdx = state.timeline.indexWhere(
          (item) => item is UserMessageItem && item.id == u.clientCmdId,
        );
        final item = UserMessageItem(
          seq: seq,
          id: u.clientCmdId.isNotEmpty ? u.clientCmdId : u.messageId,
          text: u.prompt,
        );
        final updated = existingIdx >= 0
            ? state.timeline
                  .where((e) => e.id != u.clientCmdId)
                  .toList(growable: false)
            : state.timeline;
        _updateState((s) => s.copyWith(
          activeTurnRunning: true,
          timeline: TimelineReducer.merge(updated, <TimelineItem>[item]),
        ));

      case sessionv1.SessionServerFrame_Event.textDelta:
        final td = frame.textDelta;
        final itemId = td.itemId.isNotEmpty
            ? td.itemId
            : 'assistant-${frame.turnId}';
        _updateState((s) => s.copyWith(
          activeTurnRunning: true,
          timeline: TimelineReducer.appendAssistantDelta(
            state.timeline,
            seq: seq,
            itemId: itemId,
            delta: td.delta,
          ),
        ));

      case sessionv1.SessionServerFrame_Event.toolCallStarted:
        final tc = frame.toolCallStarted;
        final groupId = frame.turnId.isNotEmpty
            ? 'trace-${frame.turnId}'
            : 'trace-${tc.toolCallId}';
        _updateState((s) => s.copyWith(
          timeline: TimelineReducer.upsertProcessStep(
            state.timeline,
            seq: seq,
            groupId: groupId,
            stepDescription: '执行 ${tc.toolName}',
          ),
        ));

      case sessionv1.SessionServerFrame_Event.toolCallCompleted:
        final tc = frame.toolCallCompleted;
        final groupId = frame.turnId.isNotEmpty
            ? 'trace-${frame.turnId}'
            : 'trace-${tc.toolCallId}';
        _updateState((s) => s.copyWith(
          timeline: TimelineReducer.upsertProcessStep(
            state.timeline,
            seq: seq,
            groupId: groupId,
            stepDescription: '${tc.isError ? '失败' : '完成'} ${tc.toolName}',
          ),
        ));

      case sessionv1.SessionServerFrame_Event.approvalRequested:
        final mapped = GrpcSessionRepository.mapPendingApproval(
          frame.approvalRequested.approval,
          deviceName: state.activeDevice?.displayName ?? '我的电脑',
          projectName: state.activeSession?.projectName ?? '当前项目',
        );
        final exists = state.approvals.any(
          (a) => a.approvalId == mapped.approvalId,
        );
        if (!exists) {
          _updateState((s) => s.copyWith(
            approvals: <PendingApproval>[mapped, ...state.approvals],
          ));
        }

      case sessionv1.SessionServerFrame_Event.approvalResolved:
        final r = frame.approvalResolved;
        _updateState((s) => s.copyWith(
          approvals: ApprovalCoordinator.applyRemoteResolution(
            state.approvals,
            approvalId: r.approvalId,
            resolvedByDevice: r.resolvedByClientId.isNotEmpty
                ? r.resolvedByClientId
                : '其他已登录终端',
          ),
        ));

      case sessionv1.SessionServerFrame_Event.turnSettled:
      case sessionv1.SessionServerFrame_Event.turnAborted:
        _updateState((s) => s.copyWith(activeTurnRunning: false));
        unawaited(_refreshSessionsSilently());

      case sessionv1.SessionServerFrame_Event.sessionRolledBack:
        unawaited(selectSession(sessionId));

      case sessionv1.SessionServerFrame_Event.watchAttached:
        final att = frame.watchAttached;
        final incoming = att.pendingApprovals
            .map(
              (a) => GrpcSessionRepository.mapPendingApproval(
                a,
                deviceName: state.activeDevice?.displayName ?? '我的电脑',
                projectName: state.activeSession?.projectName ?? '当前项目',
              ),
            )
            .toList(growable: false);
        _updateState((s) => s.copyWith(
          approvals: _mergeSessionApprovals(
            sessionId: sessionId,
            incoming: incoming,
          ),
          activeTurnRunning:
              att.turnStatus == commonv1.TurnStatus.TURN_STATUS_RUNNING,
        ));

      case sessionv1.SessionServerFrame_Event.heartbeat:
      case sessionv1.SessionServerFrame_Event.streamGap:
      case sessionv1.SessionServerFrame_Event.steerCommitted:
      case sessionv1.SessionServerFrame_Event.followUpCommitted:
      case sessionv1.SessionServerFrame_Event.thinkingDelta:
      case sessionv1.SessionServerFrame_Event.toolCallDelta:
      case sessionv1.SessionServerFrame_Event.usageUpdated:
      case sessionv1.SessionServerFrame_Event.slashCommandOutput:
      case sessionv1.SessionServerFrame_Event.systemNotice:
      case sessionv1.SessionServerFrame_Event.configOptionsUpdated:
      case sessionv1.SessionServerFrame_Event.queueUpdated:
      case sessionv1.SessionServerFrame_Event.subagentUpdated:
      case sessionv1.SessionServerFrame_Event.subagentMessage:
      case sessionv1.SessionServerFrame_Event.compactionUpdated:
      case sessionv1.SessionServerFrame_Event.availableCommandsUpdated:
      case sessionv1.SessionServerFrame_Event.sessionRedone:
      case sessionv1.SessionServerFrame_Event.controlChanged:
      case sessionv1.SessionServerFrame_Event.continuationUpdated:
      case sessionv1.SessionServerFrame_Event.continuationCommitted:
      case sessionv1.SessionServerFrame_Event.approvalExecutionChanged:
      case sessionv1.SessionServerFrame_Event.runtimeStateChanged:
      case sessionv1.SessionServerFrame_Event.backgroundTaskUpdated:
      case sessionv1.SessionServerFrame_Event.notSet:
        break;
    }
  }

  void _attachTerminalTask(String taskId) {
    final ws = _workspaceRepo;
    if (ws == null) {
      return;
    }
    unawaited(_terminalSub?.cancel());
    _updateState((s) => s.copyWith(activeTerminalTaskId: taskId));
    _terminalSub = ws.watchBackgroundOutput(taskId).listen((chunk) {
      final newLines = const LineSplitter().convert(chunk);
      if (newLines.isEmpty) {
        return;
      }
      final combined = <String>[...state.terminalLines, ...newLines];
      final trimmed = combined.length > 400
          ? combined.sublist(combined.length - 400)
          : combined;
      _updateState((s) => s.copyWith(terminalLines: trimmed));
    }, onError: (_) {});
  }

  Future<void> _refreshSessionsSilently() async {
    final repo = _sessionRepo;
    if (repo == null || state.activeDeviceId.isEmpty) {
      return;
    }
    try {
      final list = await repo.listSessions(deviceId: state.activeDeviceId);
      _updateState((s) => s.copyWith(sessions: list));
    } catch (_) {}
  }

  Future<List<projv1.ProjectSummary>> _safeListProjects() async {
    final repo = _nodeRepo;
    if (repo == null) {
      return const <projv1.ProjectSummary>[];
    }
    try {
      return await repo.listProjects();
    } catch (_) {
      return const <projv1.ProjectSummary>[];
    }
  }

  Future<HubSessionRecord> _ensureValidHubSession(
    HubSessionRecord session,
  ) async {
    if (!session.isAccessExpiringSoon) {
      return session;
    }
    if (session.authKind == HubAuthKind.oauth) {
      final updated = await _services.oauthService.refreshOAuthSession(session);
      await _persistHubSession(updated);
      return updated;
    }
    final client = _openHubClient(session.hubUrl);
    try {
      final tokens = await client.refreshToken(
        refreshToken: session.refreshToken,
      );
      final updated = HubSessionRecord(
        hubUrl: session.hubUrl,
        username: tokens.user.username.isNotEmpty
            ? tokens.user.username
            : session.username,
        accessToken: tokens.accessToken,
        accessExpiresMs: tokens.accessExpiresMs.toInt(),
        refreshToken: tokens.refreshToken,
        refreshExpiresMs: tokens.refreshExpiresMs.toInt(),
        userId: tokens.user.userId,
        role: tokens.user.role,
        authKind: HubAuthKind.password,
      );
      await _persistHubSession(updated);
      return updated;
    } finally {
      await client.close();
    }
  }

  HubRelayClient _openHubClient(String hubUrl) {
    final factory = _services.hubClientFactory;
    if (factory != null) {
      return factory(hubUrl);
    }
    return HubRelayClient.connect(hubUrl);
  }

  List<EndpointProfile> _mergeDevices() {
    final byId = <String, EndpointProfile>{};
    for (final d in _hubDevices) {
      byId[d.daemonId] = d;
    }
    for (final d in _directDevices) {
      byId[d.daemonId] = d;
    }
    return byId.values.toList(growable: false);
  }

  EndpointProfile? _findDevice(String daemonId) {
    for (final d in state.devices) {
      if (d.daemonId == daemonId) {
        return d;
      }
    }
    return null;
  }

  void _updateDeviceLatency(String daemonId, int latencyMs) {
    _hubDevices = _hubDevices
        .map(
          (d) => d.daemonId == daemonId
              ? EndpointProfile(
                  daemonId: d.daemonId,
                  displayName: d.displayName,
                  routeMode: d.routeMode,
                  endpoint: d.endpoint,
                  pinnedFingerprintHex: d.pinnedFingerprintHex,
                  latencyMs: latencyMs,
                  projectCount: d.projectCount,
                  online: true,
                  osArch: d.osArch,
                )
              : d,
        )
        .toList(growable: false);
    _directDevices = _directDevices
        .map(
          (d) => d.daemonId == daemonId
              ? EndpointProfile(
                  daemonId: d.daemonId,
                  displayName: d.displayName,
                  routeMode: d.routeMode,
                  endpoint: d.endpoint,
                  pinnedFingerprintHex: d.pinnedFingerprintHex,
                  latencyMs: latencyMs,
                  projectCount: d.projectCount,
                  online: true,
                  osArch: d.osArch,
                )
              : d,
        )
        .toList(growable: false);
  }

  List<PendingApproval> _mergeSessionApprovals({
    required String sessionId,
    required List<PendingApproval> incoming,
  }) {
    final otherSessions = state.approvals
        .where((a) => a.sessionId != sessionId)
        .toList(growable: false);
    return <PendingApproval>[...incoming, ...otherSessions];
  }

  String _resolveProjectRoot(projv1.ProjectSummary project) {
    for (final m in project.mounts) {
      if (m.activeTargetPath.isNotEmpty) {
        return m.activeTargetPath;
      }
      if (m.originRootPath.isNotEmpty) {
        return m.originRootPath;
      }
    }
    return project.projectionDir;
  }

  Future<void> _persistHubSession(HubSessionRecord session) {
    return _services.storage.write(
      _keyHubSession,
      jsonEncode(session.toJson()),
    );
  }

  Future<void> _persistDirectDevices() {
    return _services.storage.write(
      _keyDirectDevices,
      jsonEncode(
        _directDevices.map((d) => d.toJson()).toList(growable: false),
      ),
    );
  }

  Future<void> _persistPrefs() {
    return _services.storage.write(
      _keyPrefs,
      jsonEncode(<String, dynamic>{
        'biometricRequiredForHighRisk': state.biometricRequiredForHighRisk,
        'followSystemTheme': state.followSystemTheme,
      }),
    );
  }

  Future<void> _teardownActiveConnection() async {
    await _noticeSub?.cancel();
    _noticeSub = null;
    await _sessionWatchSub?.cancel();
    _sessionWatchSub = null;
    await _terminalSub?.cancel();
    _terminalSub = null;
    _nodeRepo = null;
    _sessionRepo = null;
    _noticeRepo = null;
    _workspaceRepo = null;
    final conn = _activeConnection;
    _activeConnection = null;
    if (conn != null) {
      await conn.dispose();
    }
  }


  bool _disposed = false;

  void _updateState(MobileWorkspaceState Function(MobileWorkspaceState s) updater) {
    if (_disposed || !ref.mounted) {
      return;
    }
    state = updater(state);
  }

  void _disposeResources() {
    _disposed = true;
    unawaited(_deepLinkSub?.cancel());
    unawaited(_services.oauthService.stopLoopbackListener());
    unawaited(_teardownActiveConnection());
  }
}

/// 移动端运行时依赖 Provider（可在测试 `ProviderScope.overrides` 中精准替换）。
final Provider<MobileRuntimeServices> mobileRuntimeServicesProvider =
    Provider<MobileRuntimeServices>((ref) => MobileRuntimeServices.production());

/// 全局工作区状态 Provider。
final NotifierProvider<MobileWorkspaceNotifier, MobileWorkspaceState>
mobileWorkspaceProvider =
    NotifierProvider<MobileWorkspaceNotifier, MobileWorkspaceState>(
      MobileWorkspaceNotifier.new,
    );
