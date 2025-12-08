import 'package:flutter/material.dart';
import 'package:disney_characters_app/models/character.dart';
import 'package:disney_characters_app/services/disney_service.dart';

class CharactersProvider extends ChangeNotifier {
  final DisneyService _service = DisneyService();

  List<Character> characters = [];
  bool isLoading = true;

  CharactersProvider() {
    loadCharacters();
  }

  Future<void> loadCharacters() async {
    characters = await _service.getCharacters();
    isLoading = false;
    notifyListeners();
  }
}
