import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:news_intelligence/features/news/data/datasources/news_local_datasource.dart';
import 'package:news_intelligence/features/news/data/repositories/news_repository_impl.dart';
import '../../data/models/article_model.dart';

final selectedCategoryProvider = StateProvider<String>((ref) => 'business');

final newsFeedProvider = FutureProvider.autoDispose
    .family<List<ArticleModel>, int>((ref, page) async {
      final repo = ref.read(newsRepositoryProvider);
      final category = ref.watch(selectedCategoryProvider);
      return repo.getTopHeadlines(category: category, page: page);
    });

final searchProvider = FutureProvider.autoDispose
    .family<List<ArticleModel>, String>((ref, query) async {
      if (query.length < 2) return [];
      final repo = ref.read(newsRepositoryProvider);
      return repo.searchArticles(query);
    });

final favoritesProvider = FutureProvider<List<ArticleModel>>((ref) async {
  final repo = ref.read(newsRepositoryProvider);
  return repo.getFavorites();
});

final favoritesNotifierProvider =
    StateNotifierProvider<FavoritesNotifier, AsyncValue<List<ArticleModel>>>((
      ref,
    ) {
      final ds = ref.watch(newsLocalDataSourceProvider);
      return FavoritesNotifier(ds);
    });

class FavoritesNotifier extends StateNotifier<AsyncValue<List<ArticleModel>>> {
  final NewsLocalDataSource _ds;

  FavoritesNotifier(this._ds) : super(const AsyncValue.loading()) {
    _load();
  }

  Future<void> _load() async {
    state = const AsyncValue.loading();
    try {
      final favorites = await _ds.getFavorites();
      state = AsyncValue.data(favorites);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> toggleFavorite(ArticleModel article) async {
    try {
      await _ds.toggleFavorite(article);
      await _load();
    } catch (e) {}
  }

  Future<bool> isFavorite(String title) => _ds.isFavorite(title);
}
