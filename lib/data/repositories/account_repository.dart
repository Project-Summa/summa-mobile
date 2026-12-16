import '../../domain/entities/account.dart';

abstract interface class AccountRepository {
  Future<List<AccountEntity>> listAccounts(String workspaceId);
  Stream<List<AccountEntity>> watchAccounts(String workspaceId);
  Future<AccountEntity> createAccount({
    required String workspaceId,
    String? profileId,
    required String name,
    required String accountType,
    required String currency,
    int initialBalanceMinor = 0,
    bool isDefault = false,
    bool includeInNetWorth = true,
  });
  Future<void> archiveAccount(String accountId);
  Future<int> getBalanceMinor(String accountId);
  Future<int> getNetWorthMinor(String workspaceId);
}
