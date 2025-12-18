

class CartItem {
  final Map product; // المنتج من API
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => product['price'] * quantity;
}
