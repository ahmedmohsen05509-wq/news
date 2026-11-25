import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../utils/app_translations.dart';
import '../views/full_screen_article_view.dart';

class ArticleBottomSheet extends StatelessWidget {
  final ArticleModel article;
  final bool isDarkMode;
  final String langCode;

  const ArticleBottomSheet({
    super.key,
    required this.article,
    required this.isDarkMode,
    required this.langCode,
  });

  static void show(
    BuildContext context, {
    required ArticleModel article,
    required bool isDarkMode,
    required String langCode,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ArticleBottomSheet(
        article: article,
        isDarkMode: isDarkMode,
        langCode: langCode,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sheetBgColor = isDarkMode ? const Color(0xFF1D1D1D) : Colors.white;
    final textColor = isDarkMode ? Colors.white : const Color(0xFF171717);
    final buttonBgColor = isDarkMode ? Colors.white : const Color(0xFF171717);
    final buttonTextColor = isDarkMode ? Colors.black : Colors.white;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: sheetBgColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag Handle Bar
          Center(
            child: Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.white38 : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Article Image
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                article.urlToImage,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade800,
                    child: const Center(
                      child: Icon(Icons.newspaper, color: Colors.white, size: 48),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Description Summary
          Text(
            article.description.isNotEmpty ? article.description : article.title,
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: textColor,
              fontSize: 15,
              height: 1.4,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 24),

          // View Full Article Button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonBgColor,
              foregroundColor: buttonTextColor,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
            ),
            onPressed: () {
              Navigator.of(context).pop(); // Close bottom sheet
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => FullScreenArticleView(article: article),
                ),
              );
            },
            child: Text(
              AppTranslations.getText('view_full_article', langCode),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
