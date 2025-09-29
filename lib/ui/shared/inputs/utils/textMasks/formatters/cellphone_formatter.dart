import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CellphoneFormatter extends MaskTextInputFormatter {
  static const String mask8digits = '(##) ####-####';
  static const String mask9digits = '(##) #####-####';

  CellphoneFormatter({String? initialText})
      : super(
          mask: _getInitialMask(initialText),
          filter: {'#': RegExp(r'[0-9]')},
          initialText: initialText,
        );

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final oldNumbers = oldValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    final newNumbers = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (oldNumbers.length == 10 && newNumbers.length == 11) {
      updateMask(mask: mask9digits);
    } else if (oldNumbers.length == 11 && newNumbers.length == 10) {
      updateMask(mask: mask8digits);
    }

    return super.formatEditUpdate(oldValue, newValue);
  }

  @override
  String unmaskText(String text) {
    return text.replaceAll(RegExp(r'[^0-9]'), '');
  }

  static String _getInitialMask(String? value) {
    if (value == null || value.isEmpty) {
      return mask8digits;
    }
    final valueOnlyNumbers = value.replaceAll(RegExp(r'[^0-9]'), '');
    return valueOnlyNumbers.length <= 10 ? mask8digits : mask9digits;
  }
}
