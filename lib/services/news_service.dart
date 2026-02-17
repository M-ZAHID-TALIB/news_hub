import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_reader_app/models/article_model.dart';

class NewsService {
  static const String _apiKey = '96ae59074c6a480594ffad62fc8b4441';
  static const String _baseUrl = 'https://newsapi.org/v2/top-headlines';

  Future<List<Article>> fetchNews({
    String category = 'general',
    String? query,
  }) async {
    String urlString = '$_baseUrl?apiKey=$_apiKey&country=us';
    if (query != null && query.isNotEmpty) {
      urlString += '&q=$query';
    } else {
      urlString += '&category=$category';
    }

    final url = Uri.parse(urlString);

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> articlesJson = data['articles'];
        return articlesJson.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      throw Exception('Error fetching news: $e');
    }
  }
}
