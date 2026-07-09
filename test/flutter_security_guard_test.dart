import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_security_guard/flutter_security_guard.dart';
import 'package:flutter_security_guard/flutter_security_guard_platform_interface.dart';
import 'package:flutter_security_guard/flutter_security_guard_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterSecurityGuardPlatform
    with MockPlatformInterfaceMixin
    implements FlutterSecurityGuardPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<String?> getTeamId() => Future.value('ABCDE12345');

  @override
  Future<bool> checkSignature(String expected) => Future.value(true);
}

void main() {
  final FlutterSecurityGuardPlatform initialPlatform =
      FlutterSecurityGuardPlatform.instance;

  test('$MethodChannelFlutterSecurityGuard is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFlutterSecurityGuard>());
  });

  test('getPlatformVersion', () async {
    FlutterSecurityGuard flutterSecurityGuardPlugin = FlutterSecurityGuard();
    MockFlutterSecurityGuardPlatform fakePlatform =
        MockFlutterSecurityGuardPlatform();
    FlutterSecurityGuardPlatform.instance = fakePlatform;

    expect(await flutterSecurityGuardPlugin.getPlatformVersion(), '42');
  });

  test('getTeamId', () async {
    FlutterSecurityGuard flutterSecurityGuardPlugin = FlutterSecurityGuard();
    MockFlutterSecurityGuardPlatform fakePlatform =
        MockFlutterSecurityGuardPlatform();
    FlutterSecurityGuardPlatform.instance = fakePlatform;

    expect(await flutterSecurityGuardPlugin.getTeamId(), 'ABCDE12345');
  });

  test('checkSignature', () async {
    FlutterSecurityGuard flutterSecurityGuardPlugin = FlutterSecurityGuard();
    MockFlutterSecurityGuardPlatform fakePlatform =
        MockFlutterSecurityGuardPlatform();
    FlutterSecurityGuardPlatform.instance = fakePlatform;

    expect(
        await flutterSecurityGuardPlugin.checkSignature('TEST_TEAM_ID'), true);
  });
}
