// lib/modules/auth/domain/entities/authenticated_user_entity.dart

// A entidade representa o usuário autenticado no núcleo do nosso negócio.
class AuthenticatedUserEntity {
  final String token;
  // Em um app real, poderia ter: final String userId; final String name; etc.

  AuthenticatedUserEntity({required this.token});
}
