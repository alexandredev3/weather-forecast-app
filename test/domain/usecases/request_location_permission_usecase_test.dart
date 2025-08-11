import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/core/exceptions/geolocation_failure.dart';
import 'package:weatherforecast/domain/services/geolocation_service.dart';
import 'package:weatherforecast/domain/usecases/request_location_permission_usecase.dart';

class MockGeolocationService extends Mock implements GeolocationService {}

void main() {
  final geolocationService = MockGeolocationService();
  final requestLocationPermissionUseCase = RequestLocationPermissionUseCase(
    geolocationService,
  );

  test('should return true if location permission is granted', () async {
    when(
      () => geolocationService.requestLocationPermission(),
    ).thenAnswer((_) async => Right(true));

    final result = await requestLocationPermissionUseCase();

    expect(result, isA<Right>());
    expect(result, Right(true));

    verify(() => geolocationService.requestLocationPermission()).called(1);
    verifyNoMoreInteractions(geolocationService);
  });

  test(
    'should return GeolocationPermissionDeniedFailure if location permission is denied ',
    () async {
      when(
        () => geolocationService.requestLocationPermission(),
      ).thenAnswer((_) async => Left(GeolocationPermissionDeniedFailure()));

      final result = await requestLocationPermissionUseCase();

      expect(result, isA<Left>());
      expect(result, Left(GeolocationPermissionDeniedFailure()));

      verify(() => geolocationService.requestLocationPermission()).called(1);
      verifyNoMoreInteractions(geolocationService);
    },
  );
}
