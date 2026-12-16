import '../../domain/entities/category.dart';

abstract interface class CategoryRepository {
  Future<List<CategoryEntity>> listCategories(String workspaceId);
  Stream<List<CategoryEntity>> watchCategories(String workspaceId);
  Future<List<CategoryEntity>> listByType(String workspaceId, String categoryType);
  Future<CategoryEntity> createCategory({
    required String workspaceId,
    String? profileId,
    required String name,
    required String icon,
    required String color,
    required String categoryType,
    bool isDefault = false,
    int sortOrder = 0,
  });
  Future<void> archiveCategory(String categoryId);
}
