
import 'package:flutter/foundation.dart';

class Product {
  final String name;
  final double price;

  const Product(this.name, this.price);
}

class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  // Getter for cart items
  List<Product> get items => List.unmodifiable(_items);

  // Cart item count
  int get count => _items.length;

  // Calculate total and discount
  double get total {
    double sum = _items.fold(0.0, (s, p) => s + p.price);

    if (sum >= 200) {
      return sum * 0.8; // 20% discount
    } else if (sum > 100) {
      return sum * 0.9; // 10% discount
    }

    return sum; // No discount
  }

  // Add product
  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }

  // Remove product
  void remove(Product p) {
    _items.remove(p);
    notifyListeners();
  }
}
