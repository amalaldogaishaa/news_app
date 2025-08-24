import 'package:flutter/material.dart';
import 'package:news_app/themes/app_them.dart';
import '../api/api_service.dart';
import '../models/news_respons.dart';
import '../news/news_item.dart';

class SearchScreen extends StatefulWidget {
  final List<News> allNews;
  const SearchScreen({Key? key, required this.allNews}) : super(key: key);

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<News> filteredNews = [];

  @override
  void initState() {
    super.initState();
    filteredNews = widget.allNews;
    _searchController.addListener(filterNews);
  }

  void filterNews() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      filteredNews = widget.allNews.where((news) {
        return news.title!.toLowerCase().contains(query) ||
            (news.description?.toLowerCase().contains(query) ?? false);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppTheme.black,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(color: Colors.white),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.close, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        prefixIcon: IconButton(
                          icon: Icon(Icons.search, color: Colors.white),
                          onPressed: () {
                            String query = _searchController.text.trim();
                            if (query.isEmpty) return;
                            APIService.searchNews(query: query)
                                .then((result) {
                                  print(result.news);
                                })
                                .catchError((error) {
                                  print('Search failed: $error');
                                });
                          },
                        ),
                      ),
                      onSubmitted: (value) {
                        if (value.trim().isEmpty) return;
                        APIService.searchNews(query: value.trim())
                            .then((result) {
                              print(result.news);
                            })
                            .catchError((error) {
                              print('Search failed: $error');
                            });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: filteredNews.isEmpty
            ? Center(
                child: Text(
                  'No news found',
                  style: TextStyle(color: Colors.white),
                ),
              )
            : ListView.separated(
                padding: EdgeInsets.all(16),
                itemBuilder: (context, index) => NewsItem(filteredNews[index]),
                separatorBuilder: (_, __) => SizedBox(height: 16),
                itemCount: filteredNews.length,
              ),
      ),
    );
  }
}
