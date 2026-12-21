class Bank {
  double _blance = 0;
  double get Blance => _blance;
  void withDraw(double amount) {
    if (amount <= _blance && amount > 0) {
      _blance -= amount;
    } else {
      print("the amount is more than the blance");
    }
  }

  void deposet(double amount) {
    if (amount > 0) {
      _blance += amount;
    } else {
      print("Entter value lagger than 0");
    }
  }
}
