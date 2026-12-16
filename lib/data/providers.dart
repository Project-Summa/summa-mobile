import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'local/database.dart';
import 'local/daos/account_dao.dart';
import 'local/daos/budget_dao.dart';
import 'local/daos/category_dao.dart';
import 'local/daos/profile_dao.dart';
import 'local/daos/transaction_dao.dart';
import 'local/daos/workspace_dao.dart';
import 'repositories/account_repository_impl.dart';
import 'repositories/category_repository_impl.dart';
import 'repositories/profile_repository_impl.dart';
import 'repositories/transaction_repository_impl.dart';
import 'repositories/workspace_repository_impl.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final workspaceDaoProvider =
    Provider((ref) => WorkspaceDao(ref.watch(databaseProvider)));
final profileDaoProvider =
    Provider((ref) => ProfileDao(ref.watch(databaseProvider)));
final accountDaoProvider =
    Provider((ref) => AccountDao(ref.watch(databaseProvider)));
final categoryDaoProvider =
    Provider((ref) => CategoryDao(ref.watch(databaseProvider)));
final transactionDaoProvider =
    Provider((ref) => TransactionDao(ref.watch(databaseProvider)));
final budgetDaoProvider =
    Provider((ref) => BudgetDao(ref.watch(databaseProvider)));

final workspaceRepositoryProvider = Provider(
  (ref) => WorkspaceRepositoryImpl(ref.watch(workspaceDaoProvider)),
);
final profileRepositoryProvider = Provider(
  (ref) => ProfileRepositoryImpl(ref.watch(profileDaoProvider)),
);
final accountRepositoryProvider = Provider(
  (ref) => AccountRepositoryImpl(ref.watch(accountDaoProvider)),
);
final categoryRepositoryProvider = Provider(
  (ref) => CategoryRepositoryImpl(
    ref.watch(databaseProvider),
    ref.watch(categoryDaoProvider),
  ),
);
final transactionRepositoryProvider = Provider(
  (ref) => TransactionRepositoryImpl(ref.watch(transactionDaoProvider)),
);
