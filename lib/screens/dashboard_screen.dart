import 'package:flutter/material.dart';

import '../finance_calculator.dart';
import '../models/transaction.dart';
import '../theme.dart';
import '../utils/currency.dart';
import '../utils/nepali_date.dart';
import '../widgets/monetra_card.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

enum Period { daily, weekly, monthly }

class DashboardScreen extends StatefulWidget {
  final List<Transaction> transactions;
  final void Function(Transaction) onDelete;

  const DashboardScreen({
    super.key,
    required this.transactions,
    required this.onDelete,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Period _period = Period.monthly;

  bool _inPeriod(DateTime d) {
    final now = DateTime.now();
    switch (_period) {
      case Period.daily:
        return d.year == now.year && d.month == now.month && d.day == now.day;
      case Period.weekly:
        final monday = DateTime(now.year, now.month, now.day)
            .subtract(Duration(days: now.weekday - 1));
        return !d.isBefore(monday);
      case Period.monthly:
        return d.year == now.year && d.month == now.month;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered =
        widget.transactions.where((t) => _inPeriod(t.date)).toList();
    final income = FinanceCalculator.income(filtered);
    final outcome = FinanceCalculator.outcome(filtered);
    final balance = income - outcome;

    // Group the feed by Bikram Sambat date (insertion order preserved).
    final grouped = <String, List<Transaction>>{};
    for (final t in filtered) {
      grouped.putIfAbsent(nepaliDateLabel(t.date), () => []).add(t);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        // Total balance
        MonetraCard(
          color: MonetraColors.violet,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Total Balance',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              Text(
                formatNpr(balance),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Income / Outcome
        Row(
          children: [
            Expanded(
              child: SummaryCard(
                label: 'Income',
                amount: income,
                color: MonetraColors.income,
                icon: Icons.south_west,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SummaryCard(
                label: 'Outcome',
                amount: outcome,
                color: MonetraColors.expense,
                icon: Icons.north_east,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        _PeriodSelector(
          period: _period,
          onChanged: (p) => setState(() => _period = p),
        ),
        const SizedBox(height: 16),

        if (filtered.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 48),
            child: Center(
              child: Text(
                'No transactions in this period.\nTap + to add one.',
                textAlign: TextAlign.center,
                style: TextStyle(color: MonetraColors.textMuted),
              ),
            ),
          )
        else
          for (final entry in grouped.entries) ...[
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 8, top: 4),
              child: Text(
                entry.key,
                style: const TextStyle(
                  color: MonetraColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            for (final t in entry.value)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TransactionTile(
                  txn: t,
                  onDelete: () => widget.onDelete(t),
                ),
              ),
          ],
      ],
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  final Period period;
  final ValueChanged<Period> onChanged;

  const _PeriodSelector({required this.period, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    Widget pill(Period p, String label) {
      final selected = p == period;
      return Expanded(
        child: GestureDetector(
          onTap: () => onChanged(p),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: selected ? MonetraColors.violet : MonetraColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: selected ? Colors.white : MonetraColors.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        pill(Period.daily, 'Daily'),
        pill(Period.weekly, 'Weekly'),
        pill(Period.monthly, 'Monthly'),
      ],
    );
  }
}
