const installmentTerms = [24, 36, 48, 60, 72, 84];

/// Accept a plain amount or a price with correctly grouped thousands.
double? parseAmount(String input, {bool allowThousands = false}) {
  final value = input.trim();
  final pattern = allowThousands
      ? RegExp(
          r'^(?:(?:[0-9]+|[0-9]{1,3}(?:,[0-9]{3})+)(?:\.[0-9]*)?|\.[0-9]+)$')
      : RegExp(r'^(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)$');
  if (!pattern.hasMatch(value)) return null;
  final amount = double.tryParse(value.replaceAll(',', ''));
  return amount != null && amount.isFinite ? amount : null;
}

/// Flat interest on the original financed amount for the entire term.
double monthlyInstallment({
  required double price,
  required double downPercent,
  required double annualRate,
  required int months,
}) {
  if (!price.isFinite || price <= 0) {
    throw ArgumentError.value(price, 'price');
  }
  if (!downPercent.isFinite || downPercent < 0 || downPercent > 100) {
    throw ArgumentError.value(downPercent, 'downPercent');
  }
  if (!annualRate.isFinite || annualRate < 0) {
    throw ArgumentError.value(annualRate, 'annualRate');
  }
  if (!installmentTerms.contains(months)) {
    throw ArgumentError.value(months, 'months');
  }

  final downPayment = price * downPercent / 100;
  final financed = price - downPayment;
  final interest = financed * (annualRate / 100) * (months / 12);
  return (financed + interest) / months;
}
