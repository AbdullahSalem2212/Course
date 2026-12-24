import 'Employee5.dart';

void main() {
  Manager manager = Manager("Abdullah", "22002", 25000, 3);
  Devloper d1 = Devloper("Salem", "D_22", 15000, "Python");
  Devloper d2 = Devloper("Adel", "D_23", 15500, "Java");
  d2.salary = -3000;
  d1.salary = 21000;
  List<Employee5> employees = [manager, d1, d2];
  for (final emp in employees) {
    emp.display_role();
    emp.displayInfo();
    print('---------------------------------------------');
  }
}
