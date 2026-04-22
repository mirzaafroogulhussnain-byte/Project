import 'package:flutter/material.dart';

import '../app_shared.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppWallpaper(
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(22)),
                child: Image(
                  image: AssetImage('assets/images/logo.png'),
                  width: 160,
                  height: 160,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 14),
              Text(
                'The Shope Zone',
                style: TextStyle(
                  color: Color(0xFF1E3A8A),
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  shadows: [
                    Shadow(
                      color: Color(0x332563EB),
                      offset: Offset(0, 2),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Premium Electronics Accessories',
                style: TextStyle(color: Color(0xFF334155)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

