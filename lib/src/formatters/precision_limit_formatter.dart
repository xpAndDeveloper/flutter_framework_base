import 'package:flutter/services.dart';

class PrecisionLimitFormatter extends TextInputFormatter {
  final int scale;
  final num max;

  const PrecisionLimitFormatter(this.scale, {required this.max});

  static const String _pointer = '.';
  static const String _doubleZero = '00';
  static final RegExp _exp = RegExp('[0-9.]');

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) return const TextEditingValue();
    if (newValue.text.startsWith('.')) return oldValue;

    if (scale == 0) {
      if (newValue.text.substring(0, 1) == '0') return oldValue;
      if (newValue.text.contains('.')) return oldValue;
    }

    if (newValue.text.contains(_pointer)) {
      if (newValue.text.indexOf(_pointer) != newValue.text.lastIndexOf(_pointer)) return oldValue;
      final index = newValue.text.indexOf(_pointer);
      final afterLength = newValue.text.substring(index).length - 1;
      if (afterLength > scale) return oldValue;
    } else if (newValue.text.startsWith(_pointer) || newValue.text.startsWith(_doubleZero)) {
      return oldValue;
    }

    final parsed = num.tryParse(newValue.text.replaceAll(',', ''));
    if (parsed != null && parsed > max) {
      return TextEditingValue(
        text: max.toString(),
        selection: TextSelection.collapsed(offset: max.toString().length),
      );
    }

    return _selectionAwareManipulation(newValue, (s) {
      return _exp.allMatches(s).map((m) => m.group(0) ?? '0').join();
    });
  }

  TextEditingValue _selectionAwareManipulation(TextEditingValue value, String Function(String) fn) {
    final start = value.selection.start;
    final end = value.selection.end;
    String manipulated;
    TextSelection? selection;

    if (start < 0 || end < 0) {
      manipulated = fn(value.text);
    } else {
      final before = fn(value.text.substring(0, start));
      final inSel = fn(value.text.substring(start, end));
      final after = fn(value.text.substring(end));
      manipulated = before + inSel + after;
      if (value.selection.baseOffset > value.selection.extentOffset) {
        selection = value.selection.copyWith(
          baseOffset: before.length + inSel.length,
          extentOffset: before.length,
        );
      } else {
        selection = value.selection.copyWith(
          baseOffset: before.length,
          extentOffset: before.length + inSel.length,
        );
      }
    }
    return TextEditingValue(
      text: manipulated,
      selection: selection ?? const TextSelection.collapsed(offset: -1),
      composing: manipulated == value.text ? value.composing : TextRange.empty,
    );
  }
}
