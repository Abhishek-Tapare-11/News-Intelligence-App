import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/news/data/datasources/news_local_datasource.dart';
import 'features/news/data/models/article_model.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ArticleModelAdapter());
  await NewsLocalDataSource().init();
  await AuthLocalDataSource().init();

  runApp(const ProviderScope(child: MyApp()));
}