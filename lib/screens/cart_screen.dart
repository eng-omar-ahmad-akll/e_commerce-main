import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      itemCount: cart.items.length,
                      itemBuilder: (_, i) {
                        final item = cart.items[i];
                        return ListTile(
                          leading: Image.network(item.product['image'],
                              width: 56, height: 56, fit: BoxFit.contain),
                          title: Text(item.product['title'],
                              maxLines: 1, overflow: TextOverflow.ellipsis),
                          subtitle: Text(
                              '\$${item.product['price'].toStringAsFixed(2)}  •  Total: \$${item.totalPrice.toStringAsFixed(2)}'),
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
                      }),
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
                                    title: const Text('Order'),
                                    content: const Text(
                                        'This demo does not process payments.\nClear cart?'),
                                    actions: [
                                      TextButton(
                                          onPressed: () =>
                                              Navigator.pop(ctx),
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
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
