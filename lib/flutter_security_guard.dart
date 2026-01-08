import 'flutter_security_guard_platform_interface.dart';

class FlutterSecurityGuard {
  /// Gets the current platform version.
  Future<String?> getPlatformVersion() {
    return FlutterSecurityGuardPlatform.instance.getPlatformVersion();
  }

  /// Checks if the app signature is valid.
  ///
  /// Detects if the app has been tampered with or re-signed.
  ///
  /// **iOS**: Pass the expected Team ID. This verifies the Team ID in the
  /// embedded.mobileprovision file. Note:
  /// - Returns `false` on iOS Simulator (no mobileprovision file)
  /// - App Store builds may also have mobileprovision stripped
  /// - Detects re-signing by hackers
  ///
  /// **Android**: Pass the expected SHA-256 fingerprint of your signing certificate.
  /// Format: "AA:BB:CC:DD:..." (colon-separated uppercase hex).
  /// To get your certificate fingerprint:
  /// ```bash
  /// keytool -list -v -keystore your-keystore.jks
  /// ```
  ///
  /// Example:
  /// ```dart
  /// final guard = FlutterSecurityGuard();
  ///
  /// // iOS: Check Team ID
  /// if (Platform.isIOS) {
  ///   final isValid = await guard.checkSignature('ABCDE12345');
  /// }
  ///
  /// // Android: Check SHA-256 fingerprint
  /// if (Platform.isAndroid) {
  ///   final isValid = await guard.checkSignature(
  ///     'AA:BB:CC:DD:EE:FF:00:11:22:33:44:55:66:77:88:99:AA:BB:CC:DD:EE:FF:00:11:22:33:44:55:66:77:88:99'
  ///   );
  /// }
  /// ```
  ///
  /// Returns `true` if signature is valid, `false` otherwise.
  Future<bool> checkSignature(String expected) {
    return FlutterSecurityGuardPlatform.instance.checkSignature(expected);
  }
}
