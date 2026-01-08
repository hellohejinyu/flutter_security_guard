import Flutter
import UIKit

public class FlutterSecurityGuardPlugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "flutter_security_guard", binaryMessenger: registrar.messenger())
        let instance = FlutterSecurityGuardPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "getPlatformVersion":
            result("iOS " + UIDevice.current.systemVersion)
        case "checkSignature":
            guard let args = call.arguments as? [String: Any],
                  let expectedTeamId = args["expected"] as? String else {
                result(FlutterError(code: "INVALID_ARGS", message: "Missing expected Team ID", details: nil))
                return
            }
            let isValid = checkMobileProvision(expectedTeamId: expectedTeamId)
            result(isValid)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    /// Reads the embedded.mobileprovision file and checks if it contains the expected Team ID.
    ///
    /// - Note: On iOS Simulator, mobileprovision file does not exist, returns `false`.
    /// - Note: App Store builds may have this file stripped, but re-signed apps will have a new one.
    private func checkMobileProvision(expectedTeamId: String) -> Bool {
        // 1. Get path to embedded.mobileprovision
        guard let path = Bundle.main.path(forResource: "embedded", ofType: "mobileprovision") else {
            // Simulator typically doesn't have this file
            // App Store builds may also have it stripped
            // Re-signed apps will always have a new mobileprovision
            print("[FlutterSecurityGuard] MobileProvision file not found.")
            return false
        }

        do {
            // 2. Read binary file as string (Latin1 encoding preserves key text info)
            let content = try String(contentsOfFile: path, encoding: .isoLatin1)

            // 3. Check if content contains expected Team ID
            if content.contains(expectedTeamId) {
                return true
            } else {
                print("[FlutterSecurityGuard] Team ID mismatch!")
                return false
            }
        } catch {
            print("[FlutterSecurityGuard] Error reading MobileProvision: \(error)")
            return false
        }
    }
}
