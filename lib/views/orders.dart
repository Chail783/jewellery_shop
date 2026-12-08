import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  List orders = [];
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    loadOrders();
  }

  Future<void> loadOrders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString("saved_username") ?? "guest";
      final response = await http.get(
        Uri.parse(
          "http://localhost/jewelleryshop/fetch_orders.php?userid=${Uri.encodeQueryComponent(username)}",
        ),
      );
      final data = jsonDecode(response.body);
      setState(() {
        orders = data["data"];
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = "Cannot reach the server";
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),
      appBar: AppBar(title: const Text("My Orders")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != ""
          ? Center(child: Text(error))
          : orders.isEmpty
          ? const Center(child: Text("No orders yet"))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                final status = order["status"].toString();
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text("Order #${order["orderid"]}"),
                    subtitle: Text(order["orderdate"].toString()),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("KES ${order["totalprice"]}"),
                        Text(
                          status,
                          style: TextStyle(
                            color: status == "Delivered"
                                ? Colors.green
                                : status == "Shipped"
                                ? Colors.orange
                                : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
