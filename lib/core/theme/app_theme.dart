import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'notice_palette.dart';

/// Light and dark themes built from the brief's palette:
/// cyan #0891B2, mist #E6F6FA, ink #0F2530, coral #E5484D.
abstract final class AppTheme {
  static const AppSpacing _spacing = AppSpacing();

  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.cyan,
      onPrimary: AppColors.white,
      primaryContainer: AppColors.mist,
      onPrimaryContainer: AppColors.ink,
      secondary: AppColors.cyan,
      onSecondary: AppColors.white,
      error: AppColors.coral,
      onError: AppColors.white,
      errorContainer: AppColors.coralTint,
      onErrorContainer: AppColors.ink,
      surface: AppColors.white,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.slate,
      surfaceContainerLowest: AppColors.white,
      surfaceContainerLow: AppColors.white,
      surfaceContainer: AppColors.mist,
      outline: AppColors.line,
      outlineVariant: AppColors.line,
      inverseSurface: AppColors.ink,
      onInverseSurface: AppColors.white,
      inversePrimary: AppColors.cyanLight,
    );
    return _build(
      scheme,
      const NoticePalette(
        unreadAccent: AppColors.cyan,
        iconTile: AppColors.mist,
        skeletonBase: AppColors.skeleton,
        skeletonHighlight: AppColors.skeletonHighlight,
        emptyIllustration: AppColors.mist,
        errorIllustration: AppColors.coralTint,
        readOpacity: 0.55,
      ),
    );
  }

  static ThemeData get dark {
    const scheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.cyanLight,
      onPrimary: AppColors.inkDeep,
      primaryContainer: AppColors.inkRaised,
      onPrimaryContainer: AppColors.mist,
      secondary: AppColors.cyanLight,
      onSecondary: AppColors.inkDeep,
      error: AppColors.coralDark,
      onError: AppColors.inkDeep,
      errorContainer: AppColors.coralTintDark,
      onErrorContainer: AppColors.mist,
      surface: AppColors.inkDeep,
      onSurface: AppColors.mist,
      onSurfaceVariant: AppColors.mistDim,
      surfaceContainerLowest: AppColors.inkDeep,
      surfaceContainerLow: AppColors.inkSurface,
      surfaceContainer: AppColors.inkRaised,
      outline: AppColors.inkLine,
      outlineVariant: AppColors.inkLine,
      inverseSurface: AppColors.mist,
      onInverseSurface: AppColors.ink,
      inversePrimary: AppColors.cyan,
    );
    return _build(
      scheme,
      const NoticePalette(
        unreadAccent: AppColors.cyanLight,
        iconTile: AppColors.inkRaised,
        skeletonBase: AppColors.inkRaised,
        skeletonHighlight: AppColors.inkLine,
        emptyIllustration: AppColors.inkRaised,
        errorIllustration: AppColors.coralTintDark,
        readOpacity: 0.5,
      ),
    );
  }

  static ThemeData _build(ColorScheme scheme, NoticePalette palette) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
    );
    final text = base.textTheme.apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );
    final cardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(_spacing.radiusMd),
      side: BorderSide(color: scheme.outline),
    );

    return base.copyWith(
      textTheme: text.copyWith(
        titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      ),
      extensions: <ThemeExtension<dynamic>>[_spacing, palette],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        titleTextStyle: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: cardShape,
        clipBehavior: Clip.antiAlias,
      ),
      chipTheme: ChipThemeData(
        shape: StadiumBorder(side: BorderSide(color: scheme.outline)),
        side: BorderSide(color: scheme.onSurfaceVariant.withValues(alpha: .5)),
        backgroundColor: scheme.surface,
        selectedColor: scheme.primary,
        labelStyle: text.labelLarge?.copyWith(color: scheme.onSurface),
        secondaryLabelStyle: text.labelLarge?.copyWith(color: scheme.onPrimary),
        padding: EdgeInsets.symmetric(horizontal: _spacing.xs),
        showCheckmark: false,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: text.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: scheme.inversePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_spacing.radiusSm),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: const StadiumBorder(),
          padding: EdgeInsets.symmetric(
            horizontal: _spacing.xl,
            vertical: _spacing.sm,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: scheme.primary,
        textColor: scheme.onPrimary,
      ),
      dividerTheme: DividerThemeData(color: scheme.outline, space: 1),
    );
  }
}
