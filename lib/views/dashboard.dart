import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:gymbro_classrun/data/gym_class.dart';
import 'package:gymbro_classrun/views/widgets/class_card.dart';
import 'package:http/http.dart' as http;

var store = GetStorage();

// Overview tab: greeting, weekly stats and the next booked class.
class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List<GymClass> bookedClasses = [];
  int classesAttended = 0;
  int caloriesBurned = 0;
  int streak = 0;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    var userId = store.read('userid');
    try {
      // Fetch stats
      var statsRes = await http.get(
        Uri.parse("http://localhost/gymbro/user_stats.php?user_id=$userId"),
      );
      var statsData = jsonDecode(statsRes.body);
      if (statsData['success'] == 1) {
        setState(() {
          classesAttended = statsData['data']['classes_attended'] ?? 0;
          caloriesBurned = statsData['data']['calories_burned'] ?? 0;
          streak = statsData['data']['streak'] ?? 0;
        });
      }

      // Fetch booked classes
      var classesRes = await http.get(
        Uri.parse("http://localhost/gymbro/booked_classes.php?user_id=$userId"),
      );
      var classesData = jsonDecode(classesRes.body);
      if (classesData['success'] == 1) {
        setState(() {
          bookedClasses = (classesData['data'] as List)
              .map((c) => GymClass.fromJson(c, bookingId: int.tryParse(c['booking_id'].toString())))
              .toList();
          loading = false;
        });
      }
    } catch (e) {
      print("Error: $e");
      setState(() => loading = false);
    }
  }

  Future<void> completeClass(GymClass gymClass) async {
    var userId = store.read('userid');
    try {
      var response = await http.post(
        Uri.parse("http://localhost/gymbro/mark_attendance.php"),
        body: {
          "user_id": userId.toString(),
          "gym_class_id": gymClass.id.toString(),
        },
      );
      var data = jsonDecode(response.body);
      if (data['success'] == 1) {
        Get.snackbar("Success", "Class marked as complete! +${gymClass.calories} calories");
        fetchData();
      } else {
        Get.snackbar("Error", data['error'] ?? "Failed to complete");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to mark complete");
    }
  }

  @override
  Widget build(BuildContext context) {
    final nextClass = bookedClasses.isNotEmpty ? bookedClasses.first : null;

    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          store.read('username') != null
              ? "Welcome back, ${store.read('username')}!"
              : "Welcome back!",
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: secondaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Here's how your week is shaping up.",
          style: TextStyle(color: Colors.grey[600]),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.event_available,
                value: classesAttended.toString(),
                label: "Classes\nattended",
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.local_fire_department,
                value: caloriesBurned.toString(),
                label: "Calories\nburned",
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.bolt,
                value: streak.toString(),
                label: "Day\nstreak",
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          "Your booked classes",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: secondaryColor,
          ),
        ),
        const SizedBox(height: 8),
        if (bookedClasses.isNotEmpty)
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: bookedClasses.length,
            itemBuilder: (context, index) {
              final gymClass = bookedClasses[index];
              return ClassCard(
                gymClass: gymClass,
                trailing: MaterialButton(
                  color: Colors.green,
                  textColor: Colors.white,
                  height: 40,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  onPressed: () => completeClass(gymClass),
                  child: const Text("Complete"),
                ),
              );
            },
          )
        else
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Text("No classes booked yet — go grab a spot!"),
            ),
          ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, color: primaryColor, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: secondaryColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
