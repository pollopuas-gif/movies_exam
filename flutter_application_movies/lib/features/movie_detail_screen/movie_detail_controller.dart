import 'package:flutter/material.dart';
import 'package:flutter_application_movies/config/api/api_service.dart';

class MovieDetailController extends ChangeNotifier {
  final ApiService apiService;
  final int movieId;

  bool isLoading = true;
  bool hasError = false;
  Map<String, dynamic>? movieDetail;

  MovieDetailController({required this.apiService, required this.movieId});

  Future<void> loadDetail() async {
    try {
      isLoading = true;
      hasError = false;
      notifyListeners();

      final response = await apiService.getMovieDetail(movieId.toString());
      movieDetail = response;

      isLoading = false;
      notifyListeners();
    } catch (e) {
      hasError = true;
      isLoading = false;
      notifyListeners();
    }
  }

  /// Devuelve la URL de YouTube del primer trailer disponible
  String? getYoutubeTrailerUrl() {
    if (movieDetail == null) return null;
    final videos = movieDetail!['videos'];
    if (videos == null) return null;

    final results = videos['results'] as List<dynamic>?;
    if (results == null || results.isEmpty) return null;

    final trailer = results.firstWhere(
      (v) =>
          v['type']?.toString().toLowerCase() == 'trailer' &&
          v['site']?.toString().toLowerCase() == 'youtube',
      orElse: () => null,
    );

    if (trailer == null || trailer['key'] == null) return null;

    return 'https://www.youtube.com/watch?v=${trailer['key']}';
  }
}
