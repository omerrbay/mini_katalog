import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Sepet satırı: ürün + adet.
class CartItem {
  final Product product;
  int quantity;

  CartItem(this.product, {this.quantity = 1});

  double get total => product.priceValue * quantity;
}

/// Basit sepet durumu (state) yönetimi.
///
/// Ekstra paket kullanmadan Flutter'ın kendi [ChangeNotifier] sınıfı ile
/// yazılmıştır. Değişiklik olduğunda [notifyListeners] çağrılır ve
/// [ListenableBuilder] ile dinleyen widget'lar yeniden çizilir.
class Cart extends ChangeNotifier {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList(growable: false);

  bool get isEmpty => _items.isEmpty;

  /// Sepetteki toplam ürün adedi.
  int get count => _items.values.fold(0, (sum, i) => sum + i.quantity);

  /// Sepetin toplam tutarı.
  double get totalPrice => _items.values.fold(0.0, (sum, i) => sum + i.total);

  int quantityOf(Product p) => _items[p.id]?.quantity ?? 0;

  void add(Product product) {
    final existing = _items[product.id];
    if (existing != null) {
      existing.quantity++;
    } else {
      _items[product.id] = CartItem(product);
    }
    notifyListeners();
  }

  /// Ürünün adedini bir azaltır; 0 olursa sepetten çıkarır.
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
    if (_items.remove(product.id) != null) notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

/// Uygulama genelinde kullanılan tek sepet örneği.
final Cart cart = Cart();

/// Fiyatı "$1,299.00" biçiminde gösterir (paket kullanmadan).
String formatPrice(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final intPart = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return '\$$intPart.${parts[1]}';
}
