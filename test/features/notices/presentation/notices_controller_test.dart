import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ten_min/features/notices/domain/notice.dart';
import 'package:ten_min/features/notices/domain/notice_repository.dart';
import 'package:ten_min/features/notices/presentation/controllers/notice_board.dart';
import 'package:ten_min/features/notices/presentation/controllers/notice_events.dart';
import 'package:ten_min/features/notices/presentation/controllers/notice_filter.dart';
import 'package:ten_min/features/notices/presentation/controllers/notices_controller.dart';

import '../../../helpers/fake_notice_repository.dart';

void main() {
  late FakeNoticeRepository repo;
  late ProviderContainer container;
  late List<NoticeEvent> events;

  NoticesController controller() =>
      container.read(noticesControllerProvider.notifier);
  NoticeBoard board() => container.read(noticesControllerProvider).requireValue;
  bool isRead(String id) =>
      board().notices.firstWhere((n) => n.id == id).isRead;

  /// Builds a container around [notices] and waits for the first load.
  Future<void> start(List<Notice> notices) async {
    repo = FakeNoticeRepository(notices);
    container = ProviderContainer.test(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    events = [];
    // Keep the auto-dispose providers alive, as the screen would.
    container
      ..listen(noticesControllerProvider, (_, _) {})
      ..listen(expandedNoticeProvider, (_, _) {})
      ..listen(noticeFilterControllerProvider, (_, _) {})
      ..listen(visibleNoticesProvider, (_, _) {})
      ..listen(noticeEventsProvider, (_, event) {
        if (event != null) events.add(event);
      });
    await container.read(noticesControllerProvider.future);
  }

  group('opening a notice', () {
    test('marks it read at once, before the server answers', () async {
      await start([testNotice('n1'), testNotice('n2')]);
      repo.saveGate = Completer<void>();

      controller().open('n1');

      expect(container.read(expandedNoticeProvider), 'n1');
      expect(isRead('n1'), isTrue);
      expect(board().unreadCount, 1);
      expect(board().savingIds, {'n1'});

      repo.saveGate!.complete();
      await pumpEventQueue();
      expect(board().savingIds, isEmpty);
      expect(isRead('n1'), isTrue);
      expect(repo.calls, ['read:n1']);
    });

    test(
      'a failed save rolls back and offers Retry, card stays open',
      () async {
        await start([testNotice('n1')]);
        repo.failSaves = true;

        controller().open('n1');
        expect(isRead('n1'), isTrue);
        await pumpEventQueue();

        expect(isRead('n1'), isFalse);
        expect(board().unreadCount, 1);
        expect(container.read(expandedNoticeProvider), 'n1');
        final failure = events.single as ReadStateSaveFailed;
        expect(failure.noticeId, 'n1');
        expect(failure.wantedRead, isTrue);

        // Retry from the snackbar, now that the server works again.
        repo.failSaves = false;
        await controller().markRead('n1');
        expect(isRead('n1'), isTrue);
        expect(events.last, isA<SaveRecovered>());
      },
    );

    test('a double tap opens once and saves once', () async {
      await start([testNotice('n1')]);

      controller()
        ..open('n1')
        ..open('n1');
      await pumpEventQueue();

      expect(container.read(expandedNoticeProvider), 'n1');
      expect(repo.calls, ['read:n1']);
    });

    test('a second swipe while the first is still saving is ignored', () async {
      await start([testNotice('n1')]);
      repo.saveGate = Completer<void>();

      unawaited(controller().toggleRead('n1'));
      unawaited(controller().toggleRead('n1'));
      repo.saveGate!.complete();
      await pumpEventQueue();

      expect(repo.calls, ['read:n1']);
      expect(isRead('n1'), isTrue);
    });

    test('opening a read notice sends no save', () async {
      await start([testNotice('n1', isRead: true)]);

      controller().open('n1');
      await pumpEventQueue();

      expect(repo.calls, isEmpty);
    });
  });

  group('mark all read', () {
    test('marks every unread notice read', () async {
      await start([
        testNotice('n1'),
        testNotice('n2'),
        testNotice('n3', isRead: true),
      ]);

      await controller().markAllRead();

      expect(board().unreadCount, 0);
      expect(board().savingAll, isFalse);
      expect(repo.calls, ['read-all']);
    });

    test('a failed save restores exactly the notices it changed', () async {
      await start([
        testNotice('n1'),
        testNotice('n2'),
        testNotice('n3', isRead: true),
      ]);
      repo
        ..failSaves = true
        ..saveGate = Completer<void>();

      final saving = controller().markAllRead();
      expect(board().unreadCount, 0);
      expect(board().savingAll, isTrue);

      repo.saveGate!.complete();
      await saving;

      expect(isRead('n1'), isFalse);
      expect(isRead('n2'), isFalse);
      expect(isRead('n3'), isTrue, reason: 'it was read before');
      expect(board().savingAll, isFalse);
      expect(events.single, isA<MarkAllReadFailed>());
    });

    test('does nothing when nothing is unread', () async {
      await start([testNotice('n1', isRead: true)]);

      await controller().markAllRead();

      expect(repo.calls, isEmpty);
    });
  });

  group('swipe', () {
    test('toggles read state and offers Undo', () async {
      await start([testNotice('n1', isRead: true)]);

      await controller().toggleRead('n1');

      expect(isRead('n1'), isFalse);
      final toggled = events.single as ReadStateToggled;
      expect(toggled.isRead, isFalse);
      expect(repo.calls, ['unread:n1']);
    });

    test('Undo tapped while the swipe is still saving is not lost', () async {
      await start([testNotice('n1')]);
      repo.saveGate = Completer<void>();

      final swipe = controller().toggleRead('n1');
      final undo = controller().undoToggle('n1', isRead: false);
      expect(isRead('n1'), isTrue, reason: 'undo waits for the swipe save');

      repo.saveGate!.complete();
      await Future.wait([swipe, undo]);

      expect(isRead('n1'), isFalse);
      expect(repo.calls, ['read:n1', 'unread:n1']);
    });
  });

  group('loading', () {
    test('a failed first load shows the error; Retry loads again', () async {
      repo = FakeNoticeRepository([testNotice('n1')])..failLoads = true;
      container = ProviderContainer.test(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      container.listen(noticesControllerProvider, (_, _) {});
      await expectLater(
        container.read(noticesControllerProvider.future),
        throwsA(anything),
      );
      expect(container.read(noticesControllerProvider).hasError, isTrue);

      repo.failLoads = false;
      final retry = controller().retry();
      expect(container.read(noticesControllerProvider).isLoading, isTrue);
      await retry;

      expect(board().notices, hasLength(1));
    });

    test('a failed pull to refresh keeps the list and says so', () async {
      await start([testNotice('n1')]);
      repo.failLoads = true;

      await controller().refresh();

      final state = container.read(noticesControllerProvider);
      expect(state.hasError, isFalse);
      expect(state.requireValue.notices, hasLength(1));
      expect(events.single, isA<RefreshFailed>());
    });

    test('a refresh during a save keeps the unsaved change', () async {
      await start([testNotice('n1')]);
      repo.saveGate = Completer<void>();

      unawaited(controller().markRead('n1'));
      // The server has not stored the read yet, so it still says unread.
      await controller().refresh();
      expect(isRead('n1'), isTrue);

      repo.saveGate!.complete();
      await pumpEventQueue();
      expect(isRead('n1'), isTrue);
    });
  });

  group('filters', () {
    test('Unread hides read notices but keeps the open one', () async {
      await start([testNotice('n1'), testNotice('n2', isRead: true)]);
      container
          .read(noticeFilterControllerProvider.notifier)
          .select(const NoticeFilter.unread());

      List<String> visible() =>
          container.read(visibleNoticesProvider).map((n) => n.id).toList();

      expect(visible(), ['n1']);

      controller().open('n1');
      await pumpEventQueue();
      expect(isRead('n1'), isTrue);
      expect(visible(), ['n1'], reason: 'still open, so it stays');

      container.read(expandedNoticeProvider.notifier).collapse();
      expect(visible(), isEmpty);
    });

    test('changing the filter closes the open notice', () async {
      await start([testNotice('n1')]);
      controller().open('n1');

      container
          .read(noticeFilterControllerProvider.notifier)
          .select(const NoticeFilter.unread());

      expect(container.read(expandedNoticeProvider), isNull);
    });
  });
}
