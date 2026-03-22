import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news_intelligence/features/news/data/models/article_model.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_remote_datasource.dart';
import '../datasources/news_local_datasource.dart';

final newsRepositoryProvider = Provider<NewsRepository>((ref) {
  return NewsRepositoryImpl(
    ref.read(newsRemoteDataSourceProvider),
    ref.read(newsLocalDataSourceProvider),
  );
});

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource _remote;
  final NewsLocalDataSource _local;

  NewsRepositoryImpl(this._remote, this._local);

  @override
  Future<List<ArticleModel>> getTopHeadlines({String category = 'business', int page = 1}) =>
      _remote.getTopHeadlines(category: category, page: page);

  @override
  Future<List<ArticleModel>> searchArticles(String query, {int page = 1}) =>
      _remote.searchArticles(query, page: page);

  @override
  Future<List<ArticleModel>> getFavorites() => _local.getFavorites();

  @override
  Future<void> toggleFavorite(ArticleModel article) => _local.toggleFavorite(article);

  @override
  Future<bool> isFavorite(String title) => _local.isFavorite(title);
}