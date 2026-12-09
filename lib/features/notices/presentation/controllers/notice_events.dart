import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_events.g.dart';

/// One-off things the screen should tell the student about with a snackbar.
///
/// Constructors are deliberately not `const`: every event is a new object,
/// so the same event twice in a row still reaches the listener.
sealed class NoticeEvent {}

/// A pull to refresh failed; the old list is still shown.
final class RefreshFailed extends NoticeEvent {}

/// A swipe changed a notice's read state; the snackbar offers Undo.
final class ReadStateToggled extends NoticeEvent {
  ReadStateToggled(this.noticeId, {required this.isRead});

  final String noticeId;

  /// The new state after the swipe.
  final bool isRead;
}

/// Saving one notice's read state failed and the change was undone.
final class ReadStateSaveFailed extends NoticeEvent {
  ReadStateSaveFailed(this.noticeId, {required this.wantedRead});

  final String noticeId;

  /// What the student asked for: true for "mark read", false for "unread".
  final bool wantedRead;
}

/// "Mark all read" failed and every notice it changed is unread again.
final class MarkAllReadFailed extends NoticeEvent {}

/// A save succeeded after an earlier one failed: the failure snackbar is
/// out of date and should go.
final class SaveRecovered extends NoticeEvent {}

/// Carries the latest event. The screen listens and shows a snackbar.
@riverpod
class NoticeEvents extends _$NoticeEvents {
  @override
  NoticeEvent? build() => null;

  void emit(NoticeEvent event) => state = event;
}
