import 'models/transaction.dart';

/// Pure aggregation logic with no Flutter/storage dependencies — unit tested.
class FinanceCalculator {
  static double income(List<Transaction> txns) => txns
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount);

  static double outcome(List<Transaction> txns) => txns
      .where((t) => t.type == TransactionType.outcome)
      .fold(0.0, (sum, t) => sum + t.amount);

  static double balance(List<Transaction> txns) =>
      income(txns) - outcome(txns);

  /// Total spent per category (outcome only) — used by the stats donut.
  static Map<String, double> outcomeByCategory(List<Transaction> txns) {
    final result = <String, double>{};
    for (final t in txns.where((t) => t.type == TransactionType.outcome)) {
      result[t.category] = (result[t.category] ?? 0) + t.amount;
    }
    return result;
  }
}
