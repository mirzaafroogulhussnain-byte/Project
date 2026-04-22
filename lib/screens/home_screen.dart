import 'dart:async';

import 'package:flutter/material.dart';

import '../app_shared.dart';
import 'widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.products,
    required this.orderCount,
    required this.onAdd,
  });

  final List<Product> products;
  final int orderCount;
  final ValueChanged<Product> onAdd;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<_BannerItem> _banners = const [
    _BannerItem(
      title: 'Mouse Deals',
      subtitle: 'High precision mouse for gaming and office setup.',
      image: 'https://images.unsplash.com/photo-1527814050087-3793815479db?w=900',
    ),
    _BannerItem(
      title: 'Keyboard Premium',
      subtitle: 'Mechanical and wireless keyboards for smooth typing.',
      image: 'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=900',
    ),
    _BannerItem(
      title: 'Smart Watches',
      subtitle: 'Stylish watches for health, notifications and fitness.',
      image: 'https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=900',
    ),
    _BannerItem(
      title: 'Laptop Essentials',
      subtitle: 'Laptop accessories to boost speed and productivity.',
      image: 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=900',
    ),
    _BannerItem(
      title: 'Speaker Collection',
      subtitle: 'Powerful speakers for premium sound experience.',
      image: 'https://images.unsplash.com/photo-1589003077984-894e133dabab?w=900',
    ),
  ];

  late final PageController _pageController;
  Timer? _bannerTimer;
  int _bannerIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1);
    _bannerTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!_pageController.hasClients) return;
      final next = (_bannerIndex + 1) % _banners.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'The Shope Zone',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.4,
                color: Color(0xFF1E3A8A),
                shadows: [
                  Shadow(
                    color: Color(0x332563EB),
                    offset: Offset(0, 2),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFE0E7FF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${widget.orderCount} selected',
              style: const TextStyle(
                color: Color(0xFF1E3A8A),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 235,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _banners.length,
            onPageChanged: (index) => setState(() => _bannerIndex = index),
            itemBuilder: (context, index) {
              final banner = _banners[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 1),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFFFFFF), Color(0xFFEFF6FF)],
                  ),
                  border: Border.all(color: const Color(0xFFBFDBFE)),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x142563EB),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -40,
                      left: -40,
                      child: Container(
                        width: 150,
                        height: 150,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [Color(0x662563EB), Color(0x00FFFFFF)],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -50,
                      right: -50,
                      child: Container(
                        width: 190,
                        height: 190,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [Color(0x3347B0FF), Color(0x00FFFFFF)],
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                banner.title,
                                style: const TextStyle(
                                  color: Color(0xFF1E3A8A),
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                banner.subtitle,
                                style: const TextStyle(color: Color(0xFF475569)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.network(
                            banner.image,
                            width: 130,
                            height: 170,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 8,
              width: _bannerIndex == index ? 22 : 8,
              decoration: BoxDecoration(
                color: _bannerIndex == index
                    ? const Color(0xFF2563EB)
                    : const Color(0xFFBFDBFE),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search electronic accessories',
            prefixIcon: const Icon(Icons.search_rounded),
            fillColor: const Color(0xFFF8FBFF),
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Trending Now',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 275,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: widget.products.length,
            separatorBuilder: (_, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) => HorizontalProductCard(
              product: widget.products[index],
              onAdd: widget.onAdd,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: const [
              Text(
                'Follow The Shope Zone',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E3A8A),
                ),
              ),
              SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  FooterLinkChip(label: 'Facebook', value: 'facebook.com/theshopezone'),
                  FooterLinkChip(label: 'Instagram', value: 'instagram.com/theshopezone'),
                  FooterLinkChip(label: 'Website', value: 'www.theshopezone.com'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BannerItem {
  const _BannerItem({required this.title, required this.subtitle, required this.image});

  final String title;
  final String subtitle;
  final String image;
}

