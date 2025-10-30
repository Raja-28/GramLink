import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Import the provider we created
import '../../../providers/language_provider.dart';

/// A widget for selecting the application language.
/// It listens to [languageProvider] and allows switching between English & Tamil.
class LanguageSelectionWidget extends ConsumerWidget {
  const LanguageSelectionWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch provider → gives AsyncValue<Locale>
    final currentLocaleAsync = ref.watch(languageProvider);

    // Extract current language code safely (default: 'ta')
    final currentCode =
        currentLocaleAsync.asData?.value.languageCode ?? 'ta';

    return Column(
      children: [
        Text(
          'Choose your language / உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்',
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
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

  /// Helper to build a language choice chip
  Widget _buildLanguageChip({
    required BuildContext context,
    required WidgetRef ref,
    required String label,
    required String code,
    required String currentCode,
  }) {
    final isSelected = currentCode == code;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) async {
        if (selected) {
          await ref.read(languageProvider.notifier).setLanguage(code);
          debugPrint('Global language set to: $code');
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
