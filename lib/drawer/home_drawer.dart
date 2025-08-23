import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/themes/app_them.dart';

class HomeDrawer extends StatelessWidget {
  VoidCallback onGoToHomeClicked;
  HomeDrawer({required this.onGoToHomeClicked});

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.sizeOf(context);
    TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      width: screenSize.width * 0.7,
      color: AppTheme.black,
      child: Column(
        children: [
          Container(
            height: screenSize.height * 0.2,
            width: double.infinity,
            color: AppTheme.white,
            alignment: Alignment.center,
            child: Text(
              'News App',
              style: textTheme.titleLarge!.copyWith(
                color: AppTheme.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
                onGoToHomeClicked();
              },
              child: Row(
                children: [
                  SvgPicture.asset('assets/icons/Home.svg'),
                  SizedBox(width: 8),
                  Text('Go To Home', style: textTheme.labelLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
