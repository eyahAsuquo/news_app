class NewsArticle {
  String author;
  String title;
  String description;
  String url;
  String imgUrl;
  String date;

  NewsArticle({
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.imgUrl,
    required this.date,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      author: json['author'] ?? "Unknown",
      title: json['title'] ?? "Unknown",
      description: json['description'] ?? "Unknown",
      url: json['url'] ?? "Unknown",
      imgUrl: json['urlToImage'] ?? "Unknown",
      date: json['publishedAt'] ?? "Unknown",
    );
  }
}
