class Product {
  String name;
  double price;
  int quantity;
  String category;
  Product({
    required this.name,
    required this.price,
    required this.quantity,
    this.category = "General",
  });
}
