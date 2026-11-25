import 'package:flutter/material.dart';
import '../data/news_repository.dart';
import '../models/article_model.dart';
import '../models/category_model.dart';
import '../models/source_model.dart';

class NewsProvider extends ChangeNotifier {
  CategoryModel? _selectedCategory;
  List<SourceModel> _sources = [];
  String _selectedSourceId = 'all';
  List<ArticleModel> _articles = [];
  
  String _searchQuery = '';
  List<ArticleModel> _searchResults = [];

  CategoryModel? get selectedCategory => _selectedCategory;
  List<SourceModel> get sources => _sources;
  String get selectedSourceId => _selectedSourceId;
  List<ArticleModel> get articles => _articles;
  String get searchQuery => _searchQuery;
  List<ArticleModel> get searchResults => _searchResults;

  void selectCategory(CategoryModel category) {
    _selectedCategory = category;
    _sources = NewsRepository.getSourcesForCategory(category.id);
    _selectedSourceId = 'all';
    _loadArticles();
    notifyListeners();
  }

  void selectSource(String sourceId) {
    _selectedSourceId = sourceId;
    _loadArticles();
    notifyListeners();
  }

  void _loadArticles() {
    if (_selectedCategory == null) return;
    _articles = NewsRepository.getArticlesForCategoryAndSource(
      categoryId: _selectedCategory!.id,
      sourceId: _selectedSourceId,
    );
  }

  void search(String query) {
    _searchQuery = query;
    _searchResults = NewsRepository.searchArticles(query);
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _searchResults = [];
    notifyListeners();
  }

  void resetToHome() {
    _selectedCategory = null;
    _sources = [];
    _selectedSourceId = 'all';
    _articles = [];
    notifyListeners();
  }
}
