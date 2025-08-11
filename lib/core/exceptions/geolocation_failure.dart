import 'package:weatherforecast/core/exceptions/failure.dart';

class GeolocationPermissionDeniedFailure extends Failure {
  @override
  String get message => 'Location permission denied';
}

class GeolocationPermissionDeniedForeverFailure extends Failure {
  @override
  String get message => 'Location permission denied forever';
}
