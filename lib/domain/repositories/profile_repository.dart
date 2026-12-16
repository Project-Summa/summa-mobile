import '../entities/profile.dart';

abstract interface class ProfileRepository {
  Future<List<ProfileEntity>> listProfiles(String workspaceId);
  Stream<List<ProfileEntity>> watchProfiles(String workspaceId);
  Future<ProfileEntity?> getDefaultProfile(String workspaceId);
  Future<ProfileEntity> createProfile({
    required String workspaceId,
    required String name,
    required String profileType,
    required String currency,
    bool isDefault = false,
  });
  Future<void> updateProfile(ProfileEntity profile);
  Future<void> archiveProfile(String profileId);
}
