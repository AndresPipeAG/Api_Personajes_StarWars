import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;
import '../classes/character.dart';

class ApiService {
  final String baseUrl = 'https://swapi.dev/api/people/';

  Future<List<Character>> fetchCharacters() async {
    try {
      print("Iniciando petición a: $baseUrl");
      final url = Uri.parse('$baseUrl');

      final response = await http
          .get(url, headers: {'Content-Type': 'application/json'})
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException(
                'La petición ha tardado demasiado tiempo en responder.',
              );
            },
          );

      if (response.statusCode == 200) {
        print("Respuesta exitosa. Procesando datos...");
        print("Respuesta completa: ${response.body}");
        final Map<String, dynamic> jsonData = jsonDecode(
          response.body,
        ); // ✅ Reconoce que es un Map
        final List<dynamic> results =
            jsonData['results']; // ✅ Extrae la lista del campo 'results'
        return results
            .map((character) => Character.fromJson(character))
            .toList();
      } else {
        print("Error HTTP: ${response.statusCode} - ${response.reasonPhrase}");
        throw Exception('Error al cargar los personajes');
      }
    } catch (e) {
      print("Error: $e");
      rethrow;
    }
  }
}
