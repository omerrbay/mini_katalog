import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/data/product_repository.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/state/cart.dart';

void main() {
  group('Product', () {
    test('fromJson / toJson birbirinin tersidir', () {
      final json = {
        'id': 7,
        'name': 'MacBook Pro 14"',
        'tagline': 'Pro to the max.',
        'description': 'desc',
        'price': '\$1,599',
        'currency': 'USD',
        'image': 'https://example.com/a.png',
        'specs': {'chip': 'M3 Pro'},
      };
      final p = Product.fromJson(json);
      expect(p.priceValue, 1599);
      expect(p.category, 'Mac');
      expect(p.toJson(), json);
    });

    test('asset JSON dosyası 20 ürün içerir', () {
      final raw = File('assets/data/products.json').readAsStringSync();
      final products = ProductRepository.parseProducts(raw);
      expect(products, hasLength(20));
      expect(products.first.name, isNotEmpty);
    });
  });

  group('Cart', () {
    const a = Product(
        id: 1, name: 'A', tagline: '', description: '',
        price: '\$999', currency: 'USD', image: '');
    const b = Product(
        id: 2, name: 'B', tagline: '', description: '',
        price: '\$2,499', currency: 'USD', image: '');

    test('ekleme, azaltma ve toplam', () {
      final c = Cart();
      c.add(a);
      c.add(a);
      c.add(b);
      expect(c.count, 3);
      expect(c.totalPrice, 999 * 2 + 2499);
      c.decrease(a);
      c.decrease(a);
      expect(c.quantityOf(a), 0);
      expect(c.count, 1);
      c.clear();
      expect(c.isEmpty, isTrue);
    });

    test('formatPrice', () {
      expect(formatPrice(4497), '\$4,497.00');
      expect(formatPrice(99), '\$99.00');
    });
  });
}
