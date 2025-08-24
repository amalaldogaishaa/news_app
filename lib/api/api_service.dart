import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/news_respons.dart';
import 'package:news_app/models/sources_respons.dart';
import 'api_constants.dart';

class APIService {
  //TODO: SOURCES SERVICES
  static Future<SourcesRespons> getSources(String categoryId) async {
    debugPrint('APIService.getSources called with categoryId: $categoryId');

    Uri uri = Uri.https(ApiConstants.basUrl, ApiConstants.sourcesEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'category': categoryId,
    });

    debugPrint('Request URL: $uri');

    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);
    return SourcesRespons.fromJson(json);
  }

  //TODO: NEWS SERVICES
  static Future<NewsRespons> getNews({
    required String sourceId,
    int page = 1,
    int pageSize = 20,
  }) async {
    debugPrint(
      'APIService.getNews called with sourceId: $sourceId, page: $page, pageSize: $pageSize',
    );

    Uri uri = Uri.https(ApiConstants.basUrl, ApiConstants.newsEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
      'page': page.toString(),
      'pageSize': pageSize.toString(),
    });

    debugPrint('Request URL: $uri');

    http.Response response = await http.get(uri);

    if (response.statusCode == 200) {
      Map<String, dynamic> json = jsonDecode(response.body);
      return NewsRespons.fromJson(json);
    } else {
      throw Exception('Failed to fetch news: ${response.statusCode}');
    }
  }

  //TODO: SEARCH NEWS
  static Future<NewsRespons> searchNews({
    required String query,
    int page = 1,
    int pageSize = 20,
  }) async {
    debugPrint('APIService.searchNews called with query: $query, page: $page');

    Uri uri = Uri.https(ApiConstants.basUrl, ApiConstants.newsEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'q': query,
      'page': page.toString(),
      'pageSize': pageSize.toString(),
    });

    debugPrint('Request URL: $uri');

    http.Response response = await http.get(uri);
    if (response.statusCode == 200) {
      Map<String, dynamic> json = jsonDecode(response.body);
      return NewsRespons.fromJson(json);
    } else {
      throw Exception('Failed to search news: ${response.statusCode}');
    }
  }
}
