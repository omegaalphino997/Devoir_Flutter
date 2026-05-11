String transformerChaine(String texte) {
  List<String> chiffres = [];

  // Extraire les chiffres
  for (int i = 0; i < texte.length; i++) {
    if (RegExp(r'\d').hasMatch(texte[i])) {
      chiffres.add(texte[i]);
    }
  }

  // Inverser les chiffres
  chiffres = chiffres.reversed.toList();
  int indexChiffre = 0;

  String resultat = "";

  for (int i = 0; i < texte.length; i++) {
    String c = texte[i];

    if (RegExp(r'[A-Z]').hasMatch(c)) {
      resultat += c.toLowerCase();
    } else if (RegExp(r'[a-z]').hasMatch(c)) {
      resultat += c.toUpperCase();
    } else if (RegExp(r'\d').hasMatch(c)) {
      resultat += chiffres[indexChiffre++];
    } else {
      resultat += c;
    }
  }

  return resultat;
}
void main() {
  print(transformerChaine("AhC123!"));

}