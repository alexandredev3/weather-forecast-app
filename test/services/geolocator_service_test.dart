import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/data/models/location_model.dart';
import 'package:weatherforecast/domain/services/geolocation_service.dart';

import '../data/repositories/forecast_repository_test.dart';

class GeolocatorServiceMock extends Mock implements GeolocationService {}

void main() {
  late GeolocationService geolocationService = GeolocationServiceMock();

  test(
    'should return location when call to Geolocator is successful',
    () async {
      when(
        () => geolocationService.getCurrentLocation(),
      ).thenAnswer((_) async => Right(tLocation));

      final result = await geolocationService.getCurrentLocation();

      expect(result, isA<Right>());
      expect(result, Right(tLocation));

      verify(() => geolocationService.getCurrentLocation()).called(1);
      verifyNoMoreInteractions(geolocationService);
    },
  );
}

var tLocation = LocationModel(latitude: 10, longitude: 10);
