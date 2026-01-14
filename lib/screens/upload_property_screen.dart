import 'package:flutter/material.dart';
import 'main_navigation.dart';

class UploadPropertyScreen extends StatefulWidget {
  const UploadPropertyScreen({super.key});

  @override
  State<UploadPropertyScreen> createState() => _UploadPropertyScreenState();
}

class _UploadPropertyScreenState extends State<UploadPropertyScreen> {
  bool isSell = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: const Text('Upload Property'),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          MainNavigation.of(context)?.changeTab(0);
        },
      ),
    ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼 PROPERTY PHOTO
            const Text(
              'Property Photo',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Container(
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F3F5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Center(
                child: Text(
                  'Upload Photo',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 🏠 PROPERTY NAME
            const Text(
              'Property Name/Type',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(
                hintText: 'e.g. Modern Apartment',
              ),
            ),

            const SizedBox(height: 16),

            // 📍 LOCATION
            const Text(
              'Location',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(
                hintText: 'e.g. 123 Main St, Anytown',
              ),
            ),

            const SizedBox(height: 16),

            // 💲 PRICE
            const Text(
              'Price',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'e.g. \$500,000',
              ),
            ),

            const SizedBox(height: 16),

            // 🔁 SELL / RENT TOGGLE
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

            const SizedBox(height: 16),

            // 📝 DESCRIPTION
            const Text(
              'Description',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F3F5),
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.all(12),
              child: const TextField(
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 🚀 SUBMIT BUTTON
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Property submitted successfully'),
                  ),
                );
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
