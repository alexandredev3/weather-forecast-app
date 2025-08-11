import 'package:dartz/dartz.dart';
import 'package:weatherforecast/data/sources/forecast_data_source.dart';
import 'package:weatherforecast/domain/entities/weather_entity.dart';
import 'package:weatherforecast/core/exceptions/app_failure.dart';
import 'package:weatherforecast/domain/repositories/forecast_repository.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/services/geolocation_service.dart';

class ForecastRepositoryImpl implements ForecastRepository {
  final ForecastDataSource _forecastDataSource;
  final GeolocationService _geolocationService;

  ForecastRepositoryImpl(this._forecastDataSource, this._geolocationService);

  @override
  Future<Either<Failure, WeatherEntity>> getCurrentUserLocationWeather() async {
    try {
      final location = await _geolocationService.getCurrentLocation();

      final lat = location.fold(
        (failure) => throw failure,
        (location) => location.latitude,
      );
      final lon = location.fold(
        (failure) => throw failure,
        (location) => location.longitude,
      );

      final weather = await _forecastDataSource.getWeather(lat, lon);
      return Right(weather);
    } on Failure catch (e) {
      return Left(Failure(message: e.message));
    } catch (e) {
      // Note: use something like sentry to log errors
      print(e);
      return Left(AppFailure());
    }
  }
}
