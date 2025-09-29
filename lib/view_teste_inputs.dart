import 'package:flutter/material.dart';
import 'package:teste/ui/shared/inputs/types/cellphone/cellphone_input.dart';
import 'package:teste/ui/shared/inputs/types/emailCellphone/email_cellphone_input.dart';

class ViewTesteInputs extends StatefulWidget {
  const ViewTesteInputs({super.key});

  @override
  State<ViewTesteInputs> createState() => _ViewTesteInputsState();
}

class _ViewTesteInputsState extends State<ViewTesteInputs> {
  final _formKey = GlobalKey<FormState>();

  String _emailCellphoneUnmaske = '';
  String _emailCellphoneMask = '';

  String _cellphoneUnmaske = '';
  String _cellphoneMask = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              EmailCellphoneInput(
                initialValue: '',
                onChange: (unmaskedValue, maskedValue) {
                  setState(() {
                    _emailCellphoneUnmaske = unmaskedValue;
                    _emailCellphoneMask = maskedValue;
                  });
                },
              ),
              const SizedBox(height: 20),
              Text('Valor sem máscara no estado: $_emailCellphoneUnmaske'),
              Text('Valor com máscara no estado: $_emailCellphoneMask'),
              const SizedBox(height: 20),
              CellphoneInput(
                initialValue: '',
                onChange: (unmaskedValue, maskedValue) {
                  setState(() {
                    _cellphoneUnmaske = unmaskedValue;
                    _cellphoneMask = maskedValue;
                  });
                },
              ),
              const SizedBox(height: 20),
              Text('Valor sem máscara no estado: $_cellphoneUnmaske'),
              Text('Valor com máscara no estado: $_cellphoneMask'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // TODO submit
                  }
                },
                child: Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
