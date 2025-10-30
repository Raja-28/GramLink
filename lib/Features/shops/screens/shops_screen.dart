import 'package:flutter/material.dart';
import '../../../widgets/listing_card.dart';
import 'shop_details_screen.dart'; // <-- 1. Import the new details screen

/// A screen that displays a list of all local businesses with storefronts.
class ShopsScreen extends StatelessWidget {
  const ShopsScreen({super.key});

  // In a real app, this data would come from a backend API.
  static const List<Map<String, String>> _dummyShops = [
    {
      'name': 'Murugan Groceries',
      'category': 'Grocery',
      'imageUrl': 'https://placehold.co/600x400/green/white?text=Groceries',
    },
    {
      'name': 'Annan Hotel',
      'category': 'Hotel',
      'imageUrl': 'https://placehold.co/600x400/orange/white?text=Food',
    },
    {
      'name': 'Kumar Medicals',
      'category': 'Pharmacy',
      'imageUrl': 'https://placehold.co/600x400/blue/white?text=Medicals',
    },
    {
      'name': 'Lakshmi Textiles',
      'category': 'Clothing',
      'imageUrl': 'https://placehold.co/600x400/purple/white?text=Textiles',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shops'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _dummyShops.length,
        itemBuilder: (context, index) {
          final shop = _dummyShops[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: ListingCard(
              title: shop['name']!,
              subtitle: shop['category']!,
              imageUrl: shop['imageUrl']!,
              // --- 2. UPDATED: onTap now navigates to the details screen ---
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ShopDetailsScreen(
                      // Pass the shop's data to the details screen
                      shopName: shop['name']!,
                      shopCategory: shop['category']!,
                      shopImageUrl: shop['imageUrl']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

