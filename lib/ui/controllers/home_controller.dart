import 'package:dartz/dartz.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/entities/weather_entity.dart';
import 'package:weatherforecast/domain/usecases/get_forecast_usecase.dart';
import 'package:weatherforecast/domain/usecases/request_location_permission_usecase.dart';

class HomeController {
  final GetForecastUseCase getForecastUseCase;
  final RequestLocationPermissionUseCase requestLocationPermissionUseCase;

  HomeController({
    required this.getForecastUseCase,
    required this.requestLocationPermissionUseCase,
  });

  Future<Either<Failure, WeatherEntity>> loadCurrentLocationForecast() async {
    final permission = await requestLocationPermissionUseCase();
    return permission.fold(
      (failure) => Left(failure),
      (_) async => await getForecastUseCase(),
    );
  }
}
