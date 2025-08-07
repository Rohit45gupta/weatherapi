import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_api/view/splash_screen.dart';
import 'package:weather_api/view_model/university_provider.dart';
import 'package:weather_api/view_model/weather_provider.dart';

void main() {
  runApp( MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => UniversityProvider()),
    ChangeNotifierProvider(create: (context) => WeatherProvider()),
  ],
  child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreen(),
    );
  }
}

