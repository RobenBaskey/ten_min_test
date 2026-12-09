import 'package:material_ui/material_ui.dart';

/// Locale setup shared by `main()` and the language menu.
abstract final class AppLocales {
  static const Locale en = Locale('en');
  static const Locale bn = Locale('bn');

  static const List<Locale> supported = [en, bn];
  static const Locale fallback = en;
  static const String path = 'assets/translations';
}
