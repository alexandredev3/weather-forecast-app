import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/domain/repositories/forecast_repository.dart';
import 'package:weatherforecast/domain/entities/weather_entity.dart';
import 'package:weatherforecast/domain/usecases/get_forecast_usecase.dart';
import 'package:weatherforecast/core/exceptions/app_failure.dart';

class ForecastRepositoryMock extends Mock implements ForecastRepository {}

void main() {
  late ForecastRepository forecastRepository = ForecastRepositoryMock();

  GetForecastUseCase getForecastUseCase = GetForecastUseCase(
    forecastRepository,
  );

  test('should get forecast data from the repository', () async {
    when(
      () => forecastRepository.getCurrentUserLocationWeather(),
    ).thenAnswer((_) async => Right(tWeather));

    var result = await getForecastUseCase();

    expect(result, isA<Right>());
    expect(result, Right(tWeather));

    verify(() => forecastRepository.getCurrentUserLocationWeather()).called(1);
    verifyNoMoreInteractions(forecastRepository);
  });

  test(
    'should return internal failure when the repository throws an Exception',
    () async {
      when(
        () => forecastRepository.getCurrentUserLocationWeather(),
      ).thenAnswer((_) async => Left(AppFailure()));

      var result = await getForecastUseCase();

      expect(result, isA<Left>());
      expect(result, Left(AppFailure()));

      verify(
        () => forecastRepository.getCurrentUserLocationWeather(),
      ).called(1);
      verifyNoMoreInteractions(forecastRepository);
    },
  );
}

var tWeather = WeatherEntity(
  windSpeed: 10,
  temp: 10,
  feelsLike: 10,
  humidity: 10,
  weather: [],
  daily: [],
);
