import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/splash/splash_screen.dart';
import 'providers/language_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the provider to get the AsyncValue for the locale.
    final localeAsyncValue = ref.watch(languageProvider);

    // Use .when to handle the loading, data, and error states gracefully.
    return localeAsyncValue.when(
      // --- DATA STATE ---
      // This is shown when the language has been successfully loaded.
      data: (locale) => MaterialApp(
        title: 'GramLink',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.green,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.grey[200],
          ),
        ),
        locale: locale,
        supportedLocales: const [
          Locale('en', ''), // English
          Locale('ta', ''), // Tamil
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const SplashScreen(),
      ),
      // --- LOADING STATE ---
      // This is shown briefly when the app first starts and is loading
      // the saved language from the device.
      loading: () => const MaterialApp(
        home: Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
      // --- ERROR STATE ---
      // This is shown if there's an error loading the language.
      error: (err, stack) => MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Error loading language: $err'),
          ),
        ),
      ),
    );
  }
}

