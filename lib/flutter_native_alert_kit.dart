library flutter_native_alert_kit;

import 'flutter_native_alert_kit_platform_interface.dart';

// Export the ActionSheetAction class for public use
export 'flutter_native_alert_kit_platform_interface.dart' show ActionSheetAction;

/// Flutter Native Alert Kit
///
/// A Flutter plugin for displaying native iOS alerts and action sheets
class FlutterNativeAlertKit {
  /// Get the platform version (for testing purposes)
  Future<String?> getPlatformVersion() {
    return FlutterNativeAlertKitPlatform.instance.getPlatformVersion();
  }

  /// Show a native iOS alert dialog with two buttons
  ///
  /// Returns `true` if the user taps the confirm button, `false` if cancelled
  ///
  /// Example:
  /// ```dart
  /// final confirmed = await FlutterNativeAlertKit().showAlert(
  ///   title: 'Delete Item',
  ///   message: 'Are you sure you want to delete this item?',
  ///   cancelText: 'No',
  ///   confirmText: 'Yes',
  ///   isDestructive: true,
  /// );
  /// if (confirmed) {
  ///   // User confirmed
  /// }
  /// ```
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
  }) {
    return FlutterNativeAlertKitPlatform.instance.showAlert(
      title: title,
      message: message,
      cancelText: cancelText,
      confirmText: confirmText,
      isDestructive: isDestructive,
    );
  }

  /// Show a native iOS action sheet with custom actions
  ///
  /// Returns the key of the selected action, or `null` if cancelled
  ///
  /// Example:
  /// ```dart
  /// final result = await FlutterNativeAlertKit().showActionSheet(
  ///   title: 'Select Photo Source',
  ///   actions: [
  ///     ActionSheetAction(title: 'Camera', key: 'camera'),
  ///     ActionSheetAction(title: 'Photo Library', key: 'gallery'),
  ///     ActionSheetAction(
  ///       title: 'Delete Photo',
  ///       key: 'delete',
  ///       style: 'destructive',
  ///     ),
  ///   ],
  ///   cancelText: 'Cancel',
  /// );
  ///
  /// if (result == 'camera') {
  ///   // User selected camera
  /// } else if (result == 'gallery') {
  ///   // User selected gallery
  /// }
  /// ```
  ///
  /// Parameters:
  /// - [title]: Optional action sheet title
  /// - [message]: Optional action sheet message
  /// - [actions]: List of actions to display (use ActionSheetAction)
  /// - [cancelText]: Text for cancel button (defaults to "Cancel")
  Future<String?> showActionSheet({
    String? title,
    String? message,
    required List<ActionSheetAction> actions,
    String cancelText = 'Cancel',
  }) {
    return FlutterNativeAlertKitPlatform.instance.showActionSheet(
      title: title,
      message: message,
      actions: actions,
      cancelText: cancelText,
    );
  }
}
