import '../models/article_model.dart';
import '../models/source_model.dart';

class NewsRepository {
  static List<SourceModel> getSourcesForCategory(String categoryId) {
    switch (categoryId) {
      case 'general':
        return const [
          SourceModel(id: 'abc-news', name: 'ABC News', categoryId: 'general'),
          SourceModel(id: 'afp-news', name: 'Afp-news', categoryId: 'general'),
          SourceModel(id: 'ansa-it', name: 'ANSA.it', categoryId: 'general'),
          SourceModel(id: 'bbc-news', name: 'BBC News', categoryId: 'general'),
          SourceModel(id: 'cnn', name: 'CNN', categoryId: 'general'),
        ];
      case 'business':
        return const [
          SourceModel(id: 'bloomberg', name: 'Bloomberg', categoryId: 'business'),
          SourceModel(id: 'wsj', name: 'Wall Street Journal', categoryId: 'business'),
          SourceModel(id: 'reuters', name: 'Reuters Business', categoryId: 'business'),
          SourceModel(id: 'ft', name: 'Financial Times', categoryId: 'business'),
        ];
      case 'sports':
        return const [
          SourceModel(id: 'espn', name: 'ESPN', categoryId: 'sports'),
          SourceModel(id: 'bbc-sport', name: 'BBC Sport', categoryId: 'sports'),
          SourceModel(id: 'marca', name: 'Marca', categoryId: 'sports'),
          SourceModel(id: 'sky-sports', name: 'Sky Sports', categoryId: 'sports'),
        ];
      case 'technology':
        return const [
          SourceModel(id: 'techcrunch', name: 'TechCrunch', categoryId: 'technology'),
          SourceModel(id: 'the-verge', name: 'The Verge', categoryId: 'technology'),
          SourceModel(id: 'wired', name: 'Wired', categoryId: 'technology'),
          SourceModel(id: 'ars-technica', name: 'Ars Technica', categoryId: 'technology'),
        ];
      case 'entertainment':
        return const [
          SourceModel(id: 'variety', name: 'Variety', categoryId: 'entertainment'),
          SourceModel(id: 'hollywood-reporter', name: 'The Hollywood Reporter', categoryId: 'entertainment'),
          SourceModel(id: 'rolling-stone', name: 'Rolling Stone', categoryId: 'entertainment'),
        ];
      case 'health':
        return const [
          SourceModel(id: 'medical-news-today', name: 'Medical News Today', categoryId: 'health'),
          SourceModel(id: 'webmd', name: 'WebMD', categoryId: 'health'),
          SourceModel(id: 'healthline', name: 'Healthline', categoryId: 'health'),
        ];
      case 'science':
        return const [
          SourceModel(id: 'national-geographic', name: 'National Geographic', categoryId: 'science'),
          SourceModel(id: 'new-scientist', name: 'New Scientist', categoryId: 'science'),
          SourceModel(id: 'scientific-american', name: 'Scientific American', categoryId: 'science'),
        ];
      default:
        return const [
          SourceModel(id: 'general-news', name: 'General News', categoryId: 'general'),
        ];
    }
  }

  static List<ArticleModel> getAllArticles() {
    return [
      // General articles
      const ArticleModel(
        sourceId: 'abc-news',
        sourceName: 'ABC News',
        author: 'By Jon Haworth',
        title: '40-year-old man falls 200 feet to his death while canyoneering at national park',
        description: 'The incident occurred on Saturday when the group of four was traveling through Heeps Canyon when the man fell around 200 feet, according to a statement from the National Park Service.',
        url: 'https://abcnews.go.com',
        urlToImage: 'assets/images/199125ee915cc7893e4834f8422b7ba6 1.png',
        publishedAt: '3 hours ago',
        content: 'The 40-year-old victim was canyoneering with three others at Zion National Park in Utah when he accidentally slipped and fell nearly 200 feet into the canyon below.\n\nRescue teams were dispatched immediately after receiving an emergency distress beacon, but due to severe injuries sustained during the fall, the victim succumbed before medical personnel could reach the remote canyon floor.\n\nNational Park Service officials urge all adventurers to double-check their safety equipment, maintain constant communication, and exercise extreme caution when navigating steep and dangerous cliff sides.',
        categoryId: 'general',
      ),
      const ArticleModel(
        sourceId: 'afp-news',
        sourceName: 'Afp-news',
        author: 'By Daniel Niemann & Christina Larson',
        title: 'Nobel Prize in physics awarded to two scientists for machine learning discoveries',
        description: 'STOCKHOLM (AP) — Two pioneers of machine learning — John Hopfield and Geoffrey Hinton — won the Nobel Prize in physics on Tuesday for discoveries that paved the way for artificial intelligence.',
        url: 'https://afp.com',
        urlToImage: 'assets/images/80ffa6d45d95ed37663f03cd7b275352 1.png',
        publishedAt: '15 minutes ago',
        content: 'John Hopfield and Geoffrey Hinton were awarded the 2024 Nobel Prize in Physics for foundational discoveries and inventions that enable machine learning with artificial neural networks.\n\nTheir groundbreaking research used fundamental concepts from statistical physics to design artificial neural network architectures capable of pattern recognition and associative memory.\n\n"These breakthroughs laid the groundwork for the modern AI revolution, transforming how computers process complex datasets across science, medicine, and daily technology," declared the Royal Swedish Academy of Sciences in Stockholm.',
        categoryId: 'general',
      ),
      const ArticleModel(
        sourceId: 'bbc-news',
        sourceName: 'BBC News',
        author: 'By Laura Kuenssberg',
        title: 'Global Leaders Gather for Annual Climate Resilience Summit',
        description: 'Delegates from over 190 nations assemble to finalize groundbreaking renewable energy targets and climate adaptation commitments.',
        url: 'https://bbc.com/news',
        urlToImage: 'assets/images/general-1.png',
        publishedAt: '5 hours ago',
        content: 'World leaders and policy experts gathered today for the inaugural plenary of the Climate Resilience Summit.\n\nKey discussions centered around accelerated decarbonization goals, financial aid for developing nations affected by extreme weather, and widespread deployment of clean energy infrastructure.',
        categoryId: 'general',
      ),

      // Business articles
      const ArticleModel(
        sourceId: 'bloomberg',
        sourceName: 'Bloomberg',
        author: 'By Sarah Chen',
        title: 'Global Markets Rally as Tech Giants Exceed Earnings Expectations',
        description: 'Major stock indices surged following strong quarterly earnings reports from leading technology companies.',
        url: 'https://bloomberg.com',
        urlToImage: 'assets/images/busniess-1.png',
        publishedAt: '2 hours ago',
        content: 'Investors showed strong confidence today as technology leaders reported robust revenue growth driven by cloud infrastructure and enterprise AI integration.\n\nThe S&P 500 and Nasdaq indices hit fresh all-time highs as investor sentiment remains bullish heading into the next fiscal quarter.',
        categoryId: 'business',
      ),
      const ArticleModel(
        sourceId: 'wsj',
        sourceName: 'Wall Street Journal',
        author: 'By Michael Roberts',
        title: 'Central Banks Signal Potential Interest Rate Cuts Amid Cooling Inflation',
        description: 'Monetary policy makers hint at easing interest rates as economic indicators show sustained inflation stabilization.',
        url: 'https://wsj.com',
        urlToImage: 'assets/images/busniess.png',
        publishedAt: '4 hours ago',
        content: 'Central bank officials delivered key speeches indicating that monetary policy may soon shift toward rate reductions.\n\nEconomists anticipate that gradual rate cuts will lower borrowing costs and stimulate further business investment across manufacturing and services sectors.',
        categoryId: 'business',
      ),

      // Sports articles
      const ArticleModel(
        sourceId: 'espn',
        sourceName: 'ESPN',
        author: 'By Fabrizio Romano',
        title: 'Lionel Messi Delivers Stunning Hat-Trick in Champions Cup Triumph',
        description: 'Messi shines once again with three extraordinary goals to lead his team into the tournament finals.',
        url: 'https://espn.com',
        urlToImage: 'assets/images/Lionel Messi - FootyRenders 1.png',
        publishedAt: '1 hour ago',
        content: 'In a breathtaking display of football mastery, Lionel Messi scored a magnificent hat-trick during tonight\'s crucial semi-final victory.\n\nThe football legend dazzled fans with two brilliant free-kicks and a curling finish from outside the box, securing a 3-1 victory and sending his team straight to the championship final.',
        categoryId: 'sports',
      ),
      const ArticleModel(
        sourceId: 'bbc-sport',
        sourceName: 'BBC Sport',
        author: 'By Andrew Benson',
        title: 'Formula 1 Title Race Tightens Ahead of Dramatic Grand Prix Finale',
        description: 'Championship contenders prepare for a high-stakes showdown in the season concluding race.',
        url: 'https://bbcsport.com',
        urlToImage: 'assets/images/sport-1.png',
        publishedAt: '6 hours ago',
        content: 'The Formula 1 World Championship comes down to the wire as the top two drivers are separated by just three points entering the final race weekend.\n\nTeams have introduced aerodynamics upgrades for the circuit, promising an exhilarating battle for the ultimate trophy.',
        categoryId: 'sports',
      ),

      // Technology articles
      const ArticleModel(
        sourceId: 'techcrunch',
        sourceName: 'TechCrunch',
        author: 'By Alex Wilhelm',
        title: 'Next-Gen Quantum Microchips Achieve Breakthrough Processing Speed',
        description: 'Researchers engineer a revolutionary quantum semiconductor capable of solving complex algorithms in milliseconds.',
        url: 'https://techcrunch.com',
        urlToImage: 'assets/images/kisspng-arduino-mega-2560-pinout-arduino-uno-printed-circu-5b2f997663b244.4381157415298461344084 1.png',
        publishedAt: '30 minutes ago',
        content: 'Quantum computing reached a landmark milestone today as engineers unveiled a chip capable of operating at Room Temperature with near-zero error rates.\n\nThis breakthrough opens new frontiers in cryptography, drug discovery, and artificial intelligence model optimization.',
        categoryId: 'technology',
      ),
      const ArticleModel(
        sourceId: 'the-verge',
        sourceName: 'The Verge',
        author: 'By Nilay Patel',
        title: 'Mobile Operating Systems Introduce AI-Powered Spatial Interactions',
        description: 'The latest updates bring multi-modal AI agents directly into everyday smartphone workflows.',
        url: 'https://theverge.com',
        urlToImage: 'assets/images/technology-1.png',
        publishedAt: '3 hours ago',
        content: 'The mobile industry is undergoing a massive shift towards conversational, context-aware user interfaces.\n\nUsers can now seamlessly delegate tasks, manipulate media, and draft documents using on-device neural processing hardware.',
        categoryId: 'technology',
      ),

      // Entertainment articles
      const ArticleModel(
        sourceId: 'variety',
        sourceName: 'Variety',
        author: 'By Tim Gray',
        title: 'Cinema Box Office Hits Record High with Blockbuster Film Premieres',
        description: 'Theaters report unprecedented ticket sales over the weekend as audience enthusiasm reaches peak levels.',
        url: 'https://variety.com',
        urlToImage: 'assets/images/PopcornTime Logo transparency 1.png',
        publishedAt: '2 hours ago',
        content: 'Movie theaters witnessed historic turnout this weekend, generating over \$250 million in domestic ticket sales alone.\n\nIndustry analysts attribute the surge to a diverse lineup of high-concept original features and fan-favorite franchise sequels.',
        categoryId: 'entertainment',
      ),
      const ArticleModel(
        sourceId: 'hollywood-reporter',
        sourceName: 'The Hollywood Reporter',
        author: 'By Lesley Goldberg',
        title: 'Streaming Services Announce Joint Cinematic Universe Collaboration',
        description: 'Major production studios partner to create an interconnected cross-platform fantasy franchise.',
        url: 'https://hollywoodreporter.com',
        urlToImage: 'assets/images/entertainment-1.png',
        publishedAt: '5 hours ago',
        content: 'In an unprecedented industry move, top streaming platforms have agreed to co-produce a multi-season fantasy universe spanning series, films, and interactive media.',
        categoryId: 'entertainment',
      ),

      // Health articles
      const ArticleModel(
        sourceId: 'medical-news-today',
        sourceName: 'Medical News Today',
        author: 'By Dr. Maria Santos',
        title: 'Breakthrough Cancer Immunotherapy Shows 90% Success Rate in Clinical Trials',
        description: 'A new targeted cellular therapy offers promising results for patients with treatment-resistant tumors.',
        url: 'https://medicalnewstoday.com',
        urlToImage: 'assets/images/helth-1.png',
        publishedAt: '4 hours ago',
        content: 'Clinical researchers have published remarkable trial results demonstrating high efficacy for a newly engineered T-cell immunotherapy.\n\nThe treatment selectively destroys malignant cells while leaving healthy tissues undamaged, opening new hope for oncology patients worldwide.',
        categoryId: 'health',
      ),

      // Science articles
      const ArticleModel(
        sourceId: 'national-geographic',
        sourceName: 'National Geographic',
        author: 'By James Webb Team',
        title: 'Space Telescope Discovers Earth-Like Exoplanet in Habitable Star System',
        description: 'Astronomers detect atmospheric water vapor and organic signatures on a newly discovered world 40 light-years away.',
        url: 'https://nationalgeographic.com',
        urlToImage: 'assets/images/science-1.png',
        publishedAt: '1 hour ago',
        content: 'Deep space observation programs revealed an exoplanet orbiting within its star\'s habitable zone with clear signs of a protective magnetic field and water vapor clouds.\n\nFurther spectroscopy studies are scheduled to analyze the planetary atmosphere for biosignatures.',
        categoryId: 'science',
      ),
    ];
  }

  static List<ArticleModel> getArticlesForCategoryAndSource({
    required String categoryId,
    required String sourceId,
  }) {
    final all = getAllArticles();
    if (sourceId.isEmpty || sourceId == 'all') {
      return all.where((a) => a.categoryId == categoryId).toList();
    }
    return all
        .where((a) => a.categoryId == categoryId && a.sourceId == sourceId)
        .toList();
  }

  static List<ArticleModel> searchArticles(String query) {
    if (query.trim().isEmpty) return [];
    final lowerQuery = query.toLowerCase().trim();
    return getAllArticles().where((article) {
      return article.title.toLowerCase().contains(lowerQuery) ||
          article.description.toLowerCase().contains(lowerQuery) ||
          article.content.toLowerCase().contains(lowerQuery) ||
          article.sourceName.toLowerCase().contains(lowerQuery) ||
          article.author.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
