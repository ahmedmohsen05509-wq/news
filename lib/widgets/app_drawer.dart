import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_config_provider.dart';
import '../providers/news_provider.dart';
import '../utils/app_translations.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final appConfig = Provider.of<AppConfigProvider>(context);
    final newsProvider = Provider.of<NewsProvider>(context, listen: false);
    final lang = appConfig.languageCode;
    final isDark = appConfig.isDarkMode;

    final bgColor = isDark ? const Color(0xFF171717) : const Color(0xFF171717); // Dark drawer per Figma
    final headerColor = isDark ? const Color(0xFF252525) : const Color(0xFF000000);
    final textColor = Colors.white;

    return Drawer(
      backgroundColor: bgColor,
      child: SafeArea(
        child: Column(
          children: [
            // Drawer Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
              color: headerColor,
              child: Center(
                child: Text(
                  AppTranslations.getText('app_title', lang),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Go To Home
            ListTile(
              leading: const Icon(Icons.home_outlined, color: Colors.white, size: 28),
              title: Text(
                AppTranslations.getText('go_to_home', lang),
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                newsProvider.resetToHome();
                Navigator.of(context).pop();
              },
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Divider(color: Colors.white24),
            ),

            // Theme Setting
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.palette_outlined, color: Colors.white, size: 28),
                      const SizedBox(width: 16),
                      Text(
                        AppTranslations.getText('theme', lang),
                        style: TextStyle(
                          color: textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white54),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white10,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<ThemeMode>(
                        value: appConfig.themeMode,
                        dropdownColor: const Color(0xFF252525),
                        isExpanded: true,
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                        icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                        items: [
                          DropdownMenuItem(
                            value: ThemeMode.dark,
                            child: Text(AppTranslations.getText('dark', lang)),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.light,
                            child: Text(AppTranslations.getText('light', lang)),
                          ),
                        ],
                        onChanged: (mode) {
                          if (mode != null) {
                            appConfig.setThemeMode(mode);
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Divider(color: Colors.white24),
            ),

            // Language Setting
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.language, color: Colors.white, size: 28),
                      const SizedBox(width: 16),
                      Text(
                        AppTranslations.getText('language', lang),
                        style: TextStyle(
                          color: textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white54),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white10,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: appConfig.languageCode,
                        dropdownColor: const Color(0xFF252525),
                        isExpanded: true,
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                        icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                        items: [
                          DropdownMenuItem(
                            value: 'en',
                            child: Text(AppTranslations.getText('english', lang)),
                          ),
                          DropdownMenuItem(
                            value: 'ar',
                            child: Text(AppTranslations.getText('arabic', lang)),
                          ),
                        ],
                        onChanged: (code) {
                          if (code != null) {
                            appConfig.setLanguageCode(code);
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
