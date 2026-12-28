enum TransactionType { income, expense }

enum Category {
  food('Food'),
  transport('Transport'),
  data('Data'),
  allowance('Allowance'),
  other('Other');

  const Category(this.label);

  final String label;
}

class Transaction {
  const Transaction({
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  final String title;
  final double amount;
  final TransactionType type;
  final Category category;
  final DateTime date;

  bool get isIncome => type == TransactionType.income;
}
