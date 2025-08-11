import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:weatherforecast/config/env.dart';
import 'package:weatherforecast/data/repositories/auth_repository_impl.dart';
import 'package:weatherforecast/data/repositories/forecast_repository_impl.dart';
import 'package:weatherforecast/data/sources/forecast_data_source.dart';
import 'package:weatherforecast/data/sources/forecast_data_source_open_weather.dart';
import 'package:weatherforecast/data/sources/user_data_source.dart';
import 'package:weatherforecast/data/sources/user_data_source_fake.dart';
import 'package:weatherforecast/domain/repositories/auth_repository.dart';
import 'package:weatherforecast/domain/repositories/forecast_repository.dart';
import 'package:weatherforecast/domain/services/geolocation_service.dart';
import 'package:weatherforecast/domain/usecases/get_current_user_usecase.dart';
import 'package:weatherforecast/domain/usecases/get_forecast_usecase.dart';
import 'package:weatherforecast/domain/usecases/request_location_permission_usecase.dart';
import 'package:weatherforecast/domain/usecases/sign_in_usecase.dart';
import 'package:weatherforecast/domain/usecases/sign_out_usecase.dart';
import 'package:weatherforecast/domain/usecases/sign_up_usecase.dart';
import 'package:weatherforecast/services/geolocator_location_service.dart';
import 'package:weatherforecast/ui/controllers/sign_in_controller.dart';
import 'package:weatherforecast/ui/controllers/sign_up_controller.dart';
import 'package:weatherforecast/ui/controllers/home_controller.dart';

GetIt getIt = GetIt.instance;

class ContainerInjection {
  static void setup() {
    // Core dependencies
    getIt.registerLazySingleton<Dio>(
      () => Dio(BaseOptions(baseUrl: openWeatherApiUrl)),
    );
    getIt.registerLazySingleton<Geolocator>(() => Geolocator());
    getIt.registerLazySingleton<FlutterSecureStorage>(
      () => const FlutterSecureStorage(),
    );

    // Services
    getIt.registerLazySingleton<GeolocationService>(
      () => GeolocatorLocationService(),
    );

    // Data sources
    getIt.registerLazySingleton<ForecastDataSource>(
      () => ForecastDataSourceOpenWeather(
        apiKey: openWeatherApiKey,
        apiUrl: openWeatherApiUrl,
        dio: getIt(),
      ),
    );
    getIt.registerLazySingleton<UserDataSource>(
      () => UserDataSourceFake(storage: getIt()),
    );

    // Repositories
    getIt.registerLazySingleton<ForecastRepository>(
      () => ForecastRepositoryImpl(getIt(), getIt()),
    );
    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(getIt()),
    );

    // Use cases
    getIt.registerLazySingleton<GetForecastUseCase>(
      () => GetForecastUseCase(getIt()),
    );
    getIt.registerLazySingleton<SignInUseCase>(() => SignInUseCase(getIt()));
    getIt.registerLazySingleton<SignUpUseCase>(() => SignUpUseCase(getIt()));
    getIt.registerLazySingleton<GetCurrentUserUseCase>(
      () => GetCurrentUserUseCase(getIt()),
    );
    getIt.registerLazySingleton<SignOutUseCase>(() => SignOutUseCase(getIt()));
    getIt.registerLazySingleton<RequestLocationPermissionUseCase>(
      () => RequestLocationPermissionUseCase(getIt()),
    );

    // Controllers
    getIt.registerFactory<SignInController>(
      () => SignInController(signInUseCase: getIt()),
    );
    getIt.registerFactory<SignUpController>(
      () => SignUpController(signUpUseCase: getIt()),
    );
    getIt.registerFactory<HomeController>(
      () => HomeController(
        getForecastUseCase: getIt(),
        requestLocationPermissionUseCase: getIt(),
      ),
    );
  }
}
