import Flutter
import UIKit
import FBSDKCoreKit

public class FlutterFacebookAppLinksPlugin: NSObject, FlutterPlugin, FlutterSceneLifeCycleDelegate {

  private var deepLinkUrl: String = ""
  private var didSetUp = false

  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = FlutterFacebookAppLinksPlugin()
    let channel = FlutterMethodChannel(
      name: "plugins.remedia.it/flutter_facebook_app_links",
      binaryMessenger: registrar.messenger())
    registrar.addMethodCallDelegate(instance, channel: channel)
    // Register for both lifecycles: addApplicationDelegate covers pre-UIScene
    // apps, addSceneDelegate covers the UIScene lifecycle that Apple will
    // require after iOS 26 (see Flutter breaking-change: uiscenedelegate).
    registrar.addApplicationDelegate(instance)
    registrar.addSceneDelegate(instance)
  }

  public func detachFromEngine(for registrar: FlutterPluginRegistrar) {
    // no-op
  }

  // MARK: - UIApplicationDelegate (apps still on the app lifecycle)

  public func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [AnyHashable: Any] = [:]
  ) -> Bool {
    setUpFacebook(
      application: application,
      launchOptions: launchOptions as? [UIApplication.LaunchOptionsKey: Any])
    return true
  }

  // MARK: - FlutterSceneLifeCycleDelegate (UIScene lifecycle)

  public func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions?
  ) -> Bool {
    // launchOptions are nil under the UIScene lifecycle; the Facebook SDK does
    // not need them for initialization or deferred app-link fetching.
    setUpFacebook(application: nil, launchOptions: nil)
    return true
  }

  // MARK: - Shared setup

  private func setUpFacebook(
    application: UIApplication?,
    launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) {
    // Both delegate paths can fire in a UIScene app; only run once.
    guard !didSetUp else { return }
    didSetUp = true

    Settings.shared.isAdvertiserTrackingEnabled = false
    ApplicationDelegate.shared.application(
      application ?? UIApplication.shared,
      didFinishLaunchingWithOptions: launchOptions)
    AppLinkUtility.fetchDeferredAppLink { [weak self] (url, error) in
      if let error = error {
        print("FB APP LINK deferred fetch error: \(error)")
      }
      if let url = url {
        self?.deepLinkUrl = url.absoluteString
      }
    }
  }

  // MARK: - Method channel

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)
    case "initFBLinks":
      ApplicationDelegate.shared.initializeSDK()
      result(nil)
    case "getDeepLinkUrl":
      result(deepLinkUrl)
    case "activateApp":
      AppEvents.shared.activateApp()
      result(true)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
