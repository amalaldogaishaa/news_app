import 'package:flutter/material.dart';
import 'package:news_app/themes/app_them.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: AppTheme.white));
  }
}
