class Article {
  final String title;
  final String? description;
  final String? urlToImage;
  final String publishedAt;
  final String? url;
  final String? sourceName;

  Article({
    required this.title,
    this.description,
    this.urlToImage,
    required this.publishedAt,
    this.url,
    this.sourceName,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'No Title',
      description: json['description'],
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt'] ?? '',
      url: json['url'],
      sourceName: json['source'] != null ? json['source']['name'] : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt,
      'url': url,
      'source': {'name': sourceName},
    };
  }
}
