import 'package:flutter/material.dart';
import 'package:flutter_application_movies/features/home_screen/controllers/home_controller.dart';
import 'package:flutter_application_movies/features/home_screen/widgets/movie_card_item.dart';
import 'package:flutter_application_movies/config/app_style/app_styles.dart';

class RecommendedMoviesGrid extends StatelessWidget {
  final HomeController controller;

  const RecommendedMoviesGrid({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: DropdownButton<String>(
                hint: const Text("Idioma", style: AppTextStyles.subtitle),
                value: controller.selectedLanguage,
                dropdownColor: AppColors.background,
                onChanged: (val) => controller.filterMovies(language: val),
                items: ['en', 'es', 'fr']
                    .map((lang) => DropdownMenuItem(
                          value: lang,
                          child: Text(lang.toUpperCase(),
                              style: AppTextStyles.subtitle),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: DropdownButton<String>(
                hint: const Text("Año", style: AppTextStyles.subtitle),
                value: controller.selectedYear,
                dropdownColor: AppColors.background,
                onChanged: (val) => controller.filterMovies(year: val),
                items: ['2023', '2024', '2025']
                    .map((year) => DropdownMenuItem(
                          value: year,
                          child: Text(year, style: AppTextStyles.subtitle),
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.6,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: controller.filteredMovies.length,
          itemBuilder: (context, index) {
            final movie = controller.filteredMovies[index];
            return MovieCardItem(movie: movie);
          },
        ),
      ],
    );
  }
}
