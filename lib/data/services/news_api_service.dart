import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:newas/data/models/article_model.dart';

class NewsApiService {
  final String _baseUrl = 'https://gnews.io/api/v4';
  final String _apiKey = 'a9b12d1864c885026205507775aabbf0';//  

  Future<List<ArticleModel>> fetchTopHeadlines({String? category, String? query, String? country}) async {
    try {
      String fullUrl = '';
      final String selectedCountry = country ?? 'br';
      
      final String selectedLang = (selectedCountry == 'us') ? 'en' : 'pt';

      if (query != null && query.isNotEmpty) {
        fullUrl = '$_baseUrl/search?q=$query&lang=$selectedLang&country=$selectedCountry&apikey=$_apiKey';
        
        if (category != null && category != 'general') {
          fullUrl += '&category=$category';
        }
      } else {
        final selectedCategory = category ?? 'general';
        fullUrl = '$_baseUrl/top-headlines?category=$selectedCategory&lang=$selectedLang&country=$selectedCountry&apikey=$_apiKey';
      }

      final response = await http.get(Uri.parse(fullUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> articlesJson = data['articles'] ?? [];
        
        return articlesJson.map((json) => ArticleModel.fromJson(json)).toList();
      } else {
        throw Exception('Falha ao carregar notícias. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erro de conexão ou requisição: $e');
    }
  }
}