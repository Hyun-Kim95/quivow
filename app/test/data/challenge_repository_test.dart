import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quivow_app/data/local/app_database.dart';
import 'package:quivow_app/data/repositories/challenge_repository.dart';
import 'package:quivow_app/domain/challenge_status.dart';
import 'package:quivow_app/widget_bridge/widget_snapshot_writer.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late ChallengeRepository repo;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
    repo = ChallengeRepository(db, WidgetSnapshotWriter());
  });

  tearDown(() async {
    await db.close();
  });

  test('recordFailure rolls back active status on storage error path', () async {
    final c = await repo.startNewChallenge(
      targetDays: 42,
      abstinenceDefinition: 'test',
    );
    expect(c.status, ChallengeStatus.active.value);

    await repo.recordFailure(challengeId: c.id, tags: ['스트레스']);
    final after = await repo.getLatestChallenge();
    expect(after!.status, ChallengeStatus.failed.value);
  });

  test('startNewChallenge rejects second active', () async {
    await repo.startNewChallenge(
      targetDays: 21,
      abstinenceDefinition: 'a',
    );
    expect(
      () => repo.startNewChallenge(
        targetDays: 21,
        abstinenceDefinition: 'b',
      ),
      throwsA(isA<StorageException>()),
    );
  });

  test('upsertDailyMoodNote stores and updates normalized day note', () async {
    final c = await repo.startNewChallenge(
      targetDays: 42,
      abstinenceDefinition: 'test',
    );
    final date = DateTime(2026, 5, 28, 23, 59);
    await repo.upsertDailyMoodNote(
      challengeId: c.id,
      date: date,
      note: '첫 메모',
    );
    await repo.upsertDailyMoodNote(
      challengeId: c.id,
      date: DateTime(2026, 5, 28, 7, 30),
      note: '수정 메모',
    );

    final note = await repo.getDailyMoodNote(
      challengeId: c.id,
      date: DateTime(2026, 5, 28, 1, 0),
    );
    expect(note, isNotNull);
    expect(note!.note, '수정 메모');
    expect(note.date, DateTime(2026, 5, 28));
  });

  test('upsertDailyMoodNote deletes note when note is blank', () async {
    final c = await repo.startNewChallenge(
      targetDays: 42,
      abstinenceDefinition: 'test',
    );
    final date = DateTime(2026, 5, 28);
    await repo.upsertDailyMoodNote(
      challengeId: c.id,
      date: date,
      note: '삭제될 메모',
    );
    await repo.upsertDailyMoodNote(
      challengeId: c.id,
      date: date,
      note: '   ',
    );

    final note = await repo.getDailyMoodNote(challengeId: c.id, date: date);
    expect(note, isNull);
  });

  test('upsertDailyMoodNote validates max length', () async {
    final c = await repo.startNewChallenge(
      targetDays: 42,
      abstinenceDefinition: 'test',
    );
    final tooLong = List.filled(201, 'a').join();
    expect(
      () => repo.upsertDailyMoodNote(
        challengeId: c.id,
        date: DateTime(2026, 5, 28),
        note: tooLong,
      ),
      throwsA(isA<StorageException>()),
    );
  });
}
