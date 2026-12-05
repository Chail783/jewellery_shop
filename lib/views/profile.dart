import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Center(
            child: CircleAvatar(
              radius: 45,
              child: Icon(Icons.person, size: 50),
            ),
          ),
          SizedBox(height: 12),
          Center(
            child: Text(
              "Chail Precious",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: Icon(Icons.email),
              title: Text("Email"),
              subtitle: Text("chail55@gmail.com"),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.phone),
              title: Text("Phone"),
              subtitle: Text("+254 734 611 659 "),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.location_on),
              title: Text("Address"),
              subtitle: Text("Nairobi, Kenya"),
            ),
          ),
        ],
      ),
    );
  }
}
