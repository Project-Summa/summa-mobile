import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

part 'transaction_split_dao.g.dart';

@DriftAccessor(tables: [TransactionSplits])
class TransactionSplitDao extends DatabaseAccessor<AppDatabase>
    with _$TransactionSplitDaoMixin {
  TransactionSplitDao(super.db);

  Future<List<TransactionSplit>> getByTransaction(String transactionId) {
    return (select(transactionSplits)
          ..where((s) =>
              s.transactionId.equals(transactionId) & s.deletedAt.isNull()))
        .get();
  }

  Future<String> create(TransactionSplitsCompanion entry) async {
    final id = entry.id.present ? entry.id.value : const Uuid().v4();
    await into(transactionSplits).insert(entry.copyWith(id: Value(id)));
    return id;
  }

  Future<void> softDelete(String id) {
    return (update(transactionSplits)..where((s) => s.id.equals(id))).write(
      TransactionSplitsCompanion(
        deletedAt: Value(DateTime.now().toUtc()),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }
}
