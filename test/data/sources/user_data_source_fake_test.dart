import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/data/sources/user_data_source.dart';
import 'package:weatherforecast/data/sources/user_data_source_fake.dart';
import 'package:weatherforecast/core/exceptions/auth_failure.dart';

class SecureStorageMock extends Mock implements FlutterSecureStorage {}

void main() {
  late SecureStorageMock secureStorageMock;
  late UserDataSource userDataSource;

  setUp(() {
    secureStorageMock = SecureStorageMock();
    userDataSource = UserDataSourceFake(storage: secureStorageMock);
  });

  group('signUp', () {
    test(
      'should create a new user when the call to the data source is successful',
      () async {
        when(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).thenAnswer((_) async => false);

        when(
          () => secureStorageMock.write(
            key: any(named: 'key'),
            value: any(named: 'value'),
          ),
        ).thenAnswer((_) async => true);

        await userDataSource.signUp(
          'John Doe',
          'john.doe@example.com',
          'password',
        );

        verify(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).called(1);
        verify(
          () => secureStorageMock.write(
            key: 'users_john.doe@example.com',
            value: any(named: 'value'),
          ),
        ).called(1);
        verifyNoMoreInteractions(secureStorageMock);
      },
    );

    test(
      'should throw UserAlreadyExistsFailure when the user already exists',
      () async {
        when(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).thenAnswer((_) async => true);

        await expectLater(
          userDataSource.signUp('John Doe', 'john.doe@example.com', 'password'),
          throwsA(isA<UserAlreadyExistsFailure>()),
        );

        verify(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).called(1);
        verifyNoMoreInteractions(secureStorageMock);
      },
    );
  });

  group('signIn', () {
    test(
      'should return user when the call to the data source is successful',
      () async {
        when(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).thenAnswer((_) async => true);

        when(() => secureStorageMock.read(key: any(named: 'key'))).thenAnswer(
          (_) async => jsonEncode({
            'id': '1',
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'password': 'password',
          }),
        );

        when(
          () => secureStorageMock.write(
            key: any(named: 'key'),
            value: any(named: 'value'),
          ),
        ).thenAnswer((_) async => true);

        final result = await userDataSource.signIn(
          'john.doe@example.com',
          'password',
        );

        expect(result.user.id, '1');
        expect(result.user.name, 'John Doe');
        expect(result.user.email, 'john.doe@example.com');

        expect(result.session.id, isA<String>());
        expect(result.session.userId, '1');
        expect(result.session.accessToken, isA<String>());
        expect(result.session.expiredAt, isA<DateTime>());

        final expectedSessionExpiry = DateTime.now().add(
          const Duration(hours: 1),
        );
        final timeDiff = expectedSessionExpiry.difference(
          result.session.expiredAt,
        );
        expect(timeDiff.inMinutes, lessThan(2)); // 2 minutes tolerance

        verify(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).called(1);
        verify(() => secureStorageMock.read(key: any(named: 'key'))).called(1);
        verify(
          () => secureStorageMock.write(
            key: any(named: 'key'),
            value: any(named: 'value'),
          ),
        ).called(1);
        verifyNoMoreInteractions(secureStorageMock);
      },
    );

    test(
      'should throw InvalidCredentialsFailure when the user does not exist',
      () async {
        when(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).thenAnswer((_) async => false);

        await expectLater(
          userDataSource.signIn('john.doe@example.com', 'password'),
          throwsA(isA<InvalidCredentialsFailure>()),
        );

        verify(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).called(1);
        verifyNoMoreInteractions(secureStorageMock);
      },
    );

    test(
      'should throw InvalidCredentialsFailure when the password is incorrect',
      () async {
        when(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).thenAnswer((_) async => true);

        when(() => secureStorageMock.read(key: any(named: 'key'))).thenAnswer(
          (_) async => jsonEncode({
            'id': '1',
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'password': 'wrong_password',
          }),
        );

        await expectLater(
          userDataSource.signIn('john.doe@example.com', 'password'),
          throwsA(isA<InvalidCredentialsFailure>()),
        );

        verify(
          () => secureStorageMock.containsKey(key: any(named: 'key')),
        ).called(1);
        verify(() => secureStorageMock.read(key: any(named: 'key'))).called(1);
        verifyNoMoreInteractions(secureStorageMock);
      },
    );
  });

  group('signOut', () {
    test(
      'should delete the session when the call to the data source is successful',
      () async {
        when(
          () => secureStorageMock.delete(key: any(named: 'key')),
        ).thenAnswer((_) async => true);

        await userDataSource.signOut('accessToken');

        verify(
          () => secureStorageMock.delete(key: any(named: 'key')),
        ).called(1);
        verifyNoMoreInteractions(secureStorageMock);
      },
    );
  });

  group('getCurrentUser', () {
    test(
      'should return the current user when the call to the data source is successful',
      () async {
        when(
          () => secureStorageMock.read(key: 'sessions_accessToken'),
        ).thenAnswer(
          (_) async => jsonEncode({
            'id': 'session-id',
            'user_id': '1',
            'user_email': 'john.doe@example.com',
            'logged_at': DateTime.now().toIso8601String(),
            'expired_at': DateTime.now()
                .add(const Duration(hours: 1))
                .toIso8601String(),
          }),
        );

        when(
          () => secureStorageMock.read(key: 'users_john.doe@example.com'),
        ).thenAnswer(
          (_) async => jsonEncode({
            'id': '1',
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'password': 'password',
          }),
        );

        final result = await userDataSource.getCurrentUser('accessToken');

        expect(result.id, '1');
        expect(result.name, 'John Doe');
        expect(result.email, 'john.doe@example.com');

        verify(
          () => secureStorageMock.read(key: 'sessions_accessToken'),
        ).called(1);
        verify(
          () => secureStorageMock.read(key: 'users_john.doe@example.com'),
        ).called(1);
        verifyNoMoreInteractions(secureStorageMock);
      },
    );

    test(
      'should throw SessionExpiredFailure when the session is expired',
      () async {
        when(
          () => secureStorageMock.read(key: 'sessions_accessToken'),
        ).thenAnswer((_) async => null);

        await expectLater(
          userDataSource.getCurrentUser('accessToken'),
          throwsA(isA<SessionExpiredFailure>()),
        );

        verify(
          () => secureStorageMock.read(key: 'sessions_accessToken'),
        ).called(1);
        verifyNoMoreInteractions(secureStorageMock);
      },
    );
  });
}
