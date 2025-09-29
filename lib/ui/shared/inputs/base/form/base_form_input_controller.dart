import 'package:flutter/material.dart';
import 'package:teste/ui/shared/inputs/contracts/i_mask_rule.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:teste/ui/shared/inputs/utils/textMasks/text_masks.dart';

class BaseFormInputController extends ChangeNotifier implements IMaskRule {
  final TextEditingController textEditingController = TextEditingController();
  late final TextInputFormatter formatter;

  BaseFormInputController({
    String initialValue = '',
    MaskTypesEnum maskType = MaskTypesEnum.none,
  }) {
    formatter = Mask(
      initialText: initialValue,
      maskType: maskType,
    ).formatter;

    String valueToSet = getMaskedValue(initialValue);

    textEditingController.text = valueToSet;

    textEditingController.addListener(() {
      notifyListeners();
    });
  }

  @protected
  @override
  String getMaskedValue(String text) {
    final f = formatter;
    if (f is MaskTextInputFormatter) {
      return f.maskText(text);
    }

    return text;
  }

  @protected
  @override
  String getUnmaskedValue(String text) {
    final f = formatter;

    if (f is MaskTextInputFormatter) {
      return f.unmaskText(text);
    }

    return text;
  }

  String get unmaskedText {
    return getUnmaskedValue(textEditingController.text);
  }

  String get maskedText {
    return textEditingController.text;
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }
}
