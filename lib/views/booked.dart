import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gymbro_classrun/data/gym_class.dart';
import 'package:gymbro_classrun/views/widgets/class_card.dart';
import 'package:http/http.dart' as http;

var store = GetStorage();

class MyBookings extends StatefulWidget {
  final bool darkMode;

  const MyBookings({super.key, this.darkMode = false});

  @override
  State<MyBookings> createState() => _MyBookingsState();
}

class _MyBookingsState extends State<MyBookings> {
  List<GymClass> bookedClasses = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchBookings();
  }

  Future<void> fetchBookings() async {
    var userId = store.read('userid');
    try {
      var response = await http.get(
        Uri.parse("http://localhost/gymbro/booked_classes.php?user_id=$userId"),
      );
      var data = jsonDecode(response.body);
      if (data['success'] == 1) {
        setState(() {
          bookedClasses = (data['data'] as List)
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

  Future<void> cancelBooking(int bookingId) async {
    try {
      var response = await http.post(
        Uri.parse("http://localhost/gymbro/cancel_booking.php"),
        body: {"booking_id": bookingId.toString()},
      );
      var data = jsonDecode(response.body);
      if (data['success'] == 1) {
        Get.snackbar("Success", "Booking cancelled");
        fetchBookings();
      } else {
        Get.snackbar("Error", data['error'] ?? "Failed to cancel");
      }
    } catch (e) {
      Get.snackbar("Error", "Cancellation failed");
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.darkMode == true;
    final textColor = isDark ? Colors.white : Colors.black87;
    final mutedTextColor = isDark ? Colors.white70 : Colors.grey[600];

    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (bookedClasses.isEmpty) {
      return Center(
        child: Text(
          "You haven't booked any classes yet.",
          style: TextStyle(color: mutedTextColor),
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
          darkMode: isDark,
          trailing: IconButton(
            tooltip: "Cancel booking",
            icon: const Icon(Icons.cancel_outlined, color: Colors.redAccent),
            onPressed: () => cancelBooking(gymClass.bookingId ?? 0),
          ),
        );
      },
    );
  }
}
