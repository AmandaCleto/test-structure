import 'package:teste/ui/shared/inputs/contracts/i_error.dart';
import 'package:teste/ui/shared/inputs/contracts/i_validator.dart';

class EmailCellphoneValidation implements IValidator {
  @override
  List<String> validate(String? value) {
    final errors = <String>[];

    if (value == null || value.isEmpty) {
      errors.add("empty");
    }

    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

    if (value != null && value.isNotEmpty && !emailRegex.hasMatch(value)) {
      errors.add("invalid_format");
    }

    return errors;
  }
}

class EmailCellphoneErrors implements IError {
  @override
  String? getErrorMessage(List<String> validationTypes) {
    if (validationTypes.isEmpty) {
      return null;
    }

    if (validationTypes.contains('empty')) {
      return "O campo e-mail ou celular não pode ser vazio.";
    }

    if (validationTypes.contains('invalid_format')) {
      return "O formato do e-mail ou celular é inválido.";
    }

    return "Erro desconhecido.";
  }
}
