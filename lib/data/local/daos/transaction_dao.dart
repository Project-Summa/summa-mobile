import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

part 'transaction_dao.g.dart';

@DriftAccessor(tables: [Transactions])
class TransactionDao extends DatabaseAccessor<AppDatabase>
    with _$TransactionDaoMixin {
  TransactionDao(super.db);

  Future<List<Transaction>> getByWorkspace(
    String workspaceId, {
    String? profileId,
    String? accountId,
    String? transactionType,
    DateTime? from,
    DateTime? to,
    int limit = 50,
  }) {
    final query = select(transactions)
      ..where((t) => t.workspaceId.equals(workspaceId) & t.deletedAt.isNull());
    if (profileId != null) {
      query.where((t) => t.profileId.equals(profileId));
    }
    if (accountId != null) {
      query.where(
          (t) => t.accountId.equals(accountId) | t.transferAccountId.equals(accountId));
    }
    if (transactionType != null) {
      query.where((t) => t.transactionType.equals(transactionType));
    }
    if (from != null) {
      query.where((t) => t.occurredAt.isBiggerOrEqualValue(from));
    }
    if (to != null) {
      query.where((t) => t.occurredAt.isSmallerThanValue(to));
    }
    query
      ..orderBy([(t) => OrderingTerm.desc(t.occurredAt)])
      ..limit(limit);
    return query.get();
  }

  Stream<List<Transaction>> watchByWorkspace(
    String workspaceId, {
    String? profileId,
    int limit = 50,
  }) {
    final query = select(transactions)
      ..where((t) => t.workspaceId.equals(workspaceId) & t.deletedAt.isNull());
    if (profileId != null) {
      query.where((t) => t.profileId.equals(profileId));
    }
    query
      ..orderBy([(t) => OrderingTerm.desc(t.occurredAt)])
      ..limit(limit);
    return query.watch();
  }

  Future<Transaction?> getById(String id) {
    return (select(transactions)
          ..where((t) => t.id.equals(id) & t.deletedAt.isNull()))
        .getSingleOrNull();
  }

  Future<String> create(TransactionsCompanion entry) async {
    final id = entry.id.present ? entry.id.value : const Uuid().v4();
    await into(transactions).insert(entry.copyWith(id: Value(id)));
    return id;
  }

  Future<void> updateTransaction(TransactionsCompanion entry) {
    return (update(transactions)..where((t) => t.id.equals(entry.id.value)))
        .write(entry.copyWith(updatedAt: Value(DateTime.now().toUtc())));
  }

  Future<void> softDelete(String id) {
    return (update(transactions)..where((t) => t.id.equals(id))).write(
      TransactionsCompanion(
        deletedAt: Value(DateTime.now().toUtc()),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }
}
