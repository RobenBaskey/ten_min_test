import 'dart:async';

import 'package:ten_min/features/notices/domain/notice.dart';
import 'package:ten_min/features/notices/domain/notice_category.dart';
import 'package:ten_min/features/notices/domain/notice_failure.dart';
import 'package:ten_min/features/notices/domain/notice_repository.dart';

final testNow = DateTime.utc(2026, 12, 9, 12);

Notice testNotice(
  String id, {
  bool isRead = false,
  NoticeCategory category = NoticeCategory.general,
  String? link,
}) => Notice(
  id: id,
  category: category,
  titleEn: 'Title $id',
  titleBn: 'শিরোনাম $id',
  bodyEn: 'Body $id',
  bodyBn: 'বিবরণ $id',
  publishedAt: testNow.subtract(const Duration(hours: 2)),
  isRead: isRead,
  link: link,
);

/// An in-memory [NoticeRepository] for tests.
///
/// - [calls] records every save, e.g. `read:n1`, `unread:n1`, `read-all`.
/// - [failLoads] / [failSaves] make calls throw like the real repository.
/// - [loadGate] / [saveGate], when set, hold calls until completed, to test
///   what the UI shows while a request is on its way.
class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository(List<Notice> notices) : notices = List.of(notices);

  List<Notice> notices;
  final calls = <String>[];

  bool failLoads = false;
  bool failSaves = false;
  Completer<void>? loadGate;
  Completer<void>? saveGate;

  @override
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false}) async {
    await loadGate?.future;
    if (failLoads) throw const NetworkFailure();
    return NoticeFeed(
      serverTime: testNow,
      notices: [
        for (final n in notices)
          if (!unreadOnly || !n.isRead) n,
      ],
    );
  }

  @override
  Future<void> markRead(String id) => _save('read:$id', {id}, isRead: true);

  @override
  Future<void> markUnread(String id) =>
      _save('unread:$id', {id}, isRead: false);

  @override
  Future<int> markAllRead() async {
    final unread = {
      for (final n in notices)
        if (!n.isRead) n.id,
    };
    await _save('read-all', unread, isRead: true);
    return unread.length;
  }

  Future<void> _save(
    String call,
    Set<String> ids, {
    required bool isRead,
  }) async {
    calls.add(call);
    await saveGate?.future;
    if (failSaves) throw const ServerFailure(500);
    notices = [
      for (final n in notices)
        ids.contains(n.id) ? n.copyWith(isRead: isRead) : n,
    ];
  }
}
