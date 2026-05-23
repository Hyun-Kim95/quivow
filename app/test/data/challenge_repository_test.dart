import 'package:drift/drift.dart' hide isNotNull;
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
}
