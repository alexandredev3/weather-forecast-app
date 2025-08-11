import 'package:dartz/dartz.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';

class SignOutUseCase {
  final AuthRepository _authRepository;

  SignOutUseCase(this._authRepository);

  Future<Either<Failure, void>> call(String sessionAccessToken) async {
    return await _authRepository.signOut(sessionAccessToken);
  }
}
