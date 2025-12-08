import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:disney_characters_app/models/character.dart';

class DisneyService {
  final String baseUrl = "https://api.disneyapi.dev/character";

  Future<List<Character>> getCharacters() async {
    final url = Uri.parse(baseUrl);
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Error al cargar personajes");
    }

    final Map<String, dynamic> jsonData = jsonDecode(response.body);
    final List results = jsonData["data"];
    return results.map((c) => Character.fromJson(c)).toList();
  }
}
