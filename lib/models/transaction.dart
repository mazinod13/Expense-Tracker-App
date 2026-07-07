enum TransactionType { income, outcome, transfer }

/// A single money movement.
/// `id` is null until saved. `date` is stored internally as a Gregorian
/// DateTime (ISO string) and only converted to Bikram Sambat for display.
class Transaction {
  final int? id;
  final TransactionType type;
  final double amount;
  final String category;
  final String asset; // e.g. "Cash", "Bank Account", "eSewa"
  final String? notes;
  final DateTime date;

  const Transaction({
    this.id,
    required this.type,
    required this.amount,
    required this.category,
    required this.asset,
    this.notes,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'type': type.name,
        'amount': amount,
        'category': category,
        'asset': asset,
        'notes': notes,
        'date': date.toIso8601String(),
      };

  factory Transaction.fromMap(Map<String, dynamic> m) => Transaction(
        id: m['id'] as int?,
        type: TransactionType.values.firstWhere(
          (t) => t.name == m['type'],
          orElse: () => TransactionType.outcome,
        ),
        amount: (m['amount'] as num).toDouble(),
        category: m['category'] as String,
        asset: m['asset'] as String? ?? 'Cash',
        notes: m['notes'] as String?,
        date: DateTime.parse(m['date'] as String),
      );

  Transaction copyWith({int? id}) => Transaction(
        id: id ?? this.id,
        type: type,
        amount: amount,
        category: category,
        asset: asset,
        notes: notes,
        date: date,
      );
}
