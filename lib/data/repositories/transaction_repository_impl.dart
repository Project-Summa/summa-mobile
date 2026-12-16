import 'package:drift/drift.dart';

import '../../domain/entities/transaction.dart';
import '../local/database.dart';
import '../local/daos/transaction_dao.dart';
import 'transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  TransactionRepositoryImpl(this._dao);

  final TransactionDao _dao;

  TransactionEntity _toEntity(Transaction t) => TransactionEntity(
        id: t.id,
        workspaceId: t.workspaceId,
        profileId: t.profileId,
        accountId: t.accountId,
        transferAccountId: t.transferAccountId,
        categoryId: t.categoryId,
        amountMinor: t.amountMinor,
        currency: t.currency,
        transactionType: t.transactionType,
        note: t.note,
        merchant: t.merchant,
        occurredAt: t.occurredAt,
      );

  @override
  Future<List<TransactionEntity>> listTransactions(
    String workspaceId, {
    String? profileId,
    String? accountId,
    String? transactionType,
    DateTime? from,
    DateTime? to,
    int limit = 50,
  }) async {
    final rows = await _dao.getByWorkspace(
      workspaceId,
      profileId: profileId,
      accountId: accountId,
      transactionType: transactionType,
      from: from,
      to: to,
      limit: limit,
    );
    return rows.map(_toEntity).toList();
  }

  @override
  Stream<List<TransactionEntity>> watchTransactions(
    String workspaceId, {
    String? profileId,
    int limit = 50,
  }) {
    return _dao
        .watchByWorkspace(workspaceId, profileId: profileId, limit: limit)
        .map((rows) => rows.map(_toEntity).toList());
  }

  @override
  Future<TransactionEntity> createTransaction(TransactionEntity txn) async {
    final id = await _dao.create(
      TransactionsCompanion.insert(
        workspaceId: txn.workspaceId,
        profileId: txn.profileId,
        accountId: txn.accountId,
        transferAccountId: Value(txn.transferAccountId),
        categoryId: Value(txn.categoryId),
        amountMinor: txn.amountMinor,
        currency: txn.currency,
        transactionType: txn.transactionType,
        note: Value(txn.note),
        merchant: Value(txn.merchant),
        occurredAt: txn.occurredAt,
        deviceId: txn.workspaceId,
      ),
    );
    final row = await _dao.getById(id);
    return _toEntity(row!);
  }

  @override
  Future<void> updateTransaction(TransactionEntity txn) {
    return _dao.updateTransaction(
      TransactionsCompanion(
        id: Value(txn.id),
        accountId: Value(txn.accountId),
        transferAccountId: Value(txn.transferAccountId),
        categoryId: Value(txn.categoryId),
        amountMinor: Value(txn.amountMinor),
        currency: Value(txn.currency),
        transactionType: Value(txn.transactionType),
        note: Value(txn.note),
        merchant: Value(txn.merchant),
        occurredAt: Value(txn.occurredAt),
      ),
    );
  }

  @override
  Future<void> deleteTransaction(String transactionId) =>
      _dao.softDelete(transactionId);
}
