import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_config_provider.dart';
import '../providers/news_provider.dart';
import '../utils/app_translations.dart';
import '../widgets/article_bottom_sheet.dart';
import '../widgets/article_item.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appConfig = Provider.of<AppConfigProvider>(context);
    final newsProvider = Provider.of<NewsProvider>(context);
    final isDark = appConfig.isDarkMode;
    final lang = appConfig.languageCode;

    final bgColor = isDark ? const Color(0xFF171717) : Colors.white;
    final searchBgColor = isDark ? const Color(0xFF252525) : const Color(0xFFF2F2F7);
    final textColor = isDark ? Colors.white : const Color(0xFF171717);
    final hintColor = isDark ? Colors.white38 : Colors.grey;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: bgColor,
        titleSpacing: 16,
        title: Container(
          height: 48,
          decoration: BoxDecoration(
            color: searchBgColor,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDark ? const Color(0xFF383838) : const Color(0xFFE0E0E0),
            ),
          ),
          child: TextField(
            controller: _searchController,
            autofocus: true,
            style: TextStyle(color: textColor, fontSize: 16),
            onChanged: (query) {
              newsProvider.search(query);
            },
            decoration: InputDecoration(
              hintText: AppTranslations.getText('search_placeholder', lang),
              hintStyle: TextStyle(color: hintColor, fontSize: 15),
              prefixIcon: IconButton(
                icon: Icon(Icons.arrow_back, color: textColor),
                onPressed: () {
                  newsProvider.clearSearch();
                  Navigator.of(context).pop();
                },
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: Icon(Icons.clear, color: textColor),
                      onPressed: () {
                        _searchController.clear();
                        newsProvider.clearSearch();
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ),
      body: newsProvider.searchQuery.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.search,
                    size: 80,
                    color: isDark ? Colors.white24 : Colors.grey.shade300,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppTranslations.getText('search_placeholder', lang),
                    style: TextStyle(
                      color: isDark ? Colors.white54 : Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            )
          : newsProvider.searchResults.isEmpty
              ? Center(
                  child: Text(
                    AppTranslations.getText('no_articles_found', lang),
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: newsProvider.searchResults.length,
                  itemBuilder: (context, index) {
                    final article = newsProvider.searchResults[index];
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
    );
  }
}
