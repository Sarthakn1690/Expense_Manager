import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../providers/state_examples.dart';
import 'add_expense_screen.dart';
import 'history_screen.dart';
import '../models/expense.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ExpenseProvider>().loadExpenses());
    Future.microtask(() => context.read<ExpenseProvider>().refreshSummary());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => provider.refreshSummary(),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Local Summary Card
            _buildSummaryCard(
              title: 'Local Total (SQFLite)',
              amount: provider.totalLocalExpense,
              color: Colors.indigo,
            ),
            
            // Backend Summary Card
            _buildSummaryCard(
              title: 'Backend Total (Python API)',
              amount: (provider.apiSummary['total'] ?? 0).toDouble(),
              color: Colors.green,
              isBackend: true,
            ),

            const Divider(),
            
            // State Management Examples (InheritedWidget & Riverpod)
            const InheritedWidgetExample(),
            const RiverpodExample(),

            const SizedBox(height: 20),
            
            ElevatedButton.icon(
              icon: const Icon(Icons.history),
              label: const Text('View History'),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.of(context).push<Expense>(
            MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
          );
          if (result != null) {
            provider.addExpense(result);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryCard({required String title, required double amount, required Color color, bool isBackend = false}) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(colors: [color.withOpacity(0.8), color]),
        ),
        child: Column(
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('\$${amount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
            if (isBackend) ...[
              const SizedBox(height: 10),
              const Text('Includes Analytics from pandas', style: TextStyle(color: Colors.white70, fontSize: 12)),
            ]
          ],
        ),
      ),
    );
  }
}
