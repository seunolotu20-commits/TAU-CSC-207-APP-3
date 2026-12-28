String formatMoney(double amount) {
  final parts = amount.abs().toStringAsFixed(2).split('.');
  // Adds a comma before every group of three digits.
  final whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+$)'),
    (_) => ',',
  );
  final sign = amount <= -0.005 ? '-' : '';
  return '$sign₦$whole.${parts[1]}';
}

String formatDate(DateTime date) => '${date.day}/${date.month}/${date.year}';
