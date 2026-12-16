class CategoryEntity {
  const CategoryEntity({
    required this.id,
    required this.workspaceId,
    required this.profileId,
    required this.name,
    required this.icon,
    required this.color,
    required this.categoryType,
    required this.isDefault,
    required this.sortOrder,
  });

  final String id;
  final String workspaceId;
  final String? profileId;
  final String name;
  final String icon;
  final String color;
  final String categoryType; // expense | income
  final bool isDefault;
  final int sortOrder;
}
