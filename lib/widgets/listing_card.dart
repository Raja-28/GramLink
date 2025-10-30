import 'package:flutter/material.dart';

/// A reusable card component for displaying various types of listings.
///
/// This card is designed to be configurable to show products, services, or
/// user profiles. [cite_start]It features a consistent shadow, border-radius, and layout.
class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.actionWidget, // This makes the card configurable
  });

  /// The URL for the main image of the listing.
  final String imageUrl;

  /// The primary text, like the product name or user name.
  final String title;

  /// The secondary text, like the price, category, or location.
  final String subtitle;

  /// The callback function triggered when the card is tapped.
  final VoidCallback onTap;

  /// An optional widget, typically a button, for a specific action[cite: 58].
  final Widget? actionWidget;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      // The card provides the consistent shadow and border-radius.
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      clipBehavior: Clip.antiAlias, // Clips the child (InkWell) to the rounded shape
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image section
            AspectRatio(
              aspectRatio: 16 / 10,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                // Shows a loading indicator while the image is fetching
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                // Shows an icon if the image fails to load
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.broken_image, size: 40));
                },
              ),
            ),

            // Text and Action section
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Title and Subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: textTheme.bodyMedium?.copyWith(color: colorScheme.secondary),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  // Conditionally display the action widget if it's provided
                  if (actionWidget != null) ...[
                    const SizedBox(width: 8),
                    actionWidget!,
                  ]
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}