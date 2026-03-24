import 'package:flutter/material.dart';

class Task4 extends StatelessWidget {
  const Task4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            color: Colors.blue,
            height: 100,
            width: double.infinity,
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height:50 ,
                width: 50,
                color: Colors.red,
              ),
              Container(
                height:50 ,
                width: 50,
                color: Colors.green,
              )
            ],
          )
        ],
      ),
    );
  }
}