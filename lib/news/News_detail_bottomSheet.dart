import 'package:flutter/material.dart';
import 'package:news_app/themes/app_them.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/news_respons.dart';
import '../widgets/Custom_elevated_button.dart';

class NewsDetailBottomSheet extends StatelessWidget {
  final News news;
  NewsDetailBottomSheet({Key? key, required this.news}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.white),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(news.urlToImage ?? '', fit: BoxFit.cover),
          ),
          SizedBox(height: 20),
          Text(news.content ?? ''),
          SizedBox(height: 20),
          CustomElevatedButton(
            lable: 'View Full Article',
            backgroundColor: AppTheme.black,
            onPressed: () async {
              debugPrint('news.url: ${news.url}');
              if (news.url != null && news.url!.isNotEmpty) {
                final url = Uri.parse(news.url!);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                } else {
                  print('لا يمكن فتح الرابط: $url');
                }
              } else {
                print('الرابط غير متاح');
              }
            },
          ),
        ],
      ),
    );
  }
}
