import 'package:flutter/material.dart';
import 'package:flutter_application_movies/config/api/api_service.dart';
import 'package:flutter_application_movies/config/app_style/app_styles.dart';
import 'package:flutter_application_movies/features/home_screen/controllers/home_controller.dart';
import 'package:flutter_application_movies/features/home_screen/widgets/movie_category_list.dart';
import 'package:flutter_application_movies/features/home_screen/widgets/recommended_movies_grid.dart';

class HomeScreen extends StatefulWidget {
  final ApiService apiService;
  const HomeScreen({super.key, required this.apiService});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeController controller;

  @override
  void initState() {
    super.initState();
    controller = HomeController(widget.apiService);
    controller.loadMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Películas 🎬", style: AppTextStyles.title),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.hasError) {
            return Center(
                child: Text("Error al cargar datos",
                    style: AppTextStyles.subtitle));
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Próximos Estrenos", style: AppTextStyles.title),
                  const SizedBox(height: 8),
                  MovieCategoryList(movies: controller.upcomingMovies),
                  const SizedBox(height: 16),
                  const Text("Tendencia", style: AppTextStyles.title),
                  const SizedBox(height: 8),
                  MovieCategoryList(movies: controller.trendingMovies),
                  const SizedBox(height: 16),
                  const Text("Recomendados para ti 💡",
                      style: AppTextStyles.title),
                  const SizedBox(height: 8),
                  RecommendedMoviesGrid(controller: controller),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
