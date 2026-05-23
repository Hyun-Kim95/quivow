import 'package:drift/drift.dart';

class Challenges extends Table {
  TextColumn get id => text()();
  DateTimeColumn get startAt => dateTime()();
  IntColumn get targetDays => integer()();
  TextColumn get status => text()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  TextColumn get abstinenceDefinition => text()();
  IntColumn get lastCommittedElapsed => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class FailureEvents extends Table {
  TextColumn get id => text()();
  TextColumn get challengeId => text()();
  DateTimeColumn get at => dateTime()();
  TextColumn get tagsJson => text()();
  TextColumn get note => text().nullable()();
  IntColumn get stressLevel => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('UserSettingsRow')
class UserSettings extends Table {
  IntColumn get id => integer()();
  IntColumn get targetDaysDefault => integer()();
  BoolColumn get notificationsEnabled => boolean()();
  TextColumn get theme => text()();
  IntColumn get schemaVersion => integer()();
  BoolColumn get hasOnboarded => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
