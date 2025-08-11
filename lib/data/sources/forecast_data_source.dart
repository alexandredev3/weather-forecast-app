import 'package:weatherforecast/data/models/weather_model.dart';

abstract class ForecastDataSource {
  Future<WeatherModel> getWeather(double lat, double lon);
}
