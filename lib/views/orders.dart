import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/order.dart';

class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Order> orders = [
      Order(
        id: "#1001",
        item: "Gold Necklace",
        price: 4500,
        status: "Delivered",
        date: "02 Nov 2026",
      ),
      Order(
        id: "#1002",
        item: "Silver Ring",
        price: 1800,
        status: "Shipped",
        date: "05 Nov 2026",
      ),
      Order(
        id: "#1003",
        item: "Pearl Earrings",
        price: 2500,
        status: "Pending",
        date: "07 Nov 2026",
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(title: const Text("My Orders")),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(order.item),
              subtitle: Text("${order.id} • ${order.date}"),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("KES ${order.price}"),
                  Text(
                    order.status,
                    style: TextStyle(
                      color: order.status == "Delivered"
                          ? Colors.green
                          : order.status == "Shipped"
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
