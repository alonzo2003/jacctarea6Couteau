import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/errors/exceptions.dart';
import '../models/gender_model.dart';
import '../models/age_model.dart';
import '../models/university_model.dart';
import '../models/weather_model.dart';
import '../models/pokemon_model.dart';
import '../models/wordpress_model.dart';


class ApiService {
  final http.Client _client = http.Client();

  Future<GenderModel> predictGender(String name) async {
    final response = await _client.get(Uri.parse('https://api.genderize.io/?name=$name'));
    if (response.statusCode == 200) {
      return GenderModel.fromJson(jsonDecode(response.body));
    }
    throw ServerException();
  }

  Future<AgeModel> predictAge(String name) async {
    final response = await _client.get(Uri.parse('https://api.agify.io/?name=$name'));
    if (response.statusCode == 200) {
      return AgeModel.fromJson(jsonDecode(response.body));
    }
    throw ServerException();
  }

  Future<List<UniversityModel>> getUniversities(String country) async {
    final response = await _client.get(Uri.parse('https://adamix.net/proxy.php?country=${Uri.encodeComponent(country)}'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => UniversityModel.fromJson(json)).toList();
    }
    throw ServerException();
  }

  Future<WeatherModel> getDominicanWeather() async {
    // Coordenadas de Santo Domingo
    final response = await _client.get(Uri.parse('https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current_weather=true&hourly=relativehumidity_2m'));
    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body), 'Santo Domingo');
    }
    throw ServerException();
  }

  Future<PokemonModel> getPokemon(String name) async {
    final response = await _client.get(Uri.parse('https://pokeapi.co/api/v2/pokemon/${name.toLowerCase().trim()}'));
    if (response.statusCode == 200) {
      return PokemonModel.fromJson(jsonDecode(response.body));
    }
    throw ServerException('Pokémon no encontrado. Verifica el nombre.');
  }

  Future<List<WordPressPost>> getWordPressPosts() async {
    // Usando TechCrunch (Sitio alternativo robusto y funcional de WordPress con REST API pública)
    final response = await _client.get(Uri.parse('https://techcrunch.com/wp-json/wp/v2/posts?_embed&per_page=3'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => WordPressPost.fromJson(json)).toList();
    }
    throw ServerException();
  }
}