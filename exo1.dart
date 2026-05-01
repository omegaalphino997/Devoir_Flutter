int nombreLePlusFrequent(List<int> liste) {
  Map<int, int> compteur = {};

  for (int num in liste) {
    compteur[num] = (compteur[num] ?? 0) + 1;
  }

  int maxCount = 0;
  int resultat = liste[0];

  compteur.forEach((num, count) {
    if (count > maxCount) {
      maxCount = count;
      resultat = num;
    }
  });

  return resultat;
}
void main() {
  print(nombreLePlusFrequent([1, 2, 2, 3, 3, 3])); // 3

  //print(transformerChaine("AbC123!"));
  // aBc321!

  //print(plusGrandeDifference([1, 5, 2, 10]));
  // 8
}