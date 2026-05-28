import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quivow_app/data/local/app_database.dart';
import 'package:quivow_app/data/repositories/challenge_repository.dart';
import 'package:quivow_app/domain/challenge_status.dart';
import 'package:quivow_app/widget_bridge/widget_snapshot_writer.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('repairDuplicateActive keeps newest startAt only', () async {
    SharedPreferences.setMockInitialValues({});
    final db = AppDatabase(NativeDatabase.memory());
    final repo = ChallengeRepository(db, WidgetSnapshotWriter());
    final old = DateTime(2020, 1, 1);
    final newer = DateTime(2025, 1, 1);
    await db.into(db.challenges).insert(
          ChallengesCompanion.insert(
            id: 'a',
            startAt: old,
            targetDays: 42,
            status: ChallengeStatus.active.value,
            abstinenceDefinition: 'x',
            lastCommittedElapsed: 0,
          ),
        );
    await db.into(db.challenges).insert(
          ChallengesCompanion.insert(
            id: 'b',
            startAt: newer,
            targetDays: 21,
            status: ChallengeStatus.active.value,
            abstinenceDefinition: 'y',
            lastCommittedElapsed: 3,
          ),
        );
    await repo.repairDuplicateActive();
    final actives = await (db.select(db.challenges)
          ..where((t) => t.status.equals(ChallengeStatus.active.value)))
        .get();
    expect(actives.length, 1);
    expect(actives.single.id, 'b');
    await db.close();
  });
}
