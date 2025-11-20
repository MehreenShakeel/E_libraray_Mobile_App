class Book {
  final String id;
  final String title;
  final String author;
  final String coverUrl;
  final String summary;
  final String category;
  final double rating;
  bool isFavourite;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.summary,
    required this.category,
    required this.rating,
    this.isFavourite = false,
  });

  Book copyWith({
    String? id,
    String? title,
    String? author,
    String? coverUrl,
    String? summary,
    String? category,
    double? rating,
    bool? isFavourite,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      coverUrl: coverUrl ?? this.coverUrl,
      summary: summary ?? this.summary,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      isFavourite: isFavourite ?? this.isFavourite,
    );
  }
}