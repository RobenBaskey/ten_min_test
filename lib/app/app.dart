import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n/locale_keys.g.dart';
import '../core/settings/theme_mode_controller.dart';
import '../core/theme/app_theme.dart';
import 'router.dart';

class NoticeApp extends ConsumerWidget {
  const NoticeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      onGenerateTitle: (_) => LocaleKeys.app_title.tr(),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(themeModeControllerProvider),
      routerConfig: ref.watch(appRouterProvider),
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      // easy_localization's own delegate, plus the Material strings from
      // package:material_ui. easy_localization's default list pulls the
      // deprecated framework Material localizations, so it is not used.
      localizationsDelegates: [
        context.localizationDelegates.first,
        ...GlobalMaterialLocalizations.delegates,
      ],
    );
  }
}
