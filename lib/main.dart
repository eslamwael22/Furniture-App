import 'package:flutter/material.dart';
import 'package:furneture_app/screens/home_page.dart';
import 'package:furneture_app/screens/on_boarding.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Furniture App',
      home: On_Boarding(), // Changed from On_Boarding() to MainHomePage()
    );
  }
}
