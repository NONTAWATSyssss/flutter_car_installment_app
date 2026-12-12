import 'package:flutter_car_installment_app/views/car_installment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sample uses flat interest over six years', () {
    final payment = monthlyInstallment(
        price: 1345000, downPercent: 25, annualRate: 2.33, months: 72);
    expect(payment.toStringAsFixed(2), '15969.07');
  });

  test('all terms support zero interest and zero down payment', () {
    for (final months in [24, 36, 48, 60, 72, 84]) {
      expect(
          monthlyInstallment(
              price: 840000, downPercent: 0, annualRate: 0, months: months),
          840000 / months);
    }
    expect(
        monthlyInstallment(
            price: 12345, downPercent: 100, annualRate: 2, months: 48),
        0);
  });

  test('accepts properly grouped prices and decimal percentages', () {
    expect(parseAmount(' 1,299,990.00 ', allowThousands: true), 1299990);
    expect(parseAmount('879000.50', allowThousands: true), 879000.50);
    expect(parseAmount('2.33'), 2.33);
    expect(parseAmount('2,33'), isNull);
    for (final value in [
      '',
      '1,00',
      '12,34,567',
      '-9',
      'NaN',
      '0x10',
      '1e4',
      'Infinity',
      '1..2'
    ]) {
      expect(parseAmount(value, allowThousands: true), isNull);
    }
  });

  test('rejects invalid price, down payment, rate or term', () {
    double calculate(
            {double price = 900000,
            double down = 20,
            double rate = 3,
            int months = 60}) =>
        monthlyInstallment(
            price: price, downPercent: down, annualRate: rate, months: months);
    expect(() => calculate(price: 0), throwsArgumentError);
    expect(() => calculate(down: 101), throwsArgumentError);
    expect(() => calculate(rate: -1), throwsArgumentError);
    expect(() => calculate(months: 0), throwsArgumentError);
  });
}
