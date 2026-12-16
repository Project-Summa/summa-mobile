import 'package:drift/drift.dart';

import '../../domain/entities/category.dart';
import '../local/database.dart';
import '../local/daos/category_dao.dart';
import '../local/seed.dart';
import 'category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  CategoryRepositoryImpl(this._db, this._dao);

  final AppDatabase _db;
  final CategoryDao _dao;

  CategoryEntity _toEntity(Category c) => CategoryEntity(
        id: c.id,
        workspaceId: c.workspaceId,
        profileId: c.profileId,
        name: c.name,
        icon: c.icon,
        color: c.color,
        categoryType: c.categoryType,
        isDefault: c.isDefault,
        sortOrder: c.sortOrder,
      );

  @override
  Future<List<CategoryEntity>> listCategories(String workspaceId) async {
    return (await _dao.getByWorkspace(workspaceId)).map(_toEntity).toList();
  }

  @override
  Stream<List<CategoryEntity>> watchCategories(String workspaceId) {
    return _dao
        .watchByWorkspace(workspaceId)
        .map((rows) => rows.map(_toEntity).toList());
  }

  @override
  Future<List<CategoryEntity>> listByType(
      String workspaceId, String categoryType) async {
    return (await _dao.getByType(workspaceId, categoryType))
        .map(_toEntity)
        .toList();
  }

  @override
  Future<CategoryEntity> createCategory({
    required String workspaceId,
    String? profileId,
    required String name,
    required String icon,
    required String color,
    required String categoryType,
    bool isDefault = false,
    int sortOrder = 0,
  }) async {
    final id = await _dao.create(
      CategoriesCompanion.insert(
        workspaceId: workspaceId,
        profileId: Value(profileId),
        name: name,
        icon: icon,
        color: color,
        categoryType: categoryType,
        isDefault: Value(isDefault),
        sortOrder: Value(sortOrder),
        deviceId: workspaceId,
      ),
    );
    final c = await (_db.select(_db.categories)
          ..where((t) => t.id.equals(id)))
        .getSingle();
    return _toEntity(c);
  }

  @override
  Future<void> archiveCategory(String categoryId) => _dao.archive(categoryId);

  /// Seeds defaults if the workspace has none (called at bootstrap).
  Future<void> ensureSeeded(String workspaceId, {String? profileId}) =>
      seedDefaultCategories(_db, workspaceId, profileId: profileId);
}
