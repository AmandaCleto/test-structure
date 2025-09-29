import 'package:teste/ui/shared/inputs/base/form/base_form_input_controller.dart';
import 'package:teste/ui/shared/inputs/base/form/base_form_input.dart';

import 'package:flutter/material.dart';
import 'package:teste/ui/shared/inputs/utils/textMasks/text_masks.dart';

class CellphoneInput extends StatefulWidget {
  final Function(String unmaskedValue, String maskedText) onChange;
  final String initialValue;

  const CellphoneInput({
    super.key,
    required this.onChange,
    this.initialValue = '',
  });

  @override
  State<CellphoneInput> createState() => _CellphoneInputState();
}

class _CellphoneInputState extends State<CellphoneInput> {
  late final BaseFormInputController _controller;

  @override
  void initState() {
    super.initState();

    _controller = BaseFormInputController(
      initialValue: widget.initialValue,
      maskType: MaskTypesEnum.cellphone,
    );

    _controller.addListener(() {
      widget.onChange(
          _controller.getUnmaskedValue(_controller.textEditingController.text),
          _controller.maskedText);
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
      label: 'Celular',
      textInputType: TextInputType.phone,
      inputFormatters: [_controller.formatter],
    );
  }
}
