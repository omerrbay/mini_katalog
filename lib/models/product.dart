/// Ürün veri modeli.
///
/// JSON verisi (assets/data/products.json) bu sınıfa dönüştürülür.
class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String price;
  final String currency;
  final String image;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.image,
    this.specs = const {},
  });

  /// JSON (Map) -> Product
  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'];
    return Product(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      tagline: json['tagline'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: json['price'] as String? ?? '',
      currency: json['currency'] as String? ?? 'USD',
      image: json['image'] as String? ?? '',
      specs: rawSpecs is Map
          ? rawSpecs.map((k, v) => MapEntry(k.toString(), v.toString()))
          : const {},
    );
  }

  /// Product -> JSON (Map)
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'tagline': tagline,
        'description': description,
        'price': price,
        'currency': currency,
        'image': image,
        'specs': specs,
      };
}
