import 'package:flutter/material.dart';
import '../models/category_model.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final String langCode;
  final bool isDarkMode;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.langCode,
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final title = category.getTitle(langCode);
    final isAr = langCode == 'ar';

    final cardBgColor = isDarkMode ? const Color(0xFF252525) : const Color(0xFF171717);
    final buttonBgColor = isDarkMode ? Colors.white : const Color(0xFF333333);
    final buttonTextColor = isDarkMode ? Colors.black : Colors.white;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        height: 190,
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Category Image on right/left side
            Positioned(
              right: isAr ? null : 0,
              left: isAr ? 0 : null,
              top: 0,
              bottom: 0,
              width: 170,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topRight: isAr ? Radius.zero : const Radius.circular(24),
                  bottomRight: isAr ? Radius.zero : const Radius.circular(24),
                  topLeft: isAr ? const Radius.circular(24) : Radius.zero,
                  bottomLeft: isAr ? const Radius.circular(24) : Radius.zero,
                ),
                child: Image.asset(
                  category.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(color: Colors.grey.shade800);
                  },
                ),
              ),
            ),

            // Text & View All Button Container
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: isAr ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Category Title
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // View All Pill Button
                    InkWell(
                      onTap: onTap,
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: buttonBgColor.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              isAr ? 'عرض الكل' : 'View All',
                              style: TextStyle(
                                color: buttonTextColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 6),
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: isDarkMode ? Colors.black : Colors.white,
                              child: Icon(
                                isAr ? Icons.arrow_back_ios_new : Icons.arrow_forward_ios,
                                size: 12,
                                color: isDarkMode ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
