import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class DisneyService {
  static const String baseUrl = "https://api.disneyapi.dev/character";

  Future<List<Character>> fetchCharacters() async {
    try {
      final url = Uri.parse(baseUrl);
      final res = await http.get(url);

      if (res.statusCode != 200) return [];

      final data = jsonDecode(res.body);
      final List characters = data["data"];

      return characters.map((c) => Character.fromJson(c)).toList();
    } catch (e) {
      print('Error fetching characters: $e');
      return [];
    }
  }
}
