import 'package:flutter_test/flutter_test.dart';
import 'package:weatherforecast/data/models/weather_model.dart';

void main() {
  test('should convert from kelvin to celsius', () {
    final weatherModel = WeatherModel(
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

    expect(weatherModel.kevinInCelsius, 20);
    expect(weatherModel.feelsLikeInCelsius, 23);
  });

  test('should convert from mps to kmh', () {
    final weatherModel = WeatherModel(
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

    expect(weatherModel.windSpeedInKmh, 36);
  });

  test('should return humidity in percentage', () {
    final weatherModel = WeatherModel(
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

    expect(weatherModel.humidityInPercentage, 89);
  });
}
