class CurrencyOption {
  const CurrencyOption({
    required this.code,
    required this.symbol,
    required this.name,
    required this.flag,
    required this.locale,
    this.decimalDigits = 2,
    this.symbolAfterAmount = false,
  });

  final String code;
  final String symbol;
  final String name;
  final String flag;
  final String locale;
  final int decimalDigits;
  final bool symbolAfterAmount;

  String get displayName => '$flag $name ($code)';

  String get shortDisplayName => '$symbol $code';

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CurrencyOption &&
            runtimeType == other.runtimeType &&
            code == other.code;
  }

  @override
  int get hashCode => code.hashCode;
}
