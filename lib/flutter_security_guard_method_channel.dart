import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_security_guard_platform_interface.dart';

/// An implementation of [FlutterSecurityGuardPlatform] that uses method channels.
class MethodChannelFlutterSecurityGuard extends FlutterSecurityGuardPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_security_guard');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  @override
  Future<bool> checkSignature(String expected) async {
    final result = await methodChannel.invokeMethod<bool>('checkSignature', {
      'expected': expected,
    });
    return result ?? false;
  }
}
