import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_locales.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/settings/theme_mode_controller.dart';
import '../../../../core/theme/theme_x.dart';

/// App bar overflow menu: language (English / বাংলা) and theme.
class SettingsMenu extends ConsumerWidget {
  const SettingsMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);
    final locale = context.locale;

    PopupMenuEntry<Object> heading(String key) => PopupMenuItem<Object>(
      enabled: false,
      height: context.spacing.xxl,
      child: Text(
        context.tr(key),
        style: context.text.labelSmall?.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
    );

    PopupMenuEntry<Object> option(Object value, String key, bool checked) =>
        CheckedPopupMenuItem<Object>(
          value: value,
          checked: checked,
          child: Text(context.tr(key)),
        );

    return PopupMenuButton<Object>(
      tooltip: context.tr(LocaleKeys.settings_menu),
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        switch (value) {
          case final Locale newLocale:
            unawaited(context.setLocale(newLocale));
          case final ThemeMode mode:
            unawaited(ref.read(themeModeControllerProvider.notifier).set(mode));
        }
      },
      itemBuilder: (context) => [
        heading(LocaleKeys.settings_language),
        option(
          AppLocales.en,
          LocaleKeys.settings_lang_en,
          locale == AppLocales.en,
        ),
        option(
          AppLocales.bn,
          LocaleKeys.settings_lang_bn,
          locale == AppLocales.bn,
        ),
        const PopupMenuDivider(),
        heading(LocaleKeys.settings_theme),
        option(
          ThemeMode.system,
          LocaleKeys.settings_theme_system,
          themeMode == ThemeMode.system,
        ),
        option(
          ThemeMode.light,
          LocaleKeys.settings_theme_light,
          themeMode == ThemeMode.light,
        ),
        option(
          ThemeMode.dark,
          LocaleKeys.settings_theme_dark,
          themeMode == ThemeMode.dark,
        ),
      ],
    );
  }
}
