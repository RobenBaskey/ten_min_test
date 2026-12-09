import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ten_min/features/notices/data/mock/mock_notice_adapter.dart';
import 'package:ten_min/features/notices/data/mock/mock_notice_server.dart';
import 'package:ten_min/features/notices/data/notice_repository_impl.dart';
import 'package:ten_min/features/notices/data/read_state_cache.dart';
import 'package:ten_min/features/notices/domain/notice_failure.dart';

/// Seed file is written as if "now" were this moment.
final seedTime = DateTime.parse('2026-12-09T18:00:00+06:00');

void main() {
  late SharedPreferences prefs;
  late MockNoticeServer server;
  late bool online;

  Future<String> loadSeed() => File('assets/mock/notices.json').readAsString();

  NoticeRepositoryImpl buildRepository(MockNoticeServer server) {
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.test'))
      ..httpClientAdapter = MockNoticeAdapter(
        server: server,
        isOnline: () async => online,
        loadLatency: Duration.zero,
        saveLatency: Duration.zero,
      );
    return NoticeRepositoryImpl(dio, ReadStateCache(prefs));
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    online = true;
    // Run one day after the seed, to prove the dates are moved forward.
    server = MockNoticeServer(
      loadSeed: loadSeed,
      clock: () => seedTime.add(const Duration(days: 1)),
    );
  });

  test('loads 12 notices, newest first, with dates kept fresh', () async {
    final feed = await buildRepository(server).fetchNotices();

    expect(feed.notices, hasLength(12));
    expect(feed.notices.first.id, 'n_009');
    expect(
      feed.serverTime.difference(feed.notices.first.publishedAt),
      const Duration(minutes: 20),
    );
    expect(feed.notices.where((n) => !n.isRead), hasLength(6));
  });

  test(
    'a saved read shows up on the next load and in the unread filter',
    () async {
      final repo = buildRepository(server);

      await repo.markRead('n_001');

      final all = await repo.fetchNotices();
      expect(all.notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
      final unread = await repo.fetchNotices(unreadOnly: true);
      expect(unread.notices.map((n) => n.id), isNot(contains('n_001')));
      expect(unread.notices, hasLength(5));
    },
  );

  test('read flags survive an app restart', () async {
    await buildRepository(server).markRead('n_001');
    await buildRepository(server).markUnread('n_002');

    // A restart: the mock server starts again from the seed file.
    final freshServer = MockNoticeServer(loadSeed: loadSeed);
    final feed = await buildRepository(freshServer).fetchNotices();

    expect(feed.notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    expect(feed.notices.firstWhere((n) => n.id == 'n_002').isRead, isFalse);
  });

  test('mark all read updates every unread notice', () async {
    final repo = buildRepository(server);
    await repo.fetchNotices();

    expect(await repo.markAllRead(), 6);
    final feed = await repo.fetchNotices();
    expect(feed.notices.every((n) => n.isRead), isTrue);
  });

  test('fail next load fails once, then loads again', () async {
    final repo = buildRepository(server);
    server.flags = server.flags.copyWith(failNextLoad: true);

    await expectLater(repo.fetchNotices(), throwsA(isA<ServerFailure>()));
    expect(server.flags.failNextLoad, isFalse);
    expect((await repo.fetchNotices()).notices, hasLength(12));
  });

  test('fail next save leaves server and local state unchanged', () async {
    final repo = buildRepository(server);
    server.flags = server.flags.copyWith(failNextSave: true);

    await expectLater(repo.markRead('n_001'), throwsA(isA<ServerFailure>()));
    expect(ReadStateCache(prefs).readAll(), isEmpty);
    final feed = await repo.fetchNotices();
    expect(feed.notices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);

    await repo.markRead('n_001');
    expect(ReadStateCache(prefs).readAll(), {'n_001': true});
  });

  test('empty next load returns no notices once', () async {
    final repo = buildRepository(server);
    server.flags = server.flags.copyWith(emptyNextLoad: true);

    expect((await repo.fetchNotices()).notices, isEmpty);
    expect((await repo.fetchNotices()).notices, hasLength(12));
  });

  test('offline device gives a network failure', () async {
    online = false;
    await expectLater(
      buildRepository(server).fetchNotices(),
      throwsA(isA<NetworkFailure>()),
    );
  });
}
