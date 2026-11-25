import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_config_provider.dart';
import '../providers/news_provider.dart';
import '../utils/app_translations.dart';
import '../widgets/app_drawer.dart';
import '../widgets/article_bottom_sheet.dart';
import '../widgets/article_item.dart';
import '../widgets/source_tab_item.dart';
import 'search_screen.dart';

class CategoryNewsView extends StatelessWidget {
  const CategoryNewsView({super.key});

  @override
  Widget build(BuildContext context) {
    final appConfig = Provider.of<AppConfigProvider>(context);
    final newsProvider = Provider.of<NewsProvider>(context);
    final isDark = appConfig.isDarkMode;
    final lang = appConfig.languageCode;

    final category = newsProvider.selectedCategory!;
    final categoryTitle = category.getTitle(lang);

    final bgColor = isDark ? const Color(0xFF171717) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF171717);

    return Scaffold(
      backgroundColor: bgColor,
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(
          categoryTitle,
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
      body: Column(
        children: [
          // Source Horizontal Scrollable Tabs
          const SizedBox(height: 12),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                SourceTabItem(
                  title: AppTranslations.getText('all_sources', lang),
                  isSelected: newsProvider.selectedSourceId == 'all',
                  isDarkMode: isDark,
                  onTap: () => newsProvider.selectSource('all'),
                ),
                ...newsProvider.sources.map((source) {
                  return SourceTabItem(
                    title: source.name,
                    isSelected: newsProvider.selectedSourceId == source.id,
                    isDarkMode: isDark,
                    onTap: () => newsProvider.selectSource(source.id),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Articles List
          Expanded(
            child: newsProvider.articles.isEmpty
                ? Center(
                    child: Text(
                      AppTranslations.getText('no_articles_found', lang),
                      style: TextStyle(
                        color: isDark ? Colors.white60 : Colors.black54,
                        fontSize: 16,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    physics: const BouncingScrollPhysics(),
                    itemCount: newsProvider.articles.length,
                    itemBuilder: (context, index) {
                      final article = newsProvider.articles[index];
                      return ArticleItem(
                        article: article,
                        isDarkMode: isDark,
                        onTap: () {
                          ArticleBottomSheet.show(
                            context,
                            article: article,
                            isDarkMode: isDark,
                            langCode: lang,
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
