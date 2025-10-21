import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_native_alert_kit/flutter_native_alert_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _platformVersion = 'Unknown';
  String _lastResult = 'No action yet';
  final _flutterNativeAlertKitPlugin = FlutterNativeAlertKit();

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  /// Initialize platform state - get platform version
  Future<void> initPlatformState() async {
    String platformVersion;
    try {
      platformVersion =
          await _flutterNativeAlertKitPlugin.getPlatformVersion() ?? 'Unknown platform version';
    } on PlatformException {
      platformVersion = 'Failed to get platform version.';
    }

    if (!mounted) return;

    setState(() {
      _platformVersion = platformVersion;
    });
  }

  /// Show a simple alert dialog
  Future<void> _showSimpleAlert() async {
    final confirmed = await _flutterNativeAlertKitPlugin.showAlert(
      title: 'Simple Alert',
      message: 'This is a simple alert with default buttons',
    );

    setState(() {
      _lastResult = 'Simple Alert: ${confirmed ? "Confirmed" : "Cancelled"}';
    });
  }

  /// Show a destructive alert (e.g., for delete confirmation)
  Future<void> _showDestructiveAlert() async {
    final confirmed = await _flutterNativeAlertKitPlugin.showAlert(
      title: 'Delete Item',
      message: 'Are you sure you want to delete this item? This action cannot be undone.',
      cancelText: 'Keep',
      confirmText: 'Delete',
      isDestructive: true,
    );

    setState(() {
      _lastResult = 'Delete Alert: ${confirmed ? "Deleted" : "Kept"}';
    });
  }

  /// Show an alert with custom button text
  Future<void> _showCustomAlert() async {
    final confirmed = await _flutterNativeAlertKitPlugin.showAlert(
      title: 'Save Changes',
      message: 'Do you want to save the changes before closing?',
      cancelText: 'Discard',
      confirmText: 'Save',
      isDestructive: false,
    );

    setState(() {
      _lastResult = 'Save Alert: ${confirmed ? "Saved" : "Discarded"}';
    });
  }

  /// Show an action sheet with photo source options
  Future<void> _showPhotoSourceSheet() async {
    final result = await _flutterNativeAlertKitPlugin.showActionSheet(
      title: 'Select Photo Source',
      actions: [
        const ActionSheetAction(
          title: '📷 Take Photo',
          key: 'camera',
        ),
        const ActionSheetAction(
          title: '🖼️ Choose from Gallery',
          key: 'gallery',
        ),
      ],
      cancelText: 'Cancel',
    );

    setState(() {
      _lastResult = 'Photo Source: ${result ?? "Cancelled"}';
    });
  }

  /// Show an action sheet with destructive action
  Future<void> _showFileOptionsSheet() async {
    final result = await _flutterNativeAlertKitPlugin.showActionSheet(
      title: 'File Options',
      message: 'What would you like to do with this file?',
      actions: [
        const ActionSheetAction(
          title: 'Share',
          key: 'share',
        ),
        const ActionSheetAction(
          title: 'Rename',
          key: 'rename',
        ),
        const ActionSheetAction(
          title: 'Delete',
          key: 'delete',
          style: 'destructive',
        ),
      ],
      cancelText: 'Cancel',
    );

    setState(() {
      _lastResult = 'File Action: ${result ?? "Cancelled"}';
    });
  }

  /// Show an action sheet with multiple options
  Future<void> _showSortOptionsSheet() async {
    final result = await _flutterNativeAlertKitPlugin.showActionSheet(
      title: 'Sort By',
      actions: [
        const ActionSheetAction(
          title: 'Name',
          key: 'name',
        ),
        const ActionSheetAction(
          title: 'Date',
          key: 'date',
        ),
        const ActionSheetAction(
          title: 'Size',
          key: 'size',
        ),
        const ActionSheetAction(
          title: 'Type',
          key: 'type',
        ),
      ],
      cancelText: 'Cancel',
    );

    setState(() {
      _lastResult = 'Sort By: ${result ?? "Cancelled"}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Native Alert Kit Demo'),
          elevation: 2,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Platform info card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Platform Info',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text('Running on: $_platformVersion'),
                        const SizedBox(height: 4),
                        Text(
                          'Last Result: $_lastResult',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Alert examples section
                Text(
                  'Alert Examples',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),

                ElevatedButton.icon(
                  onPressed: _showSimpleAlert,
                  icon: const Icon(Icons.info_outline),
                  label: const Text('Show Simple Alert'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                ),
                const SizedBox(height: 8),

                ElevatedButton.icon(
                  onPressed: _showDestructiveAlert,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Show Destructive Alert'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),

                ElevatedButton.icon(
                  onPressed: _showCustomAlert,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Show Custom Alert'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                ),

                const SizedBox(height: 24),

                // Action sheet examples section
                Text(
                  'Action Sheet Examples',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),

                ElevatedButton.icon(
                  onPressed: _showPhotoSourceSheet,
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: const Text('Show Photo Source Sheet'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                ),
                const SizedBox(height: 8),

                ElevatedButton.icon(
                  onPressed: _showFileOptionsSheet,
                  icon: const Icon(Icons.folder_outlined),
                  label: const Text('Show File Options Sheet'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                ),
                const SizedBox(height: 8),

                ElevatedButton.icon(
                  onPressed: _showSortOptionsSheet,
                  icon: const Icon(Icons.sort),
                  label: const Text('Show Sort Options Sheet'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
