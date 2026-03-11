import 'package:bubt_clone/screens/calendar.dart';
import 'package:bubt_clone/screens/demo.dart';
import 'package:bubt_clone/screens/home.dart';
import 'package:bubt_clone/screens/iotProject.dart';
import 'package:bubt_clone/screens/profile.dart';
import 'package:bubt_clone/screens/profileTest.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Calendar(),
    );
  }
}
