import 'package:flutter/material.dart';
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:gymbro_classrun/data/gym_class.dart';
import 'package:gymbro_classrun/views/widgets/class_card.dart';

class AvailableClasses extends StatelessWidget {
  const AvailableClasses({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: availableClasses.length,
      itemBuilder: (context, index) {
        final gymClass = availableClasses[index];
        return ClassCard(
          gymClass: gymClass,
          trailing: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MaterialButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Booked ${gymClass.name}!")),
                  );
                },
                color: primaryColor,
                textColor: secondaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("Book"),
              ),
              const SizedBox(height: 4),
              Text(
                "${gymClass.spotsLeft} spots left",
                style: TextStyle(fontSize: 11, color: Colors.grey[600]),
              ),
            ],
          ),
        );
      },
    );
  }
}
