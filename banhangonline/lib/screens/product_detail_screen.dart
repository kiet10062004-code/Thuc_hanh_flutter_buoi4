import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(product.image, height: 300),
            SizedBox(height: 10),
            Text(product.title, style: TextStyle(fontSize: 22)),
            Text(
              "\$${product.price}",
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(product.description),
            ),
            ElevatedButton(
              onPressed: () {
                cart.addToCart(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Đã thêm vào giỏ hàng!")),
                );
              },
              child: Text("Thêm vào giỏ hàng"),
            ),
          ],
        ),
      ),
    );
  }
}
