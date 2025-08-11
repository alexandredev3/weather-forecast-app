import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/data/models/user_model.dart';
import 'package:weatherforecast/core/exceptions/app_failure.dart';
import 'package:weatherforecast/core/exceptions/auth_failure.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';
import 'package:weatherforecast/domain/usecases/get_current_user_usecase.dart';

class AuthRepositoryMock extends Mock implements AuthRepository {}

void main() {
  var authRepository = AuthRepositoryMock();
  var getCurrentUserUseCase = GetCurrentUserUseCase(authRepository);

  test(
    'should get current user when the call to the repository is successful',
    () async {
      when(
        () => authRepository.getCurrentUser(any()),
      ).thenAnswer((_) async => Right(tUser));

      final result = await getCurrentUserUseCase('accessToken');

      expect(result, isA<Right>());
      expect(result, Right(tUser));

      verify(() => authRepository.getCurrentUser('accessToken')).called(1);
      verifyNoMoreInteractions(authRepository);
    },
  );

  test(
    'should return internal failure when the repository throws an Exception',
    () async {
      when(
        () => authRepository.getCurrentUser(any()),
      ).thenAnswer((_) async => Left(AppFailure()));

      final result = await getCurrentUserUseCase('accessToken');

      expect(result, isA<Left>());
      expect(result, Left(AppFailure()));

      verify(() => authRepository.getCurrentUser('accessToken')).called(1);
      verifyNoMoreInteractions(authRepository);
    },
  );

  test(
    'should return session expired failure when the repository throws a SessionExpiredFailure',
    () async {
      when(
        () => authRepository.getCurrentUser(any()),
      ).thenAnswer((_) async => Left(SessionExpiredFailure()));

      final result = await getCurrentUserUseCase('accessToken');

      expect(result, isA<Left>());
      expect(result, Left(SessionExpiredFailure()));

      verify(() => authRepository.getCurrentUser('accessToken')).called(1);
      verifyNoMoreInteractions(authRepository);
    },
  );
}

var tUser = UserModel(id: '1', name: 'John Doe', email: 'john.doe@example.com');
