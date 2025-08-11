import 'package:dartz/dartz.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/entities/user_entity.dart';
import 'package:weatherforecast/domain/usecases/sign_in_usecase.dart';

class SignInController {
  final SignInUseCase signInUseCase;

  SignInController({required this.signInUseCase});

  Future<Either<Failure, UserEntity>> doSignIn({
    required String email,
    required String password,
  }) async {
    return await signInUseCase(SignInParams(email: email, password: password));
  }
}
