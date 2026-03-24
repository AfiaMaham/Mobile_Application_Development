import 'package:flutter/material.dart';

class Task1 extends StatelessWidget {
  const Task1({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
      backgroundColor:  Colors.blueGrey,
      body: Container(
        height: 250,
        width: 250,
        color: Colors.white,
        margin: EdgeInsets.all(25),
        padding: EdgeInsets.symmetric(vertical:15),
      ),
    )
    );
    
  }
}

