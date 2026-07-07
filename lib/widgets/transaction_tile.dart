import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../theme.dart';
import '../utils/currency.dart';
import 'monetra_card.dart';

/// One row in the transaction feed. Pure widget (no storage) so it can be
/// covered by a widget test.
class TransactionTile extends StatelessWidget {
  final Transaction txn;
  final VoidCallback onDelete;

  const TransactionTile({
    super.key,
    required this.txn,
    required this.onDelete,
  });

  bool get _isIncome => txn.type == TransactionType.income;

  Color get _color => _isIncome ? MonetraColors.income : MonetraColors.expense;

  @override
  Widget build(BuildContext context) {
    final sign = _isIncome ? '+' : '-';
    final subtitle =
        txn.notes == null || txn.notes!.isEmpty ? txn.asset : '${txn.asset} • ${txn.notes}';

    return MonetraCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _color.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _isIncome ? Icons.south_west : Icons.north_east,
              color: _color,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  txn.category,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: MonetraColors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$sign${formatNpr(txn.amount)}',
            style: TextStyle(color: _color, fontWeight: FontWeight.bold),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 18, color: MonetraColors.textMuted),
            tooltip: 'Delete',
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
