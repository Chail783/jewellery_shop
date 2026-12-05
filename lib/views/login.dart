import 'package:flutter/material.dart';
import 'package:flutter_application_2/configs/colors.dart';
import 'package:flutter_application_2/controllers/logincontroller.dart';
import 'package:flutter_application_2/views/register.dart';
import 'package:get/get.dart';

class LoginSCreen extends StatelessWidget {
  const LoginSCreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("My App"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 55),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/Screenshot 2026-09-27 133217.png",
                  width: 200,
                  height: 200,
                ),
              ],
            ),
            Text(
              "Enter Username",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            TextField(
              controller: controller.usernameController,
              decoration: InputDecoration(
                hint: const Text("Your email or phone number"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              "Enter Password",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            TextField(
              controller: controller.passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hint: const Text("Password"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: const Icon(Icons.visibility_off),
              ),
            ),
            const SizedBox(height: 25),
            MaterialButton(
              onPressed: () => controller.login(),
              color: primaryColor,
              height: 50,
              minWidth: double.infinity,
              child: const Text("Login"),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                GestureDetector(child: Text("No Account?")),
                const SizedBox(width: 5),
                GestureDetector(
                  onTap: () {
                    Get.toNamed("/register");
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterScreen()),
                    );
                  },
                  child: Text(
                    "Register",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ),
                const Spacer(),
                const Text("Forgot Password?"),
                Text(
                  "Recover",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
