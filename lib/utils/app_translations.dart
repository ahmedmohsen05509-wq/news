class AppTranslations {
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'News App',
      'home': 'Home',
      'greeting_line1': 'Good Morning',
      'greeting_line2': 'Here is Some News For You',
      'go_to_home': 'Go To Home',
      'theme': 'Theme',
      'dark': 'Dark',
      'light': 'Light',
      'language': 'Language',
      'english': 'English',
      'arabic': 'Arabic',
      'view_all': 'View All',
      'search': 'Search',
      'search_placeholder': 'Search articles...',
      'no_articles_found': 'No articles found',
      'view_full_article': 'View Full Article',
      'all_sources': 'All',
      'supervised_by': 'Supervised by Mohamed Nabil',
      'route': 'Route',
    },
    'ar': {
      'app_title': 'تطبيق الأخبار',
      'home': 'الرئيسية',
      'greeting_line1': 'صباح الخير',
      'greeting_line2': 'إليك بعض الأخبار المخصصة لك',
      'go_to_home': 'الذهاب إلى الرئيسية',
      'theme': 'المظهر',
      'dark': 'داكن',
      'light': 'فاتح',
      'language': 'اللغة',
      'english': 'الإنجليزي',
      'arabic': 'العربي',
      'view_all': 'عرض الكل',
      'search': 'بحث',
      'search_placeholder': 'ابحث في الأخبار...',
      'no_articles_found': 'لم يتم العثور على مقالات',
      'view_full_article': 'عرض المقال كاملاً',
      'all_sources': 'الكل',
      'supervised_by': 'إشراف محمد نبيل',
      'route': 'روت',
    },
  };

  static String getText(String key, String langCode) {
    return _localizedValues[langCode]?[key] ?? _localizedValues['en']?[key] ?? key;
  }
}
