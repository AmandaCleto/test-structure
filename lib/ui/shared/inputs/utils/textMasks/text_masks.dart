import 'package:teste/ui/shared/inputs/utils/textMasks/formatters/cellphone_formatter.dart';
import 'package:teste/ui/shared/inputs/utils/textMasks/formatters/email_cellphone_formatter.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import 'package:flutter/services.dart';

enum MaskTypesEnum { cellphone, cellphoneEmail, none }

class Mask {
  String? initialText;
  MaskTypesEnum maskType = MaskTypesEnum.none;

  Mask({required this.initialText, required this.maskType});

  TextInputFormatter get formatter {
    switch (maskType) {
      case MaskTypesEnum.cellphone:
        return CellphoneFormatter(initialText: initialText);

      case MaskTypesEnum.cellphoneEmail:
        return EmailCellphoneFormatter(initialText: initialText);

      case MaskTypesEnum.none:
        return MaskTextInputFormatter(initialText: initialText);
    }
  }
}
