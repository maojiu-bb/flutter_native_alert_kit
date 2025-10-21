import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_native_alert_kit_platform_interface.dart';

/// An implementation of [FlutterNativeAlertKitPlatform] that uses method channels.
class MethodChannelFlutterNativeAlertKit extends FlutterNativeAlertKitPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_native_alert_kit');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  /// Show a native iOS alert dialog
  ///
  /// Returns `true` if the user taps the confirm button, `false` if cancelled
  ///
  /// Parameters:
  /// - [title]: Optional alert title
  /// - [message]: Optional alert message
  /// - [cancelText]: Text for cancel button (defaults to "Cancel")
  /// - [confirmText]: Text for confirm button (defaults to "OK")
  /// - [isDestructive]: Whether the confirm button should use destructive style (red color)
  @override
  Future<bool> showAlert({
    String? title,
    String? message,
    String cancelText = 'Cancel',
    String confirmText = 'OK',
    bool isDestructive = false,
  }) async {
    final result = await methodChannel.invokeMethod<bool>('showAlert', {
      'title': title,
      'message': message,
      'cancelText': cancelText,
      'confirmText': confirmText,
      'isDestructive': isDestructive,
    });
    return result ?? false;
  }

  /// Show a native iOS action sheet
  ///
  /// Returns the key of the selected action, or `null` if cancelled
  ///
  /// Parameters:
  /// - [title]: Optional action sheet title
  /// - [message]: Optional action sheet message
  /// - [actions]: List of actions to display
  /// - [cancelText]: Text for cancel button (defaults to "Cancel")
  @override
  Future<String?> showActionSheet({
    String? title,
    String? message,
    required List<ActionSheetAction> actions,
    String cancelText = 'Cancel',
  }) async {
    final result = await methodChannel.invokeMethod<String>('showActionSheet', {
      'title': title,
      'message': message,
      'actions': actions.map((action) => action.toMap()).toList(),
      'cancelText': cancelText,
    });
    return result;
  }
}
