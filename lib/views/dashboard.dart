import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List orders = [];
  bool loading = true;
  String error = "";
  String username = "";

  @override
  void initState() {
    super.initState();
    loadOrders();
  }

  Future<void> loadOrders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      username = prefs.getString("saved_username") ?? "guest";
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

  Widget statCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.15),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon, size: 28, color: color),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int pending = 0;
    double spent = 0;
    for (final o in orders) {
      if (o["status"].toString().trim().toLowerCase() == "pending") pending++;
      spent += double.parse(o["totalprice"].toString());
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),
      appBar: AppBar(title: const Text("Dashboard")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != ""
          ? Center(child: Text(error))
          : Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.pink, Colors.purple],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Welcome back",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          username,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      statCard(
                        "Orders",
                        "${orders.length}",
                        Icons.shopping_bag,
                        Colors.pink,
                      ),
                      statCard(
                        "Pending",
                        "$pending",
                        Icons.hourglass_bottom,
                        Colors.orange,
                      ),
                      statCard(
                        "Spent",
                        "KES ${spent.toStringAsFixed(0)}",
                        Icons.payments,
                        Colors.green,
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      "Latest order",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  orders.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.all(8),
                          child: Text("No orders yet"),
                        )
                      : Card(
                          child: ListTile(
                            title: Text("Order #${orders.first["orderid"]}"),
                            subtitle: Text(
                              orders.first["orderdate"].toString(),
                            ),
                            trailing: Text(
                              "KES ${orders.first["totalprice"]}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                ],
              ),
            ),
    );
  }
}
