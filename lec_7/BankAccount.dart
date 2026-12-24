import 'dart:developer';

class Bankaccount {
  String _accountHolder;
  String _accountNumber;
  double _balance;
  Bankaccount(this._accountHolder, this._accountNumber, this._balance);
  String get accountHolder => _accountHolder;
  String get accountNumber => _accountNumber;
  double get balance => _balance;
  void set accountHolder(String name) {
    _accountHolder = name;
  }

  double deposit(double amount) {
    _balance += amount;
    return _balance;
  }

  double withDraw(double amount) {
    if (amount > _balance) {
      print("InValied");
    }
    _balance -= amount;
    return _balance;
  }
}
