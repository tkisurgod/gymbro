import 'package:flutter/material.dart';
import 'package:gymbro_classrun/data/gym_class.dart';
import 'package:gymbro_classrun/views/widgets/class_card.dart';

class MyBookings extends StatelessWidget {
  const MyBookings({super.key});

  @override
  Widget build(BuildContext context) {
    if (bookedClasses.isEmpty) {
      return Center(
        child: Text(
          "You haven't booked any classes yet.",
          style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: bookedClasses.length,
      itemBuilder: (context, index) {
        final gymClass = bookedClasses[index];
        return ClassCard(
          gymClass: gymClass,
          trailing: IconButton(
            tooltip: "Cancel booking",
            icon: const Icon(Icons.cancel_outlined, color: Colors.redAccent),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Cancelled ${gymClass.name}")),
              );
            },
          ),
        );
      },
    );
  }
}
