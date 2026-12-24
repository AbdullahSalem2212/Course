void main() {
  print(calculateTotal(price: 1000));
  print(calculateTotal(price: 1000, discount: 10));
  print(calculateTotal(price: 1000, discount: 10, tax: 14));
  print(calculateTotal(price: 2000, discount: 101, tax: 60));
  print(calculateTotal(price: -1000, discount: 10, tax: 60));
  print(calculateTotal(price: 1000, discount: 10, tax: 101));
}

double calculateTotal({
  required double price,
  double discount = 0,
  double tax = 0,
}) {
  if (price < 0) {
    print("prise cannot be negative ");
    return 0;
  }
  if (price < 0 || discount > 100) {
    print("Discount must be between 0 to 100 ");
    return 0;
  }
  if (price < 0 || tax > 100) {
    print("tax must be between 0 to 100 ");
    return 0;
  }
  double discountAmount = price * (discount / 100);
  double priceAfterDiscount = price - discountAmount;
  double taxAmount = priceAfterDiscount * (tax / 100);
  return priceAfterDiscount + taxAmount;
}
