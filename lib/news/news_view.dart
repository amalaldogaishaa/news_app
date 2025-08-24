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
  var currentIndex = 0;
  late Future<SourcesRespons> getSourcesFuture = APIService.getSources(
    widget.categoryId,
  );

  List<News> allNews = [];

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getSourcesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapshot.hasError || snapshot.data?.status != 'ok') {
          return ErrorIndicator();
        } else {
          var sources = snapshot.data?.sources ?? [];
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
                  onTap: (index) {
                    if (currentIndex == index) return;
                    currentIndex = index;
                    setState(() {});
                  },
                ),
              ),
              Expanded(
                child: FutureBuilder(
                  future: APIService.getNews(sources[currentIndex].id!),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return LoadingIndicator();
                    } else if (snapshot.hasError ||
                        snapshot.data?.status != 'ok') {
                      return ErrorIndicator();
                    } else {
                      allNews = snapshot.data?.news ?? [];
                      widget.onNewsLoaded?.call(allNews);
                      return ListView.separated(
                        padding: EdgeInsets.all(16),
                        itemBuilder: (_, index) => NewsItem(allNews[index]),
                        separatorBuilder: (_, __) => SizedBox(height: 16),
                        itemCount: allNews.length,
                      );
                    }
                  },
                ),
              ),
            ],
          );
        }
      },
    );
  }
}
