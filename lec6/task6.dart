import 'student.dart';

void main() {
  Student student1 = Student("Abdullah", 25, 98.5);
  Student student2 = Student("Adel", 21, 90.8);
  Student student3 = Student("Salem", 20, 95.5);
  print(
    'Name: ${student1.name}, Age: ${student1.age}, Grade: ${student1.grade}',
  );
  print(
    'Name: ${student2.name}, Age: ${student2.age}, Grade: ${student2.grade}',
  );
  print(
    'Name: ${student3.name}, Age: ${student3.age}, Grade: ${student3.grade}',
  );
}
