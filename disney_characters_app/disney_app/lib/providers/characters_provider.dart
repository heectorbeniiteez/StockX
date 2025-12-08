import 'package:flutter/material.dart';
import '../models/character.dart';
import '../services/disney_service.dart';

class CharactersProvider extends ChangeNotifier {
  final DisneyService _service = DisneyService();

  List<Character> characters = [];
  bool isLoading = true;

  Future<void> loadCharacters() async {
    isLoading = true;
    notifyListeners();

    characters = await _service.fetchCharacters();

    isLoading = false;
    notifyListeners();
  }
}
