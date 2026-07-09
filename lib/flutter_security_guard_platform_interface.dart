import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_security_guard_method_channel.dart';

abstract class FlutterSecurityGuardPlatform extends PlatformInterface {
  /// Constructs a FlutterSecurityGuardPlatform.
  FlutterSecurityGuardPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSecurityGuardPlatform _instance =
      MethodChannelFlutterSecurityGuard();

  /// The default instance of [FlutterSecurityGuardPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterSecurityGuard].
  static FlutterSecurityGuardPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterSecurityGuardPlatform] when
  /// they register themselves.
  static set instance(FlutterSecurityGuardPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  /// Returns the iOS Team ID (App Identifier Prefix) used to sign the app.
  ///
  /// On Android this currently returns `null`.
  Future<String?> getTeamId() {
    throw UnimplementedError('getTeamId() has not been implemented.');
  }

  /// Checks app signature integrity.
  ///
  /// On iOS: Verifies the Team ID in the app's code signature using the
  /// Security framework.
  /// On Android: Verifies the APK signing certificate SHA-256 fingerprint.
  ///
  /// [expected] - The expected Team ID (iOS) or SHA-256 fingerprint (Android).
  ///
  /// Returns `true` if signature matches, `false` otherwise.
  Future<bool> checkSignature(String expected) {
    throw UnimplementedError('checkSignature() has not been implemented.');
  }
}
