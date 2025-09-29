import 'package:teste/ui/shared/inputs/base/form/base_form_input_controller.dart';
import 'package:teste/ui/shared/inputs/base/form/base_form_input_style.dart';
import 'package:flutter/material.dart';

import 'package:flutter/services.dart';

class BaseFormInput extends StatelessWidget {
  @protected
  final BaseFormInputController controller;
  @protected
  final String label;
  @protected
  final String? placeholder;
  @protected
  final TextInputType textInputType;

  /// Note: Can be a MaskInputFormatter or a TextInputFormatter
  @protected
  final List<TextInputFormatter>? inputFormatters;

  /// Note: Must be wrapped with a Form to work the validation
  @protected
  final String? Function(String?)? validator;

  const BaseFormInput({
    super.key,
    required this.controller,
    required this.label,
    this.placeholder,
    this.textInputType = TextInputType.text,
    this.inputFormatters,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            label,
            textAlign: TextAlign.left,
          ),
        ),
        TextFormField(
          controller: controller.textEditingController,
          keyboardType: textInputType,
          inputFormatters: inputFormatters,
          validator: validator,
          decoration: InputDecoration(
            enabledBorder: EnabledDecoration().outlineInputBorderEnabled(),
            focusedBorder:
                FocusDecoration(readonly: false).outlineInputBorderFocus(),
            errorBorder: ErrorDecoration().outlineInputBorderError(),
            focusedErrorBorder: ErrorDecoration().outlineInputBorderError(),
          ),
        ),
      ],
    );
  }
}
