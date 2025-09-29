import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

enum MaskTypesEnum {
  cep,
  uf,
  cpfCnpj,
  cpf,
  cellphone,
  cellphoneEmail,
  date,
  real,
  cardNumber,
  name,
  cardDate,
  securityCode,
  licensePlate,
  licensePlateRenavam,
  renavam,
  state,
  none,
}

class Mask {
  String controllerText = '';
  MaskTypesEnum maskType = MaskTypesEnum.none;

  MaskTextInputFormatter get formatter {
    switch (maskType) {
      case MaskTypesEnum.cep:
        return MaskTextInputFormatter(mask: "#####-###", filter: {"#": RegExp(r'[0-9]')}, initialText: controllerText);

      case MaskTypesEnum.uf:
        return UfInputFormatter(initialText: controllerText);

      case MaskTypesEnum.name:
        return NameInputFormatter(initialText: controllerText);

      case MaskTypesEnum.cpfCnpj:
        return CpfCnpjInputFormatter(initialText: controllerText);

      case MaskTypesEnum.cpf:
        return MaskTextInputFormatter(
          mask: "###.###.###-##",
          filter: {"#": RegExp(r'[0-9]')},
          initialText: controllerText,
        );

      case MaskTypesEnum.cellphone:
        return CellphoneInputFormatter(initialText: controllerText);

      case MaskTypesEnum.cellphoneEmail:
        return CellphoneEmailInputFormatter(initialText: controllerText);

      case MaskTypesEnum.date:
        return MaskTextInputFormatter(mask: "##/##/####", filter: {'#': RegExp(r'[0-9]')}, initialText: controllerText);

      case MaskTypesEnum.real:
        return RealInputFormatter(initialText: controllerText);

      case MaskTypesEnum.cardNumber:
        return CardInputFormatter(initialText: controllerText);

      case MaskTypesEnum.cardDate:
        return MaskTextInputFormatter(mask: '##/##', filter: {'#': RegExp(r'[0-9]')}, initialText: controllerText);

      case MaskTypesEnum.securityCode:
        return MaskTextInputFormatter(mask: '####', filter: {'#': RegExp(r'[0-9]')}, initialText: controllerText);

      case MaskTypesEnum.licensePlate:
        return LicensePlateFormatter(initialText: controllerText);

      case MaskTypesEnum.licensePlateRenavam:
        return LicensePlateRenavamInputFormatter(initialText: controllerText);

      case MaskTypesEnum.renavam:
        return MaskTextInputFormatter(
          mask: "###########",
          filter: {"#": RegExp(r'[0-9]')},
          initialText: controllerText,
        );

      case MaskTypesEnum.state:
        return MaskTextInputFormatter(
          initialText: controllerText,
          mask: 'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA',
          filter: {'A': RegExp(r'^[A-zÀ-ú\s]+$')},
        );

      case MaskTypesEnum.none:
        return MaskTextInputFormatter(initialText: controllerText);
    }
  }
}

class UfInputFormatter extends MaskTextInputFormatter {
  UfInputFormatter({required initialText})
    : super(mask: "AA", filter: {'A': RegExp(r'^[a-zA-Z]+$')}, initialText: initialText);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    oldValue = oldValue.copyWith(text: oldValue.text.toUpperCase());
    newValue = newValue.copyWith(text: newValue.text.toUpperCase());

    return super.formatEditUpdate(oldValue, newValue);
  }
}

class NameInputFormatter extends MaskTextInputFormatter {
  NameInputFormatter({required initialText})
    : super(
        mask: "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA", //45
        filter: {'A': RegExp("[sS]*")},
        initialText: initialText,
      );

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    oldValue = oldValue.copyWith(text: oldValue.text.toUpperCase());
    newValue = newValue.copyWith(text: newValue.text.toUpperCase());

    return super.formatEditUpdate(oldValue, newValue);
  }
}

class CpfCnpjInputFormatter extends MaskTextInputFormatter {
  static String maskCpf = "###.###.###-##";
  static String maskCnpj = "##.###.###/####-##";
  static String currentMask = maskCpf;

  CpfCnpjInputFormatter({required initialText})
    : super(mask: initializeMask(initialText), filter: {"#": RegExp(r'[0-9]')}, initialText: initialText);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    int newLength = newValue.text.length;
    int oldLength = oldValue.text.length;
    if (newLength == 0 || oldLength == 0) {
      return super.formatEditUpdate(oldValue, newValue);
    }

    currentMask = maskCpf;
    if (newLength > 14) {
      currentMask = maskCnpj;
    }
    if (getMask() != currentMask) {
      updateMask(mask: currentMask);
    }

    return super.formatEditUpdate(oldValue, newValue);
  }

  static String initializeMask(String value) {
    var valueOnlyNumbers = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (valueOnlyNumbers.isEmpty) {
      return "";
    }
    if (valueOnlyNumbers.length > 11) {
      currentMask = maskCnpj;
    } else {
      currentMask = maskCpf;
    }

    return currentMask;
  }
}

class RealInputFormatter extends MaskTextInputFormatter {
  String initialText;

  RealInputFormatter({required this.initialText});

  final currencySymbol = 'R\$';
  String _unmaskedValue = '';
  String _maskedValue = '';

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String formattedValue = maskText(newValue.text);

    TextSelection offset = TextSelection.collapsed(offset: formattedValue.length);

    oldValue = oldValue.copyWith(text: formattedValue, selection: offset);
    newValue = newValue.copyWith(text: formattedValue, selection: offset);

    return super.formatEditUpdate(oldValue, newValue);
  }

  @override
  String unmaskText(String text) {
    if (text.isEmpty) {
      return text;
    }

    _unmaskedValue = text.replaceAll(RegExp(r'[^0-9\,]*'), '').replaceAll(RegExp(r','), '.');

    return _unmaskedValue;
  }

  @override
  String maskText(String text) {
    String valueLettersOnly = initialText.replaceAll(RegExp(r'[^a-zA-Z]'), '');
    RegExp valueNumbersOnly = RegExp(r'[0-9]');

    if (valueLettersOnly.isNotEmpty) {
      if (text.contains(valueNumbersOnly)) {
        return _formatToReal(text);
      } else {
        return '$currencySymbol 0,00';
      }
    } else {
      if (text.isEmpty) {
        return '$currencySymbol 0,00';
      }

      return _formatToReal(text);
    }
  }

  String _formatToReal(text) {
    String formattedValue = text.replaceAll(RegExp(r'\D'), '');

    if (formattedValue.length < 2) {
      formattedValue = double.tryParse(formattedValue)!.toStringAsFixed(2);
    } else {
      formattedValue =
          formattedValue.substring(0, formattedValue.length - 2) +
          '.' +
          formattedValue.substring(formattedValue.length - 2);
    }

    formattedValue = NumberFormat.currency(
      locale: 'pt-BR',
      symbol: currencySymbol,
    ).format(double.tryParse(formattedValue));

    _maskedValue = formattedValue;
    return _maskedValue;
  }

  @override
  String getMaskedText() {
    return maskText(initialText);
  }

  @override
  String getUnmaskedText() {
    return unmaskText(initialText);
  }
}

class CellphoneInputFormatter extends MaskTextInputFormatter {
  CellphoneInputFormatter({required initialText}) : super(initialText: initialText);

  static String maskCel8digits = "(##) ####-####";
  static String maskCel9digits = "(##) #####-####";

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String numbersOnly = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (numbersOnly.length > 11) {
      numbersOnly = numbersOnly.substring(0, 11);
    }

    String formatted = '';
    int cursorPosition = numbersOnly.length;

    if (numbersOnly.isEmpty) {
      return TextEditingValue.empty;
    }

    if (numbersOnly.length <= 10) {
      updateMask(mask: maskCel8digits);
      formatted = _applyMask8Digits(numbersOnly);
    } else {
      updateMask(mask: maskCel9digits);
      formatted = _applyMask9Digits(numbersOnly);
    }

    cursorPosition = formatted.length;

    super.formatEditUpdate(oldValue, newValue);

    return TextEditingValue(text: formatted, selection: TextSelection.collapsed(offset: cursorPosition));
  }

  String _applyMask8Digits(String numbers) {
    String result = '';

    for (int i = 0; i < numbers.length && i < 10; i++) {
      if (i == 0) result += '(';
      if (i == 2) result += ') ';
      if (i == 6) result += '-';
      result += numbers[i];
    }

    return result;
  }

  String _applyMask9Digits(String numbers) {
    String result = '';

    for (int i = 0; i < numbers.length && i < 11; i++) {
      if (i == 0) result += '(';
      if (i == 2) result += ') ';
      if (i == 7) result += '-';
      result += numbers[i];
    }

    return result;
  }
}

class CellphoneEmailInputFormatter extends CellphoneInputFormatter {
  CellphoneEmailInputFormatter({required super.initialText});

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    if (!RegExp(r'^[0-9]').hasMatch(newValue.text[0])) {
      return newValue;
    }

    return super.formatEditUpdate(oldValue, newValue);
  }
}

class CardInputFormatter extends MaskTextInputFormatter {
  static String maskAnyCardNumber = "#### #### #### ####";
  static String maskAmexDinersCardNumber = "#### ###### #####";
  static String genericMaskCardNumber = '####A####A#A##A####';
  String initialText;
  static String currentMask = maskAnyCardNumber;

  CardInputFormatter({required this.initialText})
    : super(
        mask: initializeMask(initialText),
        filter: {"#": RegExp(r'[0-9]'), 'A': RegExp(r'[0-9 ]')},
        initialText: initialText,
      );

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    int newLength = newValue.text.length;
    int oldLength = oldValue.text.length;

    if (newLength == 0 || oldLength == 0) {
      return super.formatEditUpdate(oldValue, newValue);
    }

    if (newValue.text.length > 1) {
      String firstTwoCharacters = newValue.text.substring(0, 2);
      currentMask = maskAnyCardNumber;

      if (firstTwoCharacters == '37' ||
          firstTwoCharacters == '34' ||
          firstTwoCharacters == '36' ||
          firstTwoCharacters == '38') {
        currentMask = maskAmexDinersCardNumber;
      }

      if (getMask() != currentMask) {
        updateMask(mask: currentMask);
      }
    }

    return super.formatEditUpdate(oldValue, newValue);
  }

  static String initializeMask(String value) {
    var valueOnlyNumbers = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (valueOnlyNumbers.isEmpty) {
      return genericMaskCardNumber;
    } else {
      if (valueOnlyNumbers.length > 1) {
        String firstTwoCharacters = valueOnlyNumbers.substring(0, 2);

        if (firstTwoCharacters == '37' ||
            firstTwoCharacters == '34' ||
            firstTwoCharacters == '36' ||
            firstTwoCharacters == '38') {
          currentMask = maskAmexDinersCardNumber;
        } else {
          currentMask = maskAnyCardNumber;
        }
      }
    }

    return currentMask;
  }
}

class LicensePlateFormatter extends MaskTextInputFormatter {
  LicensePlateFormatter({required initialText})
    : super(
        mask: "AAA#%##",
        filter: {"#": RegExp(r'[0-9]'), 'A': RegExp(r'[A-Za-z]'), '%': RegExp(r'[0-9A-Za-z]')},
        initialText: initialText,
      );

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    oldValue = oldValue.copyWith(text: oldValue.text.toUpperCase());
    newValue = newValue.copyWith(text: newValue.text.toUpperCase());

    return super.formatEditUpdate(oldValue, newValue);
  }
}

class LicensePlateRenavamInputFormatter extends MaskTextInputFormatter {
  static String maskLicensePlate = "%AA#%##";
  static String maskRenavam = "%##########";
  static String currentMask = maskLicensePlate;
  static RegExp isNumber = RegExp(r'^[0-9]');

  LicensePlateRenavamInputFormatter({required String initialText})
    : super(
        mask: initializeMask(initialText),
        filter: {"#": RegExp(r'[0-9]'), "A": RegExp(r'[A-Za-z]'), "%": RegExp(r'[0-9A-Za-z]')},
        initialText: initialText,
      );

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    int newLength = newValue.text.length;
    int oldLength = oldValue.text.length;

    oldValue = oldValue.copyWith(text: oldValue.text.toUpperCase());
    newValue = newValue.copyWith(text: newValue.text.toUpperCase());

    if (newLength == 7 && !isNumber.hasMatch(newValue.text.substring(0, 1))) {
      currentMask = maskLicensePlate;
      updateMask(mask: currentMask);
    } else if (newLength > 7 && isNumber.hasMatch(newValue.text.substring(0, 1))) {
      currentMask = maskRenavam;
      updateMask(mask: currentMask);
    } else {
      if (newLength == 0 || oldLength == 0) {
        return super.formatEditUpdate(oldValue, newValue);
      }
      String firstChar = oldValue.text.substring(0, 1);
      currentMask = maskLicensePlate;
      if (isNumber.hasMatch(firstChar)) currentMask = maskRenavam;
      if (getMask() != currentMask) updateMask(mask: currentMask);
    }

    return super.formatEditUpdate(oldValue, newValue);
  }

  static String initializeMask(String initialText) {
    if (initialText.isEmpty) return maskLicensePlate;

    String firstChar = initialText.substring(0, 1);
    if (isNumber.hasMatch(firstChar)) currentMask = maskRenavam;

    return currentMask;
  }
}
