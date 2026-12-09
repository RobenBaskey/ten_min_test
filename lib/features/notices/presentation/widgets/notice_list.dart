import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme_x.dart';
import '../controllers/notice_board.dart';
import '../controllers/notice_filter.dart';
import '../controllers/notices_controller.dart';
import 'notice_card.dart';
import 'state_message.dart';
import 'swipe_to_toggle_read.dart';

/// The notices under the current filter, as a sliver. When the filter leaves
/// nothing to show it fills the space with a friendly message instead.
class NoticeListSliver extends ConsumerWidget {
  const NoticeListSliver({super.key, required this.board});

  final NoticeBoard board;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(visibleNoticesProvider);
    final expandedId = ref.watch(expandedNoticeProvider);
    final spacing = context.spacing;

    if (notices.isEmpty) {
      final filter = ref.watch(noticeFilterControllerProvider);
      return SliverFillRemaining(
        hasScrollBody: false,
        child: switch (filter) {
          UnreadNoticesFilter() => const StateMessage.caughtUp(),
          CategoryNoticesFilter() => const StateMessage.emptyCategory(),
          AllNoticesFilter() => const StateMessage.noNotices(),
        },
      );
    }

    return SliverPadding(
      padding: EdgeInsets.all(spacing.lg),
      sliver: SliverList.separated(
        itemCount: notices.length,
        separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
        itemBuilder: (context, index) {
          final notice = notices[index];
          final controller = ref.read(noticesControllerProvider.notifier);
          void toggle() => unawaited(controller.toggleRead(notice.id));
          return SwipeToToggleRead(
            key: ValueKey(notice.id),
            id: notice.id,
            isRead: notice.isRead,
            onToggle: toggle,
            child: NoticeCard(
              notice: notice,
              serverTime: board.serverTime,
              expanded: notice.id == expandedId,
              onTap: () => controller.open(notice.id),
              onToggleRead: toggle,
            ),
          );
        },
      ),
    );
  }
}
