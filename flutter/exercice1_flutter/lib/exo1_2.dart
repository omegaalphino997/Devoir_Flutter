/*Dans Flutter, la propriété counterText du TextField permet d’afficher un texte sous le champ de saisie, souvent utilisé pour montrer le nombre de caractères.
Il existe plusieurs façons de créer un compteur de caractères. Nous allons voir deux méthodes différentes :
Méthode 1 : Utiliser TextEditingController
Principe:
On utilise un TextEditingController pour :
  surveiller le texte tapé
  calculer la longueur en temps réel
  mettre à jour le compteur automatiquement

*/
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
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Compteur dynamique")),

        body: Padding(
          padding: const EdgeInsets.all(20),
          child: TextField(
            controller: controller,

            onChanged: (value) {
              setState(() {}); // met à jour l’UI
            },

            decoration: InputDecoration(
              hintText: "Tapez un texte",
            //affiche le nombre de caractères
              counterText:
                  "${controller.text.length} caractères",
            ),
          ),
        ),
      ),
    );
  }
}
