import 'package:expense_tracker/models/transaction.dart';
import 'package:expense_tracker/widgets/transaction_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('TransactionTile shows category, amount and delete works',
      (tester) async {
    var deleted = false;

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TransactionTile(
          txn: Transaction(
            type: TransactionType.outcome,
            amount: 3.5,
            category: 'Food',
            asset: 'Cash',
            date: DateTime(2025, 1, 1),
          ),
          onDelete: () => deleted = true,
        ),
      ),
    ));

    expect(find.text('Food'), findsOneWidget);
    expect(find.text('-Rs. 3.50'), findsOneWidget);

    await tester.tap(find.byTooltip('Delete'));
    expect(deleted, isTrue);
  });
}
