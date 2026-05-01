import 'dart:io';

void main() {
  print("Entrez une phrase : ");
  String phrase = stdin.readLineSync()!.toLowerCase();

  int count = 0;
  String voyelles = "aeiouy";

  for (int i = 0; i < phrase.length; i++) {
    if (voyelles.contains(phrase[i])) {
      count++;
    }
  }

  print("Nombre de voyelles : $count");
}
