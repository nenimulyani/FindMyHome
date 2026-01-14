import 'package:flutter/material.dart';

class SearchFilterScreen extends StatefulWidget {
  const SearchFilterScreen({super.key});

  @override
  State<SearchFilterScreen> createState() => _SearchFilterScreenState();
}

class _SearchFilterScreenState extends State<SearchFilterScreen> {
  bool isSell = true;
  double price = 500000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search & Filter'),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 📍 LOCATION
            const Text(
              'Location',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Location',
              ),
            ),

            const SizedBox(height: 20),

            // 💲 PRICE RANGE
            const Text(
              'Price Range',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Slider(
              value: price,
              min: 100000,
              max: 2000000,
              divisions: 20,
              label: '\$${price.toInt()}',
              onChanged: (value) {
                setState(() {
                  price = value;
                });
              },
            ),

            const SizedBox(height: 16),

            // 🔁 SELL / RENT
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isSell = true),
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: isSell
                            ? const Color(0xFF4F8A9D)
                            : const Color(0xFFF1F3F5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          'Sell',
                          style: TextStyle(
                            color: isSell ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isSell = false),
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: !isSell
                            ? const Color(0xFF4F8A9D)
                            : const Color(0xFFF1F3F5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          'Rent',
                          style: TextStyle(
                            color: !isSell ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(),

            // 🔘 APPLY BUTTON
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Filter applied'),
                  ),
                );
              },
              child: const Text('Apply Filters'),
            ),
          ],
        ),
      ),
    );
  }
}
