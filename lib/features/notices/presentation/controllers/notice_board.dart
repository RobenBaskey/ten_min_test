import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/notice.dart';

part 'notice_board.freezed.dart';

/// Everything the notices screen shows once a load has succeeded.
@freezed
abstract class NoticeBoard with _$NoticeBoard {
  const NoticeBoard._();

  const factory NoticeBoard({
    required List<Notice> notices,

    /// The server's clock at load time; reference for "2 h ago".
    required DateTime serverTime,

    /// Notices with a read/unread save on its way to the server.
    @Default(<String>{}) Set<String> savingIds,

    /// True while "Mark all read" is on its way to the server.
    @Default(false) bool savingAll,
  }) = _NoticeBoard;

  int get unreadCount => notices.where((n) => !n.isRead).length;
}
