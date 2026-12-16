import 'package:drift/drift.dart';

import '../../domain/entities/account.dart';
import '../local/database.dart';
import '../local/daos/account_dao.dart';
import 'account_repository.dart';

class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl(this._dao);

  final AccountDao _dao;

  AccountEntity _toEntity(Account a) => AccountEntity(
        id: a.id,
        workspaceId: a.workspaceId,
        profileId: a.profileId,
        name: a.name,
        accountType: a.accountType,
        currency: a.currency,
        initialBalanceMinor: a.initialBalanceMinor,
        isDefault: a.isDefault,
        includeInNetWorth: a.includeInNetWorth,
      );

  @override
  Future<List<AccountEntity>> listAccounts(String workspaceId) async {
    return (await _dao.getByWorkspace(workspaceId)).map(_toEntity).toList();
  }

  @override
  Stream<List<AccountEntity>> watchAccounts(String workspaceId) {
    return _dao
        .watchByWorkspace(workspaceId)
        .map((rows) => rows.map(_toEntity).toList());
  }

  @override
  Future<AccountEntity> createAccount({
    required String workspaceId,
    String? profileId,
    required String name,
    required String accountType,
    required String currency,
    int initialBalanceMinor = 0,
    bool isDefault = false,
    bool includeInNetWorth = true,
  }) async {
    final id = await _dao.create(
      AccountsCompanion.insert(
        workspaceId: workspaceId,
        profileId: Value(profileId),
        name: name,
        accountType: accountType,
        currency: currency,
        initialBalanceMinor: Value(initialBalanceMinor),
        isDefault: Value(isDefault),
        includeInNetWorth: Value(includeInNetWorth),
        deviceId: workspaceId,
      ),
    );
    final a = await _dao.getById(id);
    return _toEntity(a!);
  }

  @override
  Future<void> archiveAccount(String accountId) => _dao.archive(accountId);

  @override
  Future<int> getBalanceMinor(String accountId) =>
      _dao.getBalanceMinor(accountId);

  @override
  Future<int> getNetWorthMinor(String workspaceId) =>
      _dao.getNetWorthMinor(workspaceId);
}
