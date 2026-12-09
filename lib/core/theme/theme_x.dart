import 'package:material_ui/material_ui.dart';

import 'app_spacing.dart';
import 'notice_palette.dart';

/// Short access to the theme from widgets: `context.spacing.md`,
/// `context.colors.primary`, `context.palette.unreadAccent`.
extension ThemeX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  AppSpacing get spacing =>
      Theme.of(this).extension<AppSpacing>() ?? const AppSpacing();
  NoticePalette get palette => Theme.of(this).extension<NoticePalette>()!;
}
