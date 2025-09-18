class LoginResponseDTO {
  final String token;

  LoginResponseDTO({required this.token});

  factory LoginResponseDTO.fromMap(Map<String, dynamic> map) {
    if (!map.containsKey('token')) {
      throw Exception('Token not found in response');
    }
    return LoginResponseDTO(
      token: map['token'] as String,
    );
  }
}
