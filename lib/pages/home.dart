import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/item.dart';
import 'package:flutter_application_1/pages/About.dart';
import 'package:flutter_application_1/pages/cart_screen.dart';
import 'package:flutter_application_1/pages/details_screen.dart';
import 'package:flutter_application_1/pages/login.dart';
import 'package:flutter_application_1/pages/my_products.dart';
import 'package:flutter_application_1/provider/cart.dart';
import 'package:flutter_application_1/provider/purchased_products.dart';
import 'package:flutter_application_1/shared/colors.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'user_model.dart';

class Home extends StatefulWidget {
  final User user;

  const Home({super.key, required this.user});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool showWelcome = true;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 6), () {
      if (mounted) {
        setState(() {
          showWelcome = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text(
            "Home",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
          backgroundColor: BTappbarGreen,
          iconTheme: const IconThemeData(color: Colors.white),
          actions: [
            Consumer<Cart>(
              builder: (context, cart, child) {
                return Row(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.add_shopping_cart,
                            size: 20,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const CartScreen()),
                            );
                          },
                        ),
                        if (cart.itemCount > 0)
                          Positioned(
                            right: 24,
                            top: -6,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Color.fromARGB(211, 164, 255, 193),
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                cart.itemCount.toString(),
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black),
                              ),
                            ),
                          ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 15.0),
                      child: Text(
                        "\$${cart.totalPrice.toStringAsFixed(2)}",
                        style:
                            const TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
        drawer: Drawer(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  UserAccountsDrawerHeader(
                    accountName: Text(widget.user.name),
                    accountEmail: Text(widget.user.email),
                    currentAccountPicture: CircleAvatar(
                      backgroundImage: AssetImage('assets/img/Ro.jpeg'),
                    ),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/img/bgdrawer.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  ListTile(
                    title: const Text("Home"),
                    leading: const Icon(Icons.home),
                    onTap: () => Navigator.pop(context),
                  ),
                  ListTile(
                    title: const Text("My Products"),
                    leading: const Icon(Icons.add_shopping_cart),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const MyProducts()),
                      );
                    },
                  ),
                  ListTile(
                    title: const Text("About"),
                    leading: const Icon(Icons.help_center),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const About()),
                      );
                    },
                  ),
                  ListTile(
                    title: const Text("Logout"),
                    leading: const Icon(Icons.exit_to_app),
                    onTap: () {
                      final cart =
                          Provider.of<Cart>(context, listen: false);
                      final purchased = Provider.of<PurchasedProducts>(
                          context,
                          listen: false);

                      cart.clear();
                      purchased.clear();

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LoginPage()),
                        (route) => false,
                      );
                    },
                  ),
                ],
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: const Text(
                  "Developed by Mariam and Sarah © 2025",
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 25.0),
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 3 / 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 33,
                ),
                itemBuilder: (context, index) {
                  final product = items[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                Details(product: product)),
                      );
                    },
                    child: GridTile(
                      footer: GridTileBar(
                        backgroundColor: Colors.black54,
                        leading: Text("\$${product.price}",
                            style:
                                const TextStyle(color: Colors.white)),
                        title: const Text(""),
                        trailing: Consumer<Cart>(
                          builder: (context, cart, child) {
                            return Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                icon: const Icon(Icons.add),
                                color:
                                    const Color.fromARGB(255, 2, 70, 19),
                                onPressed: () => cart.add(product),
                              ),
                            );
                          },
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(55),
                        child: Image.asset(
                          product.imgpath,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (showWelcome)
              Positioned(
                top: 50,
                left: 20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Welcome to Floranza! 🌿",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
