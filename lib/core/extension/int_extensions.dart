extension IntExtension on int {
  bool get isEvenNumber => isEven;
  bool get isOddNumber => isOdd;

  String get ordinal {
    final remainderTen = this % 10;
    final remainderHundred = this % 100;

    if (remainderTen == 1 && remainderHundred != 11) {
      return '${this}st';
    }
    if (remainderTen == 2 && remainderHundred != 12) {
      return '${this}nd';
    }
    if (remainderTen == 3 && remainderHundred != 13) {
      return '${this}rd';
    }

    return '${this}th';
  }
}
