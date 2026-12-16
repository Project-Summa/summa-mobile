/// Domain model for Profile (pure Dart, no drift).
class ProfileEntity {
  const ProfileEntity({
    required this.id,
    required this.workspaceId,
    required this.name,
    required this.profileType,
    required this.currency,
    required this.isDefault,
  });

  final String id;
  final String workspaceId;
  final String name;
  final String profileType; // personal | household
  final String currency;
  final bool isDefault;
}
