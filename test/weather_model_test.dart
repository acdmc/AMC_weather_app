import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Adjust this import path to match your project's structure.
// For example, if your app is named 'my_weather_app', it would be:
// import 'package:my_weather_app/models/weather.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  // A group of tests for the Weather.fromJson factory constructor
  group('Weather.fromJson', () {

    // Test case 1: Parsing a complete and valid JSON object
    test('should correctly parse a valid JSON response from OpenWeatherMap', () {
      // Arrange: A realistic sample JSON response from OpenWeatherMap for Manila, PH.
      const String jsonString = '''
      {
        "coord": {
          "lon": 120.9822,
          "lat": 14.6042
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 30.15,
          "feels_like": 35.15,
          "temp_min": 29.88,
          "temp_max": 30.44,
          "pressure": 1010,
          "humidity": 74
        },
        "visibility": 10000,
        "wind": {
          "speed": 2.57,
          "deg": 80
        },
        "clouds": {
          "all": 75
        },
        "dt": 1683857393,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1683839843,
          "sunset": 1683886495
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // Act:
      // 1. Decode the JSON string into a Map
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Call the Weather.fromJson factory constructor
      final weather = Weather.fromJson(jsonMap);

      // Assert: Verify that the object was created correctly
      expect(weather, isA<Weather>());
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 30.15);
      expect(weather.description, 'Clouds');
      expect(weather.country, 'PH');
      expect(weather.humidity, 74);
      expect(weather.windSpeed, 2.57);
    });

    // Test case 2: Parsing an incomplete JSON to test robustness
    test('should handle missing or null fields gracefully', () {
      // Arrange: A sample JSON with some data missing to test robustness
      const String jsonString = '''
      {
        "weather": [
          {
            "main": "Clear"
          }
        ],
        "main": {
          "temp": 25.0
        },
        "name": "City With Missing Data"
      }
      ''';

      // Act:
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final weather = Weather.fromJson(jsonMap);

      // Assert:
      // Check that the available fields are parsed correctly
      expect(weather.cityName, 'City With Missing Data');
      expect(weather.temperature, 25.0);
      expect(weather.description, 'Clear');

      // Assert that optional fields are handled with default values.
      // This depends on the implementation in your Weather.fromJson method.
      // This test assumes they default to empty or zero values if not provided.
      expect(weather.country, ''); // Or whatever default you set
      expect(weather.humidity, 0); // Or whatever default you set
      expect(weather.windSpeed, 0.0); // Or whatever default you set
    });
  });
}