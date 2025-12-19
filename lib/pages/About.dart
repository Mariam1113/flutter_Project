import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.dark, 
        backgroundColor: const Color(0xFF2E7D32), 
        iconTheme: const IconThemeData(color: Colors.white), 
        title: const Text(
          "About",
          style: TextStyle(
            color: Colors.white, 
            fontSize: 18, 
            fontWeight: FontWeight.w600,
          ),
        ),
        toolbarHeight: 50, 
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Center(
          child: Text(
            "Floranza brings the beauty of nature to your home or office with our high-quality artificial plants and flowers. Explore a wide range of lifelike greenery and vibrant blooms that never fade, making every space feel fresh, elegant, and full of life.🌿",
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
