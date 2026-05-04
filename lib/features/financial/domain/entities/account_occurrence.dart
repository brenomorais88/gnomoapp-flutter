enum AccountOccurrenceStatus {
  pending,
  paid,
}

class AccountOccurrence {
  const AccountOccurrence({
    required this.id,
    required this.accountId,
    required this.titleSnapshot,
    required this.valueSnapshot,
    required this.dueDate,
    required this.status,
  });

  final String id;
  final String accountId;
  final String titleSnapshot;
  final double valueSnapshot;
  final DateTime dueDate;
  final AccountOccurrenceStatus status;
}
