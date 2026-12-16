import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';

part 'attachment_dao.g.dart';

@DriftAccessor(tables: [Attachments])
class AttachmentDao extends DatabaseAccessor<AppDatabase>
    with _$AttachmentDaoMixin {
  AttachmentDao(super.db);

  Future<List<Attachment>> getByTransaction(String transactionId) {
    return (select(attachments)
          ..where((a) =>
              a.transactionId.equals(transactionId) & a.deletedAt.isNull()))
        .get();
  }

  Future<String> create(AttachmentsCompanion entry) async {
    final id = entry.id.present ? entry.id.value : const Uuid().v4();
    await into(attachments).insert(entry.copyWith(id: Value(id)));
    return id;
  }

  Future<void> softDelete(String id) {
    return (update(attachments)..where((a) => a.id.equals(id))).write(
      AttachmentsCompanion(
        deletedAt: Value(DateTime.now().toUtc()),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }
}
