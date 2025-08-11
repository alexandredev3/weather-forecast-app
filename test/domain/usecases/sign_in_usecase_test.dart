import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/domain/entities/user_entity.dart';
import 'package:weatherforecast/core/exceptions/app_failure.dart';
import 'package:weatherforecast/core/exceptions/auth_failure.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';
import 'package:weatherforecast/domain/usecases/sign_in_usecase.dart';

class AuthRepositoryMock extends Mock implements AuthRepository {}

void main() {
  late AuthRepository authRepository = AuthRepositoryMock();

  SignInUseCase signInUseCase = SignInUseCase(authRepository);

  test('should sign in user', () async {
    when(
      () => authRepository.signIn(any(), any()),
    ).thenAnswer((_) async => Right(tUser));

    var result = await signInUseCase(
      SignInParams(email: 'john.doe@example.com', password: 'password'),
    );

    expect(result, isA<Right>());
    expect(result, Right(tUser));

    verify(
      () => authRepository.signIn('john.doe@example.com', 'password'),
    ).called(1);
    verifyNoMoreInteractions(authRepository);
  });

  test(
    'should return internal failure when the repository throws an Exception',
    () async {
      when(
        () => authRepository.signIn(any(), any()),
      ).thenAnswer((_) async => Left(AppFailure()));

      var result = await signInUseCase(
        SignInParams(email: 'john.doe@example.com', password: 'password'),
      );

      expect(result, isA<Left>());
      expect(result, Left(AppFailure()));

      verify(
        () => authRepository.signIn('john.doe@example.com', 'password'),
      ).called(1);
      verifyNoMoreInteractions(authRepository);
    },
  );

  test(
    'should return invalid credentials failure when the repository throws a Failure',
    () async {
      when(
        () => authRepository.signIn(any(), any()),
      ).thenAnswer((_) async => Left(InvalidCredentialsFailure()));

      var result = await signInUseCase(
        SignInParams(email: 'john.doe@example.com', password: 'password'),
      );

      expect(result, isA<Left>());
      expect(result, Left(InvalidCredentialsFailure()));

      verify(
        () => authRepository.signIn('john.doe@example.com', 'password'),
      ).called(1);
      verifyNoMoreInteractions(authRepository);
    },
  );
}

var tUser = UserEntity(
  id: '1',
  name: 'John Doe',
  email: 'john.doe@example.com',
);
