import 'package:flutter/material.dart';
import 'package:news_app/api/api_service.dart';
import 'package:news_app/models/news_respons.dart';
import 'package:news_app/models/sources_respons.dart';
import 'package:news_app/news/tab_item.dart';
import 'package:news_app/widgets/error_indicator.dart';
import 'package:news_app/widgets/loading_indicator.dart';
import 'news_item.dart';

class NewsView extends StatefulWidget {
  final String categoryId;
  final void Function(List<News>)? onNewsLoaded;

  NewsView({super.key, required this.categoryId, this.onNewsLoaded});

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int currentIndex = 0;
  int currentPage = 1;
  bool isLoadingMore = false;
  bool isInitialLoading = true;

  List<News> allNews = [];
  List<Sources> sources = [];

  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _fetchSourcesAndNews();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent &&
          !isLoadingMore) {
        _loadMoreNews();
      }
    });
  }

  Future<void> _fetchSourcesAndNews() async {
    try {
      SourcesRespons sourcesResp = await APIService.getSources(
        widget.categoryId,
      );
      sources = sourcesResp.sources ?? [];
      if (sources.isNotEmpty) {
        await _fetchNews(reset: true);
      }
    } catch (e) {
      debugPrint("Error fetching sources: $e");
    } finally {
      setState(() => isInitialLoading = false);
    }
  }

  Future<void> _fetchNews({bool reset = false}) async {
    if (reset) {
      currentPage = 1;
      allNews.clear();
    }

    try {
      isLoadingMore = true;
      NewsRespons newsResp = await APIService.getNews(
        sourceId: sources[currentIndex].id!,
        page: currentPage,
        pageSize: 3,
      );
      List<News> fetchedNews = newsResp.news ?? [];

      if (fetchedNews.isNotEmpty) {
        allNews.addAll(fetchedNews);
        widget.onNewsLoaded?.call(allNews);
        currentPage++;
      }
    } catch (e) {
      debugPrint("Error fetching news: $e");
    } finally {
      setState(() => isLoadingMore = false);
    }
  }

  void _loadMoreNews() async {
    if (isLoadingMore || sources.isEmpty) return;
    await _fetchNews();
  }

  void _onTabChanged(int index) async {
    if (currentIndex == index) return;
    currentIndex = index;
    await _fetchNews(reset: true);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isInitialLoading) {
      return LoadingIndicator();
    }

    if (sources.isEmpty) {
      return ErrorIndicator();
    }

    return Column(
      children: [
        DefaultTabController(
          length: sources.length,
          child: TabBar(
            isScrollable: true,
            indicatorColor: Colors.white,
            dividerColor: Colors.transparent,
            tabAlignment: TabAlignment.start,
            labelPadding: EdgeInsetsDirectional.only(start: 16),
            tabs: sources
                .map(
                  (source) => TabItem(
                    source: source,
                    isSelected: currentIndex == sources.indexOf(source),
                  ),
                )
                .toList(),
            onTap: _onTabChanged,
          ),
        ),
        Expanded(
          child: ListView.separated(
            controller: _scrollController,
            padding: EdgeInsets.all(16),
            itemBuilder: (_, index) {
              if (index < allNews.length) {
                return NewsItem(allNews[index]);
              } else {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
            },
            separatorBuilder: (_, __) => SizedBox(height: 16),
            itemCount: allNews.length + (isLoadingMore ? 1 : 0),
          ),
        ),
      ],
    );
  }
}
