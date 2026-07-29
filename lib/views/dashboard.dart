import 'package:flutter/material.dart';
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:gymbro_classrun/data/gym_class.dart';
import 'package:gymbro_classrun/views/login.dart';
import 'package:gymbro_classrun/views/widgets/class_card.dart';

// Overview tab: greeting, weekly stats and the next booked class.
class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final nextClass = bookedClasses.isNotEmpty ? bookedClasses.first : null;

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
          children: const [
            Expanded(
              child: _StatCard(
                icon: Icons.event_available,
                value: "3",
                label: "Classes\nattended",
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.local_fire_department,
                value: "1,120",
                label: "Calories\nburned",
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.bolt,
                value: "5",
                label: "Day\nstreak",
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          "Your next class",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: secondaryColor,
          ),
        ),
        const SizedBox(height: 4),
        if (nextClass != null)
          ClassCard(
            gymClass: nextClass,
            trailing: const Icon(Icons.chevron_right, color: primaryColor),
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
