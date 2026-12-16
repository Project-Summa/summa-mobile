abstract interface class WorkspaceRepository {
  /// Single local workspace; created on first call (Phase 1).
  Future<String> getOrCreateDefaultWorkspaceId();
  Future<List<String>> listWorkspaceIds();
}
