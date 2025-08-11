import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weatherforecast/core/exceptions/geolocation_failure.dart';
import 'package:weatherforecast/data/models/location_model.dart';
import 'package:weatherforecast/core/exceptions/failure.dart';
import 'package:weatherforecast/domain/services/geolocation_service.dart';

class GeolocatorLocationService implements GeolocationService {
  @override
  Future<Either<Failure, LocationModel>> getCurrentLocation() async {
    final position = await Geolocator.getCurrentPosition();
    return Right(
      LocationModel(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
      ),
    );
  }

  @override
  Future<Either<Failure, bool>> checkLocationPermission() async {
    final permission = await Geolocator.checkPermission();
    return Right(
      permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always,
    );
  }

  @override
  Future<Either<Failure, bool>> requestLocationPermission() async {
    final permission = await Geolocator.requestPermission();
    final isGranted =
        permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
    return isGranted
        ? Right(isGranted)
        : Left(GeolocationPermissionDeniedFailure());
  }
}
