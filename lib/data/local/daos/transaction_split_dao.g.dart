// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_split_dao.dart';

// ignore_for_file: type=lint
mixin _$TransactionSplitDaoMixin on DatabaseAccessor<AppDatabase> {
  $TransactionSplitsTable get transactionSplits =>
      attachedDatabase.transactionSplits;
  TransactionSplitDaoManager get managers => TransactionSplitDaoManager(this);
}

class TransactionSplitDaoManager {
  final _$TransactionSplitDaoMixin _db;
  TransactionSplitDaoManager(this._db);
  $$TransactionSplitsTableTableManager get transactionSplits =>
      $$TransactionSplitsTableTableManager(
        _db.attachedDatabase,
        _db.transactionSplits,
      );
}
