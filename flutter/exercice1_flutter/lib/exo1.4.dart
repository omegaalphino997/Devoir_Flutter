/*utiliser décoration TextField dans une application flutter

Étape 1 : décoration simple (hintText)
Principe

Afficher un texte indicatif dans le champ.
 Exemple
TextField(  decoration: InputDecoration(    hintText: "Entrez votre nom",  ),)

Explication

hintText → texte gris affiché quand le champ est vide
 aide l’utilisateur à comprendre quoi écrire


Étape 2 : ajouter un label
Principe
Ajouter un titre qui reste visible.
 Exemple
TextField(  decoration: InputDecoration(    labelText: "Nom complet",  ),)
Explication

labelText → texte qui reste au-dessus du champ
 améliore la lisibilité


 Étape 3 : ajouter une bordure
 Principe
Encadrer le champ pour le rendre visible.
 Exemple
TextField(  decoration: InputDecoration(    labelText: "Email",    border: OutlineInputBorder(),  ),)
 Explication

OutlineInputBorder() → crée une bordure autour du champ
 rendu plus professionnel


 Étape 4 : ajouter une icône
 Principe
Ajouter un symbole dans le champ.
 Exemple
TextField(  decoration: InputDecoration(    hintText: "Mot de passe",    prefixIcon: Icon(Icons.lock),    border: OutlineInputBorder(),  ),)
Explication


prefixIcon → icône à gauche du champ
 améliore l’expérience utilisateur



 Décoration complète :*/
 import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Décoration TextField")),

        body: Padding(
          padding: const EdgeInsets.all(20),

          child: TextField(
            decoration: InputDecoration(
              labelText: "Email",
              hintText: "exemple@gmail.com",
              prefixIcon: Icon(Icons.email),

              border: OutlineInputBorder(),
            ),
          ),
        ),
      ),
    );
  }
}
