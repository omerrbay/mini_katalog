import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürün verisini sağlar.
///
/// Eğitim kapsamında ekstra paket (http vb.) kullanılmadığı için
/// https://wantapi.com/products.php adresinden alınan yanıt
/// assets/data/products.json dosyasına kaydedilmiştir ve buradan okunur
/// (JSON simülasyonu).
class ProductRepository {
  static const String _assetPath = 'assets/data/products.json';

  /// Asset içindeki JSON'u okuyup Product listesine dönüştürür.
  Future<List<Product>> fetchProducts() async {
    // Gerçek bir API çağrısı hissi vermek için kısa bir gecikme.
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final raw = await rootBundle.loadString(_assetPath);
    return parseProducts(raw);
  }

  /// Ham JSON metnini çözümler. Test edilebilmesi için ayrı tutuldu.
  static List<Product> parseProducts(String raw) {
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['data'] as List<dynamic>? ?? const [];
    return list
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
