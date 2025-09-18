import 'package:teste/core/exceptions.dart';

class AuthValidator {
  static void validateEmail(String email) {
    if (email.isEmpty || !email.contains('@')) {
      throw ValidationException('Por favor, insira um email válido.');
    }
  }

  static void validatePassword(String password) {
    if (password.length < 6) {
      throw ValidationException('A senha deve ter pelo menos 6 caracteres.');
    }
  }
}
