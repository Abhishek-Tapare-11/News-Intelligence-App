import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news_intelligence/features/news/presentation/controllers/news_providers.dart';
import 'package:news_intelligence/shared/widgets/article_card.dart';
import 'article_detail_page.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final _searchCtrl = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _searchCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Search News'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colorScheme.onSurface,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: SearchBar(
              controller: _searchCtrl,
              focusNode: _focusNode,
              hintText: 'Search articles, topics...',
              leading: Icon(
                Icons.search_rounded,
                color: colorScheme.onSurfaceVariant,
              ),
              elevation: const MaterialStatePropertyAll(1),
              backgroundColor: MaterialStatePropertyAll(
                colorScheme.surfaceVariant.withOpacity(0.5),
              ),
              shape: MaterialStatePropertyAll(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              padding: const MaterialStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              ),
              textStyle: MaterialStatePropertyAll(
                TextStyle(color: colorScheme.onSurface),
              ),
              hintStyle: MaterialStatePropertyAll(
                TextStyle(color: colorScheme.onSurfaceVariant),
              ),
              onSubmitted: (_) {
                setState(() {});
                _focusNode.unfocus();
              },
              onChanged: (_) => setState(() {}),
            ),
          ),

          Expanded(
            child: Consumer(
              builder: (context, ref, child) {
                final query = _searchCtrl.text.trim();

                if (query.length < 2) {
                  return _buildInitialState(colorScheme);
                }

                final asyncResult = ref.watch(searchProvider(query));

                return asyncResult.when(
                  data: (articles) {
                    if (articles.isEmpty) {
                      return _buildEmptyResult(colorScheme, query);
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        final article = articles[index];
                        return ArticleCard(
                          article: article,
                          onFavorite: () {
                            ref
                                .read(favoritesNotifierProvider.notifier)
                                .toggleFavorite(article);
                          },
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ArticleDetailPage(article: article),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                  loading: () => Center(
                    child: CircularProgressIndicator(
                      color: colorScheme.primary,
                      strokeWidth: 2.8,
                    ),
                  ),
                  error: (err, stack) => Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.error_outline_rounded,
                          size: 56,
                          color: colorScheme.error,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Something went wrong',
                          style: TextStyle(
                            fontSize: 18,
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            err.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInitialState(ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.search_rounded,
            size: 72,
            color: colorScheme.primary.withOpacity(0.4),
          ),
          const SizedBox(height: 24),
          Text(
            'Find the latest news',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Type keywords, topics, or publishers above',
            style: TextStyle(fontSize: 15, color: colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyResult(ColorScheme colorScheme, String query) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.sentiment_dissatisfied_rounded,
              size: 64,
              color: colorScheme.onSurfaceVariant.withOpacity(0.7),
            ),
            const SizedBox(height: 24),
            Text(
              'No results found',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Try different keywords or check your spelling\n"$query"',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
