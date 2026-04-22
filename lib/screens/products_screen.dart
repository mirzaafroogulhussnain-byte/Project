import 'package:flutter/material.dart';

import '../app_shared.dart';
import 'widgets.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key, required this.products, required this.onAdd});

  final List<Product> products;
  final ValueChanged<Product> onAdd;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'All Electronic Accessories',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        const Text('Premium picks for productivity, audio and gaming setup.'),
        const SizedBox(height: 14),
        ...products.map((product) => ProductCard(product: product, onAdd: onAdd)),
      ],
    );
  }
}

