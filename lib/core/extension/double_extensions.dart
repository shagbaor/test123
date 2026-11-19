extension DoubleExtension on double {
  double toPrecision(int fractionDigits) {
    return double.parse(toStringAsFixed(fractionDigits));
  }

  String percentLabel({int fractionDigits = 0}) {
    return '${(this * 100).toStringAsFixed(fractionDigits)}%';
  }
}
