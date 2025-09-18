import 'package:result_dart/result_dart.dart';
import 'package:teste/core/exceptions.dart';
import 'package:teste/data/services/auth/auth_service.dart';
import 'package:teste/domain/entities/authenticated_entity.dart';

abstract class IAuthRepository {
  Future<ResultDart<Unit, Exception>> checkEmail(String email);
  Future<ResultDart<AuthenticatedUserEntity, Exception>> login(
      String email, String password);
}

class AuthRepository implements IAuthRepository {
  final IAuthService _service;

  AuthRepository(this._service);

  @override
  Future<ResultDart<Unit, Exception>> checkEmail(String email) async {
    try {
      await _service.checkEmail(email);

      return const Success(unit);
    } on Exception catch (e) {
      if (e.toString().contains('418')) {
        return Failure(
            ValidationException('O e-mail informado não foi encontrado.'));
      }
      return Failure(ServerException('Ocorreu uma falha no servidor.'));
    }
  }

  @override
  Future<ResultDart<AuthenticatedUserEntity, Exception>> login(
      String email, String password) async {
    try {
      final dto = await _service.login(email, password);
      final entity = AuthenticatedUserEntity(token: dto.token);
      return Success(entity);
    } on Exception catch (e) {
      if (e.toString().contains('418')) {
        return Failure(ValidationException('A senha está incorreta.'));
      }
      return Failure(ServerException('Ocorreu uma falha no servidor.'));
    }
  }
}
