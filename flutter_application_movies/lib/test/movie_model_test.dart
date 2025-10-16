import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_movies/data_models/movie_model.dart';

void main() {
  test('Movie.fromJson maps fields correctly', () {
    final json = {
      'id': 123,
      'title': 'Mi Pelicula',
      'overview': 'Descripción',
      'poster_path': '/poster.jpg',
      'release_date': '2024-05-01',
      'vote_average': 7.8,
      'genres': [
        {'id': 1, 'name': 'Acción'}
      ]
    };

    final movie = Movie.fromJson(json);

    expect(movie.id, 123);
    expect(movie.title, 'Mi Pelicula');
    expect(movie.overview, 'Descripción');
    expect(movie.posterPath, '/poster.jpg');
    expect(movie.releaseDate, '2024-05-01');
    expect(movie.voteAverage, 7.8);
    expect(movie.genres?.length, 1);
  });
}
