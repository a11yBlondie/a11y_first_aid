import 'package:flutter/material.dart';

import '../viewmodels/cart_view_model.dart';

class CartBadgeButton extends StatelessWidget {
  const CartBadgeButton({
    super.key,
    required this.viewModel,
    required this.onPressed,
  });

  final CartViewModel viewModel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) => IconButton(
        onPressed: onPressed,
        icon: Badge(
          isLabelVisible: viewModel.itemCount > 0,
          label: Text('${viewModel.itemCount}'),
          child: const Icon(Icons.shopping_basket_outlined),
        ),
      ),
    );
  }
}
