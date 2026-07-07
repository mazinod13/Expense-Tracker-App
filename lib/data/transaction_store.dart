import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/transaction.dart';

/// Local storage for transactions using shared_preferences (a JSON string under
/// one key). Works on web, mobile, and desktop with no native setup.
class TransactionStore {
  TransactionStore._();
  static final TransactionStore instance = TransactionStore._();

  static const _key = 'transactions';

  Future<List<Transaction>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return [];

    final decoded = jsonDecode(raw) as List<dynamic>;
    final list = decoded
        .map((e) => Transaction.fromMap(e as Map<String, dynamic>))
        .toList();
    list.sort((a, b) => b.date.compareTo(a.date)); // newest first
    return list;
  }

  Future<void> _saveAll(List<Transaction> txns) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(txns.map((e) => e.toMap()).toList()),
    );
  }

  Future<void> insert(Transaction txn) async {
    final all = await getAll();
    final nextId = all.isEmpty
        ? 1
        : all.map((e) => e.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    all.add(txn.copyWith(id: nextId));
    await _saveAll(all);
  }

  Future<void> delete(int id) async {
    final all = await getAll()..removeWhere((e) => e.id == id);
    await _saveAll(all);
  }
}
