import 'package:flutter/material.dart';

import '../finance_calculator.dart';
import '../models/transaction.dart';
import '../theme.dart';
import '../utils/currency.dart';
import '../widgets/category_donut.dart';
import '../widgets/monetra_card.dart';

class StatsScreen extends StatelessWidget {
  final List<Transaction> transactions;

  const StatsScreen({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    final byCategory = FinanceCalculator.outcomeByCategory(transactions);
    final total = byCategory.values.fold<double>(0, (s, v) => s + v);

    // Sort biggest first and assign a palette color to each.
    final entries = byCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final slices = <DonutSlice>[
      for (var i = 0; i < entries.length; i++)
        DonutSlice(
          entries[i].key,
          entries[i].value,
          kCategoryPalette[i % kCategoryPalette.length],
        ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            'Spending by category',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (slices.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 48),
            child: Center(
              child: Text(
                'No spending yet.\nAdd some outcome transactions.',
                textAlign: TextAlign.center,
                style: TextStyle(color: MonetraColors.textMuted),
              ),
            ),
          )
        else ...[
          Center(
            child: CategoryDonut(
              slices: slices,
              size: 210,
              center: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Spent',
                      style: TextStyle(color: MonetraColors.textMuted)),
                  Text(
                    formatNpr(total),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          MonetraCard(
            child: Column(
              children: [
                for (final s in slices)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: s.color,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(s.label,
                              style: const TextStyle(color: Colors.white)),
                        ),
                        Text(
                          '${(s.value / total * 100).toStringAsFixed(0)}%  ',
                          style: const TextStyle(color: MonetraColors.textMuted),
                        ),
                        Text(
                          formatNpr(s.value),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
