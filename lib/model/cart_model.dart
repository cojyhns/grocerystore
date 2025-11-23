import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  // products list
  final List _shopItems = [
    ['Vegetables', '4.00', 'lib/images/veggies.png', Colors.green],
    ['Meat', '10.00', 'lib/images/meat.png', Colors.red],
    ['Fruit Box', '8.00', 'lib/images/fruit.png', Colors.orange],
    ['Water', '2.00', 'lib/images/water.png', Colors.blue],
  ];

  // cart list
  final List _cartItems = [];

  // getters
  List get shopItems => _shopItems;
  List get cartItems => _cartItems;

  // add item to cart
  void addItemToCart(int index) {
    _cartItems.add(_shopItems[index]);
    notifyListeners();
  }

  // remove item
  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  // total price
  String calculateTotal() {
    double total = 0;
    for (int i = 0; i < _cartItems.length; i++) {
      total += double.parse(_cartItems[i][1]);
    }
    return total.toStringAsFixed(2);
  }
}
