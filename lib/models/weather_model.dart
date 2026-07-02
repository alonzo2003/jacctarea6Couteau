class WeatherModel {
  final double temperature;
  final int humidity;
  final double windSpeed;
  final int weatherCode;
  final String cityName;

  WeatherModel({
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
    required this.cityName,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json, String city) {
    final current = json['current_weather'];
    return WeatherModel(
      temperature: (current['temperature'] as num).toDouble(),
      humidity: json['hourly']['relativehumidity_2m'].first as int? ?? 0,
      windSpeed: (current['windspeed'] as num).toDouble(),
      weatherCode: current['weathercode'] as int? ?? 0,
      cityName: city,
    );
  }

  String get description {
    if (weatherCode == 0) return 'Cielo Despejado';
    if (weatherCode <= 3) return 'Parcialmente Nublado';
    if (weatherCode <= 65) return 'Lluvia Ligera/Moderada';
    return 'Tormenta';
  }

  String get iconUrl {
    if (weatherCode == 0) return 'https://cdn-icons-png.flaticon.com/512/869/869869.png';
    if (weatherCode <= 3) return 'https://cdn-icons-png.flaticon.com/512/1163/1163765.png';
    return 'https://cdn-icons-png.flaticon.com/512/4088/4088981.png';
  }
}