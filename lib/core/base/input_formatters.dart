import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class ThousandsSeparatorFormatter extends TextInputFormatter {
  final NumberFormat _formatter = NumberFormat.decimalPattern('en_US');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    final rawString = newValue.text.replaceAll(RegExp(r'[^\d]'), '');
    if (rawString.isEmpty) {
      return newValue.copyWith(text: '');
    }

    final numValue = int.tryParse(rawString);
    if (numValue == null) {
      return oldValue;
    }

    final newText = _formatter.format(numValue);

    var selectionIndex =
        newText.length - (newValue.text.length - newValue.selection.extentOffset);
    if (selectionIndex < 0) {
      selectionIndex = 0;
    } else if (selectionIndex > newText.length) {
      selectionIndex = newText.length;
    }

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }
}
