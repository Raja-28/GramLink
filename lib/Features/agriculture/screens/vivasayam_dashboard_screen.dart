import 'package:flutter/material.dart';

/// The main dashboard for the Vivasayam (Agriculture) Hub.
class VivasayamDashboardScreen extends StatelessWidget {
  const VivasayamDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agriculture Hub (Vivasayam)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Mandi Price Widget
            _buildMandiPriceWidget(context),
            const SizedBox(height: 24),

            // 2. Livestock Marketplace Section
            _buildLivestockMarketplace(context),
            const SizedBox(height: 24),

            // 3. Filtered Information Feed Section
            _buildFilteredInfoFeed(context),
          ],
        ),
      ),
    );
  }

  /// A widget that displays a carousel of current wholesale crop prices.
  Widget _buildMandiPriceWidget(BuildContext context) {
    // Dummy data for crop prices
    final List<Map<String, String>> cropPrices = [
      {'crop': 'Tomato', 'price': '₹25/kg'},
      {'crop': 'Onion', 'price': '₹30/kg'},
      {'crop': 'Rice (Ponni)', 'price': '₹1200/bag'},
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Today\'s Mandi Prices',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 50,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: cropPrices.length,
                itemBuilder: (context, index) {
                  final item = cropPrices[index];
                  return Chip(
                    label: Text('${item['crop']}: ${item['price']}'),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(width: 8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// A section that displays a list of livestock for sale.
  Widget _buildLivestockMarketplace(BuildContext context) {
    // Dummy data for livestock
    final List<Map<String, String>> livestock = [
      {'name': 'Jersey Cow', 'age': '2 years', 'price': '₹50,000'},
      {'name': 'Goat', 'age': '1 year', 'price': '₹8,000'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Livestock Marketplace',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: livestock.length,
          itemBuilder: (context, index) {
            final animal = livestock[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.pets),
                title: Text(animal['name']!),
                subtitle: Text('Age: ${animal['age']}'),
                trailing: Text(animal['price']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            );
          },
        ),
      ],
    );
  }

  /// A section that displays a filtered view of agriculture-related announcements.
  Widget _buildFilteredInfoFeed(BuildContext context) {
    // Dummy data for announcements
    final List<Map<String, String>> announcements = [
      {'title': 'New Government Subsidy for Seeds', 'date': 'Sep 10, 2025'},
      {'title': 'Pest Control Workshop', 'date': 'Sep 08, 2025'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Information Feed (Agri)',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: announcements.length,
          itemBuilder: (context, index) {
            final post = announcements[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.campaign),
                title: Text(post['title']!),
                subtitle: Text('Posted on: ${post['date']}'),
              ),
            );
          },
        ),
      ],
    );
  }
}
