import 'package:flutter/material.dart';

import '../data/transaction_store.dart';
import '../models/transaction.dart';
import '../theme.dart';
import '../utils/nepali_date.dart';

const _outcomeCategories = [
  'Food', 'Transport', 'Shopping', 'Bills', 'Entertainment', 'Health', 'Other'
];
const _incomeCategories = ['Salary', 'Business', 'Gift', 'Interest', 'Other'];
const _assets = ['Cash', 'Bank Account', 'eSewa', 'Khalti', 'Card'];

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  TransactionType _type = TransactionType.outcome;
  final _amountCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  late String _category = _categories.first;
  String _asset = _assets.first;
  DateTime _date = DateTime.now();

  List<String> get _categories =>
      _type == TransactionType.income ? _incomeCategories : _outcomeCategories;

  void _setType(TransactionType t) {
    setState(() {
      _type = t;
      _category = _categories.first; // reset to a valid value for this type
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    final amount = double.tryParse(_amountCtrl.text.trim());
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid amount')),
      );
      return;
    }
    await TransactionStore.instance.insert(Transaction(
      type: _type,
      amount: amount,
      category: _category,
      asset: _asset,
      notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      date: _date,
    ));
    if (mounted) Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Income / Outcome toggle
          Row(
            children: [
              _TypeButton(
                label: 'Income',
                color: MonetraColors.income,
                selected: _type == TransactionType.income,
                onTap: () => _setType(TransactionType.income),
              ),
              const SizedBox(width: 12),
              _TypeButton(
                label: 'Outcome',
                color: MonetraColors.expense,
                selected: _type == TransactionType.outcome,
                onTap: () => _setType(TransactionType.outcome),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _amountCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Amount',
              prefixText: 'Rs. ',
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: const InputDecoration(labelText: 'Category'),
            items: [
              for (final c in _categories)
                DropdownMenuItem(value: c, child: Text(c)),
            ],
            onChanged: (v) => setState(() => _category = v ?? _category),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _asset,
            decoration: const InputDecoration(labelText: 'Asset / Account'),
            items: [
              for (final a in _assets)
                DropdownMenuItem(value: a, child: Text(a)),
            ],
            onChanged: (v) => setState(() => _asset = v ?? _asset),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notesCtrl,
            decoration: const InputDecoration(labelText: 'Notes (optional)'),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: _pickDate,
            borderRadius: BorderRadius.circular(14),
            child: InputDecorator(
              decoration: const InputDecoration(labelText: 'Date (B.S.)'),
              child: Text(
                nepaliDateLabel(_date),
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: _save, child: const Text('Save')),
        ],
      ),
    );
  }
}

class _TypeButton extends StatelessWidget {
  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _TypeButton({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: selected ? color.withValues(alpha: 0.2) : MonetraColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? color : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? color : MonetraColors.textMuted,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
