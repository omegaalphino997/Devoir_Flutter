import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FamilyPage(),
    );
  }
}

class FamilyPage extends StatelessWidget {
  // 📋 Liste famille
  final List<Map<String, String>> famille = [
    {
      "nom": "Rakoto Jean",
      "situation": "Marié",
      "adresse": "Antananarivo",
      "contact": "034 12 345 67",
      "lien": "Père",
      "photo":
          "assets/images/im_a.jpeg",
    },
    {
      "nom": "Rasoa Marie",
      "situation": "Mariée",
      "adresse": "Antananarivo",
      "contact": "033 98 765 43",
      "lien": "Mère",
      "photo":
          "assets/images/im_a.jpeg",
    },
    {
      "nom": "Omega",
      "situation": "Célibataire",
      "adresse": "Antananarivo",
      "contact": "032 55 444 11",
      "lien": "Moi",
      "photo":
          "assets/images/im_a.jpeg",
    },
    {
      "nom": "Tiana",
      "situation": "Célibataire",
      "adresse": "Mahajanga",
      "contact": "034 77 888 22",
      "lien": "Frère",
      "photo":
          "assets/images/im_a.jpeg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),

      appBar: AppBar(
        title: Text("Arbre Familial"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),

      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: famille.length,

        itemBuilder: (context, index) {
          final membre = famille[index];

          return Card(
            elevation: 5,
            margin: EdgeInsets.symmetric(vertical: 10),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),

            child: Padding(
              padding: EdgeInsets.all(15),

              child: Row(
                children: [
                  // 🖼️ PHOTO
                  CircleAvatar(
                    radius: 40,
                    backgroundImage:
                        AssetImage("assets/images/im_a.jpeg"),
                  ),

                  SizedBox(width: 15),

                  // 📋 INFOS
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [
                        Text(
                          membre["nom"]!,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "👪 Situation : ${membre["situation"]}",
                        ),

                        Text(
                          "📍 Adresse : ${membre["adresse"]}",
                        ),

                        Text(
                          "📞 Contact : ${membre["contact"]}",
                        ),

                        Text(
                          "❤️ Lien : ${membre["lien"]}",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}