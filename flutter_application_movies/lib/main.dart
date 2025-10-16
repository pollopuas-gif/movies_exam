import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_application_movies/config/api/api_service.dart';
import 'package:flutter_application_movies/config/app_style/app_styles.dart';
import 'package:flutter_application_movies/features/home_screen/home_screen.dart';
import 'package:flutter_application_movies/features/movie_detail_screen/movie_detail_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  final apiKey = dotenv.env['TMDB_API_KEY'];
  if (apiKey == null || apiKey.isEmpty) {
    throw Exception("⚠️ No se encontró TMDB_API_KEY en el archivo .env");
  }

  final apiService = ApiService(apiKey);

  runApp(MyApp(apiService: apiService));
}

class MyApp extends StatelessWidget {
  final ApiService apiService;
  const MyApp({super.key, required this.apiService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Movies',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      home: HomeScreen(apiService: apiService),
      onGenerateRoute: (settings) {
        if (settings.name == MovieDetailScreen.routeName) {
          final args = settings.arguments as Map<String, dynamic>?;
          final movieId = args?['movieId'] as int?;
          if (movieId != null) {
            return MaterialPageRoute(
              builder: (_) =>
                  MovieDetailScreen(movieId: movieId, apiService: apiService),
            );
          }
        }
        return null;
      },
    );
  }
}
