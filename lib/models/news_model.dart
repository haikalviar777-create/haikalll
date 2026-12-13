class NewsModel {
  final String id;
  final String category;
  final String title;
  final String publishedDate;
  final String summary;
  final String content;
  final String imageTag;

  const NewsModel({
    required this.id,
    required this.category,
    required this.title,
    required this.publishedDate,
    required this.summary,
    required this.content,
    required this.imageTag,
  });

  NewsModel copyWith({
    String? category,
    String? title,
    String? publishedDate,
    String? summary,
    String? content,
  }) {
    return NewsModel(
      id: id,
      category: category ?? this.category,
      title: title ?? this.title,
      publishedDate: publishedDate ?? this.publishedDate,
      summary: summary ?? this.summary,
      content: content ?? this.content,
      imageTag: imageTag,
    );
  }
}
