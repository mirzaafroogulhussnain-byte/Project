import 'package:flutter/material.dart';

import '../app_shared.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({
    super.key,
    required this.items,
    required this.total,
    required this.onPayNow,
  });

  final List<OrderItem> items;
  final int total;
  final VoidCallback onPayNow;

  @override
  Widget build(BuildContext context) {
    final gst = (total * 0.08).round();
    final finalAmount = total + gst;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Payment',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        const Text('Selected products from orders are shown below.'),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                ...items.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text('${item.product.name} x${item.quantity}')),
                        Text(formatPkr(item.product.price * item.quantity)),
                      ],
                    ),
                  ),
                ),
                if (items.isEmpty) const Text('No selected products to pay for'),
                const Divider(height: 18),
                _priceRow('Subtotal', total),
                _priceRow('Tax (8%)', gst),
                _priceRow('Final Amount', finalAmount, bold: true),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: items.isEmpty ? null : onPayNow,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0F172A),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Pay Now'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _priceRow(String label, int amount, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w500),
          ),
          Text(
            formatPkr(amount),
            style: TextStyle(fontWeight: bold ? FontWeight.w800 : FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

