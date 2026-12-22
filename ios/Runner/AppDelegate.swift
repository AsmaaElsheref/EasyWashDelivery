import Flutter
import GoogleMaps
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var mapsKey: String?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    if let key = Bundle.main.object(forInfoDictionaryKey: "GoogleMapsAPIKey") as? String,
       key.hasPrefix("AIza"), GMSServices.provideAPIKey(key) {
      mapsKey = key
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    let channel = FlutterMethodChannel(
      name: "com.easywashdelivery.app/maps",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "directionsConfig" else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let key = self?.mapsKey, let bundle = Bundle.main.bundleIdentifier else {
        result(nil)
        return
      }
      result(["key": key, "bundle": bundle])
    }
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
