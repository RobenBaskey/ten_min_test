import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice.dart';

part 'notice_repository.g.dart';

/// What the presentation layer can ask of notices. Every method throws a
/// `NoticeFailure` on error.
abstract interface class NoticeRepository {
  /// Loads notices, newest first. Read flags saved on this device win over
  /// the server's, so read state survives an app restart.
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false});

  Future<void> markRead(String id);

  Future<void> markUnread(String id);

  /// Returns how many notices the server changed.
  Future<int> markAllRead();
}

/// Bound to the data-layer implementation in `lib/app/di.dart`, so screens
/// depend on this interface and never import the data layer.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('noticeRepositoryProvider is bound in app/di.dart');
}
