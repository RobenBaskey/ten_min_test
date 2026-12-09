import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/locale_keys.g.dart';
import 'controllers/notice_board.dart';
import 'controllers/notice_events.dart';
import 'controllers/notices_controller.dart';
import 'widgets/debug_sheet.dart';
import 'widgets/notice_filter_bar.dart';
import 'widgets/notice_list.dart';
import 'widgets/notice_snackbar.dart';
import 'widgets/settings_menu.dart';
import 'widgets/skeleton_list.dart';
import 'widgets/state_message.dart';

/// The notice board: the only screen in the app.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);

    ref.listen(noticeEventsProvider, (_, event) {
      if (event != null) {
        showNoticeSnackBar(context, event, controller: controller);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr(LocaleKeys.notices_title)),
        actions: [
          // Only when there are notices, as in the wireframes.
          if (notices case AsyncData(:final value)
              when value.notices.isNotEmpty)
            TextButton(
              onPressed: value.unreadCount == 0 || value.savingAll
                  ? null
                  : () => unawaited(controller.markAllRead()),
              child: Text(context.tr(LocaleKeys.notices_mark_all_read)),
            ),
          if (!kReleaseMode) const DebugButton(),
          const SettingsMenu(),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: CustomScrollView(
          // Scrollable even when short, so pull to refresh works on the
          // empty and error views too.
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: _content(notices, controller),
        ),
      ),
    );
  }

  /// Loading and error are checked before data on purpose: Riverpod 3 keeps
  /// the previous data inside AsyncLoading/AsyncError, so `hasValue` stays
  /// true after a reload starts or fails. Pull to refresh never puts the
  /// controller into loading or error (a failed pull only shows a
  /// snackbar), so the list stays put while refreshing.
  List<Widget> _content(
    AsyncValue<NoticeBoard> notices,
    NoticesController controller,
  ) {
    if (notices.isLoading) {
      return const [SliverToBoxAdapter(child: SkeletonList())];
    }
    if (notices.hasError || !notices.hasValue) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: StateMessage.loadFailed(onRetry: controller.retry),
        ),
      ];
    }
    final board = notices.requireValue;
    if (board.notices.isEmpty) {
      return const [
        SliverFillRemaining(
          hasScrollBody: false,
          child: StateMessage.noNotices(),
        ),
      ];
    }
    return [
      SliverToBoxAdapter(
        child: NoticeFilterBar(unreadCount: board.unreadCount),
      ),
      NoticeListSliver(board: board),
    ];
  }
}
