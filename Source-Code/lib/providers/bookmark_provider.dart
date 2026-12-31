import 'package:flutter/material.dart';

class BookmarkItem {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final IconData icon;

  const BookmarkItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
  });
}

class BookmarkProvider extends ChangeNotifier {
  BookmarkProvider._();
  static final BookmarkProvider instance = BookmarkProvider._();

  final List<BookmarkItem> _items = [];

  List<BookmarkItem> get items => List.unmodifiable(_items);

  bool isBookmarked(String id) => _items.any((item) => item.id == id);

  void toggleBookmark(BookmarkItem item) {
    final index = _items.indexWhere((existing) => existing.id == item.id);
    if (index >= 0) {
      _items.removeAt(index);
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void removeBookmark(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}
