import 'package:findmyhome/screens/main_navigation.dart';
import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: const Text('Favorites'),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          MainNavigation.of(context)?.changeTab(0);
        },
      ),
    ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _FavoriteItem(
            image:
                'https://images.unsplash.com/photo-1568605114967-8130f3a36994',
            title: 'Modern Apartment in City',
            subtitle: '2 beds • 2 baths • 1,200 sqft',
          ),
          _FavoriteItem(
            image:
                'https://images.unsplash.com/photo-1570129477492-45c003edd2be',
            title: 'Cozy House in Suburbia',
            subtitle: '3 beds • 2 baths • 1,800 sqft',
          ),
          _FavoriteItem(
            image:
                'https://images.unsplash.com/photo-1502673530728-f79b4cab31b1',
            title: 'Studio Loft in Downtown',
            subtitle: '1 bed • 1 bath • 800 sqft',
          ),
          _FavoriteItem(
            image:
                'https://images.unsplash.com/photo-1564013799919-ab600027ffc6',
            title: 'Spacious Family Home',
            subtitle: '4 beds • 3 baths • 2,500 sqft',
          ),
        ],
      ),
    );
  }
}

class _FavoriteItem extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const _FavoriteItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            image,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.favorite, color: Color(0xFF4F8A9D)),
      ),
    );
  }
}
