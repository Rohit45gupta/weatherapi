// services/weather_service.dart
import 'package:http/http.dart' as http;
import '../model/weather_model.dart';

class WeatherApiService {
  static Future<WeatherApiModel> fetchWeather() async {
    const url =
        'https://api.openweathermap.org/data/2.5/weather?lat=88.7676&lon=77.9899&appid=0e3b9b6d1eb15d7e2e84da8403ab426b';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return weatherApiModelFromJson(response.body);
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}
