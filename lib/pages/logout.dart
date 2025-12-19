import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/cart.dart';
import 'login.dart';

class Logout extends StatelessWidget {
  const Logout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Logout"),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            final cart = Provider.of<Cart>(context, listen: false);
            cart.clear(); 
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: const Text("Logout and go to Login", style: TextStyle(fontSize: 16, color: Colors.white)),
        ),
      ),
    );
  }
}
