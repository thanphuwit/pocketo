enum Category { food, transport, shop }

class Transaction {
  final String id;
  final String type;
  final String category;
  final String title;
  final double amount;
  final DateTime timestamp;

  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.timestamp,
    required this.type,
    required this.category,
  });
}
