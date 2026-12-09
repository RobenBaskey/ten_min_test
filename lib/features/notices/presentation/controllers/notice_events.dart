import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_events.g.dart';

/// One-off things the screen should tell the student about with a snackbar.
///
/// Constructors are deliberately not `const`: every event is a new object,
/// so the same event twice in a row still reaches the listener.
sealed class NoticeEvent {}

final class RefreshFailed extends NoticeEvent {}

/// Carries the latest event. The screen listens and shows a snackbar.
@riverpod
class NoticeEvents extends _$NoticeEvents {
  @override
  NoticeEvent? build() => null;

  void emit(NoticeEvent event) => state = event;
}
