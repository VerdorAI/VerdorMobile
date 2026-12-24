import { FlutterEngine, MethodCall, MethodChannel, MethodResult } from '@ohos/flutter_ohos';
import { common, Want } from '@kit.AbilityKit';
import { preferences } from '@kit.ArkData';
import { util } from '@kit.ArkTS';
import { asset } from '@kit.AssetStoreKit';
import { cryptoFramework } from '@kit.CryptoArchitectureKit';
import { liveViewManager } from '@kit.LiveViewKit';
import { scanBarcode, scanCore } from '@kit.ScanKit';
import { userAuth } from '@kit.UserAuthenticationKit';

/**
 * 幽篁移动端 HarmonyOS NEXT 原生能力桥接：
 * - 安全存储：`@kit.AssetStoreKit` 托管 32 字节 AES-256-GCM 主密钥（严守 1,024B 上限），
 *   业务密文存 `@kit.ArkData` `preferences`，读取到旧版明文时执行一次性透明加密迁移；
 * - 生物识别：`@kit.UserAuthenticationKit` 人脸/指纹认证；
 * - 实况窗：`@kit.LiveViewKit` 脱敏进度实况（无权限或未开通权益时返回 `false` 降级应用内胶囊）；
 * - 扫码配对：`@kit.ScanKit` 系统默认扫码界面；
 * - 深度链接与外部浏览器：`verdor://` 全路由承接。
 *
 * 依据 `design/0018`、`design/0047` 与 `spec/0019`：旧 `VerdorHarmonyTabsView` 已彻底退役。
 */
export class VerdorNativePlugin {
  private static readonly STORE_NAME = 'verdor_mobile_secure_store';
  private static readonly MASTER_KEY_ALIAS = 'verdor_mobile_aes256_master_v1';
  private static readonly ENC_PREFIX = 'enc:v1:';
  private static readonly LIVE_VIEW_ID = 8001;

  private static systemChannel: MethodChannel | null = null;
  private static pendingInitialDeepLink: string | null = null;
  private static cachedMasterKey: Uint8Array | null = null;
  private static liveViewActive = false;
  private static liveViewSequence = 0;

  static register(context: common.UIAbilityContext, flutterEngine: FlutterEngine): void {
    const messenger = flutterEngine.dartExecutor.getBinaryMessenger();

    const storageChannel = new MethodChannel(messenger, 'dev.verdor.mobile/secure_storage');
    storageChannel.setMethodCallHandler({
      onMethodCall: async (call: MethodCall, result: MethodResult): Promise<void> => {
        const key = call.argument('key') as string;
        if (!key) {
          result.error('INVALID_ARG', 'Missing key', null);
          return;
        }
        try {
          const pref = await preferences.getPreferences(context, VerdorNativePlugin.STORE_NAME);
          if (call.method === 'read') {
            const raw = (await pref.get(key, '')) as string;
            if (raw.length === 0) {
              result.success(null);
              return;
            }
            if (raw.startsWith(VerdorNativePlugin.ENC_PREFIX)) {
              const plain = await VerdorNativePlugin.decryptPayload(raw);
              result.success(plain);
              return;
            }
            // 一次性透明迁移旧版明文记录为 AES-256-GCM 密文，避免老用户掉登录或丢失 TOFU 指纹。
            try {
              const migrated = await VerdorNativePlugin.encryptPayload(raw);
              await pref.put(key, migrated);
              await pref.flush();
            } catch (_) {
              // 若当前运行环境加密服务不可用，仍向调用方返回已读明文以保障可用性。
            }
            result.success(raw);
          } else if (call.method === 'write') {
            const value = (call.argument('value') as string) ?? '';
            const encoded = await VerdorNativePlugin.encryptPayload(value);
            await pref.put(key, encoded);
            await pref.flush();
            result.success(null);
          } else if (call.method === 'delete') {
            await pref.delete(key);
            await pref.flush();
            result.success(null);
          } else {
            result.notImplemented();
          }
        } catch (err) {
          result.error('OHOS_STORAGE_ERROR', String(err), null);
        }
      },
    });

    const biometricChannel = new MethodChannel(messenger, 'dev.verdor.mobile/biometric');
    biometricChannel.setMethodCallHandler({
      onMethodCall: (call: MethodCall, result: MethodResult): void => {
        if (call.method === 'canAuthenticate') {
          let available = false;
          try {
            userAuth.getAvailableStatus(
              userAuth.UserAuthType.FACE,
              userAuth.AuthTrustLevel.ATL2,
            );
            available = true;
          } catch (_) {
            try {
              userAuth.getAvailableStatus(
                userAuth.UserAuthType.FINGERPRINT,
                userAuth.AuthTrustLevel.ATL2,
              );
              available = true;
            } catch (_) {
              available = false;
            }
          }
          result.success(available);
        } else if (call.method === 'authenticate') {
          const reason = (call.argument('reason') as string) ?? '确认高风险操作';
          try {
            const challenge = cryptoFramework.createRandom().generateRandomSync(16).data;
            const authInstance = userAuth.getUserAuthInstance(
              {
                challenge: challenge,
                authType: [userAuth.UserAuthType.FACE, userAuth.UserAuthType.FINGERPRINT],
                authTrustLevel: userAuth.AuthTrustLevel.ATL2,
              },
              { title: reason },
            );
            authInstance.on('result', {
              onResult(authResult: userAuth.UserAuthResult): void {
                result.success(authResult.result === userAuth.UserAuthResultCode.SUCCESS);
              },
            });
            authInstance.start();
          } catch (_) {
            result.success(false);
          }
        } else {
          result.notImplemented();
        }
      },
    });

    const liveActivityChannel = new MethodChannel(messenger, 'dev.verdor.mobile/live_activity');
    liveActivityChannel.setMethodCallHandler({
      onMethodCall: async (call: MethodCall, result: MethodResult): Promise<void> => {
        if (call.method === 'startOrUpdate') {
          const title = (call.argument('title') as string) ?? '幽篁';
          const detail = (call.argument('detail') as string) ?? '任务进行中';
          const badge = (call.argument('badgeLabel') as string) ?? '运行中';
          const isWarning = (call.argument('isWarning') as boolean) ?? false;
          const ok = await VerdorNativePlugin.startOrUpdateLiveView(
            title,
            detail,
            badge,
            isWarning,
          );
          result.success(ok);
        } else if (call.method === 'end') {
          await VerdorNativePlugin.stopLiveViewIfActive();
          result.success(null);
        } else {
          result.notImplemented();
        }
      },
    });

    const qrScannerChannel = new MethodChannel(messenger, 'dev.verdor.mobile/qr_scanner');
    qrScannerChannel.setMethodCallHandler({
      onMethodCall: async (call: MethodCall, result: MethodResult): Promise<void> => {
        if (call.method !== 'scanPairingQr') {
          result.notImplemented();
          return;
        }
        try {
          const options: scanBarcode.ScanOptions = {
            scanTypes: [scanCore.ScanType.QR_CODE],
            enableMultiMode: false,
            enableAlbum: true,
          };
          const scanResult = await scanBarcode.startScanForResult(context, options);
          const text = scanResult?.originalValue ?? '';
          result.success(text.length > 0 ? text : null);
        } catch (_) {
          result.success(null);
        }
      },
    });

    const pushChannel = new MethodChannel(messenger, 'dev.verdor.mobile/push');
    pushChannel.setMethodCallHandler({
      onMethodCall: (call: MethodCall, result: MethodResult): void => {
        if (call.method === 'getToken') {
          result.success(null);
        } else {
          result.notImplemented();
        }
      },
    });

    const sysChannel = new MethodChannel(messenger, 'dev.verdor.mobile/system');
    VerdorNativePlugin.systemChannel = sysChannel;
    sysChannel.setMethodCallHandler({
      onMethodCall: async (call: MethodCall, result: MethodResult): Promise<void> => {
        if (call.method === 'openUrl') {
          const url = (call.argument('url') as string) ?? '';
          if (!url.startsWith('https://') && !url.startsWith('http://')) {
            result.success(false);
            return;
          }
          try {
            await context.startAbility({
              action: 'ohos.want.action.viewData',
              entities: ['entity.system.browsable'],
              uri: url,
            });
            result.success(true);
          } catch (_) {
            result.success(false);
          }
        } else if (call.method === 'getInitialDeepLink') {
          const value = VerdorNativePlugin.pendingInitialDeepLink;
          VerdorNativePlugin.pendingInitialDeepLink = null;
          result.success(value);
        } else {
          result.notImplemented();
        }
      },
    });
  }

  static handleIncomingWant(want: Want | undefined): void {
    const uri = want?.uri;
    if (!uri || !uri.startsWith('verdor://')) {
      return;
    }
    if (VerdorNativePlugin.systemChannel !== null) {
      VerdorNativePlugin.systemChannel.invokeMethod('onDeepLink', uri);
    } else {
      VerdorNativePlugin.pendingInitialDeepLink = uri;
    }
  }

  // ==========================================================================
  // 私有实现：AssetStore 主密钥 + AES-256-GCM 密文封包与 LiveViewKit 实况窗
  // ==========================================================================

  private static async getOrCreateMasterKey(): Promise<Uint8Array> {
    if (VerdorNativePlugin.cachedMasterKey !== null) {
      return VerdorNativePlugin.cachedMasterKey;
    }

    const encoder = util.TextEncoder.create('utf-8');
    const aliasBytes = encoder.encodeInto(VerdorNativePlugin.MASTER_KEY_ALIAS);

    try {
      const query: asset.AssetMap = new Map();
      query.set(asset.Tag.ALIAS, aliasBytes);
      query.set(asset.Tag.RETURN_TYPE, asset.ReturnType.ALL);
      const list = await asset.query(query);
      if (list.length > 0) {
        const secret = list[0].get(asset.Tag.SECRET) as Uint8Array | undefined;
        if (secret && secret.byteLength === 32) {
          VerdorNativePlugin.cachedMasterKey = secret;
          return secret;
        }
      }
    } catch (_) {
      // 尚未存在主密钥条目，继续创建。
    }

    const randomBlob = await cryptoFramework.createRandom().generateRandom(32);
    const keyBytes = randomBlob.data;
    try {
      const attrs: asset.AssetMap = new Map();
      attrs.set(asset.Tag.ALIAS, aliasBytes);
      attrs.set(asset.Tag.SECRET, keyBytes);
      attrs.set(asset.Tag.ACCESSIBILITY, asset.Accessibility.DEVICE_FIRST_UNLOCKED);
      attrs.set(asset.Tag.SYNC_TYPE, asset.SyncType.NEVER);
      attrs.set(asset.Tag.CONFLICT_RESOLUTION, asset.ConflictResolution.OVERWRITE);
      await asset.add(attrs);
    } catch (_) {
      // 模拟器或无 ASSET 服务的环境下仅内存缓存并降级。
    }
    VerdorNativePlugin.cachedMasterKey = keyBytes;
    return keyBytes;
  }

  private static async encryptPayload(plainText: string): Promise<string> {
    const keyBytes = await VerdorNativePlugin.getOrCreateMasterKey();
    const symKeyGen = cryptoFramework.createSymKeyGenerator('AES256');
    const symKey = await symKeyGen.convertKey({ data: keyBytes });
    const ivBlob = await cryptoFramework.createRandom().generateRandom(12);
    const gcmSpec: cryptoFramework.GcmParamsSpec = {
      iv: ivBlob,
      aad: { data: new Uint8Array(0) },
      authTag: { data: new Uint8Array(16) },
      algName: 'GcmParamsSpec',
    };
    const cipher = cryptoFramework.createCipher('AES256|GCM|PKCS7');
    await cipher.init(cryptoFramework.CryptoMode.ENCRYPT_MODE, symKey, gcmSpec);
    const encoder = util.TextEncoder.create('utf-8');
    const plainBytes = encoder.encodeInto(plainText);
    const outBlob = await cipher.doFinal({ data: plainBytes });
    const combined = new Uint8Array(ivBlob.data.byteLength + outBlob.data.byteLength);
    combined.set(ivBlob.data, 0);
    combined.set(outBlob.data, ivBlob.data.byteLength);
    const base64 = new util.Base64Helper().encodeToStringSync(combined);
    return `${VerdorNativePlugin.ENC_PREFIX}${base64}`;
  }

  private static async decryptPayload(encoded: string): Promise<string> {
    const b64 = encoded.substring(VerdorNativePlugin.ENC_PREFIX.length);
    const combined = new util.Base64Helper().decodeSync(b64);
    if (combined.byteLength <= 28) {
      return '';
    }
    const iv = combined.slice(0, 12);
    const authTag = combined.slice(combined.byteLength - 16);
    const cipherText = combined.slice(12, combined.byteLength - 16);

    const keyBytes = await VerdorNativePlugin.getOrCreateMasterKey();
    const symKeyGen = cryptoFramework.createSymKeyGenerator('AES256');
    const symKey = await symKeyGen.convertKey({ data: keyBytes });
    const gcmSpec: cryptoFramework.GcmParamsSpec = {
      iv: { data: iv },
      aad: { data: new Uint8Array(0) },
      authTag: { data: authTag },
      algName: 'GcmParamsSpec',
    };
    const cipher = cryptoFramework.createCipher('AES256|GCM|PKCS7');
    await cipher.init(cryptoFramework.CryptoMode.DECRYPT_MODE, symKey, gcmSpec);
    const plainBlob = await cipher.doFinal({ data: cipherText });
    const decoder = util.TextDecoder.create('utf-8');
    return decoder.decodeToString(plainBlob.data);
  }

  private static async startOrUpdateLiveView(
    title: string,
    detail: string,
    badge: string,
    isWarning: boolean,
  ): Promise<boolean> {
    try {
      const enabled = await liveViewManager.isLiveViewEnabled();
      if (!enabled) {
        return false;
      }
      VerdorNativePlugin.liveViewSequence += 1;
      const capsule: liveViewManager.TextCapsule = {
        type: liveViewManager.CapsuleType.CAPSULE_TYPE_TEXT,
        status: 1,
        title: badge,
        backgroundColor: isWarning ? '#FFA96E1A' : '#FF1E4D3B',
      };
      const liveView: liveViewManager.LiveView = {
        id: VerdorNativePlugin.LIVE_VIEW_ID,
        event: 'PROGRESS',
        sequence: VerdorNativePlugin.liveViewSequence,
        isMute: !isWarning,
        liveViewData: {
          primary: {
            title: title,
            content: [{ text: detail }],
            keepTime: 0,
          },
          capsule: capsule,
        },
      };
      if (VerdorNativePlugin.liveViewActive) {
        await liveViewManager.updateLiveView(liveView);
      } else {
        await liveViewManager.startLiveView(liveView);
        VerdorNativePlugin.liveViewActive = true;
      }
      return true;
    } catch (_) {
      VerdorNativePlugin.liveViewActive = false;
      return false;
    }
  }

  private static async stopLiveViewIfActive(): Promise<void> {
    if (!VerdorNativePlugin.liveViewActive) {
      return;
    }
    try {
      VerdorNativePlugin.liveViewSequence += 1;
      const liveView: liveViewManager.LiveView = {
        id: VerdorNativePlugin.LIVE_VIEW_ID,
        event: 'PROGRESS',
        sequence: VerdorNativePlugin.liveViewSequence,
        liveViewData: {
          primary: {
            title: '幽篁',
            content: [{ text: '任务已结束' }],
            keepTime: 0,
          },
        },
      };
      await liveViewManager.stopLiveView(liveView);
    } catch (_) {
      // 忽略停止异常
    } finally {
      VerdorNativePlugin.liveViewActive = false;
    }
  }
}
