import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/language_provider.dart';

/// A widget for selecting the application language.
/// It reads from and writes to the global languageProvider.
class LanguageSelectionWidget extends ConsumerWidget {
  const LanguageSelectionWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the provider to get the current language state.
    final selectedLanguageAsync = ref.watch(languageProvider);

    // Safely get the current language code, defaulting to 'ta' if loading/error.
    final currentCode = selectedLanguageAsync.maybeWhen(
      data: (locale) => locale.languageCode,
      orElse: () => 'ta',
    );


    return Column(
      children: [
        Text(
          'Choose your language / உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildLanguageChip(
              context: context,
              ref: ref,
              label: 'தமிழ் (Tamil)',
              code: 'ta',
              currentCode: currentCode,
            ),
            const SizedBox(width: 16),
            _buildLanguageChip(
              context: context,
              ref: ref,
              label: 'English',
              code: 'en',
              currentCode: currentCode,
            ),
          ],
        ),
      ],
    );
  }

  /// Helper method to create a styled choice chip for a language.
  Widget _buildLanguageChip({
    required BuildContext context,
    required WidgetRef ref,
    required String label,
    required String code,
    required String currentCode,
  }) {
    final bool isSelected = currentCode == code;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) async {
        if (selected) {
          // Use the notifier to set the new language.
          await ref.read(languageProvider.notifier).setLanguage(code);
        }
      },
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      labelStyle: TextStyle(
        color: isSelected
            ? Theme.of(context).colorScheme.onPrimary
            : Theme.of(context).colorScheme.onSurface,
        fontWeight: FontWeight.bold,
      ),
      selectedColor: Theme.of(context).colorScheme.primary,
      backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
    );
  }
}
