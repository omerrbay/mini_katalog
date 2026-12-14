import 'package:flutter/material.dart';

import '../routes.dart';
import '../state/cart.dart';
import '../theme/app_theme.dart';
import '../widgets/product_image.dart';

/// Sepet sayfası (simülasyon).
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepet'), titleSpacing: 0),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          if (cart.isEmpty) return const _EmptyCart();
          final items = cart.items;
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: items.length,
            itemBuilder: (context, index) => _CartRow(item: items[index]),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: ListenableBuilder(
          listenable: cart,
          builder: (context, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline,
                        size: 18, color: AppTheme.muted),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('Toplam (${cart.count} ürün)',
                          style: const TextStyle(color: AppTheme.muted)),
                    ),
                    Text(
                      formatPrice(cart.totalPrice),
                      style: const TextStyle(
                          fontWeight: FontWeight.w800, fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: cart.isEmpty ? null : () => _checkout(context),
                child: const Text('Siparişi Tamamla'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _checkout(BuildContext context) async {
    final total = formatPrice(cart.totalPrice);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Siparişi onayla'),
        content: Text(
            'Toplam $total tutarındaki sipariş oluşturulsun mu?\n\n'
            '(Bu bir simülasyondur, gerçek ödeme alınmaz.)'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Vazgeç')),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(90, 40)),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Onayla'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    cart.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Siparişiniz alındı! (simülasyon)'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class _CartRow extends StatelessWidget {
  final CartItem item;
  const _CartRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.detail, arguments: product),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 56,
          height: 56,
          child: ProductImage(url: product.image),
        ),
      ),
      title: Text(product.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(
        '${product.price}  •  ${item.quantity} adet',
        style: const TextStyle(color: AppTheme.muted),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Azalt',
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: () => cart.decrease(product),
          ),
          Text('${item.quantity}',
              style: const TextStyle(fontWeight: FontWeight.w700)),
          IconButton(
            tooltip: 'Artır',
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => cart.add(product),
          ),
        ],
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.shopping_cart_outlined,
              size: 56, color: AppTheme.muted),
          const SizedBox(height: 12),
          const Text('Sepetin boş',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          const Text('Alışverişe başlamak için ürün ekle',
              style: TextStyle(color: AppTheme.muted)),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Ürünlere göz at'),
          ),
        ],
      ),
    );
  }
}
