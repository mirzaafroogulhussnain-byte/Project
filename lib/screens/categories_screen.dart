import 'package:flutter/material.dart';

import '../app_shared.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key, required this.products, required this.onAdd});

  final List<Product> products;
  final ValueChanged<Product> onAdd;

  @override
  Widget build(BuildContext context) {
    final categories = <String, List<Product>>{
      for (final product in products)
        product.category: products.where((p) => p.category == product.category).toList(),
    };
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Categories',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 6),
        const Text(
          'Curated premium collections for setup, work and lifestyle.',
          style: TextStyle(color: Color(0xFF475569)),
        ),
        const SizedBox(height: 14),
        ...categories.entries.map((entry) {
          final first = entry.value.first;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          first.image,
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              entry.key,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF1E3A8A),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${entry.value.length} premium products',
                              style: const TextStyle(color: Color(0xFF64748B)),
                            ),
                          ],
                        ),
                      ),
                      FilledButton.tonal(
                        onPressed: () => onAdd(first),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFE0ECFF),
                          foregroundColor: const Color(0xFF1E3A8A),
                        ),
                        child: const Text('Quick Add'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 34,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: entry.value.length,
                      separatorBuilder: (_, index) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final item = entry.value[index];
                        return ActionChip(
                          label: Text(item.name),
                          onPressed: () => onAdd(item),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

