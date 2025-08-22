import 'package:flutter/material.dart';
import 'package:news_app/Screens/Home_screen.dart';
import 'package:news_app/Screens/Search_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => Homescreen());

      case AppRoutes.search:
        return MaterialPageRoute(builder: (_) => SearchScreen());

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: Text("error")),
        body: Center(child: Text("The page does not exist")),
      ),
    );
  }
}
