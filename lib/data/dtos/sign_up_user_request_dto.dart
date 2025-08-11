import 'dart:convert';

class SignUpUserRequestDto {
  static String toJsonString(
    String id,
    String name,
    String email,
    String password,
  ) {
    return jsonEncode({
      'id': id,
      'name': name,
      'email': email,
      'password': password,
    });
  }
}
