class BlogModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String imageUrl;
  final String publishedAt;
  final String readingTime;
  final List<String> keywords;
  final bool isBookmarked;

  // Detail-only fields
  final String? authorName;
  final String? authorTitle;
  final String? authorAvatarUrl;
  final String? fullTitle;
  final List<String> bodyParagraphs;

  BlogModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imageUrl,
    required this.publishedAt,
    required this.readingTime,
    this.keywords = const [],
    this.isBookmarked = false,
    this.authorName,
    this.authorTitle,
    this.authorAvatarUrl,
    this.fullTitle,
    this.bodyParagraphs = const [],
  });

  BlogModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? imageUrl,
    String? publishedAt,
    String? readingTime,
    List<String>? keywords,
    bool? isBookmarked,
    String? authorName,
    String? authorTitle,
    String? authorAvatarUrl,
    String? fullTitle,
    List<String>? bodyParagraphs,
  }) {
    return BlogModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      publishedAt: publishedAt ?? this.publishedAt,
      readingTime: readingTime ?? this.readingTime,
      keywords: keywords ?? this.keywords,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      authorName: authorName ?? this.authorName,
      authorTitle: authorTitle ?? this.authorTitle,
      authorAvatarUrl: authorAvatarUrl ?? this.authorAvatarUrl,
      fullTitle: fullTitle ?? this.fullTitle,
      bodyParagraphs: bodyParagraphs ?? this.bodyParagraphs,
    );
  }
}
