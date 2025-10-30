import 'package:flutter/material.dart';
import '../../../widgets/listing_card.dart';
import '../../../widgets/primary_button.dart';
import 'cart_screen.dart'; // <-- 1. Import the new cart screen

/// A screen that displays the details and product catalog for a single shop.
class ShopDetailsScreen extends StatelessWidget {
  const ShopDetailsScreen({
    super.key,
    required this.shopName,
    required this.shopCategory,
    required this.shopImageUrl,
  });

  final String shopName;
  final String shopCategory;
  final String shopImageUrl;

  // In a real app, this product data would be fetched from a backend API.
  static final List<Map<String, String>> _dummyProducts = [
    {'name': 'Fresh Tomatoes', 'price': '₹40/kg', 'imageUrl': 'https://placehold.co/600x400/red/white?text=Tomatoes'},
    {'name': 'Onions', 'price': '₹30/kg', 'imageUrl': 'https://placehold.co/600x400/purple/white?text=Onions'},
    {'name': 'Basmati Rice', 'price': '₹120/kg', 'imageUrl': 'https://placehold.co/600x400/grey/white?text=Rice'},
    {'name': 'Sunflower Oil', 'price': '₹150/L', 'imageUrl': 'https://placehold.co/600x400/yellow/black?text=Oil'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 200.0,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(shopName),
                background: Image.network(
                  shopImageUrl,
                  fit: BoxFit.cover,
                  color: Colors.black.withOpacity(0.4),
                  colorBlendMode: BlendMode.darken,
                ),
              ),
            ),
          ];
        },
        body: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: _dummyProducts.length,
          itemBuilder: (context, index) {
            final product = _dummyProducts[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: ListingCard(
                title: product['name']!,
                subtitle: product['price']!,
                imageUrl: product['imageUrl']!,
                onTap: () {
                  print('Tapped on ${product['name']}');
                },
                actionWidget: PrimaryButton(
                  text: "Add",
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product['name']} added to cart.'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: PrimaryButton(
          text: 'View Cart (2)', // TODO: Update count from state
          // --- 2. UPDATED: onPressed now navigates to the cart screen ---
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CartScreen()),
            );
          },
        ),
      ),
    );
  }
}

