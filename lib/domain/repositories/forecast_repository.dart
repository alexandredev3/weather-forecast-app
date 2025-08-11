import 'package:dartz/dartz.dart';
import 'package:weatherforecast/domain/entities/weather_entity.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';

abstract class ForecastRepository {
  Future<Either<Failure, WeatherEntity>> getCurrentUserLocationWeather();
}
