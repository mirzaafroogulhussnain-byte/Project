import 'package:flutter/material.dart';

import '../app_shared.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({
    super.key,
    required this.items,
    required this.onIncrement,
    required this.onDecrement,
  });

  final List<OrderItem> items;
  final ValueChanged<OrderItem> onIncrement;
  final ValueChanged<OrderItem> onDecrement;

  @override
  Widget build(BuildContext context) {
    final total = items.fold<int>(0, (sum, e) => sum + (e.product.price * e.quantity));
    return Padding(
      padding: const EdgeInsets.all(16),
      child: items.isEmpty
          ? const Center(child: Text('No orders yet. Add products to start.'))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Orders',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Card(
                        child: ListTile(
                          title: Text(item.product.name),
                          subtitle: Text('${formatPkr(item.product.price)} x ${item.quantity}'),
                          trailing: Wrap(
                            spacing: 8,
                            children: [
                              IconButton(
                                onPressed: () => onDecrement(item),
                                icon: const Icon(Icons.remove_circle_outline),
                              ),
                              IconButton(
                                onPressed: () => onIncrement(item),
                                icon: const Icon(Icons.add_circle_outline),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Order Total: ${formatPkr(total)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      FilledButton.tonal(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFDBEAFE),
                          foregroundColor: const Color(0xFF1E3A8A),
                        ),
                        child: const Text('Go Payment'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

