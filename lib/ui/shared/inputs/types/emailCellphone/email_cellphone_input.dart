import 'package:flutter/material.dart';

import 'package:teste/ui/shared/inputs/base/form/base_form_input.dart';
import 'package:teste/ui/shared/inputs/base/form/base_form_input_controller.dart';
import 'package:teste/ui/shared/inputs/utils/textMasks/text_masks.dart';

class EmailCellphoneInput extends StatefulWidget {
  final Function(String unmaskedValue, String maskedText) onChange;
  final String initialValue;

  const EmailCellphoneInput({
    super.key,
    required this.onChange,
    this.initialValue = '',
  });

  @override
  State<EmailCellphoneInput> createState() => _EmailCellphoneInputState();
}

class _EmailCellphoneInputState extends State<EmailCellphoneInput> {
  late final BaseFormInputController _controller;

  @override
  void initState() {
    super.initState();

    _controller = BaseFormInputController(
      initialValue: widget.initialValue,
      maskType: MaskTypesEnum.cellphoneEmail,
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
      textInputType: TextInputType.phone,
      inputFormatters: [_controller.formatter],
    );
  }
}
