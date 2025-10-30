import 'package:flutter/material.dart';

/// The Community Hub screen, featuring official announcements and urgent SOS alerts.
/// This screen uses a TabBar to separate the two types of content.
class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // DefaultTabController simplifies the management of the TabBar and TabBarView.
    return DefaultTabController(
      length: 2, // We have two tabs: Announcements and SOS Alerts.
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Community Hub'),
          // The TabBar is placed in the 'bottom' property of the AppBar.
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Announcements'),
              Tab(text: 'SOS Alerts'),
            ],
          ),
        ),
        // TabBarView contains the content for each tab.
        body: const TabBarView(
          children: [
            // The content for the first tab.
            AnnouncementsFeed(),
            // The content for the second tab.
            SOSAlertsFeed(),
          ],
        ),
      ),
    );
  }
}

/// A widget that displays a feed of regular community announcements.
class AnnouncementsFeed extends StatelessWidget {
  const AnnouncementsFeed({super.key});

  @override
  Widget build(BuildContext context) {
    // In a real app, this data would come from a backend API.
    final List<Map<String, String>> announcements = [
      {'title': 'Village Panchayat Meeting', 'date': 'Sep 12, 2025', 'body': 'A meeting will be held to discuss water supply issues.'},
      {'title': 'Power Outage Schedule', 'date': 'Sep 11, 2025', 'body': 'Maintenance work will cause a power outage from 10 AM to 2 PM.'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: announcements.length,
      itemBuilder: (context, index) {
        final post = announcements[index];
        return AnnouncementCard(
          title: post['title']!,
          date: post['date']!,
          body: post['body']!,
        );
      },
    );
  }
}

/// A widget that displays a feed of urgent SOS alerts with a distinct design.
class SOSAlertsFeed extends StatelessWidget {
  const SOSAlertsFeed({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> alerts = [
      {'title': 'URGENT: Missing Child', 'date': 'Sep 10, 2025', 'body': 'A 5-year-old child, last seen near the river. Please report any information.'},
      {'title': 'WARNING: Heavy Rainfall Expected', 'date': 'Sep 9, 2025', 'body': 'Flash flood warning in effect for the next 24 hours.'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: alerts.length,
      itemBuilder: (context, index) {
        final post = alerts[index];
        return AnnouncementCard(
          title: post['title']!,
          date: post['date']!,
          body: post['body']!,
          isUrgent: true, // This flag triggers the special styling.
        );
      },
    );
  }
}

/// A reusable card widget to display a single announcement or alert.
class AnnouncementCard extends StatelessWidget {
  const AnnouncementCard({
    super.key,
    required this.title,
    required this.date,
    required this.body,
    this.isUrgent = false,
  });

  final String title;
  final String date;
  final String body;
  final bool isUrgent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = isUrgent ? Colors.red.shade50 : theme.cardColor;
    final iconColor = isUrgent ? theme.colorScheme.error : theme.colorScheme.secondary;

    return Card(
      color: cardColor,
      margin: const EdgeInsets.only(bottom: 16.0),
      // The urgent posts have a distinct, attention-grabbing design.
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
        side: isUrgent
            ? BorderSide(color: theme.colorScheme.error, width: 1.5)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isUrgent ? Icons.warning_amber_rounded : Icons.campaign_rounded,
                  color: iconColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              date,
              style: theme.textTheme.bodySmall,
            ),
            const Divider(height: 24),
            Text(
              body,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
