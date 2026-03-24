import 'package:flutter/material.dart';

class Lab3 extends StatelessWidget {
  const Lab3({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 90,
          backgroundColor: Colors.blue,
          leading: CircleAvatar(
            backgroundImage: AssetImage("assets/images/books.jpg"),
          )
        ),
        body: SingleChildScrollView(
          child:Column(
          children: [
            Text("TASK 1", 
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
              Card(
                color: Colors.blue,
                shadowColor: Colors.lightBlue, 
                elevation: 8.0, 
                child: Container(
                  padding: EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.share, color: Colors.amber,),
                      Icon(Icons.home),
                      Icon(Icons.lock, color: Colors.brown,)
                    ],
                  ),
                  )
              ),
              Card(
                color: Colors.pinkAccent,
                shadowColor: Colors.red, 
                elevation: 8.0, 
                child: Container(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.share, color: Colors.amber,),
                      Icon(Icons.home, color: Colors.blue,),
                      Icon(Icons.lock)
                    ],
                  ),
                )
              ),
              Card(
                color: Colors.green,
                shadowColor: Colors.lightGreenAccent, 
                elevation: 8.0, 
                child: Container(
                  padding: EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.share, color: Colors.deepOrange,),
                      Icon(Icons.home,color:Colors.blue),
                      Icon(Icons.lock)
                    ],
                  ),
                )
              ),
              ],
            ),
            Divider(thickness: 2, color: Colors.red,),
            Text("TASK 2", 
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold
            ),),
            Container(
              height: 100,
              width: 100,
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.symmetric(vertical: 50.0, horizontal: 10.0),
              decoration: BoxDecoration(
                color: Colors.amber,
                border: Border.all()
              ),
            ),
            Divider(thickness: 2, color: Colors.red,),
            Text("TASK 3", 
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold
            ),),
            CircleAvatar(
              backgroundImage: NetworkImage("https://collegeinfogeek.com/essential-books-for-students/"),
              child: Text("User", 
              style: TextStyle(
                fontSize: 5, 
                fontWeight: FontWeight.bold),
                ),
            ),
            Divider(thickness: 2, color: Colors.red,),
            Text("TASK 4", 
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold
            ),),
            Card(
                color: Colors.green,
                shadowColor: Colors.lightGreenAccent, 
                elevation: 8.0, 
                child: Container(
                  padding: EdgeInsets.all(15),    
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.notifications),
                        title: Text("Afia Maham"),
                        subtitle: Text("Register No: 23-NTU-CS-1126")
                      ),
                      ListTile(
                        leading: Icon(Icons.notifications),
                        title: Text("Afia Maham"),
                        subtitle: Text("Register No: 23-NTU-CS-1126")
                      ),
                      ListTile(
                        leading: Icon(Icons.notifications),
                        title: Text("Afia Maham"),
                        subtitle: Text("Register No: 23-NTU-CS-1126")
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(
                height: 10,
              ),

              Card(
                color: Colors.amber,
                shadowColor: Colors.deepOrange, 
                elevation: 8.0, 
                child: Container(
                  padding: EdgeInsets.all(15),    
                  child: Column(
                    children: [
                      ListTile(
                        trailing: Icon(Icons.notifications),
                        title: Text("Afia Maham"),
                        subtitle: Text("Register No: 23-NTU-CS-1126")
                      ),
                      ListTile(
                        trailing: Icon(Icons.notifications),
                        title: Text("Afia Maham"),
                        subtitle: Text("Register No: 23-NTU-CS-1126")
                      ),
                      ListTile(
                        trailing: Icon(Icons.notifications),
                        title: Text("Afia Maham"),
                        subtitle: Text("Register No: 23-NTU-CS-1126")
                      ),
                    ],
                  ),
                ),
              ),

          ],
        ) ,
          )
    ));
  }
}