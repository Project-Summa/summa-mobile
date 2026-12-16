import 'package:intl/intl.dart';

/// Formats money with the currency symbol always as a prefix (ADR-008).
///
/// Examples: `€1,250.50`, `$48,750`, `+€2,500.00`, `-€25.00`.
/// Locale controls decimal and digit grouping only.
/// Transport stays `amount_minor` + ISO 4217; this is presentation only.
String formatMoney(
  int amountMinor, {
  required String currencyCode,
  bool signed = false,
  String? locale,
  bool omitDecimalsWhenWhole = false,
}) {
  final symbol =
      NumberFormat.simpleCurrency(locale: locale, name: currencyCode)
          .currencySymbol;
  final number = NumberFormat.currency(
    locale: locale,
    symbol: '',
    decimalDigits: 2,
  ).format(amountMinor.abs() / 100.0);
  var body = number;
  if (omitDecimalsWhenWhole && amountMinor % 100 == 0) {
    body = NumberFormat.currency(
      locale: locale,
      symbol: '',
      decimalDigits: 0,
    ).format(amountMinor.abs() / 100.0);
  }
  final sign = amountMinor < 0 ? '-' : (signed ? '+' : '');
  return '$sign$symbol$body';
}
