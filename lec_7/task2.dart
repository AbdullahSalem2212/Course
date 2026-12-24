import 'Employee.dart';

void main() {
  Employee employee = Employee(
    "Abdullah",
    "22122005",
    "computer scince",
    12020,
  );
  employee.displayInfo();
  employee.increaseSealary(2000);
  employee.displayInfo();
  employee.salary = -200;
  employee.displayInfo();
}
