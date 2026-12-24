class Animal {
  String name;
  int age;
  Animal(this.name, this.age);
  void eat() {
    print("The animal is eating");
  }

  void makeSound() {}
}

class Dog extends Animal {
  Dog(super.name, super.age);
  @override
  void makeSound() {
    print("Woof Woof");
  }
}

class Cat extends Animal {
  Cat(super.name, super.age);
  @override
  void makeSound() {
    print("Meow");
  }
}

class Bird extends Animal {
  Bird(super.name, super.age);
  @override
  void makeSound() {
    print("Tweet Tweet");
  }
}
