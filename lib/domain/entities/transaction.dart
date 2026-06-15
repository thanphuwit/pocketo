class WalletTransaction {
  final int id;
  final int walletId;
  final String type;
  final double amount;
  final int categoryId;
  final String title;
  final String? note;
  final DateTime transactionDate;
  final String createdBy;

  const WalletTransaction({
    required this.id,
    required this.walletId,
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.title,
    required this.note,
    required this.transactionDate,
    required this.createdBy,
  });

  factory WalletTransaction.fromJson(Map<String, dynamic> json) {
    return WalletTransaction(
      id: json['id'],
      walletId: json['wallet_id'],
      type: json['type'],
      amount: json['amount'],
      categoryId: json['category_id'],
      title: json['title'],
      note: json['note'],
      transactionDate: DateTime.parse(json['transaction_date']),
      createdBy: json['created_by'],
    );
  }
}
