import 'package:weatherforecast/core/exceptions/failure.dart';

class InvalidCredentialsFailure extends Failure {
  @override
  String get message => 'Invalid credentials';
}

class UserAlreadyExistsFailure extends Failure {
  @override
  String get message =>
      'User already registered with this email. Please use a different email.';
}

class SessionExpiredFailure extends Failure {
  @override
  String get message => 'Session expired. Please sign in again.';
}
