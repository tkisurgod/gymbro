import 'package:flutter/material.dart';
import 'package:get/get.dart';
// ignore: unused_import
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:gymbro_classrun/configs/routes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      getPages: routes,
    );
  }
}
