import 'package:flutter/material.dart';
import 'product_list_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  bool _isLoading = false;

  // Login local chỉ check email & password
  void login() {
    setState(() {
      _isLoading = true;
    });

    final email = emailController.text.trim();
    final pass = passController.text.trim();

    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _isLoading = false;
      });

      if (email == "mo@gmail.com" && pass == "123456") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ProductListScreen()),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Email hoặc mật khẩu sai")));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Đăng nhập")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Mật khẩu"),
            ),
            SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(onPressed: login, child: Text("Đăng nhập")),
            TextButton(
              child: Text("Chưa có tài khoản? Đăng ký"),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => RegisterScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
