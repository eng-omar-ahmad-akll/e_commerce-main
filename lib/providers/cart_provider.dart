import 'package:flutter/material.dart';

class CartItem {
  final Map product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => ((product['price'] as num) * quantity).toDouble();
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;
  int get count => _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);

  void addItem(Map product) {
    final index = _items.indexWhere((i) => i.product['id'] == product['id']);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeFromCart(int productId) {
    _items.removeWhere((i) => i.product['id'] == productId);
    notifyListeners();
  }

  void increment(int productId) {
    final index = _items.indexWhere((i) => i.product['id'] == productId);
    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decrement(int productId) {
    final index = _items.indexWhere((i) => i.product['id'] == productId);
    if (index >= 0 && _items[index].quantity > 1) {
      _items[index].quantity--;
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
