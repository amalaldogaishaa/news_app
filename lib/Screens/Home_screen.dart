import 'package:flutter/material.dart';
import 'package:news_app/categories/categories_view.dart';
import '../news/news_view.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home'), automaticallyImplyLeading: false),
      body: /*CategoriesView()*/ NewsView(),
    );
  }
}
