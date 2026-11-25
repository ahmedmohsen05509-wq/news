class CategoryModel {
  final String id;
  final String titleEn;
  final String titleAr;
  final String imagePath;

  const CategoryModel({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.imagePath,
  });

  String getTitle(String langCode) {
    return langCode == 'ar' ? titleAr : titleEn;
  }

  static List<CategoryModel> get categories => const [
        CategoryModel(
          id: 'general',
          titleEn: 'General',
          titleAr: 'عام',
          imagePath: 'assets/images/general.png',
        ),
        CategoryModel(
          id: 'business',
          titleEn: 'Business',
          titleAr: 'أعمال',
          imagePath: 'assets/images/busniess.png',
        ),
        CategoryModel(
          id: 'sports',
          titleEn: 'Sports',
          titleAr: 'رياضة',
          imagePath: 'assets/images/sport.png',
        ),
        CategoryModel(
          id: 'technology',
          titleEn: 'Technology',
          titleAr: 'تكنولوجيا',
          imagePath: 'assets/images/technology.png',
        ),
        CategoryModel(
          id: 'entertainment',
          titleEn: 'Entertainment',
          titleAr: 'ترفيه',
          imagePath: 'assets/images/entertainment.png',
        ),
        CategoryModel(
          id: 'health',
          titleEn: 'Health',
          titleAr: 'صحة',
          imagePath: 'assets/images/helth.png',
        ),
        CategoryModel(
          id: 'science',
          titleEn: 'Science',
          titleAr: 'علوم',
          imagePath: 'assets/images/science.png',
        ),
      ];
}
