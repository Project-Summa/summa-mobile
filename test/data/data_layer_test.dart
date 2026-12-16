import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:summa_mobile/data/bootstrap.dart';
import 'package:summa_mobile/data/local/database.dart';
import 'package:summa_mobile/data/local/daos/account_dao.dart';
import 'package:summa_mobile/data/local/daos/category_dao.dart';
import 'package:summa_mobile/data/local/daos/profile_dao.dart';
import 'package:summa_mobile/data/local/daos/transaction_dao.dart';
import 'package:summa_mobile/data/local/daos/workspace_dao.dart';
import 'package:summa_mobile/data/repositories/profile_repository_impl.dart';
import 'package:summa_mobile/data/repositories/transaction_repository_impl.dart';
import 'package:summa_mobile/data/repositories/workspace_repository_impl.dart';
import 'package:summa_mobile/domain/entities/transaction.dart';

AppDatabase _memoryDb() => AppDatabase.forTesting(NativeDatabase.memory());

void main() {
  late AppDatabase db;

  setUp(() => db = _memoryDb());
  tearDown(() => db.close());

  group('bootstrap', () {
    test('creates workspace, default profile and seed categories', () async {
      await ensureLocalBootstrap(db);
      final ws = await WorkspaceDao(db).getAll();
      expect(ws, hasLength(1));
      final profiles = await ProfileDao(db).getByWorkspace(ws.single.id);
      expect(profiles, hasLength(1));
      expect(profiles.single.isDefault, isTrue);
      final cats = await CategoryDao(db).getByWorkspace(ws.single.id);
      expect(cats.length, greaterThanOrEqualTo(10));
    });

    test('bootstrap is idempotent', () async {
      await ensureLocalBootstrap(db);
      await ensureLocalBootstrap(db);
      expect(await WorkspaceDao(db).getAll(), hasLength(1));
    });
  });

  group('AccountDao balance', () {
    test('income, expense and transfer affect balance correctly', () async {
      await ensureLocalBootstrap(db);
      final wsId = (await WorkspaceDao(db).getAll()).single.id;
      final profileId = (await ProfileDao(db).getByWorkspace(wsId)).single.id;

      final accountDao = AccountDao(db);
      final cash = await accountDao.create(AccountsCompanion.insert(
        workspaceId: wsId,
        name: 'Cash',
        accountType: 'cash',
        currency: 'EUR',
        initialBalanceMinor: const Value(10000),
        deviceId: wsId,
      ));
      final savings = await accountDao.create(AccountsCompanion.insert(
        workspaceId: wsId,
        name: 'Savings',
        accountType: 'savings',
        currency: 'EUR',
        initialBalanceMinor: const Value(0),
        deviceId: wsId,
      ));

      final txnDao = TransactionDao(db);
      Future<void> add(String type, int amount,
          {String? transferTo, String? categoryId}) {
        return txnDao.create(TransactionsCompanion.insert(
          workspaceId: wsId,
          profileId: profileId,
          accountId: cash,
          transferAccountId: Value(transferTo),
          categoryId: Value(categoryId),
          amountMinor: amount,
          currency: 'EUR',
          transactionType: type,
          occurredAt: DateTime.utc(2026, 1, 1),
          deviceId: wsId,
        ));
      }

      await add('income', 5000);
      await add('expense', 2500);
      await add('transfer', 1000, transferTo: savings);

      // 10000 + 5000 - 2500 - 1000 = 11500
      expect(await accountDao.getBalanceMinor(cash), 11500);
      expect(await accountDao.getBalanceMinor(savings), 1000);
      expect(await accountDao.getNetWorthMinor(wsId), 12500);
    });
  });

  group('repositories', () {
    test('profile create/list/archive', () async {
      await ensureLocalBootstrap(db);
      final repo = ProfileRepositoryImpl(ProfileDao(db));
      final wsId = await WorkspaceRepositoryImpl(WorkspaceDao(db))
          .getOrCreateDefaultWorkspaceId();

      final created = await repo.createProfile(
        workspaceId: wsId,
        name: 'Family',
        profileType: 'household',
        currency: 'EUR',
      );
      expect(created.name, 'Family');
      final list = await repo.listProfiles(wsId);
      expect(list, hasLength(2));

      await repo.archiveProfile(created.id);
      expect(await repo.listProfiles(wsId), hasLength(1));
    });

    test('transaction CRUD through repository', () async {
      await ensureLocalBootstrap(db);
      final wsId = await WorkspaceRepositoryImpl(WorkspaceDao(db))
          .getOrCreateDefaultWorkspaceId();
      final profileId = (await ProfileDao(db).getByWorkspace(wsId)).single.id;
      final accountId = await AccountDao(db).create(AccountsCompanion.insert(
        workspaceId: wsId,
        name: 'Checking',
        accountType: 'bank',
        currency: 'EUR',
        deviceId: wsId,
      ));
      final repo = TransactionRepositoryImpl(TransactionDao(db));

      final t = await repo.createTransaction(TransactionEntity(
        id: '',
        workspaceId: wsId,
        profileId: profileId,
        accountId: accountId,
        transferAccountId: null,
        categoryId: null,
        amountMinor: 999,
        currency: 'EUR',
        transactionType: 'expense',
        note: 'test',
        merchant: null,
        occurredAt: DateTime.utc(2026, 2, 1),
      ));
      expect(t.id, isNotEmpty);

      final listed = await repo.listTransactions(wsId);
      expect(listed, hasLength(1));

      await repo.deleteTransaction(t.id);
      expect(await repo.listTransactions(wsId), isEmpty);
    });
  });
}
