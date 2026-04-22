import 'package:flutter/material.dart';

String formatPkr(int amount) {
  final digits = amount.toString();
  final reversed = digits.split('').reversed.toList();
  final groups = <String>[];
  for (var i = 0; i < reversed.length; i += 3) {
    final end = (i + 3 < reversed.length) ? i + 3 : reversed.length;
    groups.add(reversed.sublist(i, end).reversed.join());
  }
  return 'PKR ${groups.reversed.join(',')}';
}

class AppWallpaper extends StatelessWidget {
  const AppWallpaper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF8FBFF), Color(0xFFEAF2FF), Color(0xFFFDFEFF)],
            ),
          ),
        ),
        const Positioned(
          top: -70,
          right: -40,
          child: WallpaperOrb(
            size: 230,
            colors: [Color(0x803B82F6), Color(0x1A93C5FD)],
          ),
        ),
        const Positioned(
          bottom: -85,
          left: -45,
          child: WallpaperOrb(
            size: 260,
            colors: [Color(0x664F46E5), Color(0x0D60A5FA)],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.84),
          ),
          child: child,
        ),
      ],
    );
  }
}

class WallpaperOrb extends StatelessWidget {
  const WallpaperOrb({super.key, required this.size, required this.colors});

  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
    );
  }
}

class Product {
  const Product({
    required this.name,
    required this.brand,
    required this.price,
    required this.category,
    required this.image,
    required this.rating,
  });

  final String name;
  final String brand;
  final int price;
  final String category;
  final String image;
  final double rating;
}

class OrderItem {
  const OrderItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  OrderItem copyWith({int? quantity}) {
    return OrderItem(product: product, quantity: quantity ?? this.quantity);
  }
}

class CompletedOrder {
  const CompletedOrder({
    required this.id,
    required this.items,
    required this.total,
    required this.dateTime,
    required this.status,
  });

  final String id;
  final List<OrderItem> items;
  final int total;
  final DateTime dateTime;
  final String status;
}

class MessageThread {
  const MessageThread({
    required this.name,
    required this.message,
    required this.time,
    required this.unread,
    required this.avatar,
  });

  final String name;
  final String message;
  final String time;
  final int unread;
  final IconData avatar;
}

