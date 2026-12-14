import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../routes.dart';

class CartButton extends StatelessWidget {
  final VoidCallback onReturn;
  const CartButton({super.key, required this.onReturn});

  @override
  Widget build(BuildContext context) {
    final count = Cart.instance.itemCount;
    return IconButton(
      tooltip: 'Sepet',
      onPressed: () async {
        await Navigator.pushNamed(context, AppRoutes.cart);
        onReturn();
      },
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: const Icon(Icons.shopping_bag_outlined),
      ),
    );
  }
}
