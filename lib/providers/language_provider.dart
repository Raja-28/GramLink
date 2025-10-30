import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A Riverpod provider that asynchronously manages the application's current language (locale).
final languageProvider =
AsyncNotifierProvider<LanguageNotifier, Locale>(LanguageNotifier.new);

/// The Notifier class that holds and manages the asynchronous language state.
class LanguageNotifier extends AsyncNotifier<Locale> {
  static const String _languagePrefKey = 'languageCode';

  @override
  Future<Locale> build() async {
    // Load saved locale when provider initializes
    final prefs = await SharedPreferences.getInstance();
    final savedCode = prefs.getString(_languagePrefKey) ?? 'ta';
    return Locale(savedCode);
  }

  /// Updates the application's locale and saves it.
  Future<void> setLanguage(String languageCode) async {
    // Optimistically update state
    state = AsyncValue.data(Locale(languageCode));

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languagePrefKey, languageCode);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}
