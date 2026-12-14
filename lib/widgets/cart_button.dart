import 'package:flutter/material.dart';

import '../screens/cart_screen.dart';
import '../state/cart.dart';

/// AppBar'daki sepet ikonu: sepetteki ürün sayısını rozet olarak gösterir.
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    // Sepet her değiştiğinde yalnızca bu buton yeniden çizilir
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        final count = cart.totalCount;
        return IconButton(
          tooltip: 'Sepet',
          onPressed: () => Navigator.pushNamed(context, CartScreen.routeName),
          icon: Badge(
            isLabelVisible: count > 0,
            label: Text('$count'),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
        );
      },
    );
  }
}
