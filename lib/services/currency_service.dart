import 'package:intl/intl.dart';

import '../models/currency_option.dart';

class CurrencyService {
  CurrencyService._();

  static const CurrencyOption inr = CurrencyOption(
    code: 'INR',
    symbol: '₹',
    name: 'Indian Rupee',
    flag: '🇮🇳',
    locale: 'en_IN',
  );

  static const List<CurrencyOption> supportedCurrencies = [
    inr,
    CurrencyOption(
      code: 'USD',
      symbol: r'$',
      name: 'US Dollar',
      flag: '🇺🇸',
      locale: 'en_US',
    ),
    CurrencyOption(
      code: 'EUR',
      symbol: '€',
      name: 'Euro',
      flag: '🇪🇺',
      locale: 'de_DE',
      symbolAfterAmount: true,
    ),
    CurrencyOption(
      code: 'GBP',
      symbol: '£',
      name: 'British Pound',
      flag: '🇬🇧',
      locale: 'en_GB',
    ),
    CurrencyOption(
      code: 'JPY',
      symbol: '¥',
      name: 'Japanese Yen',
      flag: '🇯🇵',
      locale: 'ja_JP',
      decimalDigits: 0,
    ),
    CurrencyOption(
      code: 'AED',
      symbol: 'AED',
      name: 'UAE Dirham',
      flag: '🇦🇪',
      locale: 'en_AE',
    ),
    CurrencyOption(
      code: 'CHF',
      symbol: 'CHF',
      name: 'Swiss Franc',
      flag: '🇨🇭',
      locale: 'de_CH',
    ),
    CurrencyOption(
      code: 'CAD',
      symbol: r'C$',
      name: 'Canadian Dollar',
      flag: '🇨🇦',
      locale: 'en_CA',
    ),
    CurrencyOption(
      code: 'AUD',
      symbol: r'A$',
      name: 'Australian Dollar',
      flag: '🇦🇺',
      locale: 'en_AU',
    ),
    CurrencyOption(
      code: 'SGD',
      symbol: r'S$',
      name: 'Singapore Dollar',
      flag: '🇸🇬',
      locale: 'en_SG',
    ),
  ];

  static CurrencyOption findByCode(String code) {
    return supportedCurrencies.firstWhere(
      (CurrencyOption currency) => currency.code == code,
      orElse: () => inr,
    );
  }

  static String format(double value, CurrencyOption currency) {
    final NumberFormat formatter = NumberFormat.currency(
      locale: currency.locale,
      symbol: currency.symbol,
      decimalDigits: currency.decimalDigits,
    );

    final String formatted = formatter.format(value);
    final String symbol = currency.symbol;

    if (formatted.startsWith(symbol) &&
        formatted.length > symbol.length &&
        !RegExp(r'\s').hasMatch(formatted[symbol.length])) {
      return '$symbol ${formatted.substring(symbol.length)}';
    }

    return formatted;
  }

  static String compact(double value, CurrencyOption currency) {
    final NumberFormat formatter = NumberFormat.compactCurrency(
      locale: currency.locale,
      symbol: currency.symbol,
      decimalDigits: currency.decimalDigits == 0 ? 0 : 1,
    );

    return formatter.format(value);
  }

  static String perHundredPerMonth(CurrencyOption currency) {
    return '${currency.symbol} per ${currency.symbol}100 per month';
  }

  static String monthlyRateDescription(double rate, CurrencyOption currency) {
    final String rateText = rate.toStringAsFixed(2);
    return '$rateText per ${currency.symbol}100 per month';
  }
}
