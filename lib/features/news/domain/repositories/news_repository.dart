import '../../data/models/article_model.dart';

abstract class NewsRepository {
  Future<List<ArticleModel>> getTopHeadlines({String category, int page});
  Future<List<ArticleModel>> searchArticles(String query, {int page});
  Future<List<ArticleModel>> getFavorites();
  Future<void> toggleFavorite(ArticleModel article);
  Future<bool> isFavorite(String title);
}