import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/data/models/session_model.dart';
import 'package:weatherforecast/data/models/sign_in_result.dart';
import 'package:weatherforecast/data/models/user_model.dart';
import 'package:weatherforecast/data/repositories/auth_repository_impl.dart';
import 'package:weatherforecast/data/sources/user_data_source.dart';
import 'package:weatherforecast/core/exceptions/app_failure.dart';
import 'package:weatherforecast/core/exceptions/auth_failure.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';

class UserDataSourceMock extends Mock implements UserDataSource {}

void main() {
  late UserDataSource userDataSource = UserDataSourceMock();

  AuthRepository authRepository = AuthRepositoryImpl(userDataSource);

  test(
    'should return user when the call to the data source is successful',
    () async {
      when(
        () => userDataSource.signIn(any(), any()),
      ).thenAnswer((_) async => tSignInResult);

      var result = await authRepository.signIn(
        'john.doe@example.com',
        'password',
      );

      expect(result, isA<Right>());
      expect(
        result,
        Right(tSignInResult.user),
      ); // Repository returns only user, not session

      verify(
        () => userDataSource.signIn('john.doe@example.com', 'password'),
      ).called(1);
      verifyNoMoreInteractions(userDataSource);
    },
  );

  test(
    'should return internal failure when the call to the data source is unsuccessful for an unknown reason',
    () async {
      when(
        () => userDataSource.signIn(any(), any()),
      ).thenThrow(Exception('e.g. some server internal error'));

      var result = await authRepository.signIn(
        'john.doe@example.com',
        'password',
      );

      expect(result, isA<Left>());
      expect(result, Left(AppFailure()));

      verify(
        () => userDataSource.signIn('john.doe@example.com', 'password'),
      ).called(1);
      verifyNoMoreInteractions(userDataSource);
    },
  );

  test(
    'should return invalid credentials failure when the call to the data source is unsuccessful for invalid credentials',
    () async {
      when(
        () => userDataSource.signIn(any(), any()),
      ).thenThrow(InvalidCredentialsFailure());

      var result = await authRepository.signIn(
        'john.doe@example.com',
        'password',
      );

      expect(result, isA<Left>());
      expect(result, Left(Failure(message: 'Invalid credentials')));

      verify(
        () => userDataSource.signIn('john.doe@example.com', 'password'),
      ).called(1);
      verifyNoMoreInteractions(userDataSource);
    },
  );
}

var tSignInResult = SignInResult(
  user: UserModel(id: '1', name: 'John Doe', email: 'john.doe@example.com'),
  session: SessionModel(
    id: '1',
    userId: '1',
    accessToken: 'accessToken',
    expiredAt: DateTime.now().add(const Duration(hours: 1)),
  ),
);
