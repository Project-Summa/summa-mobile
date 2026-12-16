import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

part 'account_dao.g.dart';

@DriftAccessor(tables: [Accounts, Transactions])
class AccountDao extends DatabaseAccessor<AppDatabase>
    with _$AccountDaoMixin {
  AccountDao(super.db);

  Future<List<Account>> getByWorkspace(String workspaceId) {
    return (select(accounts)
          ..where((a) =>
              a.workspaceId.equals(workspaceId) & a.deletedAt.isNull())
          ..orderBy([
            (a) => OrderingTerm.asc(a.sortOrder),
            (a) => OrderingTerm.asc(a.name),
          ]))
        .get();
  }

  Stream<List<Account>> watchByWorkspace(String workspaceId) {
    return (select(accounts)
          ..where((a) =>
              a.workspaceId.equals(workspaceId) & a.deletedAt.isNull())
          ..orderBy([
            (a) => OrderingTerm.asc(a.sortOrder),
            (a) => OrderingTerm.asc(a.name),
          ]))
        .watch();
  }

  Future<Account?> getById(String id) {
    return (select(accounts)
          ..where((a) => a.id.equals(id) & a.deletedAt.isNull()))
        .getSingleOrNull();
  }

  Future<String> create(AccountsCompanion entry) async {
    final id = entry.id.present ? entry.id.value : const Uuid().v4();
    await into(accounts).insert(entry.copyWith(id: Value(id)));
    return id;
  }

  Future<void> updateAccount(AccountsCompanion entry) {
    return (update(accounts)..where((a) => a.id.equals(entry.id.value))).write(
      entry.copyWith(updatedAt: Value(DateTime.now().toUtc())),
    );
  }

  /// balance = initial + income - expenses - transfers out + transfers in
  Future<int> getBalanceMinor(String accountId) async {
    final account = await (select(accounts)
          ..where((a) => a.id.equals(accountId)))
        .getSingleOrNull();
    if (account == null) return 0;

    var balance = account.initialBalanceMinor;
    final rows = await (select(transactions)
          ..where((t) =>
              t.deletedAt.isNull() &
              (t.accountId.equals(accountId) |
                  t.transferAccountId.equals(accountId))))
        .get();

    for (final t in rows) {
      if (t.transactionType == 'income' && t.accountId == accountId) {
        balance += t.amountMinor;
      } else if (t.transactionType == 'expense' && t.accountId == accountId) {
        balance -= t.amountMinor;
      } else if (t.transactionType == 'transfer') {
        if (t.accountId == accountId) balance -= t.amountMinor;
        if (t.transferAccountId == accountId) balance += t.amountMinor;
      }
    }
    return balance;
  }

  Future<int> getNetWorthMinor(String workspaceId) async {
    final rows = await (select(accounts)
          ..where((a) =>
              a.workspaceId.equals(workspaceId) &
              a.deletedAt.isNull() &
              a.includeInNetWorth.equals(true)))
        .get();
    var total = 0;
    for (final a in rows) {
      total += await getBalanceMinor(a.id);
    }
    return total;
  }

  Future<void> archive(String id) {
    return (update(accounts)..where((a) => a.id.equals(id))).write(
      AccountsCompanion(
        deletedAt: Value(DateTime.now().toUtc()),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }
}
