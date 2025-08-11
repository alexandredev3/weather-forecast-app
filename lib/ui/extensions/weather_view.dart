import 'package:weatherforecast/domain/entities/weather_entity.dart';

extension WeatherView on WeatherEntity {
  String get tempInCelsius => '${(temp - 273.15).round()}°C';
  String get feelsLikeInCelsius => '${(feelsLike - 273.15).round()}°C';
  String get humidityInPercentage => '${humidity.round()}%';
  String get windSpeedInKmh => '${(windSpeed * 3.6).round()} km/h';

  String dailyMaxC(int index) => '${(daily[index].max - 273.15).round()}°C';
  String dailyMinC(int index) => '${(daily[index].min - 273.15).round()}°C';
}
