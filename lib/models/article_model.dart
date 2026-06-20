class ArticleModel {
  final int id;
  final String title;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final String publishedAt;

  const ArticleModel({
    required this.id,
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: _parseInt(json['id']),
      title: (json['title'] ?? 'Tanpa Judul').toString(),
      url: (json['url'] ?? '').toString(),
      imageUrl: (json['image_url'] ?? json['imageUrl'] ?? '').toString(),
      newsSite: (json['news_site'] ?? json['newsSite'] ?? 'Unknown Media').toString(),
      summary: (json['summary'] ?? 'Tidak ada ringkasan.').toString(),
      publishedAt: (json['published_at'] ?? json['publishedAt'] ?? '').toString(),
    );
  }

  factory ArticleModel.fromFirestore(Map<String, dynamic> data) {
    return ArticleModel(
      id: _parseInt(data['articleId']),
      title: (data['title'] ?? 'Tanpa Judul').toString(),
      url: (data['url'] ?? '').toString(),
      imageUrl: (data['imageUrl'] ?? '').toString(),
      newsSite: (data['newsSite'] ?? 'Unknown Media').toString(),
      summary: (data['summary'] ?? 'Tidak ada ringkasan.').toString(),
      publishedAt: (data['publishedAt'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toFavoriteMap({
    required String userId,
    required String userEmail,
  }) {
    return {
      'userId': userId,
      'userEmail': userEmail,
      'articleId': id,
      'title': title,
      'url': url,
      'imageUrl': imageUrl,
      'newsSite': newsSite,
      'summary': summary,
      'publishedAt': publishedAt,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }

  static int _parseInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }
}
