import 'dart:convert';
import 'package:http/http.dart' as http;

class SwapiService {
  static const String baseUrl = 'https://swapi.tech/api';

  static Future<List<Map<String, dynamic>>> fetchFilms() async {
    final response = await http.get(Uri.parse('$baseUrl/films'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final results = data['result'] as List;
      List<Map<String, dynamic>> films = [];
      for (var item in results) {
        films.add(item['properties'] as Map<String, dynamic>);
      }
      films.sort((a, b) => (a['episode_id'] as int).compareTo(b['episode_id'] as int));
      return films;
    } else {
      throw Exception('Erreur chargement films');
    }
  }

  static Future<List<Map<String, dynamic>>> fetchPlanets() async {
    final response = await http.get(Uri.parse('$baseUrl/planets?page=1&limit=10'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final results = data['results'] as List;
      List<Map<String, dynamic>> planets = [];
      for (var item in results) {
        String uid = item['uid'];
        final detail = await fetchPlanetDetail(uid);
        if (detail != null) {
          planets.add(detail);
        }
      }
      return planets;
    } else {
      throw Exception('Erreur chargement planètes');
    }
  }

  static Future<Map<String, dynamic>?> fetchPlanetDetail(String uid) async {
    final response = await http.get(Uri.parse('$baseUrl/planets/$uid'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['result']['properties'] as Map<String, dynamic>;
    }
    return null;
  }

  static Future<List<Map<String, dynamic>>> fetchCharacters() async {
    final response = await http.get(Uri.parse('$baseUrl/people?page=1&limit=10'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final results = data['results'] as List;
      List<Map<String, dynamic>> characters = [];
      for (var item in results) {
        String uid = item['uid'];
        final detail = await fetchCharacterDetail(uid);
        if (detail != null) {
          characters.add(detail);
        }
      }
      return characters;
    } else {
      throw Exception('Erreur chargement personnages');
    }
  }

  static Future<Map<String, dynamic>?> fetchCharacterDetail(String uid) async {
    final response = await http.get(Uri.parse('$baseUrl/people/$uid'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['result']['properties'] as Map<String, dynamic>;
    }
    return null;
  }
}