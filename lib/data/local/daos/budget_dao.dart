import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

part 'budget_dao.g.dart';

@DriftAccessor(tables: [Budgets, Transactions])
class BudgetDao extends DatabaseAccessor<AppDatabase>
    with _$BudgetDaoMixin {
  BudgetDao(super.db);

  Future<List<Budget>> getByProfile(String workspaceId, String profileId) {
    return (select(budgets)
          ..where((b) =>
              b.workspaceId.equals(workspaceId) &
              b.profileId.equals(profileId) &
              b.deletedAt.isNull()))
        .get();
  }

  Future<Budget?> getById(String id) {
    return (select(budgets)
          ..where((b) => b.id.equals(id) & b.deletedAt.isNull()))
        .getSingleOrNull();
  }

  Future<String> create(BudgetsCompanion entry) async {
    final id = entry.id.present ? entry.id.value : const Uuid().v4();
    await into(budgets).insert(entry.copyWith(id: Value(id)));
    return id;
  }

  Future<void> updateBudget(BudgetsCompanion entry) {
    return (update(budgets)..where((b) => b.id.equals(entry.id.value)))
        .write(entry.copyWith(updatedAt: Value(DateTime.now().toUtc())));
  }

  Future<void> softDelete(String id) {
    return (update(budgets)..where((b) => b.id.equals(id))).write(
      BudgetsCompanion(
        deletedAt: Value(DateTime.now().toUtc()),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  /// Sum of expense amounts in [start, end) for the budget scope.
  Future<int> getSpentMinor(
    Budget budget, {
    required DateTime start,
    required DateTime end,
  }) async {
    final query = select(transactions)
      ..where((t) =>
          t.deletedAt.isNull() &
          t.workspaceId.equals(budget.workspaceId) &
          t.profileId.equals(budget.profileId) &
          t.transactionType.equals('expense') &
          t.occurredAt.isBiggerOrEqualValue(start) &
          t.occurredAt.isSmallerThanValue(end));
    if (budget.categoryId != null) {
      query.where((t) => t.categoryId.equals(budget.categoryId!));
    }
    final rows = await query.get();
    return rows.fold<int>(0, (sum, t) => sum + t.amountMinor);
  }
}
