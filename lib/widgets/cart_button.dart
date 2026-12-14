import 'package:flutter/material.dart';

import '../routes.dart';

/// Sepet sayfasını açan ikon butonu.
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Sepet',
      onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
      icon: const Icon(Icons.shopping_bag_outlined),
    );
  }
}
