import 'package:flutter/material.dart';
import 'package:quiz_app/features/courses/presentation/pages/courses_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      debugShowCheckedModeBanner: false,
      home: CoursesPage(),
    );
  }
}