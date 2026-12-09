import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../controllers/notice_events.dart';

/// Shows the snackbar for [event]. Messages are friendly, fixed strings;
/// error details are never shown.
void showNoticeSnackBar(BuildContext context, NoticeEvent event) {
  final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();

  final snackBar = switch (event) {
    RefreshFailed() => SnackBar(
      content: Text(context.tr(LocaleKeys.feedback_refresh_failed)),
    ),
  };

  messenger.showSnackBar(snackBar);
}
