import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:http/http.dart' as http;

TextEditingController usernameController = TextEditingController();
TextEditingController passwordController = TextEditingController();
var store = GetStorage();

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    usernameController.text = store.read("username") ?? "";
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.fitness_center),
            SizedBox(width: 8),
            Text('GymBro'),
          ],
        ),
        backgroundColor: primaryColor,
        foregroundColor: secondaryColor,
        centerTitle: true,
        actions: [IconButton(icon: Icon(Icons.settings), onPressed: () {})],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(8.0, 8.0, 8.0, 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/gymknight.png",
                  width: 200,
                  height: 200,
                  fit: BoxFit.fitWidth,
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              "Username",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
                hintText: 'Enter your username',
              ),
            ),
            Text(
              "Password",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
                hintText: 'Enter your password',
              ),
              obscureText: true,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MaterialButton(
                  onPressed: () async {
                    var response = await http.get(
                      Uri.parse(
                        "http://localhost/gymbrosclass2026/login.php?phone=${usernameController.text}&password=${passwordController.text}",
                      ),
                    );

                    var responseBody = jsonDecode(response.body);
                    int loggedIn = responseBody['success'];

                    if (loggedIn == 1) {
                      Get.snackbar("Success", "Login successful");
                      Get.toNamed("/home");
                    } else {
                      Get.snackbar("Error", "Invalid username or password");
                    }

                    store.write("username", usernameController.text);
                    store.write("userid", responseBody['data'][0]['id']);
                    store.write(
                      "firstname",
                      responseBody['data'][0]['firstname'],
                    );
                    //use the data stored here like the first name inorder to use in another page like the dashboard and say..
                    // "Welcome back, ${store.read("firstname")}"
                  },
                  color: primaryColor,
                  textColor: secondaryColor,
                  height: 50,
                  minWidth: 200,
                  child: Text("Login"),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  child: Text(
                    "Don't have an account? Sign up!",
                    style: TextStyle(fontSize: 16, color: Colors.blueAccent),
                  ),
                  onTap: () {
                    Get.toNamed("/register");
                  },
                ),
                Spacer(),
                Text(
                  "Forgot your password? ",
                  style: TextStyle(fontSize: 16, color: Colors.blueAccent),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
