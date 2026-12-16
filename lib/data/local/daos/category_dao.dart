import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

part 'category_dao.g.dart';

@DriftAccessor(tables: [Categories])
class CategoryDao extends DatabaseAccessor<AppDatabase>
    with _$CategoryDaoMixin {
  CategoryDao(super.db);

  Future<List<Category>> getByWorkspace(String workspaceId) {
    return (select(categories)
          ..where((c) =>
              c.workspaceId.equals(workspaceId) & c.deletedAt.isNull())
          ..orderBy([
            (c) => OrderingTerm.asc(c.sortOrder),
            (c) => OrderingTerm.asc(c.name),
          ]))
        .get();
  }

  Stream<List<Category>> watchByWorkspace(String workspaceId) {
    return (select(categories)
          ..where((c) =>
              c.workspaceId.equals(workspaceId) & c.deletedAt.isNull())
          ..orderBy([
            (c) => OrderingTerm.asc(c.sortOrder),
            (c) => OrderingTerm.asc(c.name),
          ]))
        .watch();
  }

  Future<List<Category>> getByType(String workspaceId, String categoryType) {
    return (select(categories)
          ..where((c) =>
              c.workspaceId.equals(workspaceId) &
              c.categoryType.equals(categoryType) &
              c.deletedAt.isNull())
          ..orderBy([(c) => OrderingTerm.asc(c.sortOrder)]))
        .get();
  }

  Future<String> create(CategoriesCompanion entry) async {
    final id = entry.id.present ? entry.id.value : const Uuid().v4();
    await into(categories).insert(entry.copyWith(id: Value(id)));
    return id;
  }

  Future<void> updateCategory(CategoriesCompanion entry) {
    return (update(categories)..where((c) => c.id.equals(entry.id.value)))
        .write(entry.copyWith(updatedAt: Value(DateTime.now().toUtc())));
  }

  Future<void> archive(String id) {
    return (update(categories)..where((c) => c.id.equals(id))).write(
      CategoriesCompanion(
        deletedAt: Value(DateTime.now().toUtc()),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }
}
