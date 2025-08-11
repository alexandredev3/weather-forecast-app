import 'package:weatherforecast/data/dtos/open_weather_response_dto.dart';
import 'package:weatherforecast/data/models/weather_model.dart';
import 'package:weatherforecast/domain/entities/weather_entity.dart';

class OpenWeatherMapper {
  static WeatherModel fromDto(OpenWeatherResponseDto dto) {
    return WeatherModel(
      temp: dto.temp,
      feelsLike: dto.feelsLike,
      humidity: dto.humidity,
      windSpeed: dto.windSpeed,
      weather: dto.weather,
      daily: dto.daily,
    );
  }

  static WeatherEntity toEntity(WeatherModel model) {
    return WeatherEntity(
      temp: model.temp,
      feelsLike: model.feelsLike,
      humidity: model.humidity,
      windSpeed: model.windSpeed,
      weather: model.weather,
      daily: model.daily,
    );
  }

  static WeatherModel fromEntity(WeatherEntity entity) {
    return WeatherModel(
      temp: entity.temp,
      feelsLike: entity.feelsLike,
      humidity: entity.humidity,
      windSpeed: entity.windSpeed,
      weather: entity.weather,
      daily: entity.daily,
    );
  }
}
