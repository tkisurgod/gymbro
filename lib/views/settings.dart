import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:gymbro_classrun/main.dart';
import 'package:http/http.dart' as http;

final store = GetStorage();

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;

  @override
  void initState() {
    super.initState();
    darkMode = appTheme.value;
  }

  Future<void> updateDarkTheme(bool value) async {
    final userId = store.read('userid');

    try {
      final response = await http.post(
        Uri.parse("http://localhost/gymbro/update_user_settings.php"),
        body: {
          "user_id": userId.toString(),
          "dark_theme": value ? "1" : "0",
        },
      );

      final data = jsonDecode(response.body);
      if (data['success'] == 1) {
        print("Theme updated successfully");
      } else {
        print(data['error'] ?? "Failed to update theme");
      }
    } catch (e) {
      print("Theme update error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = darkMode ? const Color(0xFF1E1E1E) : Colors.grey[100];
    final cardColor = darkMode ? const Color(0xFF2D2D2D) : Colors.white;
    final textColor = darkMode ? Colors.white : secondaryColor;
    final subTextColor = darkMode ? Colors.grey[400] : Colors.grey[600];

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: secondaryColor,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: const Text("Settings"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: SwitchListTile(
                activeThumbColor: primaryColor,
                title: Text(
                  "Dark screen",
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  "Toggle dark mode",
                  style: TextStyle(color: subTextColor),
                ),
                value: darkMode,
                onChanged: (value) {
                  setState(() {
                    darkMode = value;
                    appTheme.value = value;
                    store.write('dark_mode', value);
                  });
                  updateDarkTheme(value);
                  Get.forceAppUpdate();
                },
              ),
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: () => Get.to(() => const AboutAppScreen()),
              child: Card(
                color: cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  title: Text(
                    "About app",
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    "Learn about this project",
                    style: TextStyle(color: subTextColor),
                  ),
                  trailing: Icon(Icons.chevron_right, color: textColor),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () => Get.offAllNamed("/"),
                style: TextButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.logout, color: secondaryColor),
                label: const Text(
                  "Log out",
                  style: TextStyle(
                    color: secondaryColor,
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

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = appTheme.value == true;
    final backgroundColor = isDark ? const Color(0xFF1E1E1E) : Colors.grey[100];
    final cardColor = isDark ? const Color(0xFF2D2D2D) : Colors.white;
    final textColor = isDark ? Colors.white : secondaryColor;
    final bodyTextColor = isDark ? Colors.white70 : Colors.grey[700];

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: secondaryColor,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: const Text("About app"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          color: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "GymBro",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "This project is a gym class booking app where members can browse available classes, reserve a spot, keep track of upcoming bookings, and monitor weekly fitness progress through a simple dashboard.",
                  style: TextStyle(
                    fontSize: 16,
                    color: bodyTextColor,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  "The app is designed to make it easy to stay active, plan the week, and keep class history in one place.",
                  style: TextStyle(
                    fontSize: 16,
                    color: bodyTextColor,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
