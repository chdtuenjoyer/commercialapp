import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _cart = [];
  final Set<int> _favorites = {};

  List<Map<String, dynamic>> get cart => List.unmodifiable(_cart);
  Set<int> get favorites => Set.unmodifiable(_favorites);
  int get itemCount => _cart.length;
  int get favoriteCount => _favorites.length;

  double get totalPrice {
    return _cart.fold<double>(
      0,
      (sum, item) =>
          sum + (item['price'] as double) * (item['quantity'] as int),
    );
  }

  void addProduct(Product product) {
    final existing = _cart.indexWhere((item) => item['id'] == product.id);
    if (existing >= 0) {
      _cart[existing]['quantity'] = (_cart[existing]['quantity'] as int) + 1;
    } else {
      _cart.add({
        'id': product.id,
        'name': product.name,
        'price': product.price,
        'quantity': 1,
        'imagePath': product.imagePath,
      });
    }
    notifyListeners();
  }

  void updateQuantity(int index, int value) {
    if (value < 1) {
      _cart.removeAt(index);
    } else {
      _cart[index]['quantity'] = value;
    }
    notifyListeners();
  }

  void removeProduct(int index) {
    _cart.removeAt(index);
    notifyListeners();
  }

  bool isFavorite(int productId) => _favorites.contains(productId);

  void toggleFavorite(int productId) {
    if (_favorites.contains(productId)) {
      _favorites.remove(productId);
    } else {
      _favorites.add(productId);
    }
    notifyListeners();
  }
}