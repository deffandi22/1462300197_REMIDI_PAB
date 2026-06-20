import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/article_model.dart';

class ApiService {
  static const String articlesUrl =
      'https://api.spaceflightnewsapi.net/v4/articles/?limit=20';

  Future<List<ArticleModel>> fetchArticles() async {
    final uri = Uri.parse(articlesUrl);
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil data berita. Status: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body);

    // Spaceflight News API v4 biasanya membungkus list artikel di key "results".
    // Fallback List tetap disiapkan agar aman jika format respons berubah.
    final List<dynamic> rawList;
    if (decoded is Map<String, dynamic> && decoded['results'] is List) {
      rawList = decoded['results'] as List<dynamic>;
    } else if (decoded is List) {
      rawList = decoded;
    } else {
      rawList = [];
    }

    return rawList
        .whereType<Map<String, dynamic>>()
        .map(ArticleModel.fromJson)
        .toList();
  }
}
