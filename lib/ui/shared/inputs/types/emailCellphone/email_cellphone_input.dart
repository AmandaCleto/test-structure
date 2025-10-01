import 'package:teste/ui/shared/inputs/base/base_form_input.dart';
import 'package:teste/ui/shared/inputs/base/base_form_input_controller.dart';
import 'package:teste/ui/shared/inputs/utils/textMasks/text_formatters.dart';
import 'package:teste/ui/shared/inputs/utils/textMasks/validators/email_cellphone_validator_strategy.dart';

import 'package:flutter/material.dart';

class EmailCellphoneInput extends StatefulWidget {
  final Function(String unmaskedValue, String maskedText) onChange;
  final String initialValue;

  const EmailCellphoneInput(
      {super.key, required this.onChange, this.initialValue = ''});

  @override
  State<EmailCellphoneInput> createState() => _EmailCellphoneInputState();
}

class _EmailCellphoneInputState extends State<EmailCellphoneInput> {
  late final BaseFormInputController _controller;
  late TextInputType textInputType;

  @override
  void initState() {
    super.initState();

    _controller = BaseFormInputController(
      initialValue: widget.initialValue,
      maskType: FormatterTypesEnum.cellphoneEmail,
      validationStrategy: EmailCellphoneValidation(),
      errorMessageStrategy: EmailCellphoneErrors(),
    );

    _controller.addListener(() {
      widget.onChange(_controller.unmaskedText, _controller.maskedText);
    });
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseFormInput(
      controller: _controller,
      label: 'E-mail ou Celular',
      inputFormatters: [_controller.formatter],
    );
  }
}
