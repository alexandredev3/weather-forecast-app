import 'package:weatherforecast/data/dtos/open_weather_response_dto.dart';
import 'package:weatherforecast/data/mappers/open_weather_mapper.dart';
import 'package:weatherforecast/data/models/weather_model.dart';
import 'package:weatherforecast/data/sources/forecast_data_source.dart';
import 'package:dio/dio.dart';

class ForecastDataSourceOpenWeather implements ForecastDataSource {
  final String apiKey;
  final String apiUrl;
  final Dio dio;

  ForecastDataSourceOpenWeather({
    required this.apiKey,
    required this.apiUrl,
    required this.dio,
  });

  @override
  Future<WeatherModel> getWeather(double lat, double lon) async {
    try {
      print('apiUrl: $apiUrl');
      print('apiKey: $apiKey');
      print('lat: $lat');
      print('lon: $lon');

      final response = await dio.get(
        '$apiUrl/data/3.0/onecall?lat=$lat&lon=$lon&appid=$apiKey&units=metric',
      );

      final data = response.data;

      final weatherResponseDto = OpenWeatherResponseDto.fromJson(data);

      return OpenWeatherMapper.fromDto(weatherResponseDto);
    } catch (e) {
      rethrow;
    }
  }
}
