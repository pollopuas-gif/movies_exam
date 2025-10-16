import 'package:flutter/material.dart';
import 'package:flutter_application_movies/config/api/api_endpoints.dart';
import 'package:flutter_application_movies/data_models/movie_model.dart';
import 'package:flutter_application_movies/config/app_style/app_styles.dart';

class MovieCardItem extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const MovieCardItem({super.key, required this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        margin: const EdgeInsets.only(right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                '${ApiEndpoints.imageBaseUrl}${movie.posterPath}',
                height: 180,
                width: 130,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: Colors.grey[800]),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              movie.title,
              style: AppTextStyles.subtitle.copyWith(color: Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
