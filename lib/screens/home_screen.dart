import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../utils/formatters.dart';
import '../widgets/summary_card.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> _transactions = [];

  double _total(TransactionType type) => _transactions
      .where((t) => t.type == type)
      .fold(0, (sum, t) => sum + t.amount);

  Future<void> _openAddScreen() async {
    final added = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (added == null || !mounted) return;
    setState(() => _transactions.insert(0, added));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Holiday Budget')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SummaryCard(
              income: _total(TransactionType.income),
              expense: _total(TransactionType.expense),
            ),
            Expanded(
              child: _transactions.isEmpty
                  ? const Center(child: Text('No transactions yet'))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 88),
                      itemCount: _transactions.length,
                      itemBuilder: (context, index) {
                        final item = _transactions[index];
                        final sign = item.isIncome ? '+' : '-';
                        return ListTile(
                          title: Text(item.title),
                          subtitle: Text(
                            '${item.category.label} · ${formatDate(item.date)}',
                          ),
                          trailing: Text(
                            '$sign${formatMoney(item.amount)}',
                            style: TextStyle(
                              color: item.isIncome
                                  ? colors.primary
                                  : colors.error,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
