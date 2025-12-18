import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Your Cart")),
      body: cart.items.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      return ListTile(
                        leading: Image.network(
                          item.product['image'],
                          width: 50,
                          height: 50,
                          fit: BoxFit.contain,
                        ),
                        title: Text(item.product['title']),
                        subtitle: Text(
                            "\$${item.product['price']} • Total: \$${item.totalPrice.toStringAsFixed(2)}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () =>
                                    cart.decrement(item.product['id'])),
                            Text('${item.quantity}'),
                            IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () =>
                                    cart.increment(item.product['id'])),
                            IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () =>
                                    cart.removeFromCart(item.product['id'])),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            Text('\$${cart.totalPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                          ]),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                    title: const Text('Checkout'),
                                    content: const Text(
                                        'This demo does not process payments.\nClear cart?'),
                                    actions: [
                                      TextButton(
                                          onPressed: () => Navigator.pop(ctx),
                                          child: const Text('Cancel')),
                                      TextButton(
                                          onPressed: () {
                                            cart.clear();
                                            Navigator.pop(ctx);
                                          },
                                          child: const Text('Clear Cart')),
                                    ],
                                  ));
                        },
                        child: const Text('Checkout (demo)'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
