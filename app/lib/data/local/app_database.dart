import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:quivow_app/data/local/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Challenges, FailureEvents, DailyMoodNotes, UserSettings])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await into(userSettings).insert(
            UserSettingsCompanion.insert(
              targetDaysDefault: 42,
              notificationsEnabled: false,
              theme: 'system',
              schemaVersion: 1,
              hasOnboarded: false,
            ),
          );
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(dailyMoodNotes);
          }
        },
      );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'quivow_app');
  }
}

List<String> decodeTags(String json) {
  try {
    final list = jsonDecode(json) as List<dynamic>;
    return list.map((e) => e.toString()).toList();
  } catch (_) {
    return [];
  }
}

String encodeTags(List<String> tags) => jsonEncode(tags);
