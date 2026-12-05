import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadSavedUsername();
  }

  Future<void> loadSavedUsername() async {
    final prefs = await SharedPreferences.getInstance();
    usernameController.text = prefs.getString("saved_username") ?? "";
  }

  Future<void> saveUsername() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("saved_username", usernameController.text);
  }

  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Invalid",
        "Enter your username and password",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      final response = await http.post(
        Uri.parse("http://localhost/jewelleryshop/login.php"),
        body: {"username": username, "password": password},
      );
      print("LOGIN RESPONSE: ${response.statusCode} ${response.body}");
      final data = jsonDecode(response.body);

      if (data["code"] == 1) {
        await saveUsername();
        Get.offAndToNamed("/Home");
      } else {
        Get.snackbar(
          "Login failed",
          data["message"] ?? "Try again",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      print("LOGIN ERROR: $e");
      Get.snackbar(
        "Error",
        "Could not reach the server",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
