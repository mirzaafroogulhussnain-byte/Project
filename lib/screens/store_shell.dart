import 'package:flutter/material.dart';

import '../app_shared.dart';
import 'categories_screen.dart';
import 'home_screen.dart';
import 'messages_screen.dart';
import 'order_history_screen.dart';
import 'orders_screen.dart';
import 'payment_screen.dart';
import 'products_screen.dart';
import 'profile_screen.dart';

class StoreShell extends StatefulWidget {
  const StoreShell({super.key});

  @override
  State<StoreShell> createState() => _StoreShellState();
}

class _StoreShellState extends State<StoreShell> {
  int _selectedIndex = 0;
  final List<OrderItem> _orders = [];
  final List<CompletedOrder> _orderHistory = [];

  final List<Product> _products = const [
    Product(
      name: 'ProBook Wireless Keyboard',
      brand: 'KeyMaster',
      price: 9999,
      category: 'Keyboards',
      image: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=900',
      rating: 4.8,
    ),
    Product(
      name: 'Pulse Precision Mouse',
      brand: 'NovaTech',
      price: 7499,
      category: 'Mouse',
      image: 'https://images.unsplash.com/photo-1527814050087-3793815479db?w=900',
      rating: 4.7,
    ),
    Product(
      name: 'Studio ANC Headphones',
      brand: 'SoundArc',
      price: 18999,
      category: 'Headphones',
      image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=900',
      rating: 4.9,
    ),
    Product(
      name: 'AeroFit True Earbuds',
      brand: 'AirTone',
      price: 11999,
      category: 'Earbuds',
      image: 'https://images.unsplash.com/photo-1588423771073-b8903fbb85b5?w=900',
      rating: 4.6,
    ),
    Product(
      name: 'BoomCube Bluetooth Speaker',
      brand: 'BeatCore',
      price: 14999,
      category: 'Speakers',
      image: 'https://images.unsplash.com/photo-1589003077984-894e133dabab?w=900',
      rating: 4.8,
    ),
    Product(
      name: 'Ergo Cooling Laptop Stand',
      brand: 'LiftLab',
      price: 5499,
      category: 'Laptop Accessories',
      image: 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=900',
      rating: 4.5,
    ),
    Product(
      name: 'FastCharge USB-C Hub',
      brand: 'Portix',
      price: 8499,
      category: 'Accessories',
      image: 'https://images.unsplash.com/photo-1625842268584-8f3296236761?w=900',
      rating: 4.7,
    ),
    Product(
      name: 'Zen Pro Smart Watch',
      brand: 'PulseWear',
      price: 15999,
      category: 'Smart Watches',
      image: 'https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=900',
      rating: 4.8,
    ),
    Product(
      name: 'EdgeFit Smart Watch',
      brand: 'TrackOn',
      price: 12999,
      category: 'Smart Watches',
      image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=900',
      rating: 4.7,
    ),
    Product(
      name: 'Stream HD Web Camera',
      brand: 'ViewMax',
      price: 6999,
      category: 'Accessories',
      image: 'https://images.unsplash.com/photo-1587825140708-dfaf72ae4b04?w=900',
      rating: 4.6,
    ),
    Product(
      name: 'Nitro RGB Gaming Keyboard',
      brand: 'GlideKeys',
      price: 11999,
      category: 'Keyboards',
      image: 'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=900',
      rating: 4.8,
    ),
  ];

  void _addToOrders(Product product) {
    final idx = _orders.indexWhere((element) => element.product.name == product.name);
    setState(() {
      if (idx >= 0) {
        _orders[idx] = _orders[idx].copyWith(quantity: _orders[idx].quantity + 1);
      } else {
        _orders.add(OrderItem(product: product, quantity: 1));
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} added to orders & payment')),
    );
  }

  void _decreaseOrder(OrderItem item) {
    final idx = _orders.indexOf(item);
    if (idx < 0) return;
    setState(() {
      final qty = _orders[idx].quantity - 1;
      if (qty <= 0) {
        _orders.removeAt(idx);
      } else {
        _orders[idx] = _orders[idx].copyWith(quantity: qty);
      }
    });
  }

  int get _orderCount => _orders.fold(0, (sum, e) => sum + e.quantity);
  int get _totalAmount => _orders.fold(0, (sum, e) => sum + (e.product.price * e.quantity));

  void _placeOrder() {
    if (_orders.isEmpty) return;
    setState(() {
      _orderHistory.insert(
        0,
        CompletedOrder(
          id: '#ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
          items: List<OrderItem>.from(_orders),
          total: _totalAmount,
          dateTime: DateTime.now(),
          status: 'Paid',
        ),
      );
      _orders.clear();
      _selectedIndex = 5;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order placed successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(products: _products, orderCount: _orderCount, onAdd: _addToOrders),
      CategoriesScreen(products: _products, onAdd: _addToOrders),
      ProductsScreen(products: _products, onAdd: _addToOrders),
      OrdersScreen(items: _orders, onIncrement: (i) => _addToOrders(i.product), onDecrement: _decreaseOrder),
      PaymentScreen(items: _orders, total: _totalAmount, onPayNow: _placeOrder),
      OrderHistoryScreen(history: _orderHistory),
      const MessagesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: AppWallpaper(child: SafeArea(child: pages[_selectedIndex])),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) => setState(() => _selectedIndex = value),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          const NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Categories'),
          NavigationDestination(
            icon: Badge(
              label: Text('$_orderCount'),
              isLabelVisible: _orderCount > 0,
              child: const Icon(Icons.storefront_outlined),
            ),
            label: 'Products',
          ),
          NavigationDestination(
            icon: Badge(
              label: Text('$_orderCount'),
              isLabelVisible: _orderCount > 0,
              child: const Icon(Icons.inventory_2_outlined),
            ),
            label: 'Orders',
          ),
          const NavigationDestination(icon: Icon(Icons.payment_outlined), label: 'Payment'),
          const NavigationDestination(icon: Icon(Icons.history_toggle_off_rounded), label: 'History'),
          const NavigationDestination(icon: Icon(Icons.chat_bubble_outline_rounded), label: 'Messages'),
          const NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

