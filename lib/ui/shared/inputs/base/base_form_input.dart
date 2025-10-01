import '../base/base_form_input_controller.dart';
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
  @protected
  final List<TextInputFormatter>? inputFormatters;

  const BaseFormInput({
    super.key,
    required this.controller,
    required this.label,
    this.placeholder,
    this.textInputType = TextInputType.text,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(label, textAlign: TextAlign.left),
        ),
        ListenableBuilder(
          listenable: controller,
          builder: (context, child) {
            return TextFormField(
              controller: controller.textEditingController,
              keyboardType: textInputType,
              inputFormatters: inputFormatters,
              autovalidateMode: controller.initialValue.isEmpty
                  ? AutovalidateMode.onUserInteraction
                  : AutovalidateMode.always,
              decoration: InputDecoration(
                hintText: placeholder,
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                return controller.errorMessage;
              },
              onChanged: (value) {
                controller.validate(value);
              },
            );
          },
        ),
      ],
    );
  }
}
