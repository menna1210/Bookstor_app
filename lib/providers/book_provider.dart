import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/book.dart';
import '../services/book_service.dart';

class BookProvider extends ChangeNotifier {
  final BookService _service = BookService();

  List<Book> _books = [];
  List<Book> _favorites = [];
  bool _isLoading = false;
  String _error = '';

  List<Book> get books => _books;
  List<Book> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String get error => _error;

  BookProvider() {
    _loadFavoritesFromPrefs();
  }

  Future<void> loadBooks({String query = 'programming'}) async {
    _isLoading = true;
    _error = '';
    notifyListeners();
    try {
      final result = await _service.fetchBooks(query);
      _books = result;
    } catch (e) {
      _error = 'Failed to load books';
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchBooks(String query) async {
    await loadBooks(query: query.isEmpty ? 'programming' : query);
  }

  
  bool isFavorite(Book b) => _favorites.any((f) => f.id == b.id);

  void toggleFavorite(Book b) {
    if (isFavorite(b)) {
      _favorites.removeWhere((f) => f.id == b.id);
    } else {
      _favorites.add(b);
    }
    notifyListeners();
    _saveFavoritesToPrefs();
  }

  Future<void> _saveFavoritesToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final list = _favorites.map((b) => jsonEncode(b.toJson())).toList();
    await prefs.setStringList('favorites', list);
  }

  Future<void> _loadFavoritesFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('favorites') ?? [];
    _favorites = list.map((s) => Book.fromJson(jsonDecode(s))).toList();
    notifyListeners();
  }
}
