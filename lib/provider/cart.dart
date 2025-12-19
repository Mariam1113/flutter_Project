import 'package:flutter/material.dart';
import '../model/item.dart';

class Cart extends ChangeNotifier {
  List<Item> selectedProducts = [];

  void add(Item product) {
    selectedProducts.add(product);
    notifyListeners();
  }

  void remove(Item product) {
    selectedProducts.remove(product);
    notifyListeners();
  }

  void clear() {
    selectedProducts.clear();
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (var product in selectedProducts) {
      total += product.price;
    }
    return total;
  }

  int get itemCount => selectedProducts.length;
}
