import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart.dart';
import '../utils/format.dart';
import '../widgets/cart_button.dart';

/// Ürün detay sayfası. Gösterilecek ürün, Route Arguments ile gelir.
class ProductDetailScreen extends StatelessWidget {
  static const routeName = '/detail';

  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ana sayfadan pushNamed(..., arguments: product) ile gönderilen ürünü al
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        actions: const [CartButton(), SizedBox(width: 8)],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Hero(
            tag: 'product-${product.id}',
            child: Container(
              height: 300,
              color: const Color(0xFFF6F7F9),
              padding: const EdgeInsets.all(24),
              child: Image.asset(product.image, fit: BoxFit.contain),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.category.toUpperCase(),
                    style: TextStyle(fontSize: 12, letterSpacing: 1.2, color: colors.primary)),
                const SizedBox(height: 4),
                Text(product.name,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(product.tagline,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600, fontStyle: FontStyle.italic)),
                const SizedBox(height: 12),
                Text(formatPrice(product.price),
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colors.primary)),
                const SizedBox(height: 20),
                const Text('Açıklama', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(product.description, style: const TextStyle(height: 1.5)),
                const SizedBox(height: 20),
                const Text('Özellikler', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: product.specs.entries
                      .map((e) => _SpecChip(label: specLabel(e.key), value: e.value))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          // Sepet değiştikçe butondaki adet bilgisi güncellenir
          child: ListenableBuilder(
            listenable: cart,
            builder: (context, _) {
              final inCart = cart.quantityOf(product);
              return FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  cart.add(product);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(SnackBar(
                      content: Text('${product.name} sepete eklendi'),
                      duration: const Duration(seconds: 1),
                    ));
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: Text(inCart == 0 ? 'Sepete Ekle' : 'Sepete Ekle  ($inCart sepette)'),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SpecChip extends StatelessWidget {
  final String label;
  final String value;

  const _SpecChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label.toUpperCase(),
              style: TextStyle(fontSize: 10, letterSpacing: 0.8, color: Colors.grey.shade600)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
