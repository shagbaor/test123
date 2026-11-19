/// Currency and number formatting extensions on [num].
///
/// Covers both [int] and [double] since both extend [num]. Every currency
/// getter bakes the Naira symbol (₦) into the returned [String] and adds
/// thousands separators where needed.
extension CurrencyExtensions on num {
  static const String _nairaSymbol = '₦';

  /// 1,500 — no symbol, comma separators, no trailing zeros.
  String get formatted =>
      _addThousandsSeparators(_stripTrailingZeros(toStringAsFixed(2)));

  /// ₦1,500 — thousands separators, no forced trailing `.00`.
  ///
  /// Whole amounts drop the decimals entirely (₦1,500); amounts with kobo keep
  /// the meaningful decimals (₦1,234.5). Use [nairaFull] when you must always
  /// show two decimals.
  String get naira {
    final stripped = _stripTrailingZeros(toStringAsFixed(2));
    return '$_nairaSymbol${_addThousandsSeparators(stripped)}';
  }

  /// ₦1,500.00 — always two decimals with thousands separators.
  String get nairaFull {
    return '$_nairaSymbol${_addThousandsSeparators(toStringAsFixed(2))}';
  }

  /// Abbreviated, no symbol: 1.8K, 1.32K, 1.5M, 2.1B.
  String get compact => _compact();

  /// Abbreviated with the Naira symbol: ₦1.8K, ₦1.32K, ₦1.5M.
  String get nairaCompact => '$_nairaSymbol${_compact()}';

  String _compact() {
    if (this == 0) return '0';
    final absValue = abs();
    if (absValue >= 1e9) {
      return '${_trimDecimal((this / 1e9).toStringAsFixed(2))}B';
    }
    if (absValue >= 1e6) {
      return '${_trimDecimal((this / 1e6).toStringAsFixed(2))}M';
    }
    if (absValue >= 1e3) {
      return '${_trimDecimal((this / 1e3).toStringAsFixed(2))}K';
    }
    return _addThousandsSeparators(_stripTrailingZeros(toStringAsFixed(2)));
  }

  static String _trimDecimal(String value) => _stripTrailingZeros(value);

  static String _stripTrailingZeros(String value) {
    if (!value.contains('.')) return value;
    var v = value.replaceAll(RegExp(r'0+$'), '');
    if (v.endsWith('.')) v = v.substring(0, v.length - 1);
    return v;
  }

  static String _addThousandsSeparators(String value) {
    final parts = value.split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    final isNegative = integerPart.startsWith('-');
    final digits = isNegative ? integerPart.substring(1) : integerPart;

    final withCommas = digits.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match.group(1)},',
    );

    return '${isNegative ? '-' : ''}$withCommas$decimalPart';
  }
}
