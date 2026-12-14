import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Basit sepet simülasyonu.
///
/// Flutter'ın kendi [ChangeNotifier] sınıfı kullanılır. Sepet değiştiğinde
/// [notifyListeners] çağrılır ve [ListenableBuilder] ile dinleyen
/// widget'lar yeniden çizilir.
class Cart extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeAt(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

/// Uygulama genelinde kullanılan tek sepet örneği.
final Cart cart = Cart();
