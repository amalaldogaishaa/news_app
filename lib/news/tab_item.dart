import 'package:flutter/material.dart';
import 'package:news_app/models/sources_respons.dart';

class TabItem extends StatelessWidget {
  TabItem({required this.source, required this.isSelected});
  Sources source;
  bool isSelected;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Text(
      source.name ?? '',
      style: isSelected ? textTheme.titleMedium : textTheme.titleSmall,
    );
  }
}
