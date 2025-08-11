import 'package:weatherforecast/data/models/session_model.dart';
import 'package:weatherforecast/data/models/user_model.dart';

class SignInResult {
  final UserModel user;
  final SessionModel session;

  SignInResult({required this.user, required this.session});
}
