import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:news_intelligence/features/auth/controllers/auth_controller.dart';
import 'package:news_intelligence/features/news/data/models/article_model.dart';
import 'package:news_intelligence/features/news/data/repositories/news_repository_impl.dart';
import 'package:news_intelligence/features/news/presentation/controllers/news_providers.dart';
import 'package:news_intelligence/features/news/presentation/pages/article_detail_page.dart';
import 'package:news_intelligence/shared/widgets/article_card.dart';

class NewsFeedPage extends ConsumerStatefulWidget {
  const NewsFeedPage({super.key});
  @override
  ConsumerState<NewsFeedPage> createState() => _NewsFeedPageState();
}

class _NewsFeedPageState extends ConsumerState<NewsFeedPage> {
  int _currentPage = 1;
  final List<ArticleModel> _allArticles = [];
  final ScrollController _scrollController = ScrollController();
  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );

  int _currentTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    final newArticles = await ref.read(
      newsFeedProvider(_currentPage + 1).future,
    );
    setState(() {
      _allArticles.addAll(newArticles);
      _currentPage++;
    });
  }

  Future<void> _onRefresh() async {
    setState(() {
      _allArticles.clear();
      _currentPage = 1;
    });
    await Future.delayed(const Duration(milliseconds: 800));
    _refreshController.refreshCompleted();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final category = ref.watch(selectedCategoryProvider);
    final categories = [
      'business',
      'technology',
      'science',
      'health',
      'entertainment',
      'sports',
    ];

    return DefaultTabController(
      length: categories.length,
      initialIndex: _currentTabIndex,
      child: Scaffold(
        body: SmartRefresher(
          controller: _refreshController,
          enablePullDown: true,
          header: const WaterDropMaterialHeader(),
          onRefresh: _onRefresh,
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                floating: true,
                snap: true,
                title: const Text('News Intelligence'),
                actions: [
                  IconButton(
                    icon: Icon(Icons.logout, color: colorScheme.error),
                    onPressed: () =>
                        ref.read(authControllerProvider.notifier).logout(),
                  ),
                ],
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(48),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final screenWidth = constraints.maxWidth;
                      final isWideScreen = screenWidth > 720;

                      final bool scrollable = !isWideScreen;
                      final double tabHorizontalPadding = isWideScreen
                          ? 24
                          : 12;
                      final double fontSize = isWideScreen ? 15 : 13;

                      return TabBar(
                        isScrollable: scrollable,
                        indicatorColor: colorScheme.primary,
                        labelColor: colorScheme.primary,
                        unselectedLabelColor: colorScheme.onSurfaceVariant,
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelPadding: EdgeInsets.symmetric(
                          horizontal: tabHorizontalPadding,
                        ),
                        labelStyle: TextStyle(
                          fontSize: fontSize,
                          fontWeight: FontWeight.w600,
                        ),
                        unselectedLabelStyle: TextStyle(
                          fontSize: fontSize - 1,
                          fontWeight: FontWeight.w500,
                        ),
                        tabs: categories
                            .map((c) => Tab(text: c.toUpperCase()))
                            .toList(),
                        onTap: (index) {
                          setState(() {
                            _currentTabIndex = index;
                            if (ref.read(selectedCategoryProvider) !=
                                categories[index]) {
                              ref
                                      .read(selectedCategoryProvider.notifier)
                                      .state =
                                  categories[index];
                              _allArticles.clear();
                              _currentPage = 1;
                            }
                          });
                        },
                      );
                    },
                  ),
                ),
              ),

              SliverFillRemaining(
                child: Consumer(
                  builder: (context, ref, child) {
                    final asyncArticles = ref.watch(
                      newsFeedProvider(_currentPage),
                    );
                    return asyncArticles.when(
                      data: (articles) {
                        if (_allArticles.isEmpty) _allArticles.addAll(articles);
                        return ListView.builder(
                          controller: _scrollController,
                          itemCount: _allArticles.length + 1,
                          itemBuilder: (context, index) {
                            if (index == _allArticles.length) {
                              return Center(
                                child: CircularProgressIndicator(
                                  color: colorScheme.primary.withOpacity(0.7),
                                ),
                              );
                            }
                            final article = _allArticles[index];
                            return ArticleCard(
                              article: article,
                              onTap: () => Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (_, __, ___) =>
                                      ArticleDetailPage(article: article),
                                  transitionsBuilder: (_, anim, __, child) =>
                                      FadeTransition(
                                        opacity: anim,
                                        child: child,
                                      ),
                                ),
                              ),

                              onFavorite: () => ref
                                  .read(newsRepositoryProvider)
                                  .toggleFavorite(article),
                            );
                          },
                        );
                      },
                      loading: () => Center(
                        child: CircularProgressIndicator(
                          color: colorScheme.primary,
                        ),
                      ),
                      error: (e, _) => Center(child: Text('Error: $e')),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
