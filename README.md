# Flutter Native Alert Kit

A Flutter plugin for displaying native iOS alerts and action sheets with fully customizable parameters.

## Features

- ✅ **Native iOS Alert Dialogs** - Display native UIAlertController alerts
- ✅ **Native iOS Action Sheets** - Show native action sheets with custom actions
- ✅ **Fully Customizable** - All parameters (title, message, button text, styles) are customizable
- ✅ **Destructive Actions** - Support for destructive button styles (red color)
- ✅ **iPad Support** - Action sheets properly configured for iPad with popover presentation
- ✅ **Type-Safe API** - Strongly typed Dart API with comprehensive documentation

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  flutter_native_alert_kit: ^0.0.1
```

Then run:

```bash
flutter pub get
```

## Usage

### Import the package

```dart
import 'package:flutter_native_alert_kit/flutter_native_alert_kit.dart';
```

### Show Alert Dialog

#### Simple Alert

```dart
final confirmed = await FlutterNativeAlertKit().showAlert(
  title: 'Notice',
  message: 'This is a simple alert message',
);

if (confirmed) {
  print('User tapped OK');
} else {
  print('User tapped Cancel');
}
```

#### Custom Alert with Custom Button Text

```dart
final confirmed = await FlutterNativeAlertKit().showAlert(
  title: 'Save Changes',
  message: 'Do you want to save the changes before closing?',
  cancelText: 'Discard',
  confirmText: 'Save',
);
```

#### Destructive Alert (e.g., for delete confirmation)

```dart
final confirmed = await FlutterNativeAlertKit().showAlert(
  title: 'Delete Item',
  message: 'Are you sure you want to delete this item? This action cannot be undone.',
  cancelText: 'Keep',
  confirmText: 'Delete',
  isDestructive: true, // Makes the confirm button red
);

if (confirmed) {
  // User confirmed deletion
  deleteItem();
}
```

### Show Action Sheet

#### Photo Source Selection

```dart
final result = await FlutterNativeAlertKit().showActionSheet(
  title: 'Select Photo Source',
  actions: [
    ActionSheetAction(title: 'Camera', key: 'camera'),
    ActionSheetAction(title: 'Photo Library', key: 'gallery'),
  ],
);

if (result == 'camera') {
  // Open camera
} else if (result == 'gallery') {
  // Open gallery
} else {
  // User cancelled
}
```

#### Action Sheet with Destructive Action

```dart
final result = await FlutterNativeAlertKit().showActionSheet(
  title: 'File Options',
  message: 'What would you like to do with this file?',
  actions: [
    ActionSheetAction(title: 'Share', key: 'share'),
    ActionSheetAction(title: 'Rename', key: 'rename'),
    ActionSheetAction(
      title: 'Delete',
      key: 'delete',
      style: 'destructive', // Red text
    ),
  ],
  cancelText: 'Cancel',
);

switch (result) {
  case 'share':
    shareFile();
    break;
  case 'rename':
    renameFile();
    break;
  case 'delete':
    deleteFile();
    break;
  default:
    // User cancelled
}
```

#### Multi-Option Action Sheet

```dart
final result = await FlutterNativeAlertKit().showActionSheet(
  title: 'Sort By',
  actions: [
    ActionSheetAction(title: 'Name', key: 'name'),
    ActionSheetAction(title: 'Date', key: 'date'),
    ActionSheetAction(title: 'Size', key: 'size'),
    ActionSheetAction(title: 'Type', key: 'type'),
  ],
);

if (result != null) {
  sortBy(result);
}
```

## API Reference

### FlutterNativeAlertKit

Main class for displaying alerts and action sheets.

#### `showAlert()`

Display a native iOS alert dialog with two buttons.

**Parameters:**

- `title` (String?, optional) - The alert title
- `message` (String?, optional) - The alert message
- `cancelText` (String, default: "Cancel") - Text for the cancel button
- `confirmText` (String, default: "OK") - Text for the confirm button
- `isDestructive` (bool, default: false) - Whether to style the confirm button as destructive (red)

**Returns:** `Future<bool>` - `true` if confirmed, `false` if cancelled

#### `showActionSheet()`

Display a native iOS action sheet with custom actions.

**Parameters:**

- `title` (String?, optional) - The action sheet title
- `message` (String?, optional) - The action sheet message
- `actions` (List<ActionSheetAction>, required) - List of actions to display
- `cancelText` (String, default: "Cancel") - Text for the cancel button

**Returns:** `Future<String?>` - The key of the selected action, or `null` if cancelled

### ActionSheetAction

Represents an action in an action sheet.

**Parameters:**

- `title` (String, required) - The text displayed for this action
- `key` (String, required) - A unique identifier for this action (returned when selected)
- `style` (String, default: "default") - The action style: "default" or "destructive"

## Platform Support

- ✅ iOS
- ❌ Android (not supported yet)

## Requirements

- iOS 13.0 or later
- Flutter 3.0.0 or later

## Example

Check out the [example app](example/) for a comprehensive demonstration of all features.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Author

Created with ❤️ for the Flutter community.
# flutter_native_alert_kit
