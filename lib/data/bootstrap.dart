import 'local/database.dart';
import 'local/daos/profile_dao.dart';
import 'local/daos/workspace_dao.dart';
import 'local/seed.dart';

/// Phase 1 first-launch bootstrap (Milestone 1.2):
/// 1. Ensure a single Workspace exists
/// 2. Ensure a default Profile exists
/// 3. Seed default categories
Future<void> ensureLocalBootstrap(AppDatabase db) async {
  final ws = await WorkspaceDao(db).getOrCreateDefault(
    name: 'My Workspace',
    currency: 'EUR',
  );

  final profileDao = ProfileDao(db);
  var profile = await profileDao.getDefault(ws.id);
  profile ??= (await profileDao.getById(
    await profileDao.create(
      workspaceId: ws.id,
      name: 'Personal',
      profileType: 'personal',
      currency: ws.currency,
      isDefault: true,
    ),
  ))!;

  await seedDefaultCategories(db, ws.id, profileId: profile.id);
}
