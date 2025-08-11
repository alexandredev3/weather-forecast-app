import 'package:weatherforecast/data/models/sign_in_result.dart';
import 'package:weatherforecast/data/models/user_model.dart';

abstract class UserDataSource {
  Future<SignInResult> signIn(String email, String password);

  Future<void> signUp(String name, String email, String password);

  Future<UserModel> getCurrentUser(String sessionAccessToken);

  Future<void> signOut(String sessionAccessToken);
}
