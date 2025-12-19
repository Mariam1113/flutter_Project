import 'package:flutter/material.dart';
import '../model/item.dart';

class PurchasedProducts extends ChangeNotifier {
  List<Item> _products = [];

  List<Item> get products => _products;

  void add(Item product) {
    _products.add(product);
    notifyListeners();
  }

  void clear() {
    _products.clear();
    notifyListeners();
  }
}
