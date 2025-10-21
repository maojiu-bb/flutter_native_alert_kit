import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_native_alert_kit_method_channel.dart';

/// Represents an action in an action sheet
class ActionSheetAction {
  /// The title text displayed for this action
  final String title;

  /// A unique key to identify which action was selected
  final String key;

  /// The style of the action: 'default' or 'destructive'
  /// Destructive actions are displayed in red
  final String style;

  const ActionSheetAction({
    required this.title,
    required this.key,
    this.style = 'default',
  });

  /// Convert the action to a map for platform channel communication
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'key': key,
      'style': style,
    };
  }
}

abstract class FlutterNativeAlertKitPlatform extends PlatformInterface {
  /// Constructs a FlutterNativeAlertKitPlatform.
  FlutterNativeAlertKitPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterNativeAlertKitPlatform _instance = MethodChannelFlutterNativeAlertKit();

  /// The default instance of [FlutterNativeAlertKitPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterNativeAlertKit].
  static FlutterNativeAlertKitPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterNativeAlertKitPlatform] when
  /// they register themselves.
  static set instance(FlutterNativeAlertKitPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Get the platform version (for testing purposes)
  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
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
  Future<bool> showAlert({
    String? title,
    String? message,
    String cancelText = 'Cancel',
    String confirmText = 'OK',
    bool isDestructive = false,
  }) async {
    throw UnimplementedError('showAlert() has not been implemented.');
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
  Future<String?> showActionSheet({
    String? title,
    String? message,
    required List<ActionSheetAction> actions,
    String cancelText = 'Cancel',
  }) async {
    throw UnimplementedError('showActionSheet() has not been implemented.');
  }
}
