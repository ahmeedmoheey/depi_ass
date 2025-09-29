class Album {
  final int id;
  final int userId;
  final String title;

  const Album({
    required this.title,
    required this.id,
    required this.userId,
  });

  factory Album.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
      "userId": int userId,
      "id": int id,
      "title": String title,
      } =>
          Album(title: title, id: id, userId: userId),
      _ => throw const FormatException("Failed to load album"),
    };
  }
}
