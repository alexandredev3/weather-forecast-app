import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';
import 'package:weatherforecast/domain/usecases/sign_out_usecase.dart';

class AuthRepositoryMock extends Mock implements AuthRepository {}

void main() {
  var authRepository = AuthRepositoryMock();
  var signOutUseCase = SignOutUseCase(authRepository);

  test(
    'should sign out user when the call to the repository is successful',
    () async {
      when(
        () => authRepository.signOut(any()),
      ).thenAnswer((_) async => Right(null));

      final result = await signOutUseCase('accessToken');

      expect(result, isA<Right>());
      expect(result, Right(null));

      verify(() => authRepository.signOut('accessToken')).called(1);
      verifyNoMoreInteractions(authRepository);
    },
  );
}
