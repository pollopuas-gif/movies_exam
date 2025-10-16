import 'package:flutter/material.dart';
import 'package:flutter_application_movies/config/api/api_service.dart';
import 'package:flutter_application_movies/config/app_style/app_styles.dart';
import 'package:flutter_application_movies/features/movie_detail_screen/movie_detail_controller.dart';
import 'package:flutter_application_movies/features/movie_detail_screen/movie_detail_info.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailScreen extends StatefulWidget {
  static const String routeName = '/movie_detail';
  final int movieId;
  final ApiService apiService;

  const MovieDetailScreen(
      {super.key, required this.movieId, required this.apiService});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  late final MovieDetailController controller;

  @override
  void initState() {
    super.initState();
    controller = MovieDetailController(
        apiService: widget.apiService, movieId: widget.movieId);
    controller.loadDetail();
  }

  Future<void> _openTrailer(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir el tráiler')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Detalle', style: AppTextStyles.title),
      ),
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.hasError || controller.movieDetail == null) {
            return Center(
              child: Text('No se pudo cargar la película',
                  style: AppTextStyles.subtitle),
            );
          }

          final trailerUrl = controller.getYoutubeTrailerUrl();

          return Column(
            children: [
              Expanded(child: MovieDetailInfo(detail: controller.movieDetail!)),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: trailerUrl == null
                            ? null
                            : () => _openTrailer(trailerUrl),
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Ver tráiler'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
