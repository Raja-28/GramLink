import 'package:flutter/material.dart';
import '../../jobs/screens/job_board_screen.dart';
import '../../rentals/screens/rental_marketplace_screen.dart';
import '../../agriculture/screens/vivasayam_dashboard_screen.dart'; // <-- 1. Import the new agri dashboard

/// The User Profile screen, which acts as a digital identity and reputation hub.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bool hasSkillsProfile = true;

    // The MainScaffold now provides the AppBar for this screen.
    return DefaultTabController(
      length: 3, // My Listings, My Orders, Settings
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const ProfileHeader(),
                  const SizedBox(height: 24),
                  const VouchesSection(),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildHubsSection(context),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  if (hasSkillsProfile) const SkillProfileSection(),
                ],
              ),
            ),
          ];
        },
        body: const Column(
          children: [
            TabBar(
              tabs: [
                Tab(text: 'My Listings'),
                Tab(text: 'My Orders'),
                Tab(text: 'Settings'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Center(child: Text('Active and past P2P listings')),
                  Center(child: Text('History of all storefront purchases')),
                  Center(child: Text('Edit profile, change language, etc.')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper widget for the Hubs navigation section.
  Widget _buildHubsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Hubs',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          // Jobs Hub Navigation Card
          Card(
            child: ListTile(
              leading: const Icon(Icons.work_outline),
              title: const Text('Local Jobs (Velai)'),
              subtitle: const Text('Find work or hire skilled workers'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const JobBoardScreen()),
                );
              },
            ),
          ),
          // Rentals Hub Navigation Card
          Card(
            child: ListTile(
              leading: const Icon(Icons.storefront_outlined),
              title: const Text('Rentals (Vaadagai)'),
              subtitle: const Text('Rent farm equipment and other items'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const RentalMarketplaceScreen()),
                );
              },
            ),
          ),
          // --- 2. NEW: Agriculture Hub Navigation Card ---
          Card(
            child: ListTile(
              leading: const Icon(Icons.eco_outlined),
              title: const Text('Agriculture (Vivasayam)'),
              subtitle: const Text('Mandi prices, livestock, and info'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // 3. Navigate to the VivasayamDashboardScreen when tapped.
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const VivasayamDashboardScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ... (The rest of the widgets: ProfileHeader, VouchesSection, SkillProfileSection remain the same)

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const String userName = "Ravi Kumar";
    const String userVillage = "Vellore";
    const int trustScore = 85;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(userName, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                Text(userVillage, style: theme.textTheme.bodyLarge),
              ],
            ),
          ),
          SizedBox(
            width: 80,
            height: 80,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: trustScore / 100,
                  strokeWidth: 8,
                  backgroundColor: Colors.grey.shade300,
                  valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                ),
                Center(child: Text('$trustScore', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class VouchesSection extends StatelessWidget {
  const VouchesSection({super.key});
  @override
  Widget build(BuildContext context) {
    final List<String> vouchers = ['Sita', 'Kumar', 'Anjali', 'Vijay', 'Priya'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text('Vouched for by...', style: Theme.of(context).textTheme.titleMedium),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 70,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemCount: vouchers.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: Column(
                  children: [
                    CircleAvatar(radius: 25, child: Text(vouchers[index][0])),
                    const SizedBox(height: 4),
                    Text(vouchers[index]),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class SkillProfileSection extends StatelessWidget {
  const SkillProfileSection({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const String bio = "Experienced plumber with over 10 years of work in residential and commercial buildings.";
    final List<String> skills = ['Plumbing', 'Electrician', 'Pipe Fitting'];
    final List<String> portfolioImages = [
      'assets/portfolioimages/work1.png',
      'assets/portfolioimages/work2.png',
      'assets/portfolioimages/work3.png',
    ];
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Worker Profile", style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(bio, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8.0,
            runSpacing: 4.0,
            children: skills.map((skill) => Chip(label: Text(skill))).toList(),
          ),
          const SizedBox(height: 16),
          Text("Portfolio", style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: portfolioImages.length,
              itemBuilder: (context, index) {
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    portfolioImages[index],
                    width: 150,
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

