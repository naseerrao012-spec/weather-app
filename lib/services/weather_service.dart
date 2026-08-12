import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/current_weather.dart';
import '../models/forecast_item.dart';
import '../utils/constants.dart';

class WeatherService {
  // Weather by City Name
  Future<CurrentWeather> getWeatherByCity(String city) async {
    final url = Uri.parse(
      '${AppConstants.currentWeatherEndpoint}?q=$city&units=metric&appid=${AppConstants.apiKey}',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {cd C:\Users\Naseer\Downloads\weather_app
      return CurrentWeather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load weather for $city');
    }
  }

  // Weather by Coordinates (GPS)
  Future<CurrentWeather> getWeatherByCoordinates(double lat, double lon) async {
    final url = Uri.parse(
      '${AppConstants.currentWeatherEndpoint}?lat=$lat&lon=$lon&units=metric&appid=${AppConstants.apiKey}',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return CurrentWeather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load weather for current location');
    }
  }

  // Forecast by City Name
  Future<List<ForecastItem>> getForecastByCity(String city) async {
    final url = Uri.parse(
      '${AppConstants.forecastEndpoint}?q=$city&units=metric&appid=${AppConstants.apiKey}',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final list = data['list'] as List;
      return list.map((item) => ForecastItem.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load forecast for $city');
    }
  }

  // Forecast by Coordinates (GPS)
  Future<List<ForecastItem>> getForecastByCoordinates(double lat, double lon) async {
    final url = Uri.parse(
      '${AppConstants.forecastEndpoint}?lat=$lat&lon=$lon&units=metric&appid=${AppConstants.apiKey}',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final list = data['list'] as List;
      return list.map((item) => ForecastItem.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load forecast for current location');
    }
  }
}