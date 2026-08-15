import 'package:get/get.dart';
import 'package:gymbro_classrun/views/home.dart';
import 'package:gymbro_classrun/views/login.dart';
import 'package:gymbro_classrun/views/registration.dart';
import 'package:gymbro_classrun/views/settings.dart';

var routes = [
  GetPage(name: "/", page: () => LoginScreen()),
  GetPage(name: "/register", page: () => RegisterScreen()),
  GetPage(name: "/home", page: () => HomeScreen()),
  GetPage(name: "/settings", page: () => SettingsScreen()),
];
