// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ChallengesTable extends Challenges
    with TableInfo<$ChallengesTable, Challenge> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChallengesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetDaysMeta = const VerificationMeta(
    'targetDays',
  );
  @override
  late final GeneratedColumn<int> targetDays = GeneratedColumn<int>(
    'target_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _abstinenceDefinitionMeta =
      const VerificationMeta('abstinenceDefinition');
  @override
  late final GeneratedColumn<String> abstinenceDefinition =
      GeneratedColumn<String>(
        'abstinence_definition',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _lastCommittedElapsedMeta =
      const VerificationMeta('lastCommittedElapsed');
  @override
  late final GeneratedColumn<int> lastCommittedElapsed = GeneratedColumn<int>(
    'last_committed_elapsed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startAt,
    targetDays,
    status,
    endedAt,
    abstinenceDefinition,
    lastCommittedElapsed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'challenges';
  @override
  VerificationContext validateIntegrity(
    Insertable<Challenge> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('target_days')) {
      context.handle(
        _targetDaysMeta,
        targetDays.isAcceptableOrUnknown(data['target_days']!, _targetDaysMeta),
      );
    } else if (isInserting) {
      context.missing(_targetDaysMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('abstinence_definition')) {
      context.handle(
        _abstinenceDefinitionMeta,
        abstinenceDefinition.isAcceptableOrUnknown(
          data['abstinence_definition']!,
          _abstinenceDefinitionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_abstinenceDefinitionMeta);
    }
    if (data.containsKey('last_committed_elapsed')) {
      context.handle(
        _lastCommittedElapsedMeta,
        lastCommittedElapsed.isAcceptableOrUnknown(
          data['last_committed_elapsed']!,
          _lastCommittedElapsedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastCommittedElapsedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Challenge map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Challenge(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_at'],
      )!,
      targetDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_days'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      abstinenceDefinition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}abstinence_definition'],
      )!,
      lastCommittedElapsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_committed_elapsed'],
      )!,
    );
  }

  @override
  $ChallengesTable createAlias(String alias) {
    return $ChallengesTable(attachedDatabase, alias);
  }
}

class Challenge extends DataClass implements Insertable<Challenge> {
  final String id;
  final DateTime startAt;
  final int targetDays;
  final String status;
  final DateTime? endedAt;
  final String abstinenceDefinition;
  final int lastCommittedElapsed;
  const Challenge({
    required this.id,
    required this.startAt,
    required this.targetDays,
    required this.status,
    this.endedAt,
    required this.abstinenceDefinition,
    required this.lastCommittedElapsed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['start_at'] = Variable<DateTime>(startAt);
    map['target_days'] = Variable<int>(targetDays);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['abstinence_definition'] = Variable<String>(abstinenceDefinition);
    map['last_committed_elapsed'] = Variable<int>(lastCommittedElapsed);
    return map;
  }

  ChallengesCompanion toCompanion(bool nullToAbsent) {
    return ChallengesCompanion(
      id: Value(id),
      startAt: Value(startAt),
      targetDays: Value(targetDays),
      status: Value(status),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      abstinenceDefinition: Value(abstinenceDefinition),
      lastCommittedElapsed: Value(lastCommittedElapsed),
    );
  }

  factory Challenge.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Challenge(
      id: serializer.fromJson<String>(json['id']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      targetDays: serializer.fromJson<int>(json['targetDays']),
      status: serializer.fromJson<String>(json['status']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      abstinenceDefinition: serializer.fromJson<String>(
        json['abstinenceDefinition'],
      ),
      lastCommittedElapsed: serializer.fromJson<int>(
        json['lastCommittedElapsed'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startAt': serializer.toJson<DateTime>(startAt),
      'targetDays': serializer.toJson<int>(targetDays),
      'status': serializer.toJson<String>(status),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'abstinenceDefinition': serializer.toJson<String>(abstinenceDefinition),
      'lastCommittedElapsed': serializer.toJson<int>(lastCommittedElapsed),
    };
  }

  Challenge copyWith({
    String? id,
    DateTime? startAt,
    int? targetDays,
    String? status,
    Value<DateTime?> endedAt = const Value.absent(),
    String? abstinenceDefinition,
    int? lastCommittedElapsed,
  }) => Challenge(
    id: id ?? this.id,
    startAt: startAt ?? this.startAt,
    targetDays: targetDays ?? this.targetDays,
    status: status ?? this.status,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    abstinenceDefinition: abstinenceDefinition ?? this.abstinenceDefinition,
    lastCommittedElapsed: lastCommittedElapsed ?? this.lastCommittedElapsed,
  );
  Challenge copyWithCompanion(ChallengesCompanion data) {
    return Challenge(
      id: data.id.present ? data.id.value : this.id,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      targetDays: data.targetDays.present
          ? data.targetDays.value
          : this.targetDays,
      status: data.status.present ? data.status.value : this.status,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      abstinenceDefinition: data.abstinenceDefinition.present
          ? data.abstinenceDefinition.value
          : this.abstinenceDefinition,
      lastCommittedElapsed: data.lastCommittedElapsed.present
          ? data.lastCommittedElapsed.value
          : this.lastCommittedElapsed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Challenge(')
          ..write('id: $id, ')
          ..write('startAt: $startAt, ')
          ..write('targetDays: $targetDays, ')
          ..write('status: $status, ')
          ..write('endedAt: $endedAt, ')
          ..write('abstinenceDefinition: $abstinenceDefinition, ')
          ..write('lastCommittedElapsed: $lastCommittedElapsed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startAt,
    targetDays,
    status,
    endedAt,
    abstinenceDefinition,
    lastCommittedElapsed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Challenge &&
          other.id == this.id &&
          other.startAt == this.startAt &&
          other.targetDays == this.targetDays &&
          other.status == this.status &&
          other.endedAt == this.endedAt &&
          other.abstinenceDefinition == this.abstinenceDefinition &&
          other.lastCommittedElapsed == this.lastCommittedElapsed);
}

class ChallengesCompanion extends UpdateCompanion<Challenge> {
  final Value<String> id;
  final Value<DateTime> startAt;
  final Value<int> targetDays;
  final Value<String> status;
  final Value<DateTime?> endedAt;
  final Value<String> abstinenceDefinition;
  final Value<int> lastCommittedElapsed;
  final Value<int> rowid;
  const ChallengesCompanion({
    this.id = const Value.absent(),
    this.startAt = const Value.absent(),
    this.targetDays = const Value.absent(),
    this.status = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.abstinenceDefinition = const Value.absent(),
    this.lastCommittedElapsed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChallengesCompanion.insert({
    required String id,
    required DateTime startAt,
    required int targetDays,
    required String status,
    this.endedAt = const Value.absent(),
    required String abstinenceDefinition,
    required int lastCommittedElapsed,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startAt = Value(startAt),
       targetDays = Value(targetDays),
       status = Value(status),
       abstinenceDefinition = Value(abstinenceDefinition),
       lastCommittedElapsed = Value(lastCommittedElapsed);
  static Insertable<Challenge> custom({
    Expression<String>? id,
    Expression<DateTime>? startAt,
    Expression<int>? targetDays,
    Expression<String>? status,
    Expression<DateTime>? endedAt,
    Expression<String>? abstinenceDefinition,
    Expression<int>? lastCommittedElapsed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startAt != null) 'start_at': startAt,
      if (targetDays != null) 'target_days': targetDays,
      if (status != null) 'status': status,
      if (endedAt != null) 'ended_at': endedAt,
      if (abstinenceDefinition != null)
        'abstinence_definition': abstinenceDefinition,
      if (lastCommittedElapsed != null)
        'last_committed_elapsed': lastCommittedElapsed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChallengesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? startAt,
    Value<int>? targetDays,
    Value<String>? status,
    Value<DateTime?>? endedAt,
    Value<String>? abstinenceDefinition,
    Value<int>? lastCommittedElapsed,
    Value<int>? rowid,
  }) {
    return ChallengesCompanion(
      id: id ?? this.id,
      startAt: startAt ?? this.startAt,
      targetDays: targetDays ?? this.targetDays,
      status: status ?? this.status,
      endedAt: endedAt ?? this.endedAt,
      abstinenceDefinition: abstinenceDefinition ?? this.abstinenceDefinition,
      lastCommittedElapsed: lastCommittedElapsed ?? this.lastCommittedElapsed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (targetDays.present) {
      map['target_days'] = Variable<int>(targetDays.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (abstinenceDefinition.present) {
      map['abstinence_definition'] = Variable<String>(
        abstinenceDefinition.value,
      );
    }
    if (lastCommittedElapsed.present) {
      map['last_committed_elapsed'] = Variable<int>(lastCommittedElapsed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChallengesCompanion(')
          ..write('id: $id, ')
          ..write('startAt: $startAt, ')
          ..write('targetDays: $targetDays, ')
          ..write('status: $status, ')
          ..write('endedAt: $endedAt, ')
          ..write('abstinenceDefinition: $abstinenceDefinition, ')
          ..write('lastCommittedElapsed: $lastCommittedElapsed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FailureEventsTable extends FailureEvents
    with TableInfo<$FailureEventsTable, FailureEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FailureEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _challengeIdMeta = const VerificationMeta(
    'challengeId',
  );
  @override
  late final GeneratedColumn<String> challengeId = GeneratedColumn<String>(
    'challenge_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stressLevelMeta = const VerificationMeta(
    'stressLevel',
  );
  @override
  late final GeneratedColumn<int> stressLevel = GeneratedColumn<int>(
    'stress_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    challengeId,
    at,
    tagsJson,
    note,
    stressLevel,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'failure_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<FailureEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('challenge_id')) {
      context.handle(
        _challengeIdMeta,
        challengeId.isAcceptableOrUnknown(
          data['challenge_id']!,
          _challengeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challengeIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_tagsJsonMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('stress_level')) {
      context.handle(
        _stressLevelMeta,
        stressLevel.isAcceptableOrUnknown(
          data['stress_level']!,
          _stressLevelMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FailureEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FailureEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      challengeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}challenge_id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      stressLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stress_level'],
      ),
    );
  }

  @override
  $FailureEventsTable createAlias(String alias) {
    return $FailureEventsTable(attachedDatabase, alias);
  }
}

class FailureEvent extends DataClass implements Insertable<FailureEvent> {
  final String id;
  final String challengeId;
  final DateTime at;
  final String tagsJson;
  final String? note;
  final int? stressLevel;
  const FailureEvent({
    required this.id,
    required this.challengeId,
    required this.at,
    required this.tagsJson,
    this.note,
    this.stressLevel,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['challenge_id'] = Variable<String>(challengeId);
    map['at'] = Variable<DateTime>(at);
    map['tags_json'] = Variable<String>(tagsJson);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || stressLevel != null) {
      map['stress_level'] = Variable<int>(stressLevel);
    }
    return map;
  }

  FailureEventsCompanion toCompanion(bool nullToAbsent) {
    return FailureEventsCompanion(
      id: Value(id),
      challengeId: Value(challengeId),
      at: Value(at),
      tagsJson: Value(tagsJson),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      stressLevel: stressLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(stressLevel),
    );
  }

  factory FailureEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FailureEvent(
      id: serializer.fromJson<String>(json['id']),
      challengeId: serializer.fromJson<String>(json['challengeId']),
      at: serializer.fromJson<DateTime>(json['at']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      note: serializer.fromJson<String?>(json['note']),
      stressLevel: serializer.fromJson<int?>(json['stressLevel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'challengeId': serializer.toJson<String>(challengeId),
      'at': serializer.toJson<DateTime>(at),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'note': serializer.toJson<String?>(note),
      'stressLevel': serializer.toJson<int?>(stressLevel),
    };
  }

  FailureEvent copyWith({
    String? id,
    String? challengeId,
    DateTime? at,
    String? tagsJson,
    Value<String?> note = const Value.absent(),
    Value<int?> stressLevel = const Value.absent(),
  }) => FailureEvent(
    id: id ?? this.id,
    challengeId: challengeId ?? this.challengeId,
    at: at ?? this.at,
    tagsJson: tagsJson ?? this.tagsJson,
    note: note.present ? note.value : this.note,
    stressLevel: stressLevel.present ? stressLevel.value : this.stressLevel,
  );
  FailureEvent copyWithCompanion(FailureEventsCompanion data) {
    return FailureEvent(
      id: data.id.present ? data.id.value : this.id,
      challengeId: data.challengeId.present
          ? data.challengeId.value
          : this.challengeId,
      at: data.at.present ? data.at.value : this.at,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      note: data.note.present ? data.note.value : this.note,
      stressLevel: data.stressLevel.present
          ? data.stressLevel.value
          : this.stressLevel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FailureEvent(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('at: $at, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('note: $note, ')
          ..write('stressLevel: $stressLevel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, challengeId, at, tagsJson, note, stressLevel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FailureEvent &&
          other.id == this.id &&
          other.challengeId == this.challengeId &&
          other.at == this.at &&
          other.tagsJson == this.tagsJson &&
          other.note == this.note &&
          other.stressLevel == this.stressLevel);
}

class FailureEventsCompanion extends UpdateCompanion<FailureEvent> {
  final Value<String> id;
  final Value<String> challengeId;
  final Value<DateTime> at;
  final Value<String> tagsJson;
  final Value<String?> note;
  final Value<int?> stressLevel;
  final Value<int> rowid;
  const FailureEventsCompanion({
    this.id = const Value.absent(),
    this.challengeId = const Value.absent(),
    this.at = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.note = const Value.absent(),
    this.stressLevel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FailureEventsCompanion.insert({
    required String id,
    required String challengeId,
    required DateTime at,
    required String tagsJson,
    this.note = const Value.absent(),
    this.stressLevel = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       challengeId = Value(challengeId),
       at = Value(at),
       tagsJson = Value(tagsJson);
  static Insertable<FailureEvent> custom({
    Expression<String>? id,
    Expression<String>? challengeId,
    Expression<DateTime>? at,
    Expression<String>? tagsJson,
    Expression<String>? note,
    Expression<int>? stressLevel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (challengeId != null) 'challenge_id': challengeId,
      if (at != null) 'at': at,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (note != null) 'note': note,
      if (stressLevel != null) 'stress_level': stressLevel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FailureEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? challengeId,
    Value<DateTime>? at,
    Value<String>? tagsJson,
    Value<String?>? note,
    Value<int?>? stressLevel,
    Value<int>? rowid,
  }) {
    return FailureEventsCompanion(
      id: id ?? this.id,
      challengeId: challengeId ?? this.challengeId,
      at: at ?? this.at,
      tagsJson: tagsJson ?? this.tagsJson,
      note: note ?? this.note,
      stressLevel: stressLevel ?? this.stressLevel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (challengeId.present) {
      map['challenge_id'] = Variable<String>(challengeId.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (stressLevel.present) {
      map['stress_level'] = Variable<int>(stressLevel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FailureEventsCompanion(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('at: $at, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('note: $note, ')
          ..write('stressLevel: $stressLevel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyMoodNotesTable extends DailyMoodNotes
    with TableInfo<$DailyMoodNotesTable, DailyMoodNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyMoodNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _challengeIdMeta = const VerificationMeta(
    'challengeId',
  );
  @override
  late final GeneratedColumn<String> challengeId = GeneratedColumn<String>(
    'challenge_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    challengeId,
    date,
    note,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_mood_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyMoodNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('challenge_id')) {
      context.handle(
        _challengeIdMeta,
        challengeId.isAcceptableOrUnknown(
          data['challenge_id']!,
          _challengeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challengeIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {challengeId, date},
  ];
  @override
  DailyMoodNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyMoodNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      challengeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}challenge_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DailyMoodNotesTable createAlias(String alias) {
    return $DailyMoodNotesTable(attachedDatabase, alias);
  }
}

class DailyMoodNote extends DataClass implements Insertable<DailyMoodNote> {
  final String id;
  final String challengeId;
  final DateTime date;
  final String note;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DailyMoodNote({
    required this.id,
    required this.challengeId,
    required this.date,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['challenge_id'] = Variable<String>(challengeId);
    map['date'] = Variable<DateTime>(date);
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DailyMoodNotesCompanion toCompanion(bool nullToAbsent) {
    return DailyMoodNotesCompanion(
      id: Value(id),
      challengeId: Value(challengeId),
      date: Value(date),
      note: Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DailyMoodNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyMoodNote(
      id: serializer.fromJson<String>(json['id']),
      challengeId: serializer.fromJson<String>(json['challengeId']),
      date: serializer.fromJson<DateTime>(json['date']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'challengeId': serializer.toJson<String>(challengeId),
      'date': serializer.toJson<DateTime>(date),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DailyMoodNote copyWith({
    String? id,
    String? challengeId,
    DateTime? date,
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DailyMoodNote(
    id: id ?? this.id,
    challengeId: challengeId ?? this.challengeId,
    date: date ?? this.date,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DailyMoodNote copyWithCompanion(DailyMoodNotesCompanion data) {
    return DailyMoodNote(
      id: data.id.present ? data.id.value : this.id,
      challengeId: data.challengeId.present
          ? data.challengeId.value
          : this.challengeId,
      date: data.date.present ? data.date.value : this.date,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyMoodNote(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, challengeId, date, note, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyMoodNote &&
          other.id == this.id &&
          other.challengeId == this.challengeId &&
          other.date == this.date &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DailyMoodNotesCompanion extends UpdateCompanion<DailyMoodNote> {
  final Value<String> id;
  final Value<String> challengeId;
  final Value<DateTime> date;
  final Value<String> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DailyMoodNotesCompanion({
    this.id = const Value.absent(),
    this.challengeId = const Value.absent(),
    this.date = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyMoodNotesCompanion.insert({
    required String id,
    required String challengeId,
    required DateTime date,
    required String note,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       challengeId = Value(challengeId),
       date = Value(date),
       note = Value(note),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DailyMoodNote> custom({
    Expression<String>? id,
    Expression<String>? challengeId,
    Expression<DateTime>? date,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (challengeId != null) 'challenge_id': challengeId,
      if (date != null) 'date': date,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyMoodNotesCompanion copyWith({
    Value<String>? id,
    Value<String>? challengeId,
    Value<DateTime>? date,
    Value<String>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DailyMoodNotesCompanion(
      id: id ?? this.id,
      challengeId: challengeId ?? this.challengeId,
      date: date ?? this.date,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (challengeId.present) {
      map['challenge_id'] = Variable<String>(challengeId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyMoodNotesCompanion(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserSettingsTable extends UserSettings
    with TableInfo<$UserSettingsTable, UserSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetDaysDefaultMeta = const VerificationMeta(
    'targetDaysDefault',
  );
  @override
  late final GeneratedColumn<int> targetDaysDefault = GeneratedColumn<int>(
    'target_days_default',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
    'theme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hasOnboardedMeta = const VerificationMeta(
    'hasOnboarded',
  );
  @override
  late final GeneratedColumn<bool> hasOnboarded = GeneratedColumn<bool>(
    'has_onboarded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_onboarded" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    targetDaysDefault,
    notificationsEnabled,
    theme,
    schemaVersion,
    hasOnboarded,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('target_days_default')) {
      context.handle(
        _targetDaysDefaultMeta,
        targetDaysDefault.isAcceptableOrUnknown(
          data['target_days_default']!,
          _targetDaysDefaultMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetDaysDefaultMeta);
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notificationsEnabledMeta);
    }
    if (data.containsKey('theme')) {
      context.handle(
        _themeMeta,
        theme.isAcceptableOrUnknown(data['theme']!, _themeMeta),
      );
    } else if (isInserting) {
      context.missing(_themeMeta);
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_schemaVersionMeta);
    }
    if (data.containsKey('has_onboarded')) {
      context.handle(
        _hasOnboardedMeta,
        hasOnboarded.isAcceptableOrUnknown(
          data['has_onboarded']!,
          _hasOnboardedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hasOnboardedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      targetDaysDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_days_default'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      theme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      hasOnboarded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_onboarded'],
      )!,
    );
  }

  @override
  $UserSettingsTable createAlias(String alias) {
    return $UserSettingsTable(attachedDatabase, alias);
  }
}

class UserSettingsRow extends DataClass implements Insertable<UserSettingsRow> {
  final int id;
  final int targetDaysDefault;
  final bool notificationsEnabled;
  final String theme;
  final int schemaVersion;
  final bool hasOnboarded;
  const UserSettingsRow({
    required this.id,
    required this.targetDaysDefault,
    required this.notificationsEnabled,
    required this.theme,
    required this.schemaVersion,
    required this.hasOnboarded,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['target_days_default'] = Variable<int>(targetDaysDefault);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['theme'] = Variable<String>(theme);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['has_onboarded'] = Variable<bool>(hasOnboarded);
    return map;
  }

  UserSettingsCompanion toCompanion(bool nullToAbsent) {
    return UserSettingsCompanion(
      id: Value(id),
      targetDaysDefault: Value(targetDaysDefault),
      notificationsEnabled: Value(notificationsEnabled),
      theme: Value(theme),
      schemaVersion: Value(schemaVersion),
      hasOnboarded: Value(hasOnboarded),
    );
  }

  factory UserSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSettingsRow(
      id: serializer.fromJson<int>(json['id']),
      targetDaysDefault: serializer.fromJson<int>(json['targetDaysDefault']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      theme: serializer.fromJson<String>(json['theme']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      hasOnboarded: serializer.fromJson<bool>(json['hasOnboarded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'targetDaysDefault': serializer.toJson<int>(targetDaysDefault),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'theme': serializer.toJson<String>(theme),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'hasOnboarded': serializer.toJson<bool>(hasOnboarded),
    };
  }

  UserSettingsRow copyWith({
    int? id,
    int? targetDaysDefault,
    bool? notificationsEnabled,
    String? theme,
    int? schemaVersion,
    bool? hasOnboarded,
  }) => UserSettingsRow(
    id: id ?? this.id,
    targetDaysDefault: targetDaysDefault ?? this.targetDaysDefault,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    theme: theme ?? this.theme,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    hasOnboarded: hasOnboarded ?? this.hasOnboarded,
  );
  UserSettingsRow copyWithCompanion(UserSettingsCompanion data) {
    return UserSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      targetDaysDefault: data.targetDaysDefault.present
          ? data.targetDaysDefault.value
          : this.targetDaysDefault,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      theme: data.theme.present ? data.theme.value : this.theme,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      hasOnboarded: data.hasOnboarded.present
          ? data.hasOnboarded.value
          : this.hasOnboarded,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsRow(')
          ..write('id: $id, ')
          ..write('targetDaysDefault: $targetDaysDefault, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('theme: $theme, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('hasOnboarded: $hasOnboarded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    targetDaysDefault,
    notificationsEnabled,
    theme,
    schemaVersion,
    hasOnboarded,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSettingsRow &&
          other.id == this.id &&
          other.targetDaysDefault == this.targetDaysDefault &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.theme == this.theme &&
          other.schemaVersion == this.schemaVersion &&
          other.hasOnboarded == this.hasOnboarded);
}

class UserSettingsCompanion extends UpdateCompanion<UserSettingsRow> {
  final Value<int> id;
  final Value<int> targetDaysDefault;
  final Value<bool> notificationsEnabled;
  final Value<String> theme;
  final Value<int> schemaVersion;
  final Value<bool> hasOnboarded;
  const UserSettingsCompanion({
    this.id = const Value.absent(),
    this.targetDaysDefault = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.theme = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.hasOnboarded = const Value.absent(),
  });
  UserSettingsCompanion.insert({
    this.id = const Value.absent(),
    required int targetDaysDefault,
    required bool notificationsEnabled,
    required String theme,
    required int schemaVersion,
    required bool hasOnboarded,
  }) : targetDaysDefault = Value(targetDaysDefault),
       notificationsEnabled = Value(notificationsEnabled),
       theme = Value(theme),
       schemaVersion = Value(schemaVersion),
       hasOnboarded = Value(hasOnboarded);
  static Insertable<UserSettingsRow> custom({
    Expression<int>? id,
    Expression<int>? targetDaysDefault,
    Expression<bool>? notificationsEnabled,
    Expression<String>? theme,
    Expression<int>? schemaVersion,
    Expression<bool>? hasOnboarded,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetDaysDefault != null) 'target_days_default': targetDaysDefault,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (theme != null) 'theme': theme,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (hasOnboarded != null) 'has_onboarded': hasOnboarded,
    });
  }

  UserSettingsCompanion copyWith({
    Value<int>? id,
    Value<int>? targetDaysDefault,
    Value<bool>? notificationsEnabled,
    Value<String>? theme,
    Value<int>? schemaVersion,
    Value<bool>? hasOnboarded,
  }) {
    return UserSettingsCompanion(
      id: id ?? this.id,
      targetDaysDefault: targetDaysDefault ?? this.targetDaysDefault,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      theme: theme ?? this.theme,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      hasOnboarded: hasOnboarded ?? this.hasOnboarded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (targetDaysDefault.present) {
      map['target_days_default'] = Variable<int>(targetDaysDefault.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (hasOnboarded.present) {
      map['has_onboarded'] = Variable<bool>(hasOnboarded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsCompanion(')
          ..write('id: $id, ')
          ..write('targetDaysDefault: $targetDaysDefault, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('theme: $theme, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('hasOnboarded: $hasOnboarded')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ChallengesTable challenges = $ChallengesTable(this);
  late final $FailureEventsTable failureEvents = $FailureEventsTable(this);
  late final $DailyMoodNotesTable dailyMoodNotes = $DailyMoodNotesTable(this);
  late final $UserSettingsTable userSettings = $UserSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    challenges,
    failureEvents,
    dailyMoodNotes,
    userSettings,
  ];
}

typedef $$ChallengesTableCreateCompanionBuilder =
    ChallengesCompanion Function({
      required String id,
      required DateTime startAt,
      required int targetDays,
      required String status,
      Value<DateTime?> endedAt,
      required String abstinenceDefinition,
      required int lastCommittedElapsed,
      Value<int> rowid,
    });
typedef $$ChallengesTableUpdateCompanionBuilder =
    ChallengesCompanion Function({
      Value<String> id,
      Value<DateTime> startAt,
      Value<int> targetDays,
      Value<String> status,
      Value<DateTime?> endedAt,
      Value<String> abstinenceDefinition,
      Value<int> lastCommittedElapsed,
      Value<int> rowid,
    });

class $$ChallengesTableFilterComposer
    extends Composer<_$AppDatabase, $ChallengesTable> {
  $$ChallengesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetDays => $composableBuilder(
    column: $table.targetDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get abstinenceDefinition => $composableBuilder(
    column: $table.abstinenceDefinition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastCommittedElapsed => $composableBuilder(
    column: $table.lastCommittedElapsed,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChallengesTableOrderingComposer
    extends Composer<_$AppDatabase, $ChallengesTable> {
  $$ChallengesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetDays => $composableBuilder(
    column: $table.targetDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abstinenceDefinition => $composableBuilder(
    column: $table.abstinenceDefinition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastCommittedElapsed => $composableBuilder(
    column: $table.lastCommittedElapsed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChallengesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChallengesTable> {
  $$ChallengesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<int> get targetDays => $composableBuilder(
    column: $table.targetDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get abstinenceDefinition => $composableBuilder(
    column: $table.abstinenceDefinition,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastCommittedElapsed => $composableBuilder(
    column: $table.lastCommittedElapsed,
    builder: (column) => column,
  );
}

class $$ChallengesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChallengesTable,
          Challenge,
          $$ChallengesTableFilterComposer,
          $$ChallengesTableOrderingComposer,
          $$ChallengesTableAnnotationComposer,
          $$ChallengesTableCreateCompanionBuilder,
          $$ChallengesTableUpdateCompanionBuilder,
          (
            Challenge,
            BaseReferences<_$AppDatabase, $ChallengesTable, Challenge>,
          ),
          Challenge,
          PrefetchHooks Function()
        > {
  $$ChallengesTableTableManager(_$AppDatabase db, $ChallengesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChallengesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChallengesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChallengesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<int> targetDays = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String> abstinenceDefinition = const Value.absent(),
                Value<int> lastCommittedElapsed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChallengesCompanion(
                id: id,
                startAt: startAt,
                targetDays: targetDays,
                status: status,
                endedAt: endedAt,
                abstinenceDefinition: abstinenceDefinition,
                lastCommittedElapsed: lastCommittedElapsed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime startAt,
                required int targetDays,
                required String status,
                Value<DateTime?> endedAt = const Value.absent(),
                required String abstinenceDefinition,
                required int lastCommittedElapsed,
                Value<int> rowid = const Value.absent(),
              }) => ChallengesCompanion.insert(
                id: id,
                startAt: startAt,
                targetDays: targetDays,
                status: status,
                endedAt: endedAt,
                abstinenceDefinition: abstinenceDefinition,
                lastCommittedElapsed: lastCommittedElapsed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChallengesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChallengesTable,
      Challenge,
      $$ChallengesTableFilterComposer,
      $$ChallengesTableOrderingComposer,
      $$ChallengesTableAnnotationComposer,
      $$ChallengesTableCreateCompanionBuilder,
      $$ChallengesTableUpdateCompanionBuilder,
      (Challenge, BaseReferences<_$AppDatabase, $ChallengesTable, Challenge>),
      Challenge,
      PrefetchHooks Function()
    >;
typedef $$FailureEventsTableCreateCompanionBuilder =
    FailureEventsCompanion Function({
      required String id,
      required String challengeId,
      required DateTime at,
      required String tagsJson,
      Value<String?> note,
      Value<int?> stressLevel,
      Value<int> rowid,
    });
typedef $$FailureEventsTableUpdateCompanionBuilder =
    FailureEventsCompanion Function({
      Value<String> id,
      Value<String> challengeId,
      Value<DateTime> at,
      Value<String> tagsJson,
      Value<String?> note,
      Value<int?> stressLevel,
      Value<int> rowid,
    });

class $$FailureEventsTableFilterComposer
    extends Composer<_$AppDatabase, $FailureEventsTable> {
  $$FailureEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stressLevel => $composableBuilder(
    column: $table.stressLevel,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FailureEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $FailureEventsTable> {
  $$FailureEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stressLevel => $composableBuilder(
    column: $table.stressLevel,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FailureEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FailureEventsTable> {
  $$FailureEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get stressLevel => $composableBuilder(
    column: $table.stressLevel,
    builder: (column) => column,
  );
}

class $$FailureEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FailureEventsTable,
          FailureEvent,
          $$FailureEventsTableFilterComposer,
          $$FailureEventsTableOrderingComposer,
          $$FailureEventsTableAnnotationComposer,
          $$FailureEventsTableCreateCompanionBuilder,
          $$FailureEventsTableUpdateCompanionBuilder,
          (
            FailureEvent,
            BaseReferences<_$AppDatabase, $FailureEventsTable, FailureEvent>,
          ),
          FailureEvent,
          PrefetchHooks Function()
        > {
  $$FailureEventsTableTableManager(_$AppDatabase db, $FailureEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FailureEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FailureEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FailureEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> challengeId = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> stressLevel = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FailureEventsCompanion(
                id: id,
                challengeId: challengeId,
                at: at,
                tagsJson: tagsJson,
                note: note,
                stressLevel: stressLevel,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String challengeId,
                required DateTime at,
                required String tagsJson,
                Value<String?> note = const Value.absent(),
                Value<int?> stressLevel = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FailureEventsCompanion.insert(
                id: id,
                challengeId: challengeId,
                at: at,
                tagsJson: tagsJson,
                note: note,
                stressLevel: stressLevel,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FailureEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FailureEventsTable,
      FailureEvent,
      $$FailureEventsTableFilterComposer,
      $$FailureEventsTableOrderingComposer,
      $$FailureEventsTableAnnotationComposer,
      $$FailureEventsTableCreateCompanionBuilder,
      $$FailureEventsTableUpdateCompanionBuilder,
      (
        FailureEvent,
        BaseReferences<_$AppDatabase, $FailureEventsTable, FailureEvent>,
      ),
      FailureEvent,
      PrefetchHooks Function()
    >;
typedef $$DailyMoodNotesTableCreateCompanionBuilder =
    DailyMoodNotesCompanion Function({
      required String id,
      required String challengeId,
      required DateTime date,
      required String note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$DailyMoodNotesTableUpdateCompanionBuilder =
    DailyMoodNotesCompanion Function({
      Value<String> id,
      Value<String> challengeId,
      Value<DateTime> date,
      Value<String> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$DailyMoodNotesTableFilterComposer
    extends Composer<_$AppDatabase, $DailyMoodNotesTable> {
  $$DailyMoodNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyMoodNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyMoodNotesTable> {
  $$DailyMoodNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyMoodNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyMoodNotesTable> {
  $$DailyMoodNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DailyMoodNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyMoodNotesTable,
          DailyMoodNote,
          $$DailyMoodNotesTableFilterComposer,
          $$DailyMoodNotesTableOrderingComposer,
          $$DailyMoodNotesTableAnnotationComposer,
          $$DailyMoodNotesTableCreateCompanionBuilder,
          $$DailyMoodNotesTableUpdateCompanionBuilder,
          (
            DailyMoodNote,
            BaseReferences<_$AppDatabase, $DailyMoodNotesTable, DailyMoodNote>,
          ),
          DailyMoodNote,
          PrefetchHooks Function()
        > {
  $$DailyMoodNotesTableTableManager(
    _$AppDatabase db,
    $DailyMoodNotesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyMoodNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyMoodNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyMoodNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> challengeId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyMoodNotesCompanion(
                id: id,
                challengeId: challengeId,
                date: date,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String challengeId,
                required DateTime date,
                required String note,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DailyMoodNotesCompanion.insert(
                id: id,
                challengeId: challengeId,
                date: date,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyMoodNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyMoodNotesTable,
      DailyMoodNote,
      $$DailyMoodNotesTableFilterComposer,
      $$DailyMoodNotesTableOrderingComposer,
      $$DailyMoodNotesTableAnnotationComposer,
      $$DailyMoodNotesTableCreateCompanionBuilder,
      $$DailyMoodNotesTableUpdateCompanionBuilder,
      (
        DailyMoodNote,
        BaseReferences<_$AppDatabase, $DailyMoodNotesTable, DailyMoodNote>,
      ),
      DailyMoodNote,
      PrefetchHooks Function()
    >;
typedef $$UserSettingsTableCreateCompanionBuilder =
    UserSettingsCompanion Function({
      Value<int> id,
      required int targetDaysDefault,
      required bool notificationsEnabled,
      required String theme,
      required int schemaVersion,
      required bool hasOnboarded,
    });
typedef $$UserSettingsTableUpdateCompanionBuilder =
    UserSettingsCompanion Function({
      Value<int> id,
      Value<int> targetDaysDefault,
      Value<bool> notificationsEnabled,
      Value<String> theme,
      Value<int> schemaVersion,
      Value<bool> hasOnboarded,
    });

class $$UserSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetDaysDefault => $composableBuilder(
    column: $table.targetDaysDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasOnboarded => $composableBuilder(
    column: $table.hasOnboarded,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetDaysDefault => $composableBuilder(
    column: $table.targetDaysDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasOnboarded => $composableBuilder(
    column: $table.hasOnboarded,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get targetDaysDefault => $composableBuilder(
    column: $table.targetDaysDefault,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasOnboarded => $composableBuilder(
    column: $table.hasOnboarded,
    builder: (column) => column,
  );
}

class $$UserSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserSettingsTable,
          UserSettingsRow,
          $$UserSettingsTableFilterComposer,
          $$UserSettingsTableOrderingComposer,
          $$UserSettingsTableAnnotationComposer,
          $$UserSettingsTableCreateCompanionBuilder,
          $$UserSettingsTableUpdateCompanionBuilder,
          (
            UserSettingsRow,
            BaseReferences<_$AppDatabase, $UserSettingsTable, UserSettingsRow>,
          ),
          UserSettingsRow,
          PrefetchHooks Function()
        > {
  $$UserSettingsTableTableManager(_$AppDatabase db, $UserSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> targetDaysDefault = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> hasOnboarded = const Value.absent(),
              }) => UserSettingsCompanion(
                id: id,
                targetDaysDefault: targetDaysDefault,
                notificationsEnabled: notificationsEnabled,
                theme: theme,
                schemaVersion: schemaVersion,
                hasOnboarded: hasOnboarded,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int targetDaysDefault,
                required bool notificationsEnabled,
                required String theme,
                required int schemaVersion,
                required bool hasOnboarded,
              }) => UserSettingsCompanion.insert(
                id: id,
                targetDaysDefault: targetDaysDefault,
                notificationsEnabled: notificationsEnabled,
                theme: theme,
                schemaVersion: schemaVersion,
                hasOnboarded: hasOnboarded,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserSettingsTable,
      UserSettingsRow,
      $$UserSettingsTableFilterComposer,
      $$UserSettingsTableOrderingComposer,
      $$UserSettingsTableAnnotationComposer,
      $$UserSettingsTableCreateCompanionBuilder,
      $$UserSettingsTableUpdateCompanionBuilder,
      (
        UserSettingsRow,
        BaseReferences<_$AppDatabase, $UserSettingsTable, UserSettingsRow>,
      ),
      UserSettingsRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ChallengesTableTableManager get challenges =>
      $$ChallengesTableTableManager(_db, _db.challenges);
  $$FailureEventsTableTableManager get failureEvents =>
      $$FailureEventsTableTableManager(_db, _db.failureEvents);
  $$DailyMoodNotesTableTableManager get dailyMoodNotes =>
      $$DailyMoodNotesTableTableManager(_db, _db.dailyMoodNotes);
  $$UserSettingsTableTableManager get userSettings =>
      $$UserSettingsTableTableManager(_db, _db.userSettings);
}
