import 'package:flutter/material.dart';
import 'package:flutter_application_movies/config/api/api_service.dart';
import 'package:flutter_application_movies/data_models/movie_model.dart';
import 'package:flutter_application_movies/config/local_storage/cache_manager.dart';

class HomeController extends ChangeNotifier {
  final ApiService apiService;

  List<Movie> upcomingMovies = [];
  List<Movie> trendingMovies = [];
  List<Movie> filteredMovies = [];

  bool isLoading = true;
  bool hasError = false;

  String? selectedLanguage;
  String? selectedYear;

  HomeController(this.apiService);

  Future<void> loadMovies() async {
    try {
      isLoading = true;
      notifyListeners();

      final cached = await CacheManager.getData("movies_cache");
      if (cached != null) {
        trendingMovies =
            (cached['trending'] as List).map((e) => Movie.fromJson(e)).toList();
        upcomingMovies =
            (cached['upcoming'] as List).map((e) => Movie.fromJson(e)).toList();
      }

      final trendingResponse = await apiService.getTrendingMovies();
      final upcomingResponse = await apiService.getUpcomingMovies();

      trendingMovies = trendingResponse.map((e) => Movie.fromJson(e)).toList();
      upcomingMovies = upcomingResponse.map((e) => Movie.fromJson(e)).toList();

      await CacheManager.saveData("movies_cache", {
        'trending': trendingResponse,
        'upcoming': upcomingResponse,
      });

      filteredMovies = List.from(trendingMovies);
      isLoading = false;
      notifyListeners();
    } catch (e) {
      hasError = true;
      isLoading = false;
      notifyListeners();
    }
  }

  void filterMovies({String? language, String? year}) {
    selectedLanguage = language;
    selectedYear = year;

    filteredMovies = trendingMovies
        .where((movie) {
          final matchesLanguage = language == null ||
              (movie.overview?.toLowerCase().contains(language.toLowerCase()) ??
                  false);
          final matchesYear =
              year == null || (movie.releaseDate?.startsWith(year) ?? false);
          return matchesLanguage && matchesYear;
        })
        .take(6)
        .toList();

    notifyListeners();
  }
}
