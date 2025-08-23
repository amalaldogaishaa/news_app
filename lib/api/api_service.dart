import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/news_respons.dart';
import 'package:news_app/models/sources_respons.dart';
import 'api_constants.dart';

class APIService {
  //TODO SOURCES SERVICES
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

  //TODO NEWS SERVICES
  static Future<NewsRespons> getNews(String sourceId) async {
    debugPrint('APIService.getNews called with sourceId: $sourceId');

    Uri uri = Uri.https(ApiConstants.basUrl, ApiConstants.newsEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
    });

    debugPrint('Request URL: $uri');

    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);
    return NewsRespons.fromJson(json);
  }
}
