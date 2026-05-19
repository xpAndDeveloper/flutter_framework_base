import 'package:flutter/services.dart';

class NumLengthInputFormatter extends TextInputFormatter {
  final int decimalLength;
  final int integerLength;

  const NumLengthInputFormatter({this.decimalLength = 8, this.integerLength = 20});

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String value = newValue.text;
    int selectionIndex = newValue.selection.end;

    if (_hasMultipleDecimalPoints(newValue.text)) {
      return _revert(oldValue);
    }

    if (newValue.text.contains('.')) {
      final pointIndex = newValue.text.indexOf('.');
      final beforePoint = newValue.text.substring(0, pointIndex);
      if (beforePoint.length > integerLength) {
        return _revert(oldValue);
      }
      final afterPoint = newValue.text.substring(pointIndex + 1);
      if (afterPoint.length > decimalLength) {
        return _revert(oldValue);
      }
    } else {
      if (newValue.text.length > integerLength) {
        return _revert(oldValue);
      }
    }

    return TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }

  TextEditingValue _revert(TextEditingValue old) =>
      TextEditingValue(text: old.text, selection: TextSelection.collapsed(offset: old.selection.end));

  bool _hasMultipleDecimalPoints(String input) => RegExp(r'\.').allMatches(input).length > 1;
}
