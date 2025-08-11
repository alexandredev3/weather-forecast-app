import 'package:dartz/dartz.dart';
import 'package:weatherforecast/data/sources/user_data_source.dart';
import 'package:weatherforecast/domain/entities/user_entity.dart';
import 'package:weatherforecast/core/exceptions/app_failure.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final UserDataSource _userDataSource;

  AuthRepositoryImpl(this._userDataSource);

  @override
  Future<Either<Failure, UserEntity>> signIn(
    String email,
    String password,
  ) async {
    try {
      final signInResult = await _userDataSource.signIn(email, password);
      // Domain layer only gets user data, session stays in data layer
      return Right(signInResult.user);
    } on Failure catch (e) {
      return Left(Failure(message: e.message));
    } catch (e) {
      // Note: use something like sentry to log errors
      print(e);
      return Left(AppFailure());
    }
  }

  @override
  Future<Either<Failure, void>> signUp(
    String name,
    String email,
    String password,
  ) async {
    try {
      await _userDataSource.signUp(name, email, password);
      return Right(null);
    } on Failure catch (e) {
      return Left(Failure(message: e.message));
    } catch (e) {
      print(e);
      return Left(AppFailure());
    }
  }

  @override
  Future<Either<Failure, void>> signOut(String sessionAccessToken) async {
    try {
      await _userDataSource.signOut(sessionAccessToken);
      return Right(null);
    } on Failure catch (e) {
      return Left(Failure(message: e.message));
    } catch (e) {
      print(e);
      return Left(AppFailure());
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser(
    String sessionAccessToken,
  ) async {
    try {
      final user = await _userDataSource.getCurrentUser(sessionAccessToken);
      return Right(user);
    } on Failure catch (e) {
      return Left(Failure(message: e.message));
    } catch (e) {
      print(e);
      return Left(AppFailure());
    }
  }
}
