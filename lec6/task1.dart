void main() {
  //task1
  printWelcome("Ahmwd", 20);
  print(isAdult(18));
  print(isAdult(2));
  print(isAdult(20));
}

void printWelcome(String name, int age) {
  print("Welcome $name ! You are $age years");
}

bool isAdult(int age) {
  return age >= 18;
}
