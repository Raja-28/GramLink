import 'package:flutter/material.dart';

/// A reusable primary button for major actions, as defined in the design system.
///
/// It is a full-width button with a solid primary background color and white text,
/// ensuring it stands out as the main call-to-action on a screen.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  /// The text to display on the button.
  final String text;

  /// The callback function that is triggered when the button is pressed.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // Using SizedBox to make the button full-width, as specified.
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          // Uses the app's primaryBrandColor from the theme[cite: 259, 263].
          backgroundColor: Theme.of(context).colorScheme.primary,
          // Ensures the text color is white or another contrasting color.
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}