import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/article_model.dart';
import '../providers/app_config_provider.dart';
import 'search_screen.dart';

class FullScreenArticleView extends StatelessWidget {
  final ArticleModel article;

  const FullScreenArticleView({
    super.key,
    required this.article,
  });

  Future<void> _launchUrl(String urlString) async {
    final Uri uri = Uri.parse(urlString);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appConfig = Provider.of<AppConfigProvider>(context);
    final isDark = appConfig.isDarkMode;
    final lang = appConfig.languageCode;

    final bgColor = isDark ? const Color(0xFF171717) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF171717);
    final subTextColor = isDark ? Colors.white60 : Colors.black54;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text(
          article.sourceName,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.of(context).pop(),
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
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Article Image
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: AspectRatio(
                aspectRatio: 16 / 10,
                child: Image.asset(
                  article.urlToImage,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey.shade800,
                      child: const Center(
                        child: Icon(Icons.newspaper, color: Colors.white, size: 64),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Source & Published At
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white12 : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    article.sourceName,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
                Text(
                  article.publishedAt,
                  style: TextStyle(
                    color: subTextColor,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Article Title
            Text(
              article.title,
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 12),

            // Author Name
            if (article.author.isNotEmpty) ...[
              Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: isDark ? Colors.white24 : Colors.grey.shade300,
                    child: Icon(Icons.person, size: 16, color: textColor),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    article.author,
                    style: TextStyle(
                      color: subTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],

            const Divider(),
            const SizedBox(height: 16),

            // Full Article Content
            Text(
              article.content.isNotEmpty
                  ? article.content
                  : article.description.isNotEmpty
                      ? article.description
                      : article.title,
              style: TextStyle(
                color: textColor.withValues(alpha: 0.9),
                fontSize: 16,
                height: 1.6,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(height: 32),

            // Open Source Web Article Link Button
            if (article.url.isNotEmpty)
              Center(
                child: TextButton.icon(
                  onPressed: () => _launchUrl(article.url),
                  icon: const Icon(Icons.open_in_new),
                  label: Text(
                    lang == 'ar' ? 'افتح المقال المصدر' : 'Open Full Web Story',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
