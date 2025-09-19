import 'dart:math';

import 'package:flutter/services.dart';

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp('[\\D]'), '');
    int offset = 0;
    for (int i = 0; i < newValue.selection.baseOffset; i++) {
      if (int.tryParse(newValue.text[i]) != null) {
        offset++;
      }
    }
    int newOffset = min(offset, 8);

    final newText = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      if (newText.length == 10) {
        break;
      }

      if (i == 4) {
        newText.write('-');
        if (offset > 4) {
          newOffset++;
        }
      }

      if (i == 6) {
        newText.write('-');
        if (offset > 6) {
          newOffset++;
        }
      }

      newText.write(digits[i]);
    }

    return TextEditingValue(
      text: newText.toString(),
      selection: TextSelection.collapsed(offset: newOffset),
    );
  }
}
