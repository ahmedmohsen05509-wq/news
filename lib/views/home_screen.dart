import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category_model.dart';
import '../providers/app_config_provider.dart';
import '../providers/news_provider.dart';
import '../utils/app_translations.dart';
import '../widgets/app_drawer.dart';
import '../widgets/category_card.dart';
import 'category_news_view.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appConfig = Provider.of<AppConfigProvider>(context);
    final newsProvider = Provider.of<NewsProvider>(context);
    final isDark = appConfig.isDarkMode;
    final lang = appConfig.languageCode;

    // If a category is selected, render the CategoryNewsView
    if (newsProvider.selectedCategory != null) {
      return const CategoryNewsView();
    }

    final bgColor = isDark ? const Color(0xFF171717) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF171717);
    final isAr = lang == 'ar';

    return Scaffold(
      backgroundColor: bgColor,
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(
          AppTranslations.getText('home', lang),
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: textColor),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SearchScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: isAr ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            // Greeting Header
            Text(
              AppTranslations.getText('greeting_line1', lang),
              style: TextStyle(
                color: textColor.withValues(alpha: 0.8),
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppTranslations.getText('greeting_line2', lang),
              style: TextStyle(
                color: textColor,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            // Category Cards
            ...CategoryModel.categories.map((category) {
              return CategoryCard(
                category: category,
                langCode: lang,
                isDarkMode: isDark,
                onTap: () {
                  newsProvider.selectCategory(category);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
