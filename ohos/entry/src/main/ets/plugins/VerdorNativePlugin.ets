import { FlutterEngine, MethodCall, MethodChannel, MethodResult } from '@ohos/flutter_ohos';
import { common, Want } from '@kit.AbilityKit';
import { preferences } from '@kit.ArkData';
import { userAuth } from '@kit.UserAuthenticationKit';
import { HarmonyTabsPlatformViewFactory } from './VerdorHarmonyTabsView';

/**
 * 幽篁移动端 HarmonyOS NEXT 原生「三件套」与 ArkUI HdsTabs 视图桥接。
 *
 * 依据 design/0018：业务 UI 渲染保留于纯 Dart/Flutter；鸿蒙原生侧除「安全存储 / UserAuth / Push」三件套外，
 * 通过 PlatformViewFactory 向 Dart `OhosView` 提供原生 `@kit.UIDesignKit` `HdsTabs` 悬浮胶囊底栏。
 */
export class VerdorNativePlugin {
  private static readonly STORE_NAME = 'verdor_mobile_secure_store';
  private static systemChannel: MethodChannel | null = null;
  private static pendingInitialDeepLink: string | null = null;

  static register(context: common.UIAbilityContext, flutterEngine: FlutterEngine): void {
    const messenger = flutterEngine.dartExecutor.getBinaryMessenger();
    flutterEngine
      .getPlatformViewsController()
      ?.getRegistry()
      .registerViewFactory(
        'dev.verdor.mobile/harmony_tabs_view',
        new HarmonyTabsPlatformViewFactory(messenger),
      );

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
            const val = await pref.get(key, '') as string;
            result.success(val.length > 0 ? val : null);
          } else if (call.method === 'write') {
            const value = (call.argument('value') as string) ?? '';
            await pref.put(key, value);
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
          try {
            userAuth.getAvailableStatus(
              userAuth.UserAuthType.FACE,
              userAuth.AuthTrustLevel.ATL2,
            );
            result.success(true);
          } catch (_) {
            result.success(false);
          }
        } else if (call.method === 'authenticate') {
          const reason = (call.argument('reason') as string) ?? '确认高风险操作';
          try {
            const authInstance = userAuth.getUserAuthInstance(
              {
                challenge: new Uint8Array([1, 2, 3, 4, 5, 6, 7, 8]),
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

    const pushChannel = new MethodChannel(messenger, 'dev.verdor.mobile/push');
    pushChannel.setMethodCallHandler({
      onMethodCall: (call: MethodCall, result: MethodResult): void => {
        if (call.method === 'getToken') {
          // 二期随独立 PushGateway 接入 Push Kit getToken。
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
}
