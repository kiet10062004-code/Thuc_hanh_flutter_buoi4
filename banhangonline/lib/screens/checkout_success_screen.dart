import 'package:flutter/material.dart';
import 'product_list_screen.dart';

class CheckoutSuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Thanh toán thành công")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 120),
            Text("Đơn hàng đã được tạo!"),
            ElevatedButton(
              child: Text("Tiếp tục mua sắm"),
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => ProductListScreen()),
                (route) => false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
