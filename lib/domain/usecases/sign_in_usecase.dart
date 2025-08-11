import 'package:dartz/dartz.dart';
import 'package:weatherforecast/domain/entities/user_entity.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';
import 'package:weatherforecast/domain/usecases/usecase.dart';

class SignInParams {
  final String email;
  final String password;

  SignInParams({required this.email, required this.password});
}

class SignInUseCase implements UseCase<UserEntity, SignInParams> {
  final AuthRepository _authRepository;

  SignInUseCase(this._authRepository);

  @override
  Future<Either<Failure, UserEntity>> call(SignInParams params) async {
    return await _authRepository.signIn(params.email, params.password);
  }
}
