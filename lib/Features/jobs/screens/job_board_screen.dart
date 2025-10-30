import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';

/// The main screen for the Velai (Jobs) Hub, displaying local job opportunities.
/// It features a tabbed interface to switch between finding work and finding workers.
class JobBoardScreen extends StatelessWidget {
  const JobBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // "Find Work" and "Find Workers"
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Local Jobs (Velai)'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Find Work'),
              Tab(text: 'Find Workers'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // Content for the "Find Work" tab
            FindWorkFeed(),
            // Content for the "Find Workers" tab
            Center(child: Text('A list of skilled workers available for hire will be shown here.')),
          ],
        ),
      ),
    );
  }
}

/// A widget that displays a feed of available job listings.
class FindWorkFeed extends StatelessWidget {
  const FindWorkFeed({super.key});

  // Dummy data representing available jobs. In a real app, this would be fetched.
  static final List<Map<String, String>> _dummyJobs = [
    {'title': 'Harvesting Help Needed', 'pay': '₹600/day', 'duration': '3 days', 'posterName': 'R. Murugan'},
    {'title': 'Shop Assistant', 'pay': '₹8000/month', 'duration': 'Full-Time', 'posterName': 'Annan Hotel'},
    {'title': 'Construction Laborer', 'pay': '₹750/day', 'duration': '1 week', 'posterName': 'S. Kumar'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: _dummyJobs.length,
      itemBuilder: (context, index) {
        final job = _dummyJobs[index];
        return JobListingCard(
          jobTitle: job['title']!,
          pay: job['pay']!,
          duration: job['duration']!,
          posterName: job['posterName']!,
        );
      },
    );
  }
}

/// A reusable card widget to display a single job listing.
class JobListingCard extends StatelessWidget {
  const JobListingCard({
    super.key,
    required this.jobTitle,
    required this.pay,
    required this.duration,
    required this.posterName,
  });

  final String jobTitle;
  final String pay;
  final String duration;
  final String posterName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster's Name and Photo
            Row(
              children: [
                const CircleAvatar(child: Icon(Icons.person)),
                const SizedBox(width: 8),
                Text(posterName, style: theme.textTheme.bodyLarge),
              ],
            ),
            const Divider(height: 24),
            // Job Title
            Text(jobTitle, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            // Pay and Duration info chips
            Row(
              children: [
                Chip(avatar: const Icon(Icons.currency_rupee), label: Text(pay)),
                const SizedBox(width: 8),
                Chip(avatar: const Icon(Icons.timer_outlined), label: Text(duration)),
              ],
            ),
            const SizedBox(height: 16),
            // Action Button
            PrimaryButton(
              text: 'Chat with Employer',
              onPressed: () {
                // TODO: Implement chat functionality
              },
            ),
          ],
        ),
      ),
    );
  }
}
