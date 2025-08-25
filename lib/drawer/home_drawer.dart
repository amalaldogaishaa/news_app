import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/themes/app_them.dart';

import 'language.dart';

class HomeDrawer extends StatefulWidget {
  VoidCallback onGoToHomeClicked;
  HomeDrawer({required this.onGoToHomeClicked});

  @override
  State<HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  String selectedLanguage = 'en';
  String selectedTheme = 'dark';

  List<Language> Languages = [
    Language(code: 'en', name: 'English'),
    Language(code: 'er', name: 'العربية'),
  ];

  List<Language> themes = [
    Language(code: 'light', name: 'Light'),
    Language(code: 'dark', name: 'Dark'),
  ];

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
                widget.onGoToHomeClicked();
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
          Divider(
            thickness: 1,
            color: AppTheme.white,
            indent: 16,
            endIndent: 16,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                SvgPicture.asset('assets/icons/them.svg'),
                SizedBox(width: 8),
                Text('Them', style: textTheme.labelLarge),
              ],
            ),
          ),
          // Dropdown theme
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      value: selectedTheme,
                      isExpanded: true,
                      dropdownColor: AppTheme.black,
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                      items: themes.map((theme) {
                        return DropdownMenuItem(
                          value: theme.code,
                          child: Text(
                            theme.name,
                            style: textTheme.titleLarge!.copyWith(
                              color: AppTheme.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedTheme = value!;
                          print('Theme changed to: $value');
                        });
                      },
                      borderRadius: BorderRadius.circular(16),
                      underline: const SizedBox(),
                      iconEnabledColor: AppTheme.white,
                      menuMaxHeight: 300,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            thickness: 1,
            color: AppTheme.white,
            indent: 16,
            endIndent: 16,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                SvgPicture.asset('assets/icons/language.svg'),
                SizedBox(width: 8),
                Text('Language', style: textTheme.labelLarge),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      value: selectedLanguage,
                      isExpanded: true,
                      dropdownColor: AppTheme.black,
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                      items: Languages.map(
                        (Language Language) => DropdownMenuItem(
                          value: Language.code,
                          child: Text(
                            Language.name,
                            style: textTheme.titleLarge!.copyWith(
                              color: AppTheme.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedLanguage = value!;
                          print('Language changed to: $value');
                        });
                      },
                      borderRadius: BorderRadius.circular(16),
                      underline: const SizedBox(),
                      iconEnabledColor: AppTheme.white,
                      menuMaxHeight: 300,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
