import 'package:flutter/material.dart';
import 'create_sell_listing_screen.dart';
import 'create_service_offer_screen.dart';
import 'create_group_buy_screen.dart';
import '../../rides/screens/ride_booking_screen.dart'; // <-- 1. Import the real ride booking screen

// --- REMOVED: The final placeholder class is now gone from this file. ---

/// A full-screen modal that allows users to choose what kind of action they want to initiate.
class CreateListingLauncherScreen extends StatelessWidget {
  const CreateListingLauncherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('What would you like to do?'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Book a Ride Option ---
              _buildCreationOption(
                context,
                icon: Icons.local_taxi_outlined,
                title: 'Book a Ride (Savaari)',
                description: 'Find a local driver for a quick and easy trip.',
                onTap: () {
                  // 2. UPDATED: Now navigates to the real ride booking screen.
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RideBookingScreen()));
                },
              ),
              const SizedBox(height: 16),
              // --- Existing Options ---
              _buildCreationOption(
                context,
                icon: Icons.sell_outlined,
                title: 'Sell an Item',
                description: 'Offer produce, crafts, or other goods to your neighbors.',
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CreateSellListingScreen()));
                },
              ),
              const SizedBox(height: 16),
              _buildCreationOption(
                context,
                icon: Icons.miscellaneous_services_outlined,
                title: 'Offer a Service',
                description: 'Provide plumbing, tailoring, teaching, or other skilled services.',
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CreateServiceOfferScreen()));
                },
              ),
              const SizedBox(height: 16),
              _buildCreationOption(
                context,
                icon: Icons.group_add_outlined,
                title: 'Start a Group Buy',
                description: 'Organize bulk purchases for better prices on essential goods.',
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CreateGroupBuyScreen()));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper widget to build a consistent card for each creation option.
  Widget _buildCreationOption(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String description,
        required VoidCallback onTap,
      }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

