import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:gymbro_classrun/data/gym_class.dart';
import 'package:gymbro_classrun/views/widgets/class_card.dart';
import 'package:http/http.dart' as http;

var store = GetStorage();

class AvailableClasses extends StatefulWidget {
  const AvailableClasses({super.key});

  @override
  State<AvailableClasses> createState() => _AvailableClassesState();
}

class _AvailableClassesState extends State<AvailableClasses> {
  List<GymClass> classes = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchClasses();
  }

  Future<void> fetchClasses() async {
    try {
      var response = await http.get(
        Uri.parse("http://localhost/gymbro/classes_list.php"),
      );
      var data = jsonDecode(response.body);
      if (data['success'] == 1) {
        setState(() {
          classes = (data['data'] as List).map((c) => GymClass.fromJson(c)).toList();
          loading = false;
        });
      }
    } catch (e) {
      print("Error: $e");
      setState(() => loading = false);
    }
  }

  Future<void> bookClass(int classId) async {
    var userId = store.read('userid');
    try {
      var response = await http.post(
        Uri.parse("http://localhost/gymbro/booking.php"),
        body: {
          "user_id": userId.toString(),
          "gym_class_id": classId.toString(),
        },
      );
      var data = jsonDecode(response.body);
      if (data['success'] == 1) {
        Get.snackbar("Success", "Class booked!");
        fetchClasses();
      } else {
        Get.snackbar("Error", data['error'] ?? "Failed to book");
      }
    } catch (e) {
      Get.snackbar("Error", "Booking failed");
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (classes.isEmpty) {
      return const Center(child: Text("No classes available"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: classes.length,
      itemBuilder: (context, index) {
        final gymClass = classes[index];
        return ClassCard(
          gymClass: gymClass,
          trailing: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MaterialButton(
                onPressed: () => bookClass(gymClass.id ?? 0),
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
