import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../classes/character.dart';

class CharacterScreen extends StatelessWidget {
  CharacterScreen({super.key});
  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Personajes de Star Wars")),
      body: FutureBuilder<List<Character>>(
        future: apiService.fetchCharacters(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 50),
                  const SizedBox(height: 18),
                  Text(
                    "Error al cargar los personajes: ${snapshot.error}",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: () {
                      (context as Element).markNeedsBuild();
                    },
                    child: const Text("Reintentar"),
                  ),
                ],
              ),
            );
          } else {
            final characters = snapshot.data!;
            return ListView.builder(
              itemCount: characters.length,
              itemBuilder: (context, index) {
                final character = characters[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: ListTile(
                    title: Text(character.name),
                    subtitle: Text(
                      "Altura: ${character.height} cm\n"
                      "Año de nacimiento: ${character.birth_year}\n"
                      "Género: ${character.gender}\n"
                      "Color de piel: ${character.skin_color}",
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
