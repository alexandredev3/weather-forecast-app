import 'dart:convert';

import 'package:weatherforecast/data/models/session_model.dart';
import 'package:weatherforecast/data/models/sign_in_result.dart';
import 'package:weatherforecast/data/models/user_model.dart';
import 'package:weatherforecast/domain/entities/session_entity.dart';
import 'package:weatherforecast/domain/entities/user_entity.dart';

class FakeUserMapper {
  static UserModel userFromJsonString(String jsonString) {
    final json = jsonDecode(jsonString);
    return UserModel(id: json['id'], name: json['name'], email: json['email']);
  }

  static UserModel userFromJson(Map<String, dynamic> json) {
    return UserModel(id: json['id'], name: json['name'], email: json['email']);
  }

  static UserEntity toEntity(UserModel model) {
    return UserEntity(id: model.id, name: model.name, email: model.email);
  }

  static UserModel fromEntity(UserEntity entity) {
    return UserModel(id: entity.id, name: entity.name, email: entity.email);
  }

  static String createSignUpData({
    required String id,
    required String name,
    required String email,
    required String password,
  }) {
    return jsonEncode({
      'id': id,
      'name': name,
      'email': email,
      'password': password,
    });
  }

  static Map<String, dynamic> extractUserData(String jsonString) {
    final json = jsonDecode(jsonString);
    return {'id': json['id'], 'name': json['name'], 'email': json['email']};
  }

  static Map<String, dynamic> createSessionData({
    required String sessionId,
    required String userId,
    required String userEmail,
    required String accessToken,
    required DateTime expiredAt,
  }) {
    return {
      'id': sessionId,
      'user_id': userId,
      'user_email': userEmail,
      'access_token': accessToken,
      'logged_at': DateTime.now().toIso8601String(),
      'expired_at': expiredAt.toIso8601String(),
    };
  }

  static SessionModel sessionFromJsonString(String jsonString) {
    final json = jsonDecode(jsonString);
    return SessionModel(
      id: json['id'],
      userId: json['user_id'],
      accessToken: json['access_token'],
      expiredAt: DateTime.parse(json['expired_at']),
    );
  }

  static SessionEntity sessionToEntity(SessionModel model) {
    return SessionEntity(
      id: model.id,
      userId: model.userId,
      accessToken: model.accessToken,
      expiredAt: model.expiredAt,
    );
  }

  static SignInResult createSignInResult({
    required Map<String, dynamic> userData,
    required String sessionId,
    required String accessToken,
    required DateTime expiredAt,
  }) {
    final user = UserModel(
      id: userData['id'],
      name: userData['name'],
      email: userData['email'],
    );

    final session = SessionModel(
      id: sessionId,
      userId: userData['id'],
      accessToken: accessToken,
      expiredAt: expiredAt,
    );

    return SignInResult(user: user, session: session);
  }

  static SignInResult signInFromModels({
    required UserModel user,
    required SessionModel session,
  }) {
    return SignInResult(user: user, session: session);
  }
}
