import Flutter
import UIKit

/// 幽篁移动端 iOS UIScene 生命周期委托，承接冷/热启动 `verdor://` 深度链接并转发给原生桥接。
///
/// 依据 `design/0018`、`design/0047` 与 `spec/0019`：因 `Info.plist` 启用了
/// `UIApplicationSceneManifest`，所有 `verdor://` 外部回跳均通过 `UISceneDelegate`
/// 进入，必须在此显式消费冷启动 `connectionOptions.urlContexts` 与热启动 `openURLContexts`。
class SceneDelegate: FlutterSceneDelegate {
  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    for context in connectionOptions.urlContexts {
      let url = context.url
      if url.scheme?.lowercased() == "verdor" {
        VerdorNativePlugin.handleIncomingDeepLink(url)
      }
    }
  }

  override func scene(
    _ scene: UIScene,
    openURLContexts URLContexts: Set<UIOpenURLContext>
  ) {
    super.scene(scene, openURLContexts: URLContexts)
    for context in URLContexts {
      let url = context.url
      if url.scheme?.lowercased() == "verdor" {
        VerdorNativePlugin.handleIncomingDeepLink(url)
      }
    }
  }
}
