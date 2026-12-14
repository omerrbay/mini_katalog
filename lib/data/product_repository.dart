import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürün verisini sağlar.
///
/// Ekstra paket kullanılmadığı için https://wantapi.com/products.php
/// adresinden alınan yanıt assets/data/products.json dosyasına kaydedilmiştir
/// ve buradan okunur (JSON simülasyonu).
class ProductRepository {
  static const String _assetPath = 'assets/data/products.json';

  /// Asset içindeki JSON'u okuyup Product listesine dönüştürür.
  Future<List<Product>> fetchProducts() async {
    final raw = await rootBundle.loadString(_assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['data'] as List<dynamic>? ?? const [];
    return list
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
