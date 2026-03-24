import 'package:flutter/material.dart';
import 'package:flutter_application_2/task1.dart';
import 'package:flutter_application_2/task2.dart';
import 'package:flutter_application_2/task3.dart';
import 'package:flutter_application_2/task4.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Task4()
    );
  }
}