import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/detail", arguments: product);
      },
      child: Card(
        elevation: 4,
        child: Column(
          children: [
            Expanded(child: Image.network(product.image, fit: BoxFit.cover)),
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Text(product.title, maxLines: 1),
            ),
            Text("\$${product.price}"),
          ],
        ),
      ),
    );
  }
}
