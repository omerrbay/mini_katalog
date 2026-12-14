import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/product.dart';
import '../routes.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_card.dart';

/// Ana sayfa: başlık, arama, banner, kategori filtresi ve ürün grid'i.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const String _bannerUrl = 'https://wantapi.com/assets/banner.png';
  static const String _allCategory = 'Tümü';

  final ProductRepository _repository = ProductRepository();
  final TextEditingController _searchController = TextEditingController();

  List<Product> _products = [];
  bool _loading = true;
  String? _error;
  String _query = '';
  String _selectedCategory = _allCategory;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final products = await _repository.fetchProducts();
      if (!mounted) return;
      setState(() {
        _products = products;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Ürünler yüklenemedi.';
        _loading = false;
      });
    }
  }

  /// Kategori listesi ürünlerden türetilir.
  List<String> get _categories {
    final set = <String>{for (final p in _products) p.category};
    return [_allCategory, ...set];
  }

  /// Arama metni ve seçili kategoriye göre filtrelenmiş ürünler.
  List<Product> get _filteredProducts {
    final q = _query.trim().toLowerCase();
    return _products.where((p) {
      final matchesCategory =
          _selectedCategory == _allCategory || p.category == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.tagline.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildSearchField(),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 8, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Keşfet',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 2),
                Text(
                  'Sana en uygun cihazı bul.',
                  style: TextStyle(color: AppTheme.muted),
                ),
              ],
            ),
          ),
          CartButton(),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _query = value),
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: 'Ürün ara',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _query.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            const SizedBox(height: 8),
            TextButton(
                onPressed: _loadProducts, child: const Text('Tekrar dene')),
          ],
        ),
      );
    }

    final products = _filteredProducts;
    return Column(
      children: [
        if (_query.isEmpty) _buildBanner(),
        _buildCategoryChips(),
        Expanded(
          child: products.isEmpty
              ? const Center(
                  child: Text('Sonuç bulunamadı',
                      style: TextStyle(color: AppTheme.muted)),
                )
              : _buildGrid(products),
        ),
      ],
    );
  }

  /// Banner: önce ağdan yüklenir, olmazsa asset içindeki görsel kullanılır.
  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: AspectRatio(
          aspectRatio: 3.2,
          child: Image.network(
            _bannerUrl,
            webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/images/banner_placeholder.png',
                    fit: BoxFit.cover),
                const Center(
                  child: Text(
                    'MİNİ KATALOG',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final selected = category == _selectedCategory;
          return ChoiceChip(
            label: Text(category),
            selected: selected,
            showCheckmark: false,
            selectedColor: AppTheme.primary,
            labelStyle: TextStyle(
              color: selected ? Colors.white : AppTheme.primary,
              fontWeight: FontWeight.w600,
            ),
            onSelected: (_) => setState(() => _selectedCategory = category),
          );
        },
      ),
    );
  }

  Widget _buildGrid(List<Product> products) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          // Ürün, detay sayfasına route argument olarak gönderilir.
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.detail,
            arguments: product,
          ),
        );
      },
    );
  }
}
