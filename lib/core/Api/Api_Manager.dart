import 'package:dio/dio.dart';
import 'package:news/core/Api/model/news_response.dart';

class ApiManager {
   final _dio = Dio(
    BaseOptions(
      followRedirects: false,
      baseUrl: 'https://newsapi.org/v2/',
      headers: {'X-Api-Key': '2b008a75a82e4c67a36659b31e33868a'},
    ),
  );
   Future<List<Articles>> getNews(String sourceId) async {
    try {
      var response = await _dio.get('everything?sources=$sourceId');
      if (response.statusCode == 200) {
        var data = NewsResponse.fromJson(response.data);
        return data.articles ?? [];
      } else {
        throw response.data;
      }
    } catch (e, s) {
      print(e);
      print(s);
      rethrow;
    }
  }

   Future<List<Source>> getSources(String categoryId) async {
    try {
      var response = await _dio.get(
        'top-headlines/sources',
        queryParameters: {'category': categoryId},
      );
      if (response.statusCode == 200) {
        List<Source> sources = [];
        var data = response.data['sources'];
        for (var e in data) {
          sources.add(Source.fromJson(e));
        }
        return sources;
      } else {
        throw response.data;
      }
    } catch (e) {
      print(e);
      rethrow;
    }
  }
}
