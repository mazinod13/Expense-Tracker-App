import 'package:expense_tracker/utils/currency.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatNpr (South Asian grouping)', () {
    test('small amounts have no grouping', () {
      expect(formatNpr(100), 'Rs. 100.00');
      expect(formatNpr(12890.89), 'Rs. 12,890.89');
    });

    test('lakhs group in pairs after the thousands', () {
      expect(formatNpr(389089), 'Rs. 3,89,089.00');
      expect(formatNpr(1234567.5), 'Rs. 12,34,567.50');
    });

    test('negative amounts keep the sign', () {
      expect(formatNpr(-500), '-Rs. 500.00');
    });
  });
}
