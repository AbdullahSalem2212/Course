import 'BankAccount.dart';

void main() {
  Bankaccount user1 = Bankaccount("Abdullah", "22122005", 2250);
  print('Holder: ${user1.accountHolder}');
  print('Number: ${user1.accountNumber}');
  print('Balance: ${user1.balance}');
  user1.deposit(5000);
  print("Blance After Deposit ${user1.balance}");
  user1.withDraw(2000);
  print("Blance After WithDraw ${user1.balance}");
  user1.accountHolder = 'Abdullah Salem';
  print("Holder ${user1.accountHolder}");
}
