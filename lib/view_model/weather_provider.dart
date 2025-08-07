// providers/weather_provider.dart
import 'package:flutter/material.dart';
import '../model/weather_model.dart';
import '../services/weather_service.dart';

class WeatherProvider with ChangeNotifier {
  WeatherApiModel? _weather;
  bool _isLoading = false;

  WeatherApiModel? get weather => _weather;
  bool get isLoading => _isLoading;

  Future<void> fetchWeather() async {
    _isLoading = true;
    notifyListeners();

    try {
      _weather = await WeatherApiService.fetchWeather();
    } catch (e) {
      print('Error: $e');
    }

    _isLoading = false;
    notifyListeners();
  }
}
