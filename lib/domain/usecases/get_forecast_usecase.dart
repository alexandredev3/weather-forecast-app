import 'package:dartz/dartz.dart';
import 'package:weatherforecast/domain/entities/weather_entity.dart';
import 'package:weatherforecast/domain/repositories/forecast_repository.dart';
import 'package:weatherforecast/domain/usecases/usecase.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';

class GetForecastUseCase extends UseCaseNoParams<WeatherEntity> {
  final ForecastRepository _repository;

  GetForecastUseCase(this._repository);

  @override
  Future<Either<Failure, WeatherEntity>> call() async {
    return await _repository.getCurrentUserLocationWeather();
  }
}
