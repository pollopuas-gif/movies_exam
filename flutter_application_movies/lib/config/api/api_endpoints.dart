class ApiEndpoints {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  // Categorías
  static String upcomingMovies(String apiKey) =>
      '$baseUrl/movie/upcoming?api_key=$apiKey&language=es-MX&page=1';

  static String trendingMovies(String apiKey) =>
      '$baseUrl/trending/movie/week?api_key=$apiKey&language=es-MX';

  // Detalle de película
  static String movieDetail(String movieId, String apiKey) =>
      '$baseUrl/movie/$movieId?api_key=$apiKey&language=es-MX&append_to_response=videos';
}
