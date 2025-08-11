class UserResponseDto {
  static Map<String, dynamic> toJson(String id, String name, String email) {
    return {'id': id, 'name': name, 'email': email};
  }
}
