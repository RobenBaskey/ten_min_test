import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../controllers/notice_events.dart';
import '../controllers/notices_controller.dart';

/// Shows the snackbar for [event]. Messages are friendly, fixed strings;
/// error details are never shown. Failed saves offer Retry.
void showNoticeSnackBar(
  BuildContext context,
  NoticeEvent event, {
  required NoticesController controller,
}) {
  final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
  if (event is SaveRecovered) return;

  SnackBar withRetry(String messageKey, Future<void> Function() retry) {
    return SnackBar(
      content: Text(context.tr(messageKey)),
      // Snackbars with an action stay up by default; this one leaves on its
      // own after a generous delay so it never blocks the list.
      persist: false,
      duration: const Duration(seconds: 6),
      action: SnackBarAction(
        label: context.tr(LocaleKeys.actions_retry),
        onPressed: () => unawaited(retry()),
      ),
    );
  }

  final snackBar = switch (event) {
    RefreshFailed() => SnackBar(
      content: Text(context.tr(LocaleKeys.feedback_refresh_failed)),
    ),
    ReadStateSaveFailed(:final noticeId, wantedRead: true) => withRetry(
      LocaleKeys.feedback_mark_read_failed,
      () => controller.markRead(noticeId),
    ),
    ReadStateSaveFailed(wantedRead: false) => SnackBar(
      content: Text(context.tr(LocaleKeys.feedback_mark_unread_failed)),
    ),
    ReadStateToggled(:final noticeId, :final isRead) => SnackBar(
      content: Text(
        context.tr(
          isRead
              ? LocaleKeys.feedback_marked_read
              : LocaleKeys.feedback_marked_unread,
        ),
      ),
      persist: false,
      action: SnackBarAction(
        label: context.tr(LocaleKeys.actions_undo),
        onPressed: () =>
            unawaited(controller.undoToggle(noticeId, isRead: !isRead)),
      ),
    ),
    // Handled above: it only clears the old failure snackbar.
    SaveRecovered() => null,
    MarkAllReadFailed() => withRetry(
      LocaleKeys.feedback_mark_all_failed,
      controller.markAllRead,
    ),
  };

  if (snackBar != null) messenger.showSnackBar(snackBar);
}
