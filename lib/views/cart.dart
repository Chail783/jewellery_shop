import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/cart_item.dart';

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_application_2/controllers/cart_store.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    final List<CartItem> items = CartStore.items;

    double total = 0;
    for (final item in items) {
      total += item.price * item.quantity;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: const Icon(Icons.diamond),
                    title: Text(item.name),
                    subtitle: Text("Qty: ${item.quantity}"),
                    trailing: Text("KES ${item.price * item.quantity}"),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "KES $total",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      try {
                        final prefs = await SharedPreferences.getInstance();
                        final username =
                            prefs.getString("saved_username") ?? "guest";
                        final response = await http.post(
                          Uri.parse(
                            "http://localhost/jewelleryshop/place_order.php",
                          ),
                          headers: {"Content-Type": "application/json"},
                          body: jsonEncode({
                            "userid": username,
                            "totalprice": total,
                            "items": items
                                .map(
                                  (i) => {
                                    "productid": i.productid,
                                    "quantity": i.quantity,
                                    "price": i.price,
                                  },
                                )
                                .toList(),
                          }),
                        );
                        final data = jsonDecode(response.body);
                        if (data["code"] == 1) {
                          setState(() {
                            CartStore.clear();
                          });
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(data["message"])),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Cannot reach the server"),
                          ),
                        );
                      }
                    },
                    child: const Text("Checkout"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
