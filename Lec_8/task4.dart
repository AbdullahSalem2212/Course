abstract interface class Discount {
  double apply(double subtotal);
}

class NoDiscount implements Discount {
  const NoDiscount();

  @override
  double apply(double subtotal) => subtotal;
}

class PercentageDiscount implements Discount {
  final double percent;
  PercentageDiscount(this.percent);

  @override
  double apply(double subtotal) {
    if (percent <= 0) return subtotal;
    final clamped = percent > 100 ? 100 : percent;
    return subtotal * (1 - clamped / 100);
  }
}

class FixedDiscount implements Discount {
  final double amount;
  FixedDiscount(this.amount);

  @override
  double apply(double subtotal) {
    if (amount <= 0) return subtotal;
    final result = subtotal - amount;
    return result < 0 ? 0 : result;
  }
}

abstract interface class PaymentMethod {
  String get name;
  bool pay(double amount);
}

class CardPayment implements PaymentMethod {
  final double availableLimit;
  CardPayment(this.availableLimit);

  @override
  String get name => 'Card';

  @override
  bool pay(double amount) {
    if (amount <= 0 || amount > availableLimit) {
      print('Card payment failed for \$$amount.');
      return false;
    }
    return true;
  }
}

class CashOnDelivery implements PaymentMethod {
  @override
  String get name => 'Cash on Delivery';

  @override
  bool pay(double amount) => amount > 0;
}

class Product {
  final String id;
  final String name;
  final double price;
  int _stock;

  Product(this.id, this.name, this.price, int stock)
    : _stock = stock < 0 ? 0 : stock;

  int get stock => _stock;

  bool hasStock(int quantity) => quantity > 0 && _stock >= quantity;

  bool deductStock(int quantity) {
    if (!hasStock(quantity)) return false;
    _stock -= quantity;
    return true;
  }
}

class CartItem {
  final Product product;
  int quantity;

  CartItem(this.product, this.quantity);

  double get lineTotal => product.price * quantity;
}

class ShoppingCart {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  bool addProduct(Product product, int quantity) {
    if (quantity <= 0 || !product.hasStock(quantity)) {
      print('Cannot add $quantity of ${product.name}.');
      return false;
    }

    final existing = _items
        .where((e) => e.product.id == product.id)
        .firstOrNull;
    if (existing != null) {
      final newQty = existing.quantity + quantity;
      if (!product.hasStock(newQty)) {
        print('Not enough stock to reach $newQty of ${product.name}.');
        return false;
      }
      existing.quantity = newQty;
    } else {
      _items.add(CartItem(product, quantity));
    }
    return true;
  }

  bool updateQuantity(String productId, int quantity) {
    final item = _items.where((e) => e.product.id == productId).firstOrNull;
    if (item == null) {
      print('Product $productId not in cart.');
      return false;
    }
    if (quantity <= 0) {
      _items.remove(item);
      return true;
    }
    if (!item.product.hasStock(quantity)) {
      print('Insufficient stock for ${item.product.name}.');
      return false;
    }
    item.quantity = quantity;
    return true;
  }

  bool removeProduct(String productId) {
    final before = _items.length;
    _items.removeWhere((e) => e.product.id == productId);
    return _items.length < before;
  }

  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.lineTotal);

  bool get isEmpty => _items.isEmpty;

  void clear() => _items.clear();
}

class Store {
  final Map<String, Product> _catalog = {};

  void addProduct(Product product) => _catalog[product.id] = product;

  Product? findProduct(String id) => _catalog[id];

  bool checkout({
    required ShoppingCart cart,
    required PaymentMethod payment,
    Discount discount = const NoDiscount(),
  }) {
    if (cart.isEmpty) {
      print('Cart is empty.');
      return false;
    }

    for (final item in cart.items) {
      final catalogProduct = _catalog[item.product.id];
      if (catalogProduct == null || !catalogProduct.hasStock(item.quantity)) {
        print('Stock changed or unavailable for ${item.product.name}.');
        return false;
      }
    }

    final total = discount.apply(cart.subtotal);

    if (!payment.pay(total)) {
      print('Checkout failed using ${payment.name}. Stock unchanged.');
      return false;
    }

    for (final item in cart.items) {
      final catalogProduct = _catalog[item.product.id]!;
      catalogProduct.deductStock(item.quantity);
    }

    cart.clear();
    print(
      'Order completed via ${payment.name}. Paid: \$${total.toStringAsFixed(2)}',
    );
    return true;
  }
}

void main() {
  Store store = Store();
  Product laptop = Product('P1', 'Laptop', 1000, 5);
  Product mouse = Product('P2', 'Mouse', 50, 10);

  store.addProduct(laptop);
  store.addProduct(mouse);

  ShoppingCart cart = ShoppingCart();
  cart.addProduct(laptop, 1);
  cart.addProduct(mouse, 2);
  cart.updateQuantity('P2', 3);

  store.checkout(
    cart: cart,
    payment: CardPayment(500),
    discount: PercentageDiscount(10),
  );
  print('Laptop stock after failed payment: ${laptop.stock}');

  cart.removeProduct('P2');
  store.checkout(
    cart: cart,
    payment: CardPayment(1500),
    discount: FixedDiscount(100),
  );
  print('Laptop stock after success: ${laptop.stock}');
  print('Cart empty after checkout: ${cart.isEmpty}');

  store.checkout(cart: cart, payment: CashOnDelivery());
}
