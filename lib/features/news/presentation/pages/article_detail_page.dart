import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news_intelligence/features/news/data/repositories/news_repository_impl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../data/models/article_model.dart';

class ArticleDetailPage extends ConsumerWidget {
  final ArticleModel article;
  const ArticleDetailPage({super.key, required this.article});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('Article', style: TextStyle(color: colorScheme.onSurface)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colorScheme.onSurface,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.urlToImage != null)
              Hero(
                tag: article.url ?? article.title,
                child: article.urlToImage != null
                    ? CachedNetworkImage(
                        imageUrl: article.urlToImage!,
                        fit: BoxFit.cover,
                        height: 300,
                        width: double.infinity,
                      )
                    : Container(height: 300, color: Colors.grey[300]),
              ),
            const SizedBox(height: 16),
            Text(
              article.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              article.author ?? '',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 16),
            Text(article.description ?? ''),
            const SizedBox(height: 16),
            if (article.content != null) Text(article.content!),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                if (article.url != null)
                  await launchUrl(Uri.parse(article.url!));
              },
              child: const Text('Read Full Article'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                await ref.read(newsRepositoryProvider).toggleFavorite(article);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Favorite toggled')),
                );
              },
              child: const Text('Save / Remove Favorite'),
            ),
          ],
        ),
      ),
    );
  }
}
