import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

part 'workspace_dao.g.dart';

@DriftAccessor(tables: [Workspaces])
class WorkspaceDao extends DatabaseAccessor<AppDatabase>
    with _$WorkspaceDaoMixin {
  WorkspaceDao(super.db);

  Future<Workspace> getOrCreateDefault({
    String name = 'My Workspace',
    String currency = 'EUR',
    String? deviceId,
  }) async {
    final existing = await (select(workspaces)
          ..where((w) => w.deletedAt.isNull())
          ..limit(1))
        .getSingleOrNull();
    if (existing != null) return existing;

    final id = const Uuid().v4();
    await into(workspaces).insert(
      WorkspacesCompanion.insert(
        id: Value(id),
        name: name,
        currency: currency,
        deviceId: deviceId ?? id,
      ),
    );
    return (select(workspaces)..where((w) => w.id.equals(id))).getSingle();
  }

  Future<List<Workspace>> getAll() {
    return (select(workspaces)
          ..where((w) => w.deletedAt.isNull())
          ..orderBy([(w) => OrderingTerm.asc(w.createdAt)]))
        .get();
  }

  Future<Workspace?> getById(String id) {
    return (select(workspaces)
          ..where((w) => w.id.equals(id) & w.deletedAt.isNull()))
        .getSingleOrNull();
  }

  Future<void> softDelete(String id) {
    return (update(workspaces)..where((w) => w.id.equals(id))).write(
      WorkspacesCompanion(
        deletedAt: Value(DateTime.now().toUtc()),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }
}
