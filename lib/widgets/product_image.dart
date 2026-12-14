import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Ürün görselini ağdan yükler; yüklenirken ve hata durumunda
/// sade bir yer tutucu gösterir.
class ProductImage extends StatelessWidget {
  final String url;
  final BoxFit fit;

  const ProductImage({super.key, required this.url, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.surface,
      child: Image.network(
        url,
        // Web: CORS izni olmayan görseller için <img> etiketine geri düş.
        webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (context, error, stack) => const Center(
          child: Icon(Icons.image_not_supported_outlined,
              color: AppTheme.muted, size: 32),
        ),
      ),
    );
  }
}
