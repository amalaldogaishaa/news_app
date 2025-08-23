import 'package:flutter/material.dart';
import 'package:news_app/api/api_service.dart';
import 'package:news_app/models/news_respons.dart';
import 'package:news_app/models/sources_respons.dart';
import 'package:news_app/news/news_item.dart';
import 'package:news_app/news/tab_item.dart';
import 'package:news_app/themes/app_them.dart';
import 'package:news_app/widgets/error_indicator.dart';
import 'package:news_app/widgets/loading_indicator.dart';

class NewsView extends StatefulWidget {
  NewsView({required this.categoryId});
  String categoryId;

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  var currentIndex = 0;
  late Future<SourcesRespons> getSourcesFuture = APIService.getSources(
    widget.categoryId,
  );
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
                  indicatorColor: AppTheme.white,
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
                      List<News> news = snapshot.data?.news ?? [];
                      return ListView.separated(
                        padding: EdgeInsets.only(right: 16, top: 16, left: 16),
                        itemBuilder: (_, index) => NewsItem(news[index]),
                        separatorBuilder: (_, _) => SizedBox(height: 16),
                        itemCount: news.length,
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
