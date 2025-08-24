// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Localization Demo';

  @override
  String get welcome => 'Welcome!';

  @override
  String hello(String name) {
    return 'Hello $name!';
  }

  @override
  String counter(int count) {
    return 'Counter: $count';
  }

  @override
  String get increment => 'Increment';

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get settings => 'Settings';

  @override
  String get take => 'Taking';
}
