import 'package:nepali_utils/nepali_utils.dart';

/// Converts a Gregorian date to a Bikram Sambat (B.S.) label like
/// "2082 Poush 09". Falls back to a plain date if conversion ever fails.
String nepaliDateLabel(DateTime date) {
  try {
    final nd = date.toNepaliDateTime();
    return NepaliDateFormat('yyyy MMMM dd').format(nd);
  } catch (_) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }
}

/// The 12 Bikram Sambat months, in order (English script).
const nepaliMonths = <String>[
  'Baishakh', 'Jestha', 'Asar', 'Shrawan', 'Bhadra', 'Ashwin',
  'Kartik', 'Mangsir', 'Poush', 'Magh', 'Falgun', 'Chaitra',
];
