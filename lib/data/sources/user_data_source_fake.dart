import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:weatherforecast/data/mappers/fake_user_mapper.dart';
import 'package:weatherforecast/data/models/sign_in_result.dart';
import 'package:weatherforecast/data/models/user_model.dart';
import 'package:weatherforecast/data/sources/user_data_source.dart';
import 'package:weatherforecast/core/exceptions/auth_failure.dart';

String generateUniqueId() {
  final now = DateTime.now();
  final random = Random();
  return '${now.microsecondsSinceEpoch}-${random.nextInt(999999999)}';
}

// NOTE: This class simulates a real API behavior.
// - Business logic (like password validation) happens here (simulating server-side logic)
// - In a real application, this would make HTTP calls to a backend API
class UserDataSourceFake implements UserDataSource {
  final FlutterSecureStorage storage;

  UserDataSourceFake({required this.storage});

  @override
  Future<void> signUp(String name, String email, String password) async {
    try {
      final userAlreadyExists = await storage.containsKey(key: 'users_$email');
      if (userAlreadyExists) {
        throw UserAlreadyExistsFailure();
      }

      final userData = FakeUserMapper.createSignUpData(
        id: generateUniqueId(),
        name: name,
        email: email,
        password: password,
      );

      await storage.write(key: 'users_$email', value: userData);
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<SignInResult> signIn(String email, String password) async {
    try {
      final userExists = await storage.containsKey(key: 'users_$email');
      if (!userExists) {
        throw InvalidCredentialsFailure();
      }

      final userJson = await storage.read(key: 'users_$email');
      if (userJson == null) {
        throw InvalidCredentialsFailure();
      }

      final userDataJson = jsonDecode(userJson);
      if (userDataJson['password'] != password) {
        throw InvalidCredentialsFailure();
      }

      final userData = FakeUserMapper.extractUserData(userJson);

      final sessionAccessToken = generateUniqueId();
      final sessionId = generateUniqueId();
      final sessionExpiry = DateTime.now().add(const Duration(hours: 1));

      final sessionData = FakeUserMapper.createSessionData(
        sessionId: sessionId,
        userId: userData['id'],
        userEmail: userData['email'],
        accessToken: sessionAccessToken,
        expiredAt: sessionExpiry,
      );

      await storage.write(
        key: 'sessions_$sessionAccessToken',
        value: jsonEncode(sessionData),
      );

      return FakeUserMapper.createSignInResult(
        userData: userData,
        sessionId: sessionId,
        accessToken: sessionAccessToken,
        expiredAt: sessionExpiry,
      );
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<void> signOut(String sessionAccessToken) async {
    try {
      await storage.delete(key: 'sessions_$sessionAccessToken');
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<UserModel> getCurrentUser(String sessionAccessToken) async {
    try {
      final sessionData = await storage.read(
        key: 'sessions_$sessionAccessToken',
      );
      if (sessionData == null) {
        throw SessionExpiredFailure();
      }

      final sessionJson = jsonDecode(sessionData);

      final expiredAt = DateTime.parse(sessionJson['expired_at']);
      if (expiredAt.isBefore(DateTime.now())) {
        throw SessionExpiredFailure();
      }

      final userEmail = sessionJson['user_email'];
      final userJson = await storage.read(key: 'users_$userEmail');
      if (userJson == null) {
        throw SessionExpiredFailure();
      }

      return FakeUserMapper.userFromJsonString(userJson);
    } catch (_) {
      rethrow;
    }
  }
}
