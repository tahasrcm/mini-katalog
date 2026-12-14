import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Sepetteki bir satır: ürün ve adedi.
class CartItem {
  final Product product;
  int quantity;

  CartItem(this.product, {this.quantity = 1});

  double get total => product.price * quantity;
}

/// Basit sepet durumu (simülasyon).
///
/// ChangeNotifier, Flutter'ın kendi içinde gelen bir sınıftır (ekstra paket gerekmez).
/// Sepet değiştiğinde notifyListeners() çağrılır; ListenableBuilder ile dinleyen
/// widget'lar (sepet rozeti, sepet sayfası) otomatik olarak yeniden çizilir.
class Cart extends ChangeNotifier {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  bool get isEmpty => _items.isEmpty;

  int get totalCount => _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _items.values.fold(0, (sum, item) => sum + item.total);

  int quantityOf(Product product) => _items[product.id]?.quantity ?? 0;

  void add(Product product) {
    final existing = _items[product.id];
    if (existing != null) {
      existing.quantity++;
    } else {
      _items[product.id] = CartItem(product);
    }
    notifyListeners();
  }

  void decrease(Product product) {
    final existing = _items[product.id];
    if (existing == null) return;
    if (existing.quantity > 1) {
      existing.quantity--;
    } else {
      _items.remove(product.id);
    }
    notifyListeners();
  }

  void remove(Product product) {
    _items.remove(product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

/// Uygulama genelinde kullanılan tek sepet örneği.
final cart = Cart();
