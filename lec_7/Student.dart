class Student {
  String _name;
  String _studentId;
  double _grade;
  Student(this._name, this._studentId, this._grade);
  String get name => _name;
  String get studentId => _studentId;
  double get grade => _grade;
  set name(String name) {
    _name = name;
  }

  set grade(double grade) {
    if (grade >= 0 && grade <= 100) {
      _grade = grade;
    } else {
      print("Invalid Value");
      return;
    }
  }

  void displayInfo() {
    print("Name: $_name | StudentId: $_studentId | Grade:$_grade");
  }
}
