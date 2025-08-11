import 'package:equatable/equatable.dart';

class WeatherEntity extends Equatable {
  final double temp;
  final double feelsLike;
  final double humidity;
  final double windSpeed;
  final List<({String description})> weather;
  final List<
    ({double max, double min, double sunrise, double sunset, String summary})
  >
  daily;

  WeatherEntity({
    required this.temp,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.weather,
    required this.daily,
  });

  @override
  List<Object?> get props => [temp, feelsLike, humidity, weather, daily];
}
