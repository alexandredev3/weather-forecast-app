import 'package:dartz/dartz.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/services/geolocation_service.dart';

class RequestLocationPermissionUseCase {
  final GeolocationService _geolocationService;

  RequestLocationPermissionUseCase(this._geolocationService);

  Future<Either<Failure, bool>> call() async {
    return _geolocationService.requestLocationPermission();
  }
}
