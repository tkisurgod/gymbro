import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:gymbro_classrun/main.dart';
import 'package:gymbro_classrun/views/available.dart';
import 'package:gymbro_classrun/views/booked.dart';
import 'package:gymbro_classrun/views/dashboard.dart';
import 'package:gymbro_classrun/views/history.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _position = 0;

  final List<String> _titles = const [
    "Dashboard",
    "Available Classes",
    "My Bookings",
    "History",
  ];

  @override
  Widget build(BuildContext context) {
    final darkMode = appTheme.value == true;
    final screens = [
      Dashboard(key: ValueKey('dashboard-${darkMode ? 'dark' : 'light'}'), darkMode: darkMode),
      AvailableClasses(key: ValueKey('available-${darkMode ? 'dark' : 'light'}'), darkMode: darkMode),
      MyBookings(key: ValueKey('bookings-${darkMode ? 'dark' : 'light'}'), darkMode: darkMode),
      BookingHistory(key: ValueKey('history-${darkMode ? 'dark' : 'light'}'), darkMode: darkMode),
    ];

    return Scaffold(
      backgroundColor: darkMode ? const Color(0xFF1E1E1E) : Colors.grey[100],
      appBar: AppBar(
        title: Text(_titles[_position]),
        backgroundColor: primaryColor,
        foregroundColor: darkMode ? Colors.white : secondaryColor,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Get.toNamed("/settings"),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Get.offAllNamed("/"),
          ),
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: darkMode ? const Color(0xFF1E1E1E) : Colors.grey[100]!,
        color: primaryColor,
        buttonBackgroundColor: primaryColor,
        height: 60,
        animationDuration: const Duration(milliseconds: 300),
        index: _position,
        items: const <Widget>[
          Icon(Icons.dashboard, size: 28, color: secondaryColor),
          Icon(Icons.fitness_center, size: 28, color: secondaryColor),
          Icon(Icons.event_available, size: 28, color: secondaryColor),
          Icon(Icons.history, size: 28, color: secondaryColor),
        ],
        onTap: (index) {
          setState(() {
            _position = index;
          });
        },
      ),
      body: screens[_position],
    );
  }
}
