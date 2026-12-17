import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, Product> _items = {};

  int get count => _items.length;
  List<Product> get items => _items.values.toList();

  bool contains(Product product) => _items.containsKey(product.id);

  void add(Product product) {
    _items[product.id] = product;
    notifyListeners();
  }

  void remove(Product product) {
    _items.remove(product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

final cartProvider = ChangeNotifierProvider<CartProvider>(
  (ref) => CartProvider(),
);