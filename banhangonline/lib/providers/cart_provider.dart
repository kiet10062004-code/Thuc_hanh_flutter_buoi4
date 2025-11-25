import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  void addToCart(Product p) {
    _items.add(p);
    notifyListeners();
  }

  void removeFromCart(Product p) {
    _items.remove(p);
    notifyListeners();
  }

  double getTotalPrice() {
    return _items.fold(0, (sum, item) => sum + item.price);
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
