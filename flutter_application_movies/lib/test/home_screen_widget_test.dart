import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_movies/features/home_screen/home_screen.dart';
import 'package:flutter_application_movies/config/api/api_service.dart';

// ✅ FakeApiService extendiendo ApiService (ya no marca error)
class FakeApiService extends ApiService {
  FakeApiService() : super('FAKE_API_KEY');

  @override
  Future<List<dynamic>> getTrendingMovies() async {
    return [
      {
        'id': 1,
        'title': 'Tendencia 1',
        'overview': 'desc',
        'poster_path': '/p1.jpg',
        'release_date': '2024-01-01',
        'vote_average': 8.0,
      }
    ];
  }

  @override
  Future<List<dynamic>> getUpcomingMovies() async {
    return [
      {
        'id': 2,
        'title': 'Estreno 1',
        'overview': 'desc',
        'poster_path': '/p2.jpg',
        'release_date': '2024-06-01',
        'vote_average': 7.0,
      }
    ];
  }

  @override
  Future<Map<String, dynamic>> getMovieDetail(String movieId) async {
    // En pruebas no necesitamos detalle real
    return {
      'id': movieId,
      'title': 'Detalle falso',
      'overview': 'Descripción de prueba',
    };
  }
}

void main() {
  testWidgets('HomeScreen builds and shows categories',
      (WidgetTester tester) async {
    final fakeService = FakeApiService();

    await tester.pumpWidget(MaterialApp(
      home: HomeScreen(apiService: fakeService),
    ));

    // Inicialmente aparece el loading
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Simula carga y reconstrucción
    await tester.pumpAndSettle(const Duration(seconds: 1));

    // Verifica que las secciones se muestren
    expect(find.text('Próximos Estrenos'), findsOneWidget);
    expect(find.text('Tendencia'), findsOneWidget);
    expect(find.text('Recomendados para ti 💡'), findsOneWidget);

    // Verifica que las tarjetas con títulos se rendericen
    expect(find.text('Tendencia 1'), findsOneWidget);
    expect(find.text('Estreno 1'), findsOneWidget);
  });
}
