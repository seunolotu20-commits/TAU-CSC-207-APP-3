import 'package:material_ui/material_ui.dart';

import '../utils/formatters.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.income, required this.expense});

  final double income;
  final double expense;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Balance', style: text.labelLarge),
            Text(formatMoney(income - expense), style: text.headlineLarge),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 16,
              runSpacing: 8,
              children: [
                Text('Income  ${formatMoney(income)}'),
                Text('Expenses  ${formatMoney(expense)}'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
