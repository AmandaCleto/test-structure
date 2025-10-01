import 'package:teste/ui/shared/inputs/utils/textMasks/formatters/cellphone_formatter.dart';

import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:flutter/services.dart';
import 'package:teste/ui/shared/inputs/utils/textMasks/formatters/email_cellphone_formatter.dart';

enum FormatterTypesEnum { cellphone, cellphoneEmail, none }

class TextFormatters {
  static TextInputFormatter createFormatter(
      {required String? initialText, required FormatterTypesEnum maskType}) {
    switch (maskType) {
      case FormatterTypesEnum.cellphone:
        return CellphoneFormatter(initialText: initialText);

      case FormatterTypesEnum.cellphoneEmail:
        return EmailCellphoneFormatter(initialText: initialText);

      case FormatterTypesEnum.none:
        return MaskTextInputFormatter(initialText: initialText);
    }
  }
}
