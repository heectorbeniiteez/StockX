import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:disney_app/lib/models/character.dart';

class DisneyService {
final String baseUrl = '[https://api.disneyapi.dev/character](https://api.disneyapi.dev/character)';

Future<List<Character>> fetchCharacters() async {
final response = await http.get(Uri.parse(baseUrl));
if (response.statusCode == 200) {
final data = json.decode(response.body);
final List results = data['data'];
return results.map((json) => Character.fromJson(json)).toList();
} else {
throw Exception('Error al cargar personajes');
}
}
}
