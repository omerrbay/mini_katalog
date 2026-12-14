import 'package:flutter/material.dart';

import '../routes.dart';
import '../state/cart.dart';

/// Sepet ikonu + ürün adedi rozeti. Sepet değiştikçe otomatik güncellenir.
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        return IconButton(
          tooltip: 'Sepet',
          onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
          icon: Badge(
            isLabelVisible: cart.count > 0,
            label: Text('${cart.count}'),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
        );
      },
    );
  }
}
