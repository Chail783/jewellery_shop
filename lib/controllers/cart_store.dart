import 'package:flutter_application_2/models/cart_item.dart';

class CartStore {
  static final List<CartItem> items = [];

  static void add(int productid, String name, double price) {
    final index = items.indexWhere((i) => i.productid == productid);
    if (index >= 0) {
      final old = items[index];
      items[index] = CartItem(
        productid: old.productid,
        name: old.name,
        price: old.price,
        quantity: old.quantity + 1,
      );
    } else {
      items.add(
        CartItem(productid: productid, name: name, price: price, quantity: 1),
      );
    }
  }

  static void clear() => items.clear();
}
