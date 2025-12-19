import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/purchased_products.dart';

class MyProducts extends StatelessWidget {
  const MyProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final purchased = Provider.of<PurchasedProducts>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text("My Products", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
        toolbarHeight: 45,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: purchased.products.isEmpty
          ? const Center(child: Text("No products yet 🌱"))
          : ListView.builder(
              itemCount: purchased.products.length,
              itemBuilder: (_, i) {
                final item = purchased.products[i];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text("\$${item.price}"),
                );
              },
            ),
    );
  }
}
