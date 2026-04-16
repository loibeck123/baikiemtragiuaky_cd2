import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io'; // Để bắt lỗi kết nối mạng
import '../Model/news_model.dart';

class NewsProvider with ChangeNotifier {
  List<News> _items = [];
  List<News> _filteredItems = []; // Danh sách sau khi tìm kiếm
  final List<News> _favoriteItems = [];
  bool _isLoading = false;
  bool _isDarkMode = false;
  String _errorMessage = '';

  List<News> get items => _filteredItems.isEmpty && _items.isNotEmpty ? _items : _filteredItems;
  List<News> get favoriteItems => _favoriteItems;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;
  String get errorMessage => _errorMessage;

  void toggleTheme(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }

  // CHỨC NĂNG TÌM KIẾM THEO TIÊU ĐỀ
  void searchNews(String query) {
    if (query.isEmpty) {
      _filteredItems = [];
    } else {
      _filteredItems = _items
          .where((item) => item.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  bool isFavorite(News? news) {
    if (news == null) return false;
    return _favoriteItems.any((item) => item.id == news.id);
  }

  void toggleFavorite(News news) {
    final index = _favoriteItems.indexWhere((item) => item.id == news.id);
    if (index >= 0) {
      _favoriteItems.removeAt(index);
    } else {
      _favoriteItems.add(news);
    }
    notifyListeners();
  }

  // XỬ LÝ LỖI VÀ API
  Future<void> fetchNews() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        _items = data.map((item) => News.fromJson(item)).toList();
      } else {
        _errorMessage = "Lỗi server: ${response.statusCode}";
      }
    } on SocketException {
      _errorMessage = "Không có kết nối mạng. Vui lòng kiểm tra lại!";
    } catch (e) {
      _errorMessage = "Đã xảy ra lỗi ngoài ý muốn.";
    }

    _isLoading = false;
    notifyListeners();
  }
}