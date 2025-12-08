class Character {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> films;
  final List<String> tvShows;
  final String url;

  Character({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.films = const [],
    this.tvShows = const [],
    this.url = "",
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json["_id"] ?? 0,
      name: json["name"] ?? "Unknown",
      imageUrl: json["imageUrl"] ?? "",
      films: json["films"] != null ? List<String>.from(json["films"]) : [],
      tvShows:
          json["tvShows"] != null ? List<String>.from(json["tvShows"]) : [],
      url: json["url"] ?? "",
    );
  }
}
