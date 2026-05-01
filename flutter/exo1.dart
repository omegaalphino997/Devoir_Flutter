/*Dans le développement d’interfaces avec Flutter, le positionnement des widgets est une compétence essentielle.

Pour centrer un champ de texte (TextField) dans un conteneur (Container), Flutter propose plusieurs widgets de mise en page.

Dans cet exercice, nous allons présenter deux méthodes différentes :

Utilisation du widget Center
Utilisation du widget Column

Méthode 1 : Utiliser le widget Center
Principe:

Le widget Center permet de positionner automatiquement son widget enfant au centre de l’espace disponible.

Il agit à la fois sur :

l’axe horizontal
l’axe vertical

Cela signifie qu’aucun calcul manuel n’est nécessaire.

Pourquoi utiliser cette méthode ?

Cette méthode est adaptée lorsque :

un seul widget doit être centré
on recherche une solution simple
on veut un code lisible et rapide à maintenir

Elle est souvent privilégiée pour des interfaces simples.
Explication
Container = zone
Center = place le TextField au milieu exact
Pas besoin de calculer quoi que ce soit*/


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
        appBar: AppBar(title: const Text("Méthode Center")),
//centre automatiquement son enfant.
//Ici, il place le TextField exactement au milieu du conteneur.
        body: Center(
          child: Container(
            //fixe ses dimensions
            width: 300,
            height: 200,
            color: Colors.grey[300],

            child: Center(
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Entrez votre texte",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
/*

Méthode 2 : Utiliser Column
Principe

Le widget Column organise les widgets verticalement.

Grâce à :

mainAxisAlignment: MainAxisAlignment.center

on centre les éléments sur l’axe principal.

Et avec :

crossAxisAlignment: CrossAxisAlignment.center

on centre horizontalement.*/


/* 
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
        appBar: AppBar(title: const Text("Méthode Column")),

        body: Center(
          child: Container(
            width: 300,
            height: 200,
            color: Colors.grey[300],

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: "Entrez votre texte",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
*/