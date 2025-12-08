class Character {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> films;
  final List<String> shortFilms;
  final List<String> tvShows;
  final List<String> videoGames;

  Character({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.films,
    required this.shortFilms,
    required this.tvShows,
    required this.videoGames,
  });

  factory Character.fromJson(Map<String, dynamic> json) => Character(
        id: json["_id"] ?? 0,
        name: json["name"] ?? "Unknown",
        imageUrl: json["imageUrl"] ?? "",
        films: List<String>.from(json["films"] ?? []),
        shortFilms: List<String>.from(json["shortFilms"] ?? []),
        tvShows: List<String>.from(json["tvShows"] ?? []),
        videoGames: List<String>.from(json["videoGames"] ?? []),
      );
}
