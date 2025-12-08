import 'package:flutter/material.dart';
import 'package:disney_app/models/character.dart';
import 'package:disney_app/services/disney_service.dart';

class CharactersProvider extends ChangeNotifier {
DisneyService _disneyService;

CharactersProvider({required DisneyService disneyService})
: _disneyService = disneyService;

List<Character> characters = [];
List<Character> filteredCharacters = [];
bool isLoading = false;
String? errorMessage;

void updateService(DisneyService service) {
_disneyService = service;
}

Future<void> loadCharacters() async {
isLoading = true;
errorMessage = null;
notifyListeners();
try {
characters = await _disneyService.fetchCharacters();
filteredCharacters = characters;
} catch (e) {
errorMessage = 'Error al cargar personajes: $e';
} finally {
isLoading = false;
notifyListeners();
}
}

void searchCharacters(String query) {
if (query.isEmpty) {
filteredCharacters = characters;
} else {
filteredCharacters = characters
.where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
.toList();
}
notifyListeners();
}
}
