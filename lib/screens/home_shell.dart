import 'package:flutter/material.dart';

import '../data/transaction_store.dart';
import '../models/transaction.dart';
import '../theme.dart';
import 'add_transaction_screen.dart';
import 'dashboard_screen.dart';
import 'stats_screen.dart';

/// Holds the shared transaction list and the bottom navigation.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  List<Transaction> _txns = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await TransactionStore.instance.getAll();
    if (mounted) setState(() => _txns = items);
  }

  Future<void> _delete(Transaction t) async {
    if (t.id != null) {
      await TransactionStore.instance.delete(t.id!);
      await _load();
    }
  }

  Future<void> _addTransaction() async {
    final added = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (added == true) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['HisabPisab', 'Statistics'];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[_index],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: IndexedStack(
        index: _index,
        children: [
          DashboardScreen(transactions: _txns, onDelete: _delete),
          StatsScreen(transactions: _txns),
        ],
      ),
      floatingActionButton: _index == 0
          ? FloatingActionButton(
              onPressed: _addTransaction,
              backgroundColor: MonetraColors.violet,
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        backgroundColor: MonetraColors.surface,
        indicatorColor: MonetraColors.violet.withValues(alpha: 0.3),
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline),
            selectedIcon: Icon(Icons.pie_chart),
            label: 'Stats',
          ),
        ],
      ),
    );
  }
}
