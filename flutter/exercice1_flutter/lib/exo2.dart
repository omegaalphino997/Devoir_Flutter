import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🎨 Couleur de fond
      backgroundColor: Color(0xFFE91E63),

      // 🔵 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("My Application"),
        actions: [
          Icon(Icons.more_vert),
        ],
      ),

      // 🧱 BODY
      body: /*Center(
        child: Text(
          "Bienvenue",
          
          style: TextStyle(
            fontSize: 30,
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),*/

          /*
          RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 16, color: colors.black),
              children:[
                TextSpan(text: 'Prix:'),
                TextSpan(  
                Text :'99 £',
                style : TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors
                ),
                ),
                TextSpan(text: 'promo'),
              ],
            ),
          ),

          */
          /* Selectable text et rich
          'Copiez ce texte: flutter'
          */
          Row (
            children: [
              Expanded (
                flex :2,
                child: Container ( Colors.blue, height:50,
                 child : Center (child: Text ('2/3',style: TextStyle(Color:
                 Colors.white))),
                ),
                Expanded(
                  flex: 1,
                  child: Container(Color:Colors.orange)
                )
              )
            ]
            
        ),
      ),

      // 🔘 BOUTON EN BAS
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor:Colors.grey[900],
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
              child: const Text(
                "VALIDER",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Icon(
              Icons.email,
              size: 30,
              color: Colors.white,
            ),
          ],
        ),
      ),
    ); 
  } 
} 