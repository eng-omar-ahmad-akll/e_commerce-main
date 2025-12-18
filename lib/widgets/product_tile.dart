import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../screens/product_details_screen.dart';

class ProductTile extends StatelessWidget {
  final Map product;
  const ProductTile({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Theme.of(context).cardColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              child: Hero(
                tag: "product_${product['id']}",
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Image.network(
                    product['image'],
                    fit: BoxFit.contain,
                  )
                      .animate()
                      .fadeIn(duration: 350.ms)
                      .scale(duration: 300.ms),
                ),
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                product['title'],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),

            const SizedBox(height: 6),

            // Price
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                "\$${product['price']}",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.blue.shade600,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      )
          // Card animation
          .animate()
          .scale(
            duration: 200.ms,
            curve: Curves.easeOut,
          )
          .fadeIn(duration: 300.ms),
    );
  }
}
