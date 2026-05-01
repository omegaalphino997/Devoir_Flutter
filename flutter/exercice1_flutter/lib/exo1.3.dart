/*on peut récupérer les valeurs saisies dans des champs de texte grâce à des TextEditingController, puis les convertir en nombres avec parse.
Étape 1 : créer les contrôleurs

 Chaque champ a son contrôleur :

  final TextEditingController nb1Controller = TextEditingController();
  final TextEditingController nb2Controller = TextEditingController();

Étape 2 : créer les TextField
  TextField(
    controller: nb1Controller,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(
      hintText: "Nombre 1",
    ),
  ),

  TextField(
    controller: nb2Controller,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(
      hintText: "Nombre 2",
    ),
  ),

Étape 3 : convertir avec parse

  On transforme le texte en nombre :

  int n1 = int.parse(nb1Controller.text);
  int n2 = int.parse(nb2Controller.text);
parse = conversion String → int/double

Étape 4 : faire l’addition
int resultat = n1 + n2;

Étape 5 : afficher le résultat

On utilise setState :

setState(() {
  resultat = n1 + n2;
}); */

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController nb1Controller = TextEditingController();
  final TextEditingController nb2Controller = TextEditingController();

  int resultat = 0;

  void calculer() {
    setState(() {
      int n1 = int.parse(nb1Controller.text);
      int n2 = int.parse(nb2Controller.text);
      resultat = n1 + n2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Addition de nombres")),

        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              TextField(
                controller: nb1Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: "Nombre 1",
                ),
              ),

              TextField(
                controller: nb2Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: "Nombre 2",
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calculer,
                child: const Text("Additionner"),
              ),

              const SizedBox(height: 20),

              Text(
                "Résultat : $resultat",
                style: const TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
