/*import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RichText Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("RichText Exemple"),
        centerTitle: true, // 👈 centrer le titre
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
              ),
              children: [
                TextSpan(text: "Bonjour "),
                TextSpan(
                  text: "Oméga",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                TextSpan(text: ", bienvenue sur "),
                TextSpan(
                  text: "Flutter",
                  style: TextStyle(
                    color: Colors.green,
                    fontStyle: FontStyle.italic,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}*/
/*
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RichText Lien',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late TapGestureRecognizer _tapRecognizer;

  @override
  void initState() {
    super.initState();

    _tapRecognizer = TapGestureRecognizer()
      ..onTap = () {
        // 👇 Action quand on clique
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Lien cliqué !"),
          ),
        );
      };
  }

  @override
  void dispose() {
    _tapRecognizer.dispose(); // 🔥 IMPORTANT (évite fuite mémoire)
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lien avec RichText"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: "Consulte notre ",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black,
              ),
              children: [
                TextSpan(
                  SelectableText(
                  text: "documentation",
                  style: const TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                  ),
                  recognizer: _tapRecognizer,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}*/

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Exemple(),
    );
  }
}

class Exemple extends StatefulWidget {
  const Exemple({super.key});

  @override
  State<Exemple> createState() => _ExempleState();
}

class _ExempleState extends State<Exemple> {
  late TapGestureRecognizer _tapRecognizer;

  @override
  void initState() {
    super.initState();

    _tapRecognizer = TapGestureRecognizer()
      ..onTap = () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Documentation cliquée"),
          ),
        );
      };
  }

  @override
  void dispose() {
    _tapRecognizer.dispose(); // 🔥 important
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( // 👈 manquait !
      appBar: AppBar(
        title: const Text("SelectableText.rich"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SelectableText.rich(
            TextSpan(
              text: "Consulte notre ",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black,
              ),
              children: [
                TextSpan(
                  text: "documentation",
                  style: const TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: _tapRecognizer,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}