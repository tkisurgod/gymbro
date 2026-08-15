import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:gymbro_classrun/configs/routes.dart';

final appStorage = GetStorage();
final appTheme = ValueNotifier<bool>(appStorage.read('dark_mode') == true);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: appTheme,
      builder: (context, darkMode, _) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: "/",
          getPages: routes,
          themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData(
            primaryColor: primaryColor,
            scaffoldBackgroundColor: Colors.grey[100],
            appBarTheme: const AppBarTheme(
              backgroundColor: primaryColor,
              foregroundColor: secondaryColor,
            ),
            textTheme: ThemeData.light().textTheme,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: primaryColor,
            scaffoldBackgroundColor: const Color(0xFF1E1E1E),
            appBarTheme: const AppBarTheme(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
            ),
            textTheme: ThemeData.dark().textTheme,
          ),
        );
      },
    );
  }
}
