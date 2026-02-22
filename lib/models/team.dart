class Team {
  final String id;
  final String name;
  final String stadium;
  final String favoritePlayer;

  Team({
    required this.id,
    required this.name,
    required this.stadium,
    required this.favoritePlayer,
  });

  Team copyWith({
    String? id,
    String? name,
    String? stadium,
    String? favoritePlayer,
  }) {
    return Team(
      id: id ?? this.id,
      name: name ?? this.name,
      stadium: stadium ?? this.stadium,
      favoritePlayer: favoritePlayer ?? this.favoritePlayer,
    );
  }
}
