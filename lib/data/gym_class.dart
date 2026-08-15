import 'package:flutter/material.dart';

/// A single gym class that a member can browse, book, and attend.
class GymClass {
  final int? id;
  final int? bookingId;
  final String name;
  final String trainer;
  final String time;
  final int durationMins;
  final int spotsLeft;
  final int calories;
  final IconData icon;

  const GymClass({
    this.id,
    this.bookingId,
    required this.name,
    required this.trainer,
    required this.time,
    required this.durationMins,
    required this.spotsLeft,
    required this.calories,
    required this.icon,
  });

  factory GymClass.fromJson(Map<String, dynamic> json, {int? bookingId}) {
    String iconName = json['icon'] ?? 'fitness_center';
    IconData iconData = _getIcon(iconName);
    
    return GymClass(
      id: int.tryParse(json['id'].toString()),
      bookingId: bookingId,
      name: json['class_name'] ?? json['name'] ?? '',
      trainer: json['trainer_name'] ?? '',
      time: json['time'] ?? '',
      durationMins: int.tryParse(json['duration_mins'].toString()) ?? 0,
      spotsLeft: int.tryParse(json['current_spots'].toString()) ?? 0,
      calories: int.tryParse(json['calories'].toString()) ?? 0,
      icon: iconData,
    );
  }

  static IconData _getIcon(String name) {
    final icons = {
      'local_fire_department': Icons.local_fire_department,
      'directions_bike': Icons.directions_bike,
      'self_improvement': Icons.self_improvement,
      'sports_mma': Icons.sports_mma,
      'fitness_center': Icons.fitness_center,
    };
    return icons[name] ?? Icons.fitness_center;
  }
}

/// Classes on the timetable that a member can still book.
const List<GymClass> availableClasses = [
  GymClass(
    name: "Sunrise HIIT",
    trainer: "Coach Maya",
    time: "6:00 AM",
    durationMins: 45,
    spotsLeft: 4,
    calories: 520,
    icon: Icons.local_fire_department,
  ),
  GymClass(
    name: "Power Spin",
    trainer: "Coach Leo",
    time: "8:30 AM",
    durationMins: 50,
    spotsLeft: 8,
    calories: 610,
    icon: Icons.directions_bike,
  ),
  GymClass(
    name: "Vinyasa Yoga",
    trainer: "Coach Amara",
    time: "12:00 PM",
    durationMins: 60,
    spotsLeft: 12,
    calories: 280,
    icon: Icons.self_improvement,
  ),
  GymClass(
    name: "Boxing Bootcamp",
    trainer: "Coach Deon",
    time: "5:30 PM",
    durationMins: 55,
    spotsLeft: 2,
    calories: 700,
    icon: Icons.sports_mma,
  ),
  GymClass(
    name: "Core & Pilates",
    trainer: "Coach Nina",
    time: "7:00 PM",
    durationMins: 40,
    spotsLeft: 9,
    calories: 320,
    icon: Icons.fitness_center,
  ),
];

/// Classes the member has already booked for the week.
const List<GymClass> bookedClasses = [
  GymClass(
    name: "Power Spin",
    trainer: "Coach Leo",
    time: "Tomorrow · 8:30 AM",
    durationMins: 50,
    spotsLeft: 8,
    calories: 610,
    icon: Icons.directions_bike,
  ),
  GymClass(
    name: "Boxing Bootcamp",
    trainer: "Coach Deon",
    time: "Fri · 5:30 PM",
    durationMins: 55,
    spotsLeft: 2,
    calories: 700,
    icon: Icons.sports_mma,
  ),
];

/// Classes the member has already attended.
const List<GymClass> classHistory = [
  GymClass(
    name: "Sunrise HIIT",
    trainer: "Coach Maya",
    time: "Mon · 6:00 AM",
    durationMins: 45,
    spotsLeft: 0,
    calories: 520,
    icon: Icons.local_fire_department,
  ),
  GymClass(
    name: "Vinyasa Yoga",
    trainer: "Coach Amara",
    time: "Tue · 12:00 PM",
    durationMins: 60,
    spotsLeft: 0,
    calories: 280,
    icon: Icons.self_improvement,
  ),
  GymClass(
    name: "Core & Pilates",
    trainer: "Coach Nina",
    time: "Wed · 7:00 PM",
    durationMins: 40,
    spotsLeft: 0,
    calories: 320,
    icon: Icons.fitness_center,
  ),
];
