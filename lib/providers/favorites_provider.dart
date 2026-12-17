import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/legacy.dart';
class FavoritesModel extends ChangeNotifier {
  FavoritesModel() {
    _load();
  }

  final List<int> _ids = [];

  List<int> get ids => List.unmodifiable(_ids);

  bool isFavorite(int id) => _ids.contains(id);

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('favorites') ?? [];
    _ids
      ..clear()
      ..addAll(saved.map(int.parse));
    notifyListeners();
  }

  Future<void> toggle(int id) async {
    if (_ids.contains(id)) {
      _ids.remove(id);
    } else {
      _ids.add(id);
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'favorites',
      _ids.map((id) => id.toString()).toList(),
    );
  }
}

final favoritesProvider = ChangeNotifierProvider<FavoritesModel>(
  (ref) => FavoritesModel(),
);