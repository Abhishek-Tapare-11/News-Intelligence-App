import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/network/api_client.dart';
import '../models/article_model.dart';

final newsRemoteDataSourceProvider = Provider<NewsRemoteDataSource>((ref) {
  return NewsRemoteDataSource(ref.read(apiClientProvider));
});

class NewsRemoteDataSource {
  final ApiClient _client;
  NewsRemoteDataSource(this._client);

  Future<List<ArticleModel>> getTopHeadlines({
    String category = 'business',
    int page = 1,
  }) async {
    final data = await _client.get('top-headlines', queryParams: {
      'category': category,
      'page': page.toString(),
      'pageSize': '20',
      'language': 'en',
    });
    return (data['articles'] as List)
        .map((e) => ArticleModel.fromJson(e))
        .toList();
  }

  Future<List<ArticleModel>> searchArticles(String query, {int page = 1}) async {
    final data = await _client.get('everything', queryParams: {
      'q': query,
      'page': page.toString(),
      'pageSize': '20',
      'language': 'en',
      'sortBy': 'publishedAt',
    });
    return (data['articles'] as List)
        .map((e) => ArticleModel.fromJson(e))
        .toList();
  }
}