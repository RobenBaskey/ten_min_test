import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice.dart';
import '../../domain/notice_category.dart';
import 'notices_controller.dart';

part 'notice_filter.freezed.dart';
part 'notice_filter.g.dart';

/// Which notices the list shows. The chips are a single choice.
@freezed
sealed class NoticeFilter with _$NoticeFilter {
  const NoticeFilter._();

  const factory NoticeFilter.all() = AllNoticesFilter;
  const factory NoticeFilter.unread() = UnreadNoticesFilter;
  const factory NoticeFilter.category(NoticeCategory category) =
      CategoryNoticesFilter;

  bool matches(Notice notice) => switch (this) {
    AllNoticesFilter() => true,
    UnreadNoticesFilter() => !notice.isRead,
    CategoryNoticesFilter(:final category) => notice.category == category,
  };
}

@riverpod
class NoticeFilterController extends _$NoticeFilterController {
  @override
  NoticeFilter build() => const NoticeFilter.all();

  void select(NoticeFilter filter) {
    if (filter == state) return;
    state = filter;
    ref.read(expandedNoticeProvider.notifier).collapse();
  }
}

/// The id of the notice that is open in place, if any. One at a time.
@riverpod
class ExpandedNotice extends _$ExpandedNotice {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void collapse() => state = null;
}

/// The notices to draw under the current filter.
///
/// The open notice stays in the list even when it no longer matches. Without
/// this, opening a notice under "Unread" marks it read and it would vanish
/// in the same tap.
@riverpod
List<Notice> visibleNotices(Ref ref) {
  final board = ref.watch(noticesControllerProvider).value;
  if (board == null) return const [];
  final filter = ref.watch(noticeFilterControllerProvider);
  final openId = ref.watch(expandedNoticeProvider);
  return [
    for (final notice in board.notices)
      if (filter.matches(notice) || notice.id == openId) notice,
  ];
}
