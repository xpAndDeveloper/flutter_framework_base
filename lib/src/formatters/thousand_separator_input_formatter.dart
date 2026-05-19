import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class ThousandSeparatorInputFormatter extends TextInputFormatter {
  final int decimalLength;
  final int integerLength;
  final NumberFormat _formatter = NumberFormat('#,###');

  ThousandSeparatorInputFormatter({this.decimalLength = 8, this.integerLength = 20});

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) return newValue;

    if (newValue.text == '.') {
      return const TextEditingValue(text: '0.', selection: TextSelection.collapsed(offset: 2));
    }

    final newText = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');

    if (newText.indexOf('.') != newText.lastIndexOf('.')) return oldValue;

    final texts = newText.split('.');
    if (texts.first.length > integerLength) return oldValue;
    if (texts.length > 1 && (texts.lastOrNull?.length ?? 0) > decimalLength) return oldValue;

    final doubleValue = num.tryParse(texts.first);
    if (doubleValue == null) return oldValue;

    var formatted = _formatter.format(doubleValue);
    if (texts.length > 1) formatted = '$formatted.';
    if (texts.length > 1 && texts.last.isNotEmpty) formatted = '$formatted${texts.last}';

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
