import 'package:flutter/material.dart';
import 'package:flutter_localization_demo/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();

  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale; // Changed: null means use device locale

  // Method to get device locale or fallback
  Locale _getInitialLocale() {
    // Get device locale
    final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;

    // Supported locales
    const supportedLanguages = ['en', 'fr'];

    // Check if device language is supported
    if (supportedLanguages.contains(deviceLocale.languageCode)) {
      return Locale(deviceLocale.languageCode);
    }

    // Fallback to English if device language not supported
    return const Locale('en');
  }

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Localization Demo',

      // Three options for locale:

      // Option 1: Use device locale automatically (recommended)
      // locale: null, // Remove this line or set to null

      // Option 2: Use device locale with manual override capability
      locale: _locale, // null = device locale, otherwise use selected locale
      // Option 3: Always start with device-detected locale
      // locale: _locale ?? _getInitialLocale(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // English

        Locale('fr'), // French
      ],
      home: SettingsPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Display current locale for debugging
    final currentLocale = Localizations.localeOf(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.settings),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Debug info - remove in production
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Current Language: ${currentLocale.languageCode.toUpperCase()}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 20),

            Text(
              AppLocalizations.of(context)!.changeLanguage,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildLanguageOption(context, 'English', const Locale('en')),

            _buildLanguageOption(context, 'Français', const Locale('fr')),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    String language,
    Locale locale,
  ) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        title: Text(language),
        trailing: Radio<Locale>(
          value: locale,
          groupValue: Localizations.localeOf(context),
          onChanged: (Locale? value) {
            if (value != null) {
              MyApp.of(context)?.setLocale(value);
            }
          },
        ),
        onTap: () {
          MyApp.of(context)?.setLocale(locale);
        },
      ),
    );
  }
}
