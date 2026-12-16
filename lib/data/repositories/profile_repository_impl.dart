import 'package:drift/drift.dart';

import '../../domain/entities/profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../local/database.dart';
import '../local/daos/profile_dao.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._dao);

  final ProfileDao _dao;

  ProfileEntity _toEntity(Profile p) => ProfileEntity(
        id: p.id,
        workspaceId: p.workspaceId,
        name: p.name,
        profileType: p.profileType,
        currency: p.currency,
        isDefault: p.isDefault,
      );

  @override
  Future<List<ProfileEntity>> listProfiles(String workspaceId) async {
    return (await _dao.getByWorkspace(workspaceId)).map(_toEntity).toList();
  }

  @override
  Stream<List<ProfileEntity>> watchProfiles(String workspaceId) {
    return _dao
        .watchByWorkspace(workspaceId)
        .map((rows) => rows.map(_toEntity).toList());
  }

  @override
  Future<ProfileEntity?> getDefaultProfile(String workspaceId) async {
    final p = await _dao.getDefault(workspaceId);
    return p == null ? null : _toEntity(p);
  }

  @override
  Future<ProfileEntity> createProfile({
    required String workspaceId,
    required String name,
    required String profileType,
    required String currency,
    bool isDefault = false,
  }) async {
    final id = await _dao.create(
      workspaceId: workspaceId,
      name: name,
      profileType: profileType,
      currency: currency,
      isDefault: isDefault,
    );
    final p = await _dao.getById(id);
    return _toEntity(p!);
  }

  @override
  Future<void> updateProfile(ProfileEntity profile) {
    return _dao.updateProfile(
      ProfilesCompanion(
        id: Value(profile.id),
        name: Value(profile.name),
        profileType: Value(profile.profileType),
        currency: Value(profile.currency),
        isDefault: Value(profile.isDefault),
      ),
    );
  }

  @override
  Future<void> archiveProfile(String profileId) => _dao.softDelete(profileId);
}
