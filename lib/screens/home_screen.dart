import 'package:flutter/material.dart';
import 'property_detail_screen.dart';
import 'upload_property_screen.dart';
import 'search_filter_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FIND MYHOME'),
        actions: [
          // ✅ ICON PROFIL (KANAN ATAS)
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) => const _ProfileMenu(),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 SEARCH BAR
            GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SearchFilterScreen(),
                ),
              );
            },
            child: AbsorbPointer(
              child: TextField(
                decoration: const InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: 'Search for properties',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

            const SizedBox(height: 24),

            // 🔠 EXPLORE TITLE
            const Text(
              'Explore',
              style: TextStyle(
                fontFamily: 'PlayfairDisplay',
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            // 🏠 PROPERTY LISTINGS CARD
            _MenuCard(
              image:
                  'https://images.unsplash.com/photo-1568605114967-8130f3a36994',
              title: 'Property Listings',
              subtitle:
                  'Browse through a wide range of properties available for sale or rent.',
              buttonText: 'View Listings',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PropertyDetailScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // ➕ UPLOAD PROPERTY CARD
            _MenuCard(
              image:
                  'https://images.unsplash.com/photo-1505691938895-1758d7feb511',
              title: 'Upload Your Property',
              subtitle:
                  'List your property for sale or rent and reach potential buyers or tenants.',
              buttonText: 'Upload Property',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const UploadPropertyScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// 🧩 CARD COMPONENT (TIDAK DIUBAH)
class _MenuCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onTap;

  const _MenuCard({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🖼 IMAGE
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.network(
              image,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 12),

                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(120, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    child: Text(buttonText),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 👤 PROFILE MENU (DITAMBAHKAN – BUKAN GANTI)
class _ProfileMenu extends StatelessWidget {
  const _ProfileMenu();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Color(0xFF4F8A9D),
            child: Icon(Icons.person, color: Colors.white, size: 32),
          ),

          const SizedBox(height: 12),

          // dummy dulu, nanti bisa dari database
          const Text(
            'User Name',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const Text('user@email.com', style: TextStyle(color: Colors.grey)),

          const SizedBox(height: 20),

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Account Information'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
