import 'package:flutter_test/flutter_test.dart';
import 'package:summa_mobile/core/format/money.dart';

void main() {
  group('formatMoney', () {
    test('prefixes currency symbol', () {
      expect(formatMoney(125050, currencyCode: 'USD', locale: 'en_US'),
          r'$1,250.50');
      expect(formatMoney(350000, currencyCode: 'EUR', locale: 'en_US'),
          '€3,500.00');
    });

    test('signed amounts put sign before symbol', () {
      expect(formatMoney(250000, currencyCode: 'EUR', locale: 'en_US', signed: true),
          '+€2,500.00');
      expect(formatMoney(-2500, currencyCode: 'EUR', locale: 'en_US', signed: true),
          '-€25.00');
    });

    test('unsigned negative keeps sign before symbol', () {
      expect(formatMoney(-2500, currencyCode: 'EUR', locale: 'en_US'),
          '-€25.00');
    });
  });
}
