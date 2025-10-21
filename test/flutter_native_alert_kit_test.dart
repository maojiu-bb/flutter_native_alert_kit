import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_native_alert_kit/flutter_native_alert_kit.dart';
import 'package:flutter_native_alert_kit/flutter_native_alert_kit_platform_interface.dart';
import 'package:flutter_native_alert_kit/flutter_native_alert_kit_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterNativeAlertKitPlatform
    with MockPlatformInterfaceMixin
    implements FlutterNativeAlertKitPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<bool> showAlert({
    String? title,
    String? message,
    String cancelText = 'Cancel',
    String confirmText = 'OK',
    bool isDestructive = false,
  }) async {
    return true;
  }

  @override
  Future<String?> showActionSheet({
    String? title,
    String? message,
    required List<ActionSheetAction> actions,
    String cancelText = 'Cancel',
  }) async {
    return actions.isNotEmpty ? actions.first.key : null;
  }
}

void main() {
  final FlutterNativeAlertKitPlatform initialPlatform = FlutterNativeAlertKitPlatform.instance;

  test('$MethodChannelFlutterNativeAlertKit is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFlutterNativeAlertKit>());
  });

  test('getPlatformVersion', () async {
    FlutterNativeAlertKit flutterNativeAlertKitPlugin = FlutterNativeAlertKit();
    MockFlutterNativeAlertKitPlatform fakePlatform = MockFlutterNativeAlertKitPlatform();
    FlutterNativeAlertKitPlatform.instance = fakePlatform;

    expect(await flutterNativeAlertKitPlugin.getPlatformVersion(), '42');
  });
}
