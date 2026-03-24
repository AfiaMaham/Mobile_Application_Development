import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class Lab5 extends StatefulWidget {
  const Lab5({super.key});

  @override
  State<Lab5> createState() => _Lab5State();
  
}

class _Lab5State extends State<Lab5> {
  late AudioPlayer player;
  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    player.setReleaseMode(ReleaseMode.stop);

  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            width: double.infinity, 
            height: 80, 
            child: TextButton(
              style:TextButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: (){
                player.play(AssetSource('sounds/note1.wav'));
              }, 
              child: Text("Tune 1",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 15
              ),)),
          ),

          SizedBox(
            width: double.infinity, 
            height: 80, 
            child: TextButton(
              style:TextButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              onPressed: (){
                player.play(AssetSource('sounds/note2.wav'));
              }, 
              child: Text("Tune 2",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 15
              ),)),
          ),

          SizedBox(
            width: double.infinity, 
            height: 80, 
            child: TextButton(
              style:TextButton.styleFrom(
                backgroundColor: Colors.amber,
              ),
              onPressed: (){
                player.play(AssetSource('sounds/note3.wav'));
              }, 
              child: Text("Tune 3",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 15
              ),)),
          ),

          SizedBox(
            width: double.infinity, 
            height: 80, 
            child: TextButton(
              style:TextButton.styleFrom(
                backgroundColor: Colors.brown,
              ),
              onPressed: (){
                player.play(AssetSource('sounds/note4.wav'));
              }, 
              child: Text("Tune 4",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 15
              ),)),
          ),

          SizedBox(
            width: double.infinity, 
            height: 80, 
            child: TextButton(
              style:TextButton.styleFrom(
                backgroundColor: Colors.deepOrange,
              ),
              onPressed: (){
                player.play(AssetSource('sounds/note5.wav'));
              }, 
              child: Text("Tune 5",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 15
              ),)),
          ),

          SizedBox(
            width: double.infinity, 
            height: 80, 
            child: TextButton(
              style:TextButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              onPressed: (){
                player.play(AssetSource('sounds/note6.wav'));
              }, 
              child: Text("Tune 6",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 15
              ),)),
          ),

          SizedBox(
            width: double.infinity, 
            height: 80, 
            child: TextButton(
              style:TextButton.styleFrom(
                backgroundColor: Colors.purple,
              ),
              onPressed: (){
                player.play(AssetSource('sounds/note7.wav'));
              }, 
              child: Text("Tune 7",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 15
              ),)),
          ),
          
        ],
      ),
    );
  }
}