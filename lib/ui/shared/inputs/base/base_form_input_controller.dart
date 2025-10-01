import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:teste/ui/shared/inputs/contracts/i_error.dart';
import 'package:teste/ui/shared/inputs/contracts/i_mask_rule.dart';
import 'package:teste/ui/shared/inputs/contracts/i_validator.dart';
import 'package:teste/ui/shared/inputs/utils/textMasks/text_formatters.dart';

class BaseFormInputController extends ChangeNotifier implements IMaskRule {
  late final TextInputFormatter formatter;

  final IValidator? validationStrategy;
  final IError? errorMessageStrategy;

  String initialValue = '';

  List<String> _validationErrors = [];

  final TextEditingController textEditingController = TextEditingController();

  BaseFormInputController({
    this.initialValue = '',
    FormatterTypesEnum maskType = FormatterTypesEnum.none,
    this.validationStrategy,
    this.errorMessageStrategy,
  }) {
    formatter = TextFormatters.createFormatter(
      initialText: initialValue,
      maskType: maskType,
    );

    String value = getMaskedValue(initialValue);

    textEditingController.text = value;

    textEditingController.addListener(_onTextChanged);

    validate(textEditingController.text, isInitialValidation: true);
  }

  String get unmaskedText => getUnmaskedValue(textEditingController.text);
  String get maskedText => getMaskedValue(textEditingController.text);

  bool get isValid => _validationErrors.isEmpty;

  String? get errorMessage {
    if (_validationErrors.isNotEmpty) {
      return errorMessageStrategy?.getErrorMessage(_validationErrors);
    }
    return null;
  }

  void _onTextChanged() {
    validate(textEditingController.text);

    notifyListeners();
  }

  void validate(String value, {bool? isInitialValidation}) {
    if (validationStrategy != null) {
      _validationErrors = validationStrategy!.validate(value);

      if (isInitialValidation == true) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          notifyListeners();
        });
      } else {
        notifyListeners();
      }
    }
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

  @override
  void dispose() {
    textEditingController.dispose();

    super.dispose();
  }
}
