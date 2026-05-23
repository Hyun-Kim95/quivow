import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/widget_bridge/widget_snapshot.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Writes [WidgetSnapshot] for Phase 4 native widgets (Android/iOS).
class WidgetSnapshotWriter {
  Future<void> write(WidgetSnapshot snapshot) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      QuivowConstants.widgetSnapshotAndroidKey,
      snapshot.toJsonString(),
    );
  }

  Future<WidgetSnapshot?> read() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(QuivowConstants.widgetSnapshotAndroidKey);
    if (raw == null) return null;
    // Caller may parse; MVP uses write path primarily.
    return null;
  }
}
