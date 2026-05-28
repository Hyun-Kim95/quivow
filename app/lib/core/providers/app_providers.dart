import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quivow_app/data/local/app_database.dart';
import 'package:quivow_app/data/models/challenge_progress.dart';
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

final challengeProgressProvider = FutureProvider<ChallengeProgress?>((ref) async {
  final repo = ref.watch(challengeRepositoryProvider);
  await repo.refreshProgressOnForeground(DateTime.now());
  return repo.currentProgress(DateTime.now());
});

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return ContentRepository();
});

final appBootstrapProvider = FutureProvider<void>((ref) async {
  await ref.watch(contentRepositoryProvider).load();
  final repo = ref.watch(challengeRepositoryProvider);
  await repo.repairDuplicateActive();
  await repo.refreshProgressOnForeground(DateTime.now());
});
