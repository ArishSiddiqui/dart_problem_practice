void main() {
  // String x = "Some random data";
  // late String name;
  // name = "ABC";
  // print("Name: $name");
  // String r = x.padRight(9, "*");
  // print(r);
  // String l = x.padLeft(9, "*");
  // print(l);
  // print(x.substring(x.length));
  final List<int> n1 = [1, 2, 4];
  // const List<int> n2 = [1, 2, 4];

  n1.add(5);
  // n2.add(5);

  // print("N1: $n1");
  // print("N2: $n2");
  // final Cat cat = Cat();
  // final Dog dog = Dog();
  // cat.walk();
  // dog.walk();
  print(Status.error);
  print(Status.error.index);
}

mixin Animal {
  walk() {
    print("Animal is walking");
  }
}

mixin Animal2 {
  walk();
}

class Dog with Animal2 {
  @override
  walk() {
    print("Dog is walking");
  }
}

class Cat with Animal {
  @override
  walk() {
    // print("Dog is walking");
    super.walk();
  }
}

class Laptop {
  String? brand;
  String? model;

  Laptop() {}
}

enum Status { initial, loading, error, success }
