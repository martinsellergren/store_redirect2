import Flutter
import UIKit

public class StoreRedirect2Plugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "store_redirect2", binaryMessenger: registrar.messenger())
        let instance = StoreRedirect2Plugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "redirect":
            let args = call.arguments as? [String: Any]
            let iOSAppId = args?["iOSAppId"] as? String
            let url: URL?
            if let appId = iOSAppId {
                url = URL(string: "itms-apps://itunes.apple.com/app/id\(appId)")
            } else if let bundleId = Bundle.main.bundleIdentifier {
                url = URL(string: "itms-apps://itunes.apple.com/app/\(bundleId)")
            } else {
                url = nil
            }
            if let url = url {
                UIApplication.shared.open(url)
            }
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
