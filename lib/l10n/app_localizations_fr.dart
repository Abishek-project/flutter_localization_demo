// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Démo de Localisation';

  @override
  String get welcome => 'Bienvenue!';

  @override
  String hello(String name) {
    return 'Bonjour $name!';
  }

  @override
  String counter(int count) {
    return 'Compteur: $count';
  }

  @override
  String get increment => 'Incrémenter';

  @override
  String get changeLanguage => 'Changer la Langue';

  @override
  String get settings => 'Paramètres';

  @override
  String get take => 'prendre';
}
