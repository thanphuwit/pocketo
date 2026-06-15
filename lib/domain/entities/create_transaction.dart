class CreateTransactionRequest {
  final int walletId;
  final String type;
  final double amount;
  final int? categoryId;
  final String title;
  final String? note;
  final DateTime transactionDate;

  const CreateTransactionRequest({
    required this.walletId,
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.title,
    required this.note,
    required this.transactionDate,
  });
}
