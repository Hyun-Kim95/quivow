import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/widget_bridge/widget_snapshot.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Writes [WidgetSnapshot] for Phase 4 native widgets (Android/iOS).
class WidgetSnapshotWriter {
  static const MethodChannel _widgetChannel = MethodChannel(
    'com.quivow.quivow_app/widget',
  );

  Future<void> write(WidgetSnapshot snapshot) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      QuivowConstants.widgetSnapshotAndroidKey,
      snapshot.toJsonString(),
    );
    await _refreshAndroidWidget();
  }

  Future<WidgetSnapshot?> read() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(QuivowConstants.widgetSnapshotAndroidKey);
    if (raw == null) return null;
    // Caller may parse; MVP uses write path primarily.
    return null;
  }

  Future<void> _refreshAndroidWidget() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _widgetChannel.invokeMethod<void>('refreshWidget');
    } on MissingPluginException {
      // Tests or non-Android hosts may not register this channel.
    } on PlatformException {
      // Ignore bridge errors; widget refresh is best effort.
    }
  }
}
