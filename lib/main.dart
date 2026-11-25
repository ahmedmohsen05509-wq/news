import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_config_provider.dart';
import 'providers/news_provider.dart';
import 'theme/app_theme.dart';
import 'views/splash_screen.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppConfigProvider()),
        ChangeNotifierProvider(create: (_) => NewsProvider()),
      ],
      child: Consumer<AppConfigProvider>(
        builder: (context, appConfig, child) {
          return MaterialApp(
            title: 'News App',
            debugShowCheckedModeBanner: false,
            themeMode: appConfig.themeMode,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
