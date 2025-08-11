import 'package:dartz/dartz.dart';
import 'package:weatherforecast/data/models/location_model.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';

abstract class GeolocationService {
  Future<Either<Failure, LocationModel>> getCurrentLocation();
  Future<Either<Failure, bool>> checkLocationPermission();
  Future<Either<Failure, bool>> requestLocationPermission();
}
