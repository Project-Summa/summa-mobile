import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

part 'profile_dao.g.dart';

@DriftAccessor(tables: [Profiles])
class ProfileDao extends DatabaseAccessor<AppDatabase>
    with _$ProfileDaoMixin {
  ProfileDao(super.db);

  Future<List<Profile>> getByWorkspace(String workspaceId) {
    return (select(profiles)
          ..where((p) =>
              p.workspaceId.equals(workspaceId) & p.deletedAt.isNull())
          ..orderBy([(p) => OrderingTerm.asc(p.name)]))
        .get();
  }

  Stream<List<Profile>> watchByWorkspace(String workspaceId) {
    return (select(profiles)
          ..where((p) =>
              p.workspaceId.equals(workspaceId) & p.deletedAt.isNull())
          ..orderBy([(p) => OrderingTerm.asc(p.name)]))
        .watch();
  }

  Future<Profile?> getDefault(String workspaceId) {
    return (select(profiles)
          ..where((p) =>
              p.workspaceId.equals(workspaceId) &
              p.isDefault.equals(true) &
              p.deletedAt.isNull()))
        .getSingleOrNull();
  }

  Future<Profile?> getById(String id) {
    return (select(profiles)
          ..where((p) => p.id.equals(id) & p.deletedAt.isNull()))
        .getSingleOrNull();
  }

  Future<String> create({
    required String workspaceId,
    required String name,
    required String profileType,
    required String currency,
    bool isDefault = false,
  }) async {
    final id = const Uuid().v4();
    await into(profiles).insert(
      ProfilesCompanion.insert(
        id: Value(id),
        workspaceId: workspaceId,
        name: name,
        profileType: Value(profileType),
        currency: currency,
        isDefault: Value(isDefault),
        deviceId: id,
      ),
    );
    return id;
  }

  Future<void> updateProfile(ProfilesCompanion entry) {
    return (update(profiles)..where((p) => p.id.equals(entry.id.value))).write(
      entry.copyWith(updatedAt: Value(DateTime.now().toUtc())),
    );
  }

  Future<void> softDelete(String id) {
    return (update(profiles)..where((p) => p.id.equals(id))).write(
      ProfilesCompanion(
        deletedAt: Value(DateTime.now().toUtc()),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }
}
