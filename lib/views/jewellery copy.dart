import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/jewellery_item.dart';

class Jewellery extends StatelessWidget {
  const Jewellery({super.key});

  @override
  Widget build(BuildContext context) {
    final List<JewelleryItem> items = [
      JewelleryItem(
        name: "Gold Necklace",
        category: "Necklaces",
        price: 4500,
        description: "18k gold chain with a pendant",
        image: "assets/gold necklace.jpg",
      ),
      JewelleryItem(
        name: "Silver Ring",
        category: "Rings",
        price: 1800,
        description: "Sterling silver band",
        image: "assets/silver ring.jpg",
      ),
      JewelleryItem(
        name: "Pearl Earrings",
        category: "Earrings",
        price: 2500,
        description: "Freshwater pearl studs",
        image: "assets/pearl earing.jpg",
      ),
      JewelleryItem(
        name: "Diamond Bracelet",
        category: "Bracelets",
        price: 9800,
        description: "Platinum bracelet with small diamonds",
        image: "assets/diamond bracelet.jpg",
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Jewellery")),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.85,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        item.image,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Text(
                    item.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(item.category),
                  const SizedBox(height: 4),
                  Text("KES ${item.price}"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
