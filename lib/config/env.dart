import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> loadEnv() async {
  await dotenv.load(fileName: ".env");
}

String get openWeatherApiUrl => dotenv.env['OPEN_WEATHER_API_URL'] ?? '';
String get openWeatherApiKey => dotenv.env['OPEN_WEATHER_API_KEY'] ?? '';
