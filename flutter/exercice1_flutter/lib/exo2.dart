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
      body: Center(
        child: Text(
          "Bienvenue",
          style: TextStyle(
            fontSize: 30,
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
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