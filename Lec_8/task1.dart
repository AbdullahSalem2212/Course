class BankAccount {
  String _accountHolder;
  String _accountNumber;
  double _balance = 0;
  BankAccount(this._accountHolder, this._accountNumber, this._balance);
  String get accountHolder => _accountHolder;
  String get accountNumber => _accountNumber;
  double get balance => _balance;

  double deposits(double value) {
    if (value <= 0) {
      print("Invalid deposit amount!");
      return _balance;
    }
    _balance += value;
    return _balance;
  }

  double withDraw(double value) {
    if (value <= 0 || value > _balance) {
      print("InValid !");
      return _balance;
    }
    _balance -= value;
    return _balance;
  }

  double transfer(BankAccount taget, double value) {
    if (identical(this, taget) || _accountNumber == taget._accountNumber) {
      print("Cannot transfer to the same account!");
      return _balance;
    } else if (value <= 0 || value > _balance) {
      print(
        "Invalid transfer value must be larger than zero and lower than balance ",
      );
      return _balance;
    } else {
      _balance -= value;
      taget._balance += value;
      return _balance;
    }
  }
}

class BankSystem {
  Map<String, BankAccount> _accounts = {};
  void addAccount(BankAccount account) {
    _accounts[account._accountNumber] = account;
  }

  BankAccount? getAccount(String accountNumber) => _accounts[accountNumber];
}

void main() {
  BankSystem b = BankSystem();
  BankAccount acc1 = BankAccount("Abdullah", "A_20", 20300);
  BankAccount acc2 = BankAccount("salem", "A_21", 15200);
  b.addAccount(acc1);
  b.addAccount(acc2);
  acc1.deposits(300);
  acc2.withDraw(200);
  acc2.withDraw(-200);
  acc2.withDraw(30000);
  acc1.transfer(acc2, 2000);
  acc1.transfer(acc1, 2000);
  print("Abdullah :${acc1.balance}");
  print("Salem :${acc2.balance}");
}
