import 'package:dartz/dartz.dart';
import 'package:weatherforecast/domain/entities/user_entity.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, void>> signUp(
    String name,
    String email,
    String password,
  );

  Future<Either<Failure, UserEntity>> signIn(String email, String password);

  Future<Either<Failure, UserEntity>> getCurrentUser(String sessionAccessToken);

  Future<Either<Failure, void>> signOut(String sessionAccessToken);
}
