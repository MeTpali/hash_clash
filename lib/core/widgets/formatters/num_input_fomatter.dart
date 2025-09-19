import 'package:flutter/services.dart';

class NumInputFomatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits =
        int.parse(newValue.text.replaceAll(RegExp('[\\D]'), '')).toString();
    int offset = 0;
    for (int i = 0; i < newValue.selection.baseOffset; i++) {
      if (int.tryParse(newValue.text[i]) != null) {
        offset++;
      }
    }
    int newOffset = 0;

    String newText = '';

    for (int i = digits.length - 1; i >= 0; i--) {
      if (i != digits.length - 1 && (digits.length - 1 - i) % 3 == 0) {
        newText = ' $newText';

        if (i < offset) {
          newOffset++;
        }
      }

      newText = '${digits[i]}$newText';

      if (i < offset) {
        newOffset++;
      }
    }

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newOffset),
    );
  }
}
