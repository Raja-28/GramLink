import 'package:flutter/material.dart';
import '../../../widgets/listing_card.dart';
import 'item_rental_page.dart'; // <-- 1. Import the new details screen

/// The main screen for the Vaadagai (Rentals) Hub, allowing users to
/// browse and rent available items.
class RentalMarketplaceScreen extends StatelessWidget {
  const RentalMarketplaceScreen({super.key});

  // Dummy data representing items available for rent.
  static final List<Map<String, String>> _dummyRentals = [
    {'name': 'Tractor', 'price': '₹1200/day', 'owner': 'K. Ganesan', 'imageUrl': 'https://placehold.co/600x400/orange/white?text=Tractor'},
    {'name': 'Event Chairs (50)', 'price': '₹500/day', 'owner': 'S. Priya', 'imageUrl': 'https://placehold.co/600x400/blue/white?text=Chairs'},
    {'name': 'Water Pump', 'price': '₹300/day', 'owner': 'R. Murugan', 'imageUrl': 'https://placehold.co/600x400/cyan/white?text=Pump'},
    {'name': 'Power Tiller', 'price': '₹800/day', 'owner': 'K. Ganesan', 'imageUrl': 'https://placehold.co/600x400/red/white?text=Tiller'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rentals (Vaadagai)'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Two items per row
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          childAspectRatio: 0.75, // Adjust for a taller card look
        ),
        itemCount: _dummyRentals.length,
        itemBuilder: (context, index) {
          final item = _dummyRentals[index];
          return ListingCard(
            title: item['name']!,
            subtitle: '${item['price']!} - by ${item['owner']}',
            imageUrl: item['imageUrl']!,
            // --- 2. UPDATED: onTap now navigates to the details page ---
            onTap: () {
              Navigator.of(context).push(
                // For now, it navigates to the generic page. In a real app,
                // you would pass an item ID to fetch specific data.
                MaterialPageRoute(builder: (_) => const ItemRentalPage()),
              );
            },
          );
        },
      ),
    );
  }
}

