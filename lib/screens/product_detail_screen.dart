import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_image.dart';

/// Ürün detay sayfası. Ürün, route argument olarak gelir.
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Geri'),
        titleSpacing: 0,
        actions: const [CartButton(), SizedBox(width: 4)],
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          AspectRatio(
            aspectRatio: 1.1,
            child: Hero(
              tag: 'product-${product.id}',
              child: ProductImage(url: product.image),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        product.name,
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      product.price,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.accent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(product.tagline,
                    style: const TextStyle(color: AppTheme.muted)),
                const SizedBox(height: 20),
                const _SectionTitle('Açıklama'),
                const SizedBox(height: 8),
                Text(
                  product.description,
                  style: const TextStyle(height: 1.5, fontSize: 14.5),
                ),
                if (product.specs.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  const _SectionTitle('Özellikler'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: product.specs.entries
                        .map((e) => _SpecTile(label: e.key, value: e.value))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        child: _AddToCartButton(product: product),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700));
  }
}

class _SpecTile extends StatelessWidget {
  final String label;
  final String value;

  const _SpecTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label.toUpperCase(),
              style: const TextStyle(
                  fontSize: 10, color: AppTheme.muted, letterSpacing: 0.5)),
          const SizedBox(height: 2),
          Text(value,
              style:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// Sepete ekle butonu: sepet değiştikçe içindeki adet bilgisi güncellenir.
class _AddToCartButton extends StatelessWidget {
  final Product product;
  const _AddToCartButton({required this.product});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        final qty = cart.quantityOf(product);
        return FilledButton.icon(
          onPressed: () {
            cart.add(product);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text('${product.name} sepete eklendi'),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
          },
          icon: const Icon(Icons.add_shopping_cart),
          label: Text(qty == 0 ? 'Sepete Ekle' : 'Sepete Ekle ($qty)'),
        );
      },
    );
  }
}
