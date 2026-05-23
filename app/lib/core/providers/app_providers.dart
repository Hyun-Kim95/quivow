import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quivow_app/data/local/app_database.dart';
import 'package:quivow_app/data/repositories/challenge_repository.dart';
import 'package:quivow_app/data/repositories/content_repository.dart';
import 'package:quivow_app/widget_bridge/widget_snapshot_writer.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final widgetSnapshotWriterProvider = Provider<WidgetSnapshotWriter>((ref) {
  return WidgetSnapshotWriter();
});

final challengeRepositoryProvider = Provider<ChallengeRepository>((ref) {
  return ChallengeRepository(
    ref.watch(databaseProvider),
    ref.watch(widgetSnapshotWriterProvider),
  );
});

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return ContentRepository();
});

final appBootstrapProvider = FutureProvider<void>((ref) async {
  await ref.watch(contentRepositoryProvider).load();
  await ref.watch(challengeRepositoryProvider).refreshProgressOnForeground(
        DateTime.now(),
      );
});
