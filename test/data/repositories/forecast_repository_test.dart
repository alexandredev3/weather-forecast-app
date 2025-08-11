import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/data/models/weather_model.dart';
import 'package:weatherforecast/data/repositories/forecast_repository_impl.dart';
import 'package:weatherforecast/data/sources/forecast_data_source.dart';
import 'package:weatherforecast/data/models/location_model.dart';
import 'package:weatherforecast/domain/repositories/forecast_repository.dart';
import 'package:weatherforecast/core/exceptions/app_failure.dart';
import 'package:weatherforecast/domain/services/geolocation_service.dart';

class ForecastDataSourceMock extends Mock implements ForecastDataSource {}

class GeolocationServiceMock extends Mock implements GeolocationService {}

void main() {
  late ForecastDataSource forecastDataSource = ForecastDataSourceMock();
  late GeolocationService geolocationService = GeolocationServiceMock();

  ForecastRepository forecastRepository = ForecastRepositoryImpl(
    forecastDataSource,
    geolocationService,
  );

  test(
    'should return weather data when the call to the data source is successful',
    () async {
      when(() => geolocationService.getCurrentLocation()).thenAnswer(
        (_) async => Right(LocationModel(latitude: 10, longitude: 10)),
      );

      when(
        () => forecastDataSource.getWeather(any(), any()),
      ).thenAnswer((_) async => tWeatherModel);

      final result = await forecastRepository.getCurrentUserLocationWeather();

      expect(result, isA<Right>());
      expect(result, Right(tWeatherModel));

      verify(() => forecastDataSource.getWeather(any(), any())).called(1);
      verifyNoMoreInteractions(forecastDataSource);
    },
  );

  test(
    'should return internal failure when the call to the data source is unsuccessful for an unknown reason',
    () async {
      when(() => geolocationService.getCurrentLocation()).thenAnswer(
        (_) async => Right(LocationModel(latitude: 10, longitude: 10)),
      );

      when(() => forecastDataSource.getWeather(any(), any())).thenThrow(
        Exception('e.g. some server internal error while fetching weather'),
      );

      final result = await forecastRepository.getCurrentUserLocationWeather();

      expect(result, isA<Left>());
      expect(result, Left(AppFailure()));

      verify(() => forecastDataSource.getWeather(any(), any())).called(1);
      verifyNoMoreInteractions(forecastDataSource);
    },
  );
}

var tWeatherModel = WeatherModel(
  temp: 0,
  feelsLike: 0,
  windSpeed: 0,
  humidity: 0,
  weather: [],
  daily: [],
);
