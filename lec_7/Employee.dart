class Employee {
  String _name;
  String _employee_id;
  double _salary;
  String _department;
  Employee(this._name, this._employee_id, this._department, this._salary) {
    if (_salary < 0) {
      _salary = 0;
    }
  }
  String get name => _name;
  String get employeeId => _employee_id;
  double get salary => _salary;
  String get department => _department;
  set salary(double salary) {
    if (salary < 0) {
      print("InValid!  Salary Must be Not Equal Negative");
      return;
    }
    _salary = salary;
  }

  void displayInfo() {
    print(
      'Employee ID: $_employee_id | Name: $_name | '
      'Department: $_department | Salary: $_salary)',
    );
  }

  double increaseSealary(double amount) {
    if (amount <= 0) {
      print('Salary increase failed: amount must be greater than zero.');
      return _salary;
    }
    _salary += amount;
    return _salary;
  }
}
