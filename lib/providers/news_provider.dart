import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/api_service.dart';

class NewsProvider extends ChangeNotifier {

  final ApiService _apiService = ApiService();

  List<Article> _articles = [];
  List<Article> _favorites = [];
  List<Article> _filtered = [];

  bool _isLoading = false;

  List<Article> get articles =>
      _filtered.isEmpty ? _articles : _filtered;

  List<Article> get favorites => _favorites;

  bool get isLoading => _isLoading;

  // FETCH DATA

  Future<void> fetchNews() async {

    try {

      _isLoading = true;
      notifyListeners();

      _articles = await _apiService.fetchArticles();

      _filtered.clear();

    } catch (e) {

      rethrow;

    } finally {

      _isLoading = false;
      notifyListeners();

    }
  }

  // FAVORITE

  void toggleFavorite(Article article) {

    if (_favorites.contains(article)) {

      _favorites.remove(article);

    } else {

      _favorites.add(article);

    }

    notifyListeners();
  }

  bool isFavorite(Article article) {

    return _favorites.contains(article);

  }

  // SEARCH

  void search(String keyword) {

    if (keyword.isEmpty) {

      _filtered.clear();

    } else {

      _filtered = _articles
          .where((article) =>
          article.title
              .toLowerCase()
              .contains(keyword.toLowerCase()))
          .toList();
    }

    notifyListeners();
  }
}