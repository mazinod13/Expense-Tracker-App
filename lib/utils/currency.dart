/// Formats an amount using the South Asian (Nepali) numbering system, where
/// digits are grouped as the last three, then in pairs — e.g. Rs. 3,89,089.00
/// (lakhs / crores) rather than the Western 389,089.00.
///
/// Pure Dart with no dependencies, so it is easy to unit test.
String formatNpr(double amount) {
  final negative = amount < 0;
  final fixed = amount.abs().toStringAsFixed(2);
  final parts = fixed.split('.');
  final intPart = parts[0];
  final decimals = parts[1];

  String grouped;
  if (intPart.length <= 3) {
    grouped = intPart;
  } else {
    final last3 = intPart.substring(intPart.length - 3);
    var rest = intPart.substring(0, intPart.length - 3);
    final chunks = <String>[];
    while (rest.length > 2) {
      chunks.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) chunks.insert(0, rest);
    grouped = '${chunks.join(',')},$last3';
  }

  return '${negative ? '-' : ''}Rs. $grouped.$decimals';
}
