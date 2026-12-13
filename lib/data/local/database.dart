import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/constants.dart';

part 'database.g.dart';

/// Local SQLite database (ADR-003). Schema matches
/// `summa-docs/docs/phase-0/02_DATABASE.md` and phase-1/03_DATABASE_IMPLEMENTATION.md.
@DriftDatabase(tables: [
  Workspaces,
  Profiles,
  Accounts,
  Categories,
  Transactions,
  TransactionSplits,
  Budgets,
  Attachments,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    return driftDatabase(
      name: AppConstants.dbName,
      native: DriftNativeOptions(
        databaseDirectory: () => getApplicationDocumentsDirectory(),
      ),
    );
  });
}

/// Common sync-friendly columns (present in Phase 1 for forward compatibility).
mixin SyncColumns on Table {
  TextColumn get id => text().clientDefault(() => _uuidV4())();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  TextColumn get deviceId => text()();
}

String _uuidV4() => const Uuid().v4();

@DataClassName('Workspace')
class Workspaces extends Table {
  TextColumn get id => text().clientDefault(() => _uuidV4())();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get currency => text().withLength(min: 3, max: 3)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Profile')
class Profiles extends Table {
  TextColumn get id => text().clientDefault(() => _uuidV4())();
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get profileType => text().withDefault(const Constant('personal'))();
  TextColumn get currency => text().withLength(min: 3, max: 3)();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Account')
class Accounts extends Table {
  TextColumn get id => text().clientDefault(() => _uuidV4())();
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get profileId => text().references(Profiles, #id).nullable()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get accountType => text()();
  TextColumn get currency => text().withLength(min: 3, max: 3)();
  IntColumn get initialBalanceMinor => integer().withDefault(const Constant(0))();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get includeInNetWorth => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Category')
class Categories extends Table {
  TextColumn get id => text().clientDefault(() => _uuidV4())();
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get profileId => text().references(Profiles, #id).nullable()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get icon => text().withLength(min: 1, max: 50)();
  TextColumn get color => text().withLength(min: 4, max: 9)();
  TextColumn get categoryType => text()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Transaction')
class Transactions extends Table {
  TextColumn get id => text().clientDefault(() => _uuidV4())();
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get profileId => text().references(Profiles, #id)();
  TextColumn get accountId => text().references(Accounts, #id)();
  TextColumn get transferAccountId => text().references(Accounts, #id).nullable()();
  TextColumn get categoryId => text().references(Categories, #id).nullable()();
  IntColumn get amountMinor => integer()();
  TextColumn get currency => text().withLength(min: 3, max: 3)();
  TextColumn get transactionType => text()();
  TextColumn get note => text().nullable()();
  TextColumn get merchant => text().nullable()();
  DateTimeColumn get occurredAt => dateTime()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TransactionSplit')
class TransactionSplits extends Table {
  TextColumn get id => text().clientDefault(() => _uuidV4())();
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get transactionId => text().references(Transactions, #id)();
  TextColumn get profileId => text().references(Profiles, #id)();
  IntColumn get amountMinor => integer()();
  BoolColumn get isSettled => boolean().withDefault(const Constant(false))();
  DateTimeColumn get settledAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Budget')
class Budgets extends Table {
  TextColumn get id => text().clientDefault(() => _uuidV4())();
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get profileId => text().references(Profiles, #id)();
  TextColumn get categoryId => text().references(Categories, #id).nullable()();
  IntColumn get amountMinor => integer()();
  TextColumn get currency => text().withLength(min: 3, max: 3)();
  TextColumn get period => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Attachment')
class Attachments extends Table {
  TextColumn get id => text().clientDefault(() => _uuidV4())();
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get transactionId => text().references(Transactions, #id)();
  TextColumn get fileName => text()();
  TextColumn get mimeType => text()();
  TextColumn get localPath => text()();
  IntColumn get fileSize => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}
