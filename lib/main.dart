import 'package:flutter/material.dart';
import 'package:weatherforecast/config/env.dart';
import 'package:weatherforecast/core/container/injection.dart';
import 'package:weatherforecast/ui/controllers/sign_in_controller.dart';
import 'package:weatherforecast/ui/pages/sign_in_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadEnv();
  ContainerInjection.setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather Forecast',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          surface: Colors.white,
        ),
        textTheme: TextTheme(displayLarge: TextStyle()),
      ),
      home: LoginPage(controller: getIt.get<SignInController>()),
    );
  }
}
