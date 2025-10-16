import 'package:flutter/material.dart';
import 'package:flutter_application_movies/config/api/api_endpoints.dart';
import 'package:flutter_application_movies/config/app_style/app_styles.dart';

class MovieDetailInfo extends StatelessWidget {
  final Map<String, dynamic> detail;
  const MovieDetailInfo({super.key, required this.detail});

  @override
  Widget build(BuildContext context) {
    final title = detail['title'] ?? '';
    final overview = detail['overview'] ?? '';
    final posterPath = detail['poster_path'];
    final releaseDate = detail['release_date'] ?? '';
    final voteAvg = detail['vote_average']?.toString() ?? '';
    final genres = (detail['genres'] as List<dynamic>?)
            ?.map((g) => g['name'] ?? '')
            .where((g) => g != null)
            .join(', ') ??
        '';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (posterPath != null)
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  '${ApiEndpoints.imageBaseUrl}$posterPath',
                  height: 300,
                  fit: BoxFit.cover,
                  errorBuilder: (context, err, st) =>
                      Container(height: 300, color: Colors.grey[800]),
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(title, style: AppTextStyles.title.copyWith(fontSize: 22)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 14),
              const SizedBox(width: 6),
              Text(releaseDate, style: AppTextStyles.subtitle),
              const SizedBox(width: 12),
              const Icon(Icons.star, size: 14),
              const SizedBox(width: 6),
              Text(voteAvg, style: AppTextStyles.subtitle),
            ],
          ),
          const SizedBox(height: 8),
          Text("Géneros: $genres", style: AppTextStyles.subtitle),
          const SizedBox(height: 12),
          Text("Descripción",
              style: AppTextStyles.title.copyWith(fontSize: 16)),
          const SizedBox(height: 6),
          Text(overview, style: AppTextStyles.subtitle),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
