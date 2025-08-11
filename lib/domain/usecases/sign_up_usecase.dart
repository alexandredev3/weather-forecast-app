import 'package:dartz/dartz.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';
import 'package:weatherforecast/domain/usecases/usecase.dart';

class SignUpParams {
  final String name;
  final String email;
  final String password;

  SignUpParams({
    required this.name,
    required this.email,
    required this.password,
  });
}

class SignUpUseCase implements UseCase<void, SignUpParams> {
  final AuthRepository _authRepository;

  SignUpUseCase(this._authRepository);

  @override
  Future<Either<Failure, void>> call(SignUpParams params) async {
    return await _authRepository.signUp(
      params.name,
      params.email,
      params.password,
    );
  }
}
