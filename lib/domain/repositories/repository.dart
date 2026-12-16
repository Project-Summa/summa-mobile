/// Repository contracts live in the domain layer (pure Dart).
/// Implementations live in `data/repositories/`.
library;

/// Marker for repositories that operate on a single local workspace.
abstract class WorkspaceScoped {
  String get workspaceId;
}
