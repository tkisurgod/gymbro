import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gymbro_classrun/data/gym_class.dart';
import 'package:gymbro_classrun/views/widgets/class_card.dart';
import 'package:http/http.dart' as http;

var store = GetStorage();

class BookingHistory extends StatefulWidget {
  final bool darkMode;

  const BookingHistory({super.key, this.darkMode = false});

  @override
  State<BookingHistory> createState() => _BookingHistoryState();
}

class _BookingHistoryState extends State<BookingHistory> {
  List<GymClass> classHistory = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchHistory();
  }

  Future<void> fetchHistory() async {
    var userId = store.read('userid');
    try {
      var response = await http.get(
        Uri.parse("http://localhost/gymbro/history.php?user_id=$userId"),
      );
      var data = jsonDecode(response.body);
      if (data['success'] == 1) {
        setState(() {
          classHistory = (data['data'] as List)
              .map((c) => GymClass.fromJson(c))
              .toList();
          loading = false;
        });
      }
    } catch (e) {
      print("Error: $e");
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.darkMode;
    final textColor = isDark ? Colors.white : Colors.black87;
    final mutedTextColor = isDark ? Colors.white70 : Colors.grey[600];

    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (classHistory.isEmpty) {
      return Center(
        child: Text(
          "No completed classes yet.",
          style: TextStyle(color: mutedTextColor),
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
          darkMode: isDark,
          trailing: const Icon(Icons.check_circle, color: Colors.green),
        );
      },
    );
  }
}
