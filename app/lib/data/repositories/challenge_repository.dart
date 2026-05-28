import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/data/local/app_database.dart';
import 'package:quivow_app/data/models/challenge_progress.dart';
import 'package:quivow_app/domain/challenge_status.dart';
import 'package:quivow_app/domain/progress_calculator.dart';
import 'package:quivow_app/domain/restart_summary.dart' as restart_domain;
import 'package:quivow_app/features/notifications/notification_service.dart';
import 'package:quivow_app/widget_bridge/widget_snapshot.dart';
import 'package:quivow_app/widget_bridge/widget_snapshot_writer.dart';
import 'package:uuid/uuid.dart';

class StorageException implements Exception {
  StorageException(this.code, [this.cause]);
  final String code;
  final Object? cause;

  @override
  String toString() => 'StorageException($code, $cause)';
}

class ChallengeRepository {
  ChallengeRepository(this._db, this._snapshotWriter);

  final AppDatabase _db;
  final WidgetSnapshotWriter _snapshotWriter;
  final _uuid = const Uuid();

  Future<Challenge?> getLatestChallenge() async {
    final rows = await (_db.select(_db.challenges)
          ..orderBy([(t) => OrderingTerm.desc(t.startAt)]))
        .get();
    if (rows.isEmpty) return null;
    return rows.first;
  }

  Future<Challenge?> getActiveChallenge() async {
    return (_db.select(_db.challenges)
          ..where((t) => t.status.equals(ChallengeStatus.active.value)))
        .getSingleOrNull();
  }

  Future<UserSettingsRow> getSettings() async {
    final row = await (_db.select(_db.userSettings)).getSingleOrNull();
    if (row != null) return row;
    await _db.into(_db.userSettings).insert(
          UserSettingsCompanion.insert(
            targetDaysDefault: 42,
            notificationsEnabled: false,
            theme: 'system',
            schemaVersion: 1,
            hasOnboarded: false,
          ),
          mode: InsertMode.insertOrIgnore,
        );
    return (_db.select(_db.userSettings)).getSingle();
  }

  Future<void> setHasOnboarded(bool value) async {
    await (_db.update(_db.userSettings)).write(
      UserSettingsCompanion(
        hasOnboarded: Value(value),
      ),
    );
  }

  Future<void> setNotificationsEnabled(bool value) async {
    await (_db.update(_db.userSettings)).write(
      UserSettingsCompanion(
        notificationsEnabled: Value(value),
      ),
    );
  }

  Future<void> setTheme(String theme) async {
    await (_db.update(_db.userSettings)).write(
      UserSettingsCompanion(theme: Value(theme)),
    );
  }

  /// T7: keep newest [startAt] active, mark others failed.
  Future<void> repairDuplicateActive() async {
    final actives = await (_db.select(_db.challenges)
          ..where((t) => t.status.equals(ChallengeStatus.active.value))
          ..orderBy([(t) => OrderingTerm.desc(t.startAt)]))
        .get();
    if (actives.length <= 1) return;
    final keep = actives.first;
    final now = DateTime.now();
    for (final c in actives.skip(1)) {
      await (_db.update(_db.challenges)..where((t) => t.id.equals(c.id))).write(
        ChallengesCompanion(
          status: Value(ChallengeStatus.failed.value),
          endedAt: Value(now),
        ),
      );
    }
    await _writeSnapshot(keep, now);
  }

  /// Debug only: advance [lastCommittedElapsed] for active challenge.
  Future<void> debugAdvanceDays(int days) async {
    if (!kDebugMode) return;
    assert(days > 0 && days <= 42);
    final c = await getActiveChallenge();
    if (c == null) return;
    final next = (c.lastCommittedElapsed + days).clamp(0, c.targetDays);
    await (_db.update(_db.challenges)..where((t) => t.id.equals(c.id))).write(
      ChallengesCompanion(lastCommittedElapsed: Value(next)),
    );
    await refreshProgressOnForeground(DateTime.now());
  }

  ChallengeProgress progressFor(Challenge c, DateTime now) {
    final status = ChallengeStatus.fromString(c.status);
    var stored = c.lastCommittedElapsed;
    if (status == ChallengeStatus.active) {
      final elapsed = elapsedDaysFromStart(c.startAt, now);
      stored = stored > elapsed ? stored : elapsed;
    }
    final stage = stageIndex(stored, c.targetDays);
    return ChallengeProgress(
      challengeId: c.id,
      status: status,
      targetDays: c.targetDays,
      dayIndex: stored,
      stageIndex: stage,
      remainingDays: remainingDays(stored, c.targetDays),
      label: dayLabel(stored),
      abstinenceDefinition: c.abstinenceDefinition,
    );
  }

  Future<ChallengeProgress?> currentProgress(DateTime now) async {
    final c = await getLatestChallenge();
    if (c == null) return null;
    return progressFor(c, now);
  }

  Future<Challenge> startNewChallenge({
    required int targetDays,
    required String abstinenceDefinition,
  }) async {
    if (targetDays < QuivowConstants.minTargetDays ||
        targetDays > QuivowConstants.maxTargetDays) {
      throw StorageException('VALIDATION_TARGET_DAYS');
    }
    final active = await getActiveChallenge();
    if (active != null) {
      throw StorageException('CHALLENGE_NOT_ACTIVE');
    }
    final id = _uuid.v4();
    final now = DateTime.now();
    try {
      await _db.transaction(() async {
        await _db.into(_db.challenges).insert(
              ChallengesCompanion.insert(
                id: id,
                startAt: now,
                targetDays: targetDays,
                status: ChallengeStatus.active.value,
                abstinenceDefinition: abstinenceDefinition,
                lastCommittedElapsed: 0,
              ),
            );
      });
      final row = await (_db.select(_db.challenges)
            ..where((t) => t.id.equals(id)))
          .getSingle();
      await _writeSnapshot(row, now);
      await syncNotificationsIfEnabled();
      return row;
    } catch (e) {
      throw StorageException('STORAGE_WRITE_FAILED', e);
    }
  }

  Future<void> recordFailure({
    required String challengeId,
    List<String> tags = const [],
    String? note,
    int? stressLevel,
  }) async {
    final c = await (_db.select(_db.challenges)
          ..where((t) => t.id.equals(challengeId)))
        .getSingleOrNull();
    if (c == null || c.status != ChallengeStatus.active.value) {
      return;
    }
    if (note != null && note.length > QuivowConstants.failureNoteMaxLength) {
      throw StorageException('VALIDATION_NOTE');
    }
    final now = DateTime.now();
    try {
      await _db.transaction(() async {
        await _db.into(_db.failureEvents).insert(
              FailureEventsCompanion.insert(
                id: _uuid.v4(),
                challengeId: challengeId,
                at: now,
                tagsJson: encodeTags(tags),
                note: Value(note),
                stressLevel: Value(stressLevel),
              ),
            );
        await (_db.update(_db.challenges)..where((t) => t.id.equals(challengeId)))
            .write(
          ChallengesCompanion(
            status: Value(ChallengeStatus.failed.value),
            endedAt: Value(now),
          ),
        );
      });
      final updated = await (_db.select(_db.challenges)
            ..where((t) => t.id.equals(challengeId)))
          .getSingle();
      await _writeSnapshot(updated, now);
      await NotificationService.instance.cancelAll();
    } catch (e) {
      throw StorageException('STORAGE_WRITE_FAILED', e);
    }
  }

  Future<void> refreshProgressOnForeground(DateTime now) async {
    final c = await getActiveChallenge();
    if (c == null) return;
    final elapsed = elapsedDaysFromStart(c.startAt, now);
    var stored = c.lastCommittedElapsed;
    if (elapsed > stored) stored = elapsed;
    var status = c.status;
    DateTime? endedAt = c.endedAt;
    if (stored >= c.targetDays) {
      status = ChallengeStatus.completed.value;
      endedAt = now;
    }
    await (_db.update(_db.challenges)..where((t) => t.id.equals(c.id))).write(
      ChallengesCompanion(
        lastCommittedElapsed: Value(stored),
        status: Value(status),
        endedAt: Value(endedAt),
      ),
    );
    final updated = await (_db.select(_db.challenges)
          ..where((t) => t.id.equals(c.id)))
        .getSingle();
    await _writeSnapshot(updated, now);
    final updatedStatus = ChallengeStatus.fromString(updated.status);
    if (updatedStatus == ChallengeStatus.completed) {
      await NotificationService.instance.cancelAll();
    } else {
      await syncNotificationsIfEnabled();
    }
  }

  Future<List<FailureEvent>> recentFailureEvents({int limit = 20}) async {
    return (_db.select(_db.failureEvents)
          ..orderBy([(t) => OrderingTerm.desc(t.at)])
          ..limit(limit))
        .get();
  }

  Future<void> upsertDailyMoodNote({
    required String challengeId,
    required DateTime date,
    required String note,
  }) async {
    final normalizedDate = _normalizeLocalDate(date);
    final trimmedNote = note.trim();
    if (trimmedNote.length > QuivowConstants.dailyMoodNoteMaxLength) {
      throw StorageException('VALIDATION_DAILY_MOOD_NOTE');
    }
    try {
      if (trimmedNote.isEmpty) {
        await (_db.delete(_db.dailyMoodNotes)
              ..where(
                (t) =>
                    t.challengeId.equals(challengeId) &
                    t.date.equals(normalizedDate),
              ))
            .go();
        return;
      }
      final existing = await (_db.select(_db.dailyMoodNotes)
            ..where(
              (t) =>
                  t.challengeId.equals(challengeId) &
                  t.date.equals(normalizedDate),
            ))
          .getSingleOrNull();
      final now = DateTime.now();
      if (existing == null) {
        await _db.into(_db.dailyMoodNotes).insert(
              DailyMoodNotesCompanion.insert(
                id: _uuid.v4(),
                challengeId: challengeId,
                date: normalizedDate,
                note: trimmedNote,
                createdAt: now,
                updatedAt: now,
              ),
            );
        return;
      }
      await (_db.update(_db.dailyMoodNotes)..where((t) => t.id.equals(existing.id)))
          .write(
        DailyMoodNotesCompanion(
          note: Value(trimmedNote),
          updatedAt: Value(now),
        ),
      );
    } catch (e) {
      throw StorageException('STORAGE_WRITE_FAILED', e);
    }
  }

  Future<DailyMoodNote?> getDailyMoodNote({
    required String challengeId,
    required DateTime date,
  }) async {
    final normalizedDate = _normalizeLocalDate(date);
    return (_db.select(_db.dailyMoodNotes)
          ..where(
            (t) =>
                t.challengeId.equals(challengeId) &
                t.date.equals(normalizedDate),
          ))
        .getSingleOrNull();
  }

  Future<List<DailyMoodNote>> listDailyMoodNotes({
    required String challengeId,
    int limit = 50,
  }) async {
    return (_db.select(_db.dailyMoodNotes)
          ..where((t) => t.challengeId.equals(challengeId))
          ..orderBy([(t) => OrderingTerm.desc(t.date)])
          ..limit(limit))
        .get();
  }

  Future<restart_domain.RestartSummary> buildRestartSummary() async {
    final events = await recentFailureEvents(limit: 5);
    return restart_domain.buildRestartSummary(
      events
          .map((e) => (tags: decodeTags(e.tagsJson)))
          .toList(),
    );
  }

  Future<void> deleteAllData() async {
    await _db.transaction(() async {
      await _db.delete(_db.failureEvents).go();
      await _db.delete(_db.challenges).go();
    });
    await _snapshotWriter.write(
      WidgetSnapshot.none(),
    );
  }

  Future<void> _writeSnapshot(Challenge c, DateTime now) async {
    final p = progressFor(c, now);
    final snap = WidgetSnapshot(
      schemaVersion: 1,
      updatedAt: now.toIso8601String(),
      challengeId: c.id,
      status: p.status.value,
      dayIndex: p.dayIndex,
      targetDays: p.targetDays,
      stageIndex: p.stageIndex,
      remainingDays: p.remainingDays,
      label: p.label,
      widgetMessage: _widgetMessage(p.status),
    );
    await _snapshotWriter.write(snap);
  }

  String? _widgetMessage(ChallengeStatus status) {
    return switch (status) {
      ChallengeStatus.active => null,
      ChallengeStatus.failed => '다시 시작하기',
      ChallengeStatus.completed => '완료했어요',
    };
  }

  Future<void> syncNotificationsIfEnabled() async {
    final settings = await getSettings();
    if (!settings.notificationsEnabled) return;
    await NotificationService.instance.scheduleDailyReminder();
  }

  DateTime _normalizeLocalDate(DateTime source) {
    return DateTime(source.year, source.month, source.day);
  }
}
