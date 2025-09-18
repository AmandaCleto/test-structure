import 'package:teste/domain/dtos/authentication_dto.dart';

abstract class IAuthService {
  Future<void> checkEmail(String email);
  Future<LoginResponseDTO> login(String email, String password);
}

class AuthService implements IAuthService {
  @override
  Future<void> checkEmail(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email == 'notfound@test.com') {
      throw Exception('418');
    } else if (email == 'error@test.com') {
      throw Exception('500');
    }

    return;
  }

  @override
  Future<LoginResponseDTO> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    if (password != '123456') {
      throw Exception('418');
    } else if (email == 'error@test.com') {
      throw Exception('500');
    }

    final responseMap = {'token': 'fake_jwt_token_for_${email}'};
    return LoginResponseDTO.fromMap(responseMap);
  }
}
