import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Map user = {};
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final email = prefs.getString("saved_username") ?? "";
      final response = await http.get(
        Uri.parse(
          "http://localhost/jewelleryshop/get_profile.php?email=${Uri.encodeQueryComponent(email)}",
        ),
      );
      final data = jsonDecode(response.body);
      setState(() {
        if (data["success"] == 1) {
          user = data["data"];
        } else {
          error = "Profile not found";
        }
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = "Cannot reach the server";
        loading = false;
      });
    }
  }

  Widget infoCard(IconData icon, String label, String value) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.pink),
        title: Text(label),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final first = user["firstname"]?.toString() ?? "";
    final last = user["lastname"]?.toString() ?? "";
    final initials =
        (first.isNotEmpty ? first[0] : "") + (last.isNotEmpty ? last[0] : "");

    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),
      appBar: AppBar(title: const Text("Profile")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != ""
          ? Center(child: Text(error))
          : ListView(
              padding: const EdgeInsets.all(8),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.pink, Colors.purple],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: Colors.white,
                        child: Text(
                          initials.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.pink,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "$first $last",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                infoCard(Icons.email, "Email", user["email"].toString()),
                infoCard(Icons.phone, "Phone", user["phone"].toString()),
              ],
            ),
    );
  }
}
