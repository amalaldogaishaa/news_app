import 'package:flutter/material.dart';
import 'package:news_app/Screens/Home_screen.dart';
import '../Screens/Search_screen.dart';
import '../models/news_respons.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => Homescreen());

      case AppRoutes.search:
        final allNews = settings.arguments as List<News>;
        return MaterialPageRoute(builder: (_) => SearchScreen(allNews: []));

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: Text("Error")),
        body: Center(child: Text("The page does not exist")),
      ),
    );
  }
}
