class SignResponseDto {
  static Map<String, dynamic> toJson(
    ({
      String id,
      String name,
      String email,
      String accessToken,
      DateTime expiredAt,
    })
    json,
  ) {
    return {
      'id': json.id,
      'name': json.name,
      'email': json.email,
      'accessToken': json.accessToken,
      'expiredAt': json.expiredAt.toIso8601String(),
    };
  }

  static ({
    String id,
    String name,
    String email,
    String accessToken,
    DateTime expiredAt,
  })
  fromJson(Map<String, dynamic> json) {
    return (
      id: json['user']['id'],
      name: json['user']['name'],
      email: json['user']['email'],
      accessToken: json['user']['accessToken'],
      expiredAt: DateTime.parse(json['user']['expiredAt']),
    );
  }
}
