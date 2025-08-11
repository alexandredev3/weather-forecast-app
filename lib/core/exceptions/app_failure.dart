import 'package:weatherforecast/core/exceptions/failure.dart';

class AppFailure extends Failure {
  @override
  String get message => 'Something went wrong. Please try again later.';
}
