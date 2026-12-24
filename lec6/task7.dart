import 'product.dart';

void main() {
  Product product1 = Product(name: "laptop", price: 15500.50, quantity: 2);
  Product product2 = Product(name: "computer", price: 11000, quantity: 6);
  Product product3 = Product(name: "keybord", price: 500, quantity: 10);
  print(
    'Name: ${product1.name}, Price: ${product1.price}, Quantity: ${product1.quantity}, Category: ${product1.category}',
  );
  print(
    'Name: ${product2.name}, Price: ${product2.price}, Quantity: ${product2.quantity}, Category: ${product2.category}',
  );
  print(
    'Name: ${product3.name}, Price: ${product3.price}, Quantity: ${product3.quantity}, Category: ${product3.category}',
  );
}
