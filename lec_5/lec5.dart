void main() {
  //task1

  List<String>? students;
  students = ["abdullah", "Adel", "Mohammed", "Salem", "Ali"];
  students.add("Ahmad");
  students.remove("Adel");
  print("the lenght : ${students.length}");
  print("the first element is: ${students.isNotEmpty ? students[0] : "worng"}");

  //task2
  Set<int>? numbers;

  numbers = {};
  numbers.addAll([10, 20, 30, 10, 40, 20]);
  print(numbers.toList());
  if (numbers.contains(30)) {
    print("the number founded");
  } else {
    print("the number not founded");
  }
  numbers.remove(20);
  print(numbers.toList().isNotEmpty ? numbers.toList() : "wong");

  //task 3
  Map<String, double>? products;
  products = {"laptop": 15000.00, "pc": 20000.00, "keyboard": 200.00};
  print(products);
  print(products.keys);

  //task4
  greetUser(name: "Ahamed");
  greetUser(name: "sara");
  greetUser(name: null);

  //task 5
  print(calculateAge(year: 1961));
  print(calculateAge(year: 2002));
  print(calculateAge(year: null));
}

void greetUser({required String? name}) {
  print("Hello ${name ?? "Geust"}");
}

int calculateAge({required int? year}) {
  int currentYear = 2026;
  if (year == null) {
    return 0;
  } else {
    return currentYear - year;
  }
}
