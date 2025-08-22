import 'package:flutter/material.dart';
import 'package:news_app/models/source_model.dart';

class TabItem extends StatelessWidget {
  TabItem({required this.source, required this.isSelected});
  SourceModel source;
  bool isSelected;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Text(
      source.Name,
      style: isSelected ? textTheme.titleMedium : textTheme.titleSmall,
    );
  }
}
