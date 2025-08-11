import 'package:dartz/dartz.dart';
import 'package:weatherforecast/domain/entities/user_entity.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';

class GetCurrentUserUseCase {
  final AuthRepository _authRepository;

  GetCurrentUserUseCase(this._authRepository);

  Future<Either<Failure, UserEntity>> call(String sessionAccessToken) async {
    return await _authRepository.getCurrentUser(sessionAccessToken);
  }
}
