import 'package:flutter/material.dart';

class Task2 extends StatelessWidget {
  const Task2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Image.asset("assets/images/books.jpg"),
                  Text("Asset Image")
                ],
              ),
              Column(
                children: [
                  Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFyPzNOfORFeFuPMorP8oVaDrgW1uz0ALtUQ&s"),
                  Text("Network Image")
                ],
              ),
              
            ],
          )
        ],
      ),
    );
  }
}