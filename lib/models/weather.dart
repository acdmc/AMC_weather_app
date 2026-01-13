class Weather {
  final String cityName;
  final double temperature;
  final String description;
  final String country;
  final int humidity;
  final double windSpeed;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.country,
    required this.humidity,
    required this.windSpeed,
  });

  // Factory constructor to create a Weather object from a JSON map
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      // Use '??' to provide default values for robustness
      cityName: json['name'] ?? '',
      temperature: (json['main']?['temp'] ?? 0.0).toDouble(),
      description: json['weather']?[0]?['main'] ?? '',
      country: json['sys']?['country'] ?? '',
      humidity: json['main']?['humidity'] ?? 0,
      windSpeed: (json['wind']?['speed'] ?? 0.0).toDouble(),
    );
  }
}