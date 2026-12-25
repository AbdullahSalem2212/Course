import 'Student.dart';

void main() {
  Student s1 = Student("Abdullah", "120351", 90);
  s1.displayInfo();
  s1.grade = -10;
  s1.displayInfo();
  s1.grade = 69;

  s1.name = "salem";
  s1.displayInfo();
}
