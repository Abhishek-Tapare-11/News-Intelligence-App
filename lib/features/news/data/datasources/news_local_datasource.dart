import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/article_model.dart';

final newsLocalDataSourceProvider = Provider<NewsLocalDataSource>((ref) => NewsLocalDataSource());

class NewsLocalDataSource {
  static const String favoritesBox = 'favorites';

  Future<void> init() async => await Hive.openBox(favoritesBox);

  Future<List<ArticleModel>> getFavorites() async {
    final box = Hive.box(favoritesBox);
    return box.values.map((e) => ArticleModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<void> toggleFavorite(ArticleModel article) async {
    final box = Hive.box(favoritesBox);
    final exists = box.values.any((e) => e['title'] == article.title);
    if (exists) {
      final key = box.keys.firstWhere((k) => box.get(k)!['title'] == article.title);
      await box.delete(key);
    } else {
      await box.add(article.toJson());
    }
  }

  Future<bool> isFavorite(String title) async {
    final box = Hive.box(favoritesBox);
    return box.values.any((e) => e['title'] == title);
  }
}