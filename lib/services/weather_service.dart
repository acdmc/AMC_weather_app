import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  static const apiKey = 'hihi';
  static const baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

static Future<Weather> getWeather(String cityName) async {
  try {
    final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

    final http.Response response = await http.get(Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return Weather.fromJson(data);
    }
    else if (response.statusCode == 404) {
      throw Exception('City not found');
    }
    else {
      throw Exception('Failed to load weather data');
    }
  } catch (e) {
    throw Exception('Failed to load weather data: $e');



  }


}
}