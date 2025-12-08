class Character {
final int id;
final String name;
final String? imageUrl;
final List<String> films;
final List<String> tvShows;
final List<String> videoGames;

Character({
required this.id,
required this.name,
this.imageUrl,
required this.films,
required this.tvShows,
required this.videoGames,
});

factory Character.fromJson(Map<String, dynamic> json) {
return Character(
id: json['_id'],
name: json['name'] ?? 'Sin nombre',
imageUrl: json['imageUrl'],
films: List<String>.from(json['films'] ?? []),
tvShows: List<String>.from(json['tvShows'] ?? []),
videoGames: List<String>.from(json['videoGames'] ?? []),
);
}
}
