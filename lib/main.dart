// import 'package:assignment/task_1.dart';
import 'package:assignment/task_5.dart';
import 'package:assignment/task_6.dart';
import 'package:assignment/task_7.dart';
import 'package:assignment/task_9.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hello Flutter App',
      home:CalculatorPage(),
    );
  }
}