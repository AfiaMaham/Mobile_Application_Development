import 'package:flutter/material.dart';

class Lab4 extends StatefulWidget {
  const Lab4({super.key});

  @override
  State<Lab4> createState() => _Lab4State();
}

class _Lab4State extends State<Lab4> {
  bool isFollowed = false;
  String follow = "Follow";
  int score = 0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Container(
              height: 120,
              width: double.infinity,
              margin: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.amber
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage("assets/images/images.jpg"),
                  ),
                  Text("Afia Maham",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12
                  ),
                  ),
                  Text("23-NTU-CS-1126")
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: EdgeInsets.all(100),
                    decoration: BoxDecoration(
                      color: Colors.blue
                    ),
                  )),
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.all(100),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange
                    ),
                  ))
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown
                  ),
                  onPressed: (){
                    setState(() {
                      isFollowed = !isFollowed;
                      if (isFollowed == false){
                        follow = "Follow";
                      }
                      else{
                        follow = "Followed";
                      }
                    });
                  },
                  child: Text(follow, 
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),)),
                  SizedBox(
                    width: 50,
                  ),
                IconButton(
                  onPressed: (){
                    setState(() {
                      score += 1;
                    });
                  }, 
                  icon: Icon(Icons.thumb_up))
              ],
            ),
            Card(
              elevation: 8,
              color: Colors.blueGrey,
              child: ListTile(
                leading: Icon(Icons.favorite, color: Colors.red,),
                title: Text("Likes",
                style: TextStyle(
                  color: Colors.white
                ),),
                subtitle: Text("$score likes",
                style: TextStyle(
                  color: Colors.white
                ),),
              ),
            ),
          ],
        ),
      )
    );
  }
}