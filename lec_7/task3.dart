import 'Animal.dart';

void main() {
  Dog dog = Dog("Rex", 3);
  Cat cat = Cat("Whiskers", 2);
  Bird bird = Bird("Tweety", 1);

  for (final animal in [dog, cat, bird]) {
    print("${animal.name}(${animal.age} years):");
    animal.eat();
    animal.makeSound();
  }
}
