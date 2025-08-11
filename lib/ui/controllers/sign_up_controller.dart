import 'package:dartz/dartz.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/usecases/sign_up_usecase.dart';

class SignUpController {
  final SignUpUseCase signUpUseCase;

  SignUpController({required this.signUpUseCase});

  Future<Either<Failure, void>> doSignUp({
    required String name,
    required String email,
    required String password,
  }) async {
    return await signUpUseCase(
      SignUpParams(name: name, email: email, password: password),
    );
  }
}
