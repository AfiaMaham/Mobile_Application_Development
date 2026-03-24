import 'package:flutter/material.dart';

class Task1 extends StatelessWidget {
  const Task1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text("Lab Plan 1"),
        centerTitle: true,
      ),
      body: Center(
        child: Text("Afia Maham"),
      ),
    );
  }
}