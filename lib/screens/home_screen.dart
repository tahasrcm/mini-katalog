import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/product.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

/// Ana sayfa: arama, banner, kategori filtresi ve ürün ızgarası.
class HomeScreen extends StatefulWidget {
  static const routeName = '/';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _repository = ProductRepository();
  late final Future<List<Product>> _productsFuture = _repository.fetchProducts();

  String _query = '';
  String _category = 'Tümü';

  static const _categories = ['Tümü', 'iPhone', 'Mac', 'iPad', 'Watch', 'Ses', 'Diğer'];

  // Arama ve kategori filtresini birlikte uygular
  List<Product> _filter(List<Product> products) {
    final q = _query.trim().toLowerCase();
    return products.where((p) {
      final matchesCategory = _category == 'Tümü' || p.category == _category;
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.tagline.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openDetail(Product product) {
    // Route Arguments: seçilen ürün detay sayfasına argüman olarak gönderilir
    Navigator.pushNamed(context, ProductDetailScreen.routeName, arguments: product);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Keşfet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
            Text('Sana uygun cihazı bul', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        toolbarHeight: 72,
        actions: const [CartButton(), SizedBox(width: 8)],
      ),
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Ürünler yüklenemedi: ${snapshot.error}'));
          }

          final products = _filter(snapshot.data!);

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _buildSearch()),
              SliverToBoxAdapter(child: _buildBanner()),
              SliverToBoxAdapter(child: _buildCategories()),
              if (products.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: Text('Aramanıza uygun ürün bulunamadı.')),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  // GridView: ürünler iki sütunlu kartlar halinde
                  sliver: SliverGrid.builder(
                    itemCount: products.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.72,
                    ),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductCard(product: product, onTap: () => _openDetail(product));
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: TextField(
        onChanged: (value) => setState(() => _query = value),
        decoration: InputDecoration(
          hintText: 'Ürün ara',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: const Color(0xFFF2F3F5),
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.asset('assets/images/banner.png', fit: BoxFit.cover),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          return ChoiceChip(
            label: Text(category),
            selected: _category == category,
            showCheckmark: false,
            onSelected: (_) => setState(() => _category = category),
          );
        },
      ),
    );
  }
}
