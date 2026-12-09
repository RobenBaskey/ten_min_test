import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/riverpod/no_retry.dart';
import '../../domain/notice_failure.dart';
import '../../domain/notice_repository.dart';
import 'notice_board.dart';
import 'notice_events.dart';

part 'notices_controller.g.dart';

/// Loads the notice board and owns every change to it.
@Riverpod(retry: noRetry)
class NoticesController extends _$NoticesController {
  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  Future<NoticeBoard> build() => _load();

  /// Error-state Retry: back to skeletons, then load again.
  Future<void> retry() async {
    state = const AsyncLoading();
    final next = await AsyncValue.guard(_load);
    if (ref.mounted) state = next;
  }

  /// Pull to refresh. The current list stays on screen while it loads; if
  /// the refresh fails the list is kept and a snackbar says so. State is
  /// never set to loading or error here, so the screen keeps the list.
  ///
  /// Pulling on the error view behaves like Retry.
  Future<void> refresh() async {
    if (state.hasError || !state.hasValue) return retry();
    try {
      final fresh = await _load();
      if (ref.mounted) state = AsyncData(fresh);
    } on NoticeFailure {
      if (ref.mounted) {
        ref.read(noticeEventsProvider.notifier).emit(RefreshFailed());
      }
    }
  }

  Future<NoticeBoard> _load() async {
    final feed = await _repository.fetchNotices();
    return NoticeBoard(notices: feed.notices, serverTime: feed.serverTime);
  }
}
