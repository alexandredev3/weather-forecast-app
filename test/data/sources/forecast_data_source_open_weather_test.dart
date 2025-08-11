import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weatherforecast/data/models/weather_model.dart';
import 'package:weatherforecast/data/sources/forecast_data_source_open_weather.dart';

class MockDio extends Mock implements Dio {}

void main() {
  var dioMock = MockDio();
  var forecastDataSource = ForecastDataSourceOpenWeather(
    apiKey: '1234567890',
    apiUrl: 'https://api.openweathermap.org/data/2.5/weather',
    dio: dioMock,
  );

  test('should return weather model when the response is successful', () async {
    when(() => dioMock.get(any())).thenAnswer(
      (_) async => Response(
        data: {
          'current': {
            'temp': 292.87,
            'feels_like': 295.87,
            'humidity': 89,
            'wind_speed': 10,
            'weather': [
              {'description': 'Clouds'},
            ],
          },
          'daily': [
            {
              'temp': {'max': 305.4, 'min': 292.87},
              'sunrise': 1717939200,
              'sunset': 1717982400,
              'summary': 'Light rain',
            },
          ],
        },
        requestOptions: RequestOptions(path: ''),
      ),
    );

    final result = await forecastDataSource.getWeather(10, 10);

    expect(result, tWeatherModel);

    verify(() => dioMock.get(any())).called(1);
    verifyNoMoreInteractions(dioMock);
  });
}

var tWeatherModel = WeatherModel(
  windSpeed: 10,
  temp: 292.87,
  feelsLike: 295.87,
  humidity: 89,
  weather: [(description: 'Clouds')],
  daily: [
    (
      max: 305.4,
      min: 292.87,
      sunrise: 1717939200,
      sunset: 1717982400,
      summary: 'Light rain',
    ),
  ],
);
