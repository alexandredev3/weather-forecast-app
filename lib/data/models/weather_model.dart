import 'package:weatherforecast/domain/entities/weather_entity.dart';

class WeatherModel extends WeatherEntity {
  WeatherModel({
    required super.temp,
    required super.feelsLike,
    required super.humidity,
    required super.windSpeed,
    required super.weather,
    required super.daily,
  });

  int get kevinInCelsius => (temp - 273.15).round();
  int get feelsLikeInCelsius => (feelsLike - 273.15).round();
  double get humidityInPercentage => humidity;
  int get windSpeedInKmh => (windSpeed * 3.6).round();
}
