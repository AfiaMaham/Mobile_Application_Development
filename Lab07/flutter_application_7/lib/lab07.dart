import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Lab07 extends StatefulWidget {
  const Lab07({super.key});

  @override
  State<Lab07> createState() => _Lab07State();
}

class _Lab07State extends State<Lab07> {
  double val = 0;
  double cuperVal = 0;
  double containerRad = 0;
  Color containerColor = Colors.amber;
  double RGBred = 0;
  double RGBgreen = 0;
  double RGBblue = 0;

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: (){
              setState(() {
                containerColor = Colors.red;
              });
              
            },
            onDoubleTap: (){
              setState(() {
                containerRad =100;
              });
              
            },
            onLongPress: (){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Resetting..."),
                  duration: Duration(seconds: 2),
                ),
              );
              setState(() {
                containerColor = Colors.amber;
                containerRad = 0;
              });
              
            },
            child: Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                color: containerColor,
                borderRadius: BorderRadius.all(Radius.circular(containerRad))
              ),
            ),
          ),
          Row(
            children: [
              Text("$val"),
              Slider(
              value: val, 
              onChanged: (num){
                setState(() {
                  val = num;
                });
              },
              min: 0,
              max: 100,
              divisions: 10,)
            ],
          ),

          Row(
            children: [
              Text("$cuperVal"),
              CupertinoSlider(
                value: cuperVal,
                min: 0,
                max: 100,
                divisions: 100, 
                onChanged: (num){
                  setState(() {
                    cuperVal = num;
                  });

              })
            ],
          ),

          Row(
            children: [
              Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                color: Color.fromRGBO(RGBred.toInt(),RGBgreen.toInt() ,RGBblue.toInt() , 1.0),
              ),
            ),

            Column(
              children: [
                Slider(
                  value: RGBred, 
                  onChanged: (num){
                    setState(() {
                      RGBred = num;
                    });
                  },
                  min: 0,
                  max: 255,
                  ),

                Slider(
                  value: RGBgreen, 
                  onChanged: (num){
                    setState(() {
                      RGBgreen = num;
                    });
                  },
                  min: 0,
                  max: 255,
                  ),

                Slider(
                  value: RGBblue, 
                  onChanged: (num){
                    setState(() {
                      RGBblue = num;
                    });
                  },
                  min: 0,
                  max: 255,
                  )
              ],
            )
            ],
          ),
          
        ],
      )
    );
  }
}