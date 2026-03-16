import 'product.dart';

class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<Product> _items = [];

  List<Product> get items => _items;

  void addToCart(Product product) {
    _items.add(product);
  }

  double get totalPrice => _items.fold(0, (sum, item) => sum + item.price);

  void removeFromCart(Product product) {
    _items.remove(product);
  }

  void clearCart() {
    _items.clear();
  }
}