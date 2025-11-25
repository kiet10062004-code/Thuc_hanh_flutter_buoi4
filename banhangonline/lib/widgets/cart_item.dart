import 'package:flutter/material.dart';
import '../models/product.dart';

class CartItem extends StatelessWidget {
  final Product product;
  final VoidCallback onRemove;

  const CartItem({super.key, required this.product, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(product.image, width: 50),
      title: Text(product.title),
      subtitle: Text("\$${product.price}"),
      trailing: IconButton(
        icon: Icon(Icons.delete, color: Colors.red),
        onPressed: onRemove,
      ),
    );
  }
}
