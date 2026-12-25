class Employee5 {
  String name;
  String employeeId;
  double _salary;
  Employee5(this.name, this.employeeId, this._salary);
  double get salary => _salary;
  set salary(double value) {
    if (value < 0) {
      print("In Valied !");
      return;
    }
    _salary = value;
  }

  void displayInfo() {
    print("Name: $name | EmployeeId $employeeId |Salary: $_salary");
  }

  void display_role() {}
}

class Manager extends Employee5 {
  int teamSize;
  Manager(super.name, super.employeeId, super.salary, this.teamSize);
  @override
  void display_role() {
    print("I am a Manager");
  }
}

class Devloper extends Employee5 {
  String programmingLanguage;
  Devloper(
    super.name,
    super.employeeId,
    super.salary,
    this.programmingLanguage,
  );
  @override
  void display_role() {
    print("I am a Devoleper");
  }
}
