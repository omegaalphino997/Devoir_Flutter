import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home:Scaffold(
         backgroundColor:Colors.grey[900],
        appBar: AppBar(
          title: Text("BIG UP"),
          centerTitle: true,
        ),
/*
        body: Column (
          children:[
            Expanded(
             child: Row(
              children:[
                Expanded(
                  child: Container(color: Colors.red),

                ),
                Expanded (
                  child: Container (color: Colors.green),
                ),
              ],
             ),
            ),
            
           Expanded(
            child: Stack(
              children :[
                Container(color: Colors.blue),
                Positioned(
                  top :30,
                  left:30,
                  child: Text(
                    "Stack text",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
           ),

          ],
        ),*/

        body: Row(
  children: [
    // ⬜ partie blanche (gauche)
    Expanded(
      flex: 1,
      child: Container(
        color: Colors.white,
      ),
    ),

    // 🔴🟢 partie droite
    Expanded(
      flex: 2,
      child: Column(
        children: [
          // 🔴 rouge (haut)
          Expanded(
            child: Container(
              color: Colors.red,
            ),
          ),

          // 🟢 vert (bas)
          Expanded(
            child: Container(
              color: Colors.green,
            ),
          ),
        ],
      ),
    ),
  ],
),
      ),
    );
  }
}