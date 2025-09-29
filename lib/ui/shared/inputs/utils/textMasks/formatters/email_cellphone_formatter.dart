import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:teste/ui/shared/inputs/utils/textMasks/formatters/cellphone_formatter.dart';

class EmailCellphoneFormatter extends MaskTextInputFormatter {
  late final CellphoneFormatter _cellphoneFormatter;

  bool? _isPhoneMode;

  EmailCellphoneFormatter({String? initialText}) {
    _decideModeFromText(initialText);

    _cellphoneFormatter = CellphoneFormatter(initialText: initialText);
  }

  void _decideModeFromText(String? text) {
    if (text == null || text.isEmpty) {
      _isPhoneMode = null;
      return;
    }

    if (RegExp(r'^[0-9]$').hasMatch(text[0])) {
      _isPhoneMode = true;
    } else {
      _isPhoneMode = false;
    }
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final cleanedText = newValue.text.replaceAll(RegExp(r'[()\-\s]'), '');

    if (cleanedText.isEmpty) {
      _isPhoneMode = null;
      return newValue;
    }

    if (_isPhoneMode == null) {
      _decideModeFromText(newValue.text);
    }

    if (_isPhoneMode == true) {
      return _cellphoneFormatter.formatEditUpdate(oldValue, newValue);
    } else {
      return newValue;
    }
  }

  @override
  String unmaskText(String text) {
    return text.replaceAll(RegExp(r'[()\-\s]'), '');
  }
}
