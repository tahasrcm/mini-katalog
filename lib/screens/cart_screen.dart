import 'package:flutter/material.dart';

import '../state/cart.dart';
import '../utils/format.dart';

/// Sepet sayfası (simülasyon): ürünleri listeler, adet değiştirir, toplamı gösterir.
class CartScreen extends StatelessWidget {
  static const routeName = '/cart';

  const CartScreen({super.key});

  void _checkout(BuildContext context) {
    final total = formatPrice(cart.totalPrice);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sipariş alındı'),
        content: Text('Toplam $total tutarındaki siparişiniz oluşturuldu.\n(Bu bir simülasyondur, ödeme alınmaz.)'),
        actions: [
          TextButton(
            onPressed: () {
              cart.clear();
              Navigator.pop(dialogContext);
            },
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepet')),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          if (cart.isEmpty) return const _EmptyCart();

          final items = cart.items;
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final product = item.product;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF6F7F9),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image.asset(product.image, fit: BoxFit.contain),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(product.name,
                                    style: const TextStyle(fontWeight: FontWeight.w600)),
                                Text(formatPrice(product.price),
                                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                              ],
                            ),
                          ),
                          _QuantityControl(item: item),
                        ],
                      ),
                    );
                  },
                ),
              ),
              _CheckoutBar(onCheckout: () => _checkout(context)),
            ],
          );
        },
      ),
    );
  }
}

class _QuantityControl extends StatelessWidget {
  final CartItem item;

  const _QuantityControl({required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Azalt',
          visualDensity: VisualDensity.compact,
          onPressed: () => cart.decrease(item.product),
          icon: Icon(item.quantity == 1 ? Icons.delete_outline : Icons.remove_circle_outline),
        ),
        Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold)),
        IconButton(
          tooltip: 'Artır',
          visualDensity: VisualDensity.compact,
          onPressed: () => cart.add(item.product),
          icon: const Icon(Icons.add_circle_outline),
        ),
      ],
    );
  }
}

class _CheckoutBar extends StatelessWidget {
  final VoidCallback onCheckout;

  const _CheckoutBar({required this.onCheckout});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Toplam (${cart.totalCount} ürün)',
                    style: TextStyle(color: Colors.grey.shade700)),
                Text(formatPrice(cart.totalPrice),
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: onCheckout,
              child: const Text('Siparişi Tamamla'),
            ),
          ],
        ),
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
          Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          const Text('Sepetin boş', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text('Alışverişe başlamak için ürün ekle', style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Ürünlere Dön'),
          ),
        ],
      ),
    );
  }
}
