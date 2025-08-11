import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/data/models/user_model.dart';
import 'package:weatherforecast/core/exceptions/app_failure.dart';
import 'package:weatherforecast/core/exceptions/auth_failure.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';
import 'package:weatherforecast/domain/usecases/sign_up_usecase.dart';

class AuthRepositoryMock extends Mock implements AuthRepository {}

void main() {
  var authRepository = AuthRepositoryMock();
  var signUpUseCase = SignUpUseCase(authRepository);

  test(
    'should sign up user when the call to the repository is successful',
    () async {
      when(
        () => authRepository.signUp(any(), any(), any()),
      ).thenAnswer((_) async => Right(tUser));

      final result = await signUpUseCase(
        SignUpParams(
          name: 'John Doe',
          email: 'john.doe@example.com',
          password: 'password',
        ),
      );

      expect(result, isA<Right>());
      expect(result, Right(tUser));

      verify(
        () => authRepository.signUp(
          'John Doe',
          'john.doe@example.com',
          'password',
        ),
      ).called(1);
      verifyNoMoreInteractions(authRepository);
    },
  );

  test(
    'should return internal failure when the repository throws an Exception',
    () async {
      when(
        () => authRepository.signUp(any(), any(), any()),
      ).thenAnswer((_) async => Left(AppFailure()));

      final result = await signUpUseCase(
        SignUpParams(
          name: 'John Doe',
          email: 'john.doe@example.com',
          password: 'password',
        ),
      );

      expect(result, isA<Left>());
      expect(result, Left(AppFailure()));

      verify(
        () => authRepository.signUp(
          'John Doe',
          'john.doe@example.com',
          'password',
        ),
      ).called(1);
      verifyNoMoreInteractions(authRepository);
    },
  );

  test(
    'should return user already exists failure when the repository throws a UserAlreadyExistsFailure',
    () async {
      when(
        () => authRepository.signUp(any(), any(), any()),
      ).thenAnswer((_) async => Left(UserAlreadyExistsFailure()));

      final result = await signUpUseCase(
        SignUpParams(
          name: 'John Doe',
          email: 'john.doe@example.com',
          password: 'password',
        ),
      );

      expect(result, isA<Left>());
      expect(result, Left(UserAlreadyExistsFailure()));

      verify(
        () => authRepository.signUp(
          'John Doe',
          'john.doe@example.com',
          'password',
        ),
      ).called(1);
      verifyNoMoreInteractions(authRepository);
    },
  );
}

var tUser = UserModel(id: '1', name: 'John Doe', email: 'john.doe@example.com');
