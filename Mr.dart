
class Animal {
  void parler(){
    print("L'animal fait un bruit");
  }
}
class Chien extends Animal {
  @override 
  void parler (){
    print("Le chien aboie");
  }
}

class Chat extends Animal {
  @override 
  void parler(){
    print ("Le chat miaule");
  }
}
void main(){
  Animal a = Animal();
  Animal c = Chien();

  a.parler();
  c.parler();
}