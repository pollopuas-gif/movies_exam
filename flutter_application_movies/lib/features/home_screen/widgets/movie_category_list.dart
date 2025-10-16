import 'package:flutter/material.dart';
import 'package:flutter_application_movies/data_models/movie_model.dart';
import 'package:flutter_application_movies/features/home_screen/widgets/movie_card_item.dart';

class MovieCategoryList extends StatelessWidget {
  final List<Movie> movies;

  const MovieCategoryList({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return MovieCardItem(movie: movie);
        },
      ),
    );
  }
}
