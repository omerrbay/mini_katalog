import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Ürün görselini ağdan yükler; hata durumunda bir ikon gösterir.
class ProductImage extends StatelessWidget {
  final String url;

  const ProductImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.surface,
      child: Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stack) => const Center(
          child: Icon(Icons.image_not_supported_outlined,
              color: AppTheme.muted),
        ),
      ),
    );
  }
}
