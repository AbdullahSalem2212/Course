void main() {
  List<int> numbers = [1, 2, 3, 4, 5];
  List<int> doubled = processNumbers(numbers, doubleNumber);
  List<int> squared = processNumbers(numbers, squareNumber);

  print("Double Numbers $doubled");
  print("Squared Numbers $squared");
}

int doubleNumber(int number) => number * 2;

int squareNumber(int number) {
  return number * number;
}

List<int> processNumbers(List<int> numbers, int Function(int) operation) {
  if (numbers.isEmpty) {
    return [0];
  }
  List<int> results = [];
  for (int number in numbers) {
    results.add(operation(number));
  }
  return results;
}
