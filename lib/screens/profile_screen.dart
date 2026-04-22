import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        CircleAvatar(
          radius: 45,
          backgroundColor: Color(0xFF1F2937),
          child: Icon(Icons.person, size: 44, color: Color(0xFFDBEAFE)),
        ),
        SizedBox(height: 12),
        Center(
          child: Text(
            'Premium Member',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
        ),
        SizedBox(height: 6),
        Center(child: Text('member@theshopezone.com')),
        SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: Icon(Icons.local_shipping_outlined),
            title: Text('Track Orders'),
            subtitle: Text('Live updates for every premium delivery'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.headphones_outlined),
            title: Text('Tech Preferences'),
            subtitle: Text('Personalize your electronics recommendations'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.settings_outlined),
            title: Text('Account Settings'),
            subtitle: Text('Manage profile, payment and security'),
          ),
        ),
      ],
    );
  }
}

