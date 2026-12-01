import 'package:flutter/foundation.dart';
import '../data/dummy_data.dart';
import '../models/menu_item.dart';

class MenuProvider extends ChangeNotifier {
  String _query = '';
  String _category = 'Semua';
  final Set<int> _favorites = {};

  String get category => _category;
  int get favoriteCount => _favorites.length;
  bool isFavorite(int id) => _favorites.contains(id);

  // Daftar menu hasil filter kategori + pencarian
  List<MenuItem> get items => dummyMenu.where((m) {
        final okCategory = _category == 'Semua' || m.category == _category;
        final okQuery = m.name.toLowerCase().contains(_query.toLowerCase());
        return okCategory && okQuery;
      }).toList();

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  void toggleFavorite(int id) {
    _favorites.contains(id) ? _favorites.remove(id) : _favorites.add(id);
    notifyListeners();
  }
}
