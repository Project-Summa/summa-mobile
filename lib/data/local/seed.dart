import 'package:drift/drift.dart';

import 'database.dart';

/// Default categories seeded once per workspace (Phase 1 feature spec).
Future<void> seedDefaultCategories(
  AppDatabase db,
  String workspaceId, {
  String? profileId,
}) async {
  final existing = await (db.select(db.categories)
        ..where((c) => c.workspaceId.equals(workspaceId)))
        .get();
  if (existing.isNotEmpty) return;

  Future<void> add(String name, String type, String icon, String color,
      int sortOrder) async {
    await db.into(db.categories).insert(
          CategoriesCompanion.insert(
            workspaceId: workspaceId,
            profileId: Value(profileId),
            name: name,
            icon: icon,
            color: color,
            categoryType: type,
            isDefault: const Value(true),
            sortOrder: Value(sortOrder),
            deviceId: workspaceId,
          ),
        );
  }

  var i = 0;
  await add('Food & Dining', 'expense', 'restaurant', '#FF7043', i++);
  await add('Groceries', 'expense', 'shopping_basket', '#66BB6A', i++);
  await add('Transport', 'expense', 'directions_car', '#42A5F5', i++);
  await add('Housing', 'expense', 'home', '#AB47BC', i++);
  await add('Utilities', 'expense', 'bolt', '#FFA726', i++);
  await add('Health', 'expense', 'favorite', '#EF5350', i++);
  await add('Entertainment', 'expense', 'movie', '#5C6BC0', i++);
  await add('Shopping', 'expense', 'shopping_bag', '#26A69A', i++);
  await add('Other Expense', 'expense', 'more_horiz', '#78909C', i++);

  await add('Salary', 'income', 'payments', '#2E7D32', i++);
  await add('Freelance', 'income', 'laptop_mac', '#00897B', i++);
  await add('Investment', 'income', 'show_chart', '#1565C0', i++);
  await add('Gift', 'income', 'redeem', '#D81B60', i++);
  await add('Other Income', 'income', 'add_circle', '#546E7A', i++);
}
