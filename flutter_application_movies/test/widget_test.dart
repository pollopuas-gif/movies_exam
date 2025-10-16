import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_movies/main.dart';
import 'package:flutter_application_movies/config/api/api_service.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    // Creamos un ApiService falso solo para inicializar MyApp
    final apiService = ApiService('FAKE_API_KEY');

    // Construimos la app
    await tester.pumpWidget(MyApp(apiService: apiService));

    // Verificamos que se haya cargado la pantalla principal correctamente
    expect(find.text('Películas 🎬'), findsOneWidget);
  });
}
