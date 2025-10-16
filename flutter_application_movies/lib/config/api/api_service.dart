import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_endpoints.dart';

class ApiService {
  final String apiKey;

  ApiService(this.apiKey);

  Future<Map<String, dynamic>> _get(String url) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error al obtener datos: ${response.statusCode}');
    }
  }

  Future<List<dynamic>> getUpcomingMovies() async {
    final data = await _get(ApiEndpoints.upcomingMovies(apiKey));
    return data['results'] ?? [];
  }

  Future<List<dynamic>> getTrendingMovies() async {
    final data = await _get(ApiEndpoints.trendingMovies(apiKey));
    return data['results'] ?? [];
  }

  Future<Map<String, dynamic>> getMovieDetail(String movieId) async {
    return await _get(ApiEndpoints.movieDetail(movieId, apiKey));
  }
}
