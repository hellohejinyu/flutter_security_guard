# flutter_security_guard

A Flutter plugin to detect app tampering by verifying app signatures.

## Features

- **iOS**: Verifies Team ID in the app's code signature to detect re-signing
- **Android**: Verifies APK signing certificate SHA-256 fingerprint

## Usage

```dart
import 'package:flutter_security_guard/flutter_security_guard.dart';
import 'dart:io';

final guard = FlutterSecurityGuard();

Future<void> checkAppIntegrity() async {
  bool isValid;
  
  if (Platform.isIOS) {
    // iOS: Check Team ID
    isValid = await guard.checkSignature('YOUR_TEAM_ID');
  } else if (Platform.isAndroid) {
    // Android: Check SHA-256 fingerprint (colon-separated uppercase hex)
    isValid = await guard.checkSignature(
      'AA:BB:CC:DD:EE:FF:00:11:22:33:44:55:66:77:88:99:AA:BB:CC:DD:EE:FF:00:11:22:33:44:55:66:77:88:99'
    );
  }
  
  if (!isValid) {
    // App has been tampered with!
    // Take appropriate action (exit, disable features, etc.)
  }
}

// Debug: read the actual Team ID detected on iOS
if (Platform.isIOS) {
  final teamId = await guard.getTeamId();
  print('Detected iOS Team ID: $teamId');
}
```

## Getting Your Signatures

### iOS Team ID

Find your Team ID in the Apple Developer Portal or Xcode project settings.

### Android SHA-256 Fingerprint

```bash
# For debug keystore
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android

# For release keystore
keytool -list -v -keystore your-release-key.jks -alias your-alias
```

Look for the `SHA256:` line in the output.

## Platform Notes

### iOS
- Verifies the code signing Team ID via the Security framework
- Returns `false` on iOS Simulator (not signed)
- Works on App Store and TestFlight builds
- Re-signed apps using a different Team ID will fail validation

### Android
- Supports both single and multiple signing certificates
- Works on all Android versions (handles API differences internally)
