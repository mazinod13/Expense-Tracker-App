import 'package:expense_tracker/finance_calculator.dart';
import 'package:expense_tracker/models/transaction.dart';
import 'package:flutter_test/flutter_test.dart';

Transaction _txn(
  TransactionType type,
  double amount, [
  String category = 'Misc',
]) =>
    Transaction(
      type: type,
      amount: amount,
      category: category,
      asset: 'Cash',
      date: DateTime(2025, 1, 1),
    );

void main() {
  group('FinanceCalculator', () {
    final data = [
      _txn(TransactionType.income, 1000, 'Salary'),
      _txn(TransactionType.outcome, 300, 'Food'),
      _txn(TransactionType.outcome, 200, 'Food'),
      _txn(TransactionType.outcome, 100, 'Transport'),
    ];

    test('income sums income only', () {
      expect(FinanceCalculator.income(data), 1000);
    });

    test('outcome sums outcome only', () {
      expect(FinanceCalculator.outcome(data), 600);
    });

    test('balance is income minus outcome', () {
      expect(FinanceCalculator.balance(data), 400);
    });

    test('outcomeByCategory groups and sums outcomes', () {
      final result = FinanceCalculator.outcomeByCategory(data);
      expect(result['Food'], 500);
      expect(result['Transport'], 100);
      expect(result.containsKey('Salary'), isFalse);
    });
  });
}
