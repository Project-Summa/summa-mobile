import '../../domain/entities/transaction.dart';

abstract interface class TransactionRepository {
  Future<List<TransactionEntity>> listTransactions(
    String workspaceId, {
    String? profileId,
    String? accountId,
    String? transactionType,
    DateTime? from,
    DateTime? to,
    int limit = 50,
  });
  Stream<List<TransactionEntity>> watchTransactions(
    String workspaceId, {
    String? profileId,
    int limit = 50,
  });
  Future<TransactionEntity> createTransaction(TransactionEntity txn);
  Future<void> updateTransaction(TransactionEntity txn);
  Future<void> deleteTransaction(String transactionId);
}
