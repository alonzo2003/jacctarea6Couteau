import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../models/weather_model.dart';
import '../models/wordpress_model.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final weatherFutureProvider = FutureProvider<WeatherModel>((ref) async {
  return ref.watch(apiServiceProvider).getDominicanWeather();
});

final wordpressFutureProvider = FutureProvider<List<WordPressPost>>((ref) async {
  return ref.watch(apiServiceProvider).getWordPressPosts();
});