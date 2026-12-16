import '../../domain/repositories/workspace_repository.dart';
import '../local/daos/workspace_dao.dart';

class WorkspaceRepositoryImpl implements WorkspaceRepository {
  WorkspaceRepositoryImpl(this._dao);

  final WorkspaceDao _dao;

  @override
  Future<String> getOrCreateDefaultWorkspaceId() async {
    final ws = await _dao.getOrCreateDefault();
    return ws.id;
  }

  @override
  Future<List<String>> listWorkspaceIds() async {
    final rows = await _dao.getAll();
    return rows.map((r) => r.id).toList();
  }
}
