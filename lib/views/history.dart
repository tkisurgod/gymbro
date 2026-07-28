import 'package:flutter/material.dart';
import 'package:gymbro_classrun/data/gym_class.dart';
import 'package:gymbro_classrun/views/widgets/class_card.dart';

class BookingHistory extends StatelessWidget {
  const BookingHistory({super.key});

  @override
  Widget build(BuildContext context) {
    if (classHistory.isEmpty) {
      return Center(
        child: Text(
          "No completed classes yet.",
          style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: classHistory.length,
      itemBuilder: (context, index) {
        final gymClass = classHistory[index];
        return ClassCard(
          gymClass: gymClass,
          trailing: const Icon(Icons.check_circle, color: Colors.green),
        );
      },
    );
  }
}
