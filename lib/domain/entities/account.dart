class AccountEntity {
  const AccountEntity({
    required this.id,
    required this.workspaceId,
    required this.profileId,
    required this.name,
    required this.accountType,
    required this.currency,
    required this.initialBalanceMinor,
    required this.isDefault,
    required this.includeInNetWorth,
  });

  final String id;
  final String workspaceId;
  final String? profileId;
  final String name;
  final String accountType; // cash | bank | credit | savings | loan | investment | other
  final String currency;
  final int initialBalanceMinor;
  final bool isDefault;
  final bool includeInNetWorth;
}
