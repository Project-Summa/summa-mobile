class TransactionEntity {
  const TransactionEntity({
    required this.id,
    required this.workspaceId,
    required this.profileId,
    required this.accountId,
    required this.transferAccountId,
    required this.categoryId,
    required this.amountMinor,
    required this.currency,
    required this.transactionType,
    required this.note,
    required this.merchant,
    required this.occurredAt,
  });

  final String id;
  final String workspaceId;
  final String profileId;
  final String accountId;
  final String? transferAccountId;
  final String? categoryId;
  final int amountMinor;
  final String currency;
  final String transactionType; // expense | income | transfer
  final String? note;
  final String? merchant;
  final DateTime occurredAt;
}
