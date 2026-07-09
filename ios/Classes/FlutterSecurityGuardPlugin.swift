import Flutter
import UIKit
import Security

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
        case "getTeamId":
            result(currentTeamId())
        case "checkSignature":
            guard let args = call.arguments as? [String: Any],
                  let expectedTeamId = args["expected"] as? String else {
                result(FlutterError(code: "INVALID_ARGS", message: "Missing expected Team ID", details: nil))
                return
            }
            let isValid = checkCodeSignature(expectedTeamId: expectedTeamId)
            result(isValid)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    /// Verifies the app's Team ID by reading it from the default Keychain
    /// access group and comparing it with the expected Team ID.
    ///
    /// - Note: On iOS Simulator the access group may not reflect a real Team ID,
    ///         so this may return `false`.
    private func checkCodeSignature(expectedTeamId: String) -> Bool {
        guard let teamId = currentTeamId() else {
            NSLog("[FlutterSecurityGuard] Unable to retrieve Team ID from Keychain")
            return false
        }

        NSLog("[FlutterSecurityGuard] Current Team ID: %@", teamId)
        return teamId == expectedTeamId
    }

    /// Retrieves the Team ID (the App Identifier Prefix) from the
    /// default Keychain access group.
    private func currentTeamId() -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: "bundleSeedID",
            kSecAttrService as String: "",
            kSecReturnAttributes as String: true
        ]

        var result: CFTypeRef?
        var status = SecItemCopyMatching(query as CFDictionary, &result)
        if status == errSecItemNotFound {
            status = SecItemAdd(query as CFDictionary, &result)
        }

        guard status == errSecSuccess,
              let attributes = result as? [String: Any],
              let accessGroup = attributes[kSecAttrAccessGroup as String] as? String else {
            return nil
        }

        // The access group has the form "<TeamID>.<bundleIdentifier>".
        let components = accessGroup.components(separatedBy: ".")
        return components.first
    }
}
