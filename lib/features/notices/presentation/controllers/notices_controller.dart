import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/riverpod/no_retry.dart';
import '../../domain/notice.dart';
import '../../domain/notice_failure.dart';
import '../../domain/notice_repository.dart';
import 'notice_board.dart';
import 'notice_events.dart';
import 'notice_filter.dart';

part 'notices_controller.g.dart';

/// Loads the notice board and owns every change to it.
///
/// Read changes are optimistic: the list updates at once, the save goes to
/// the server afterwards, and a failed save is undone with a snackbar that
/// offers Retry.
@Riverpod(retry: noRetry)
class NoticesController extends _$NoticesController {
  /// Taps on the same card closer together than this count as one tap, so
  /// a double tap opens a notice instead of opening and closing it.
  static const doubleTapWindow = Duration(milliseconds: 400);

  final _sinceLastTap = Stopwatch();
  String? _lastTappedId;

  /// Saves still on their way to the server, by notice id.
  final _inFlight = <String, Future<void>>{};

  /// True while a "couldn't save" snackbar may still be on screen.
  bool _saveFailureShown = false;

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  Future<NoticeBoard> build() => _load();

  // ---------------------------------------------------------------- loading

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
      if (!ref.mounted) return;
      final current = _board;
      state = AsyncData(current == null ? fresh : _keepPending(current, fresh));
    } on NoticeFailure {
      if (ref.mounted) _emit(RefreshFailed());
    }
  }

  // ------------------------------------------------------------ read state

  /// A tap on a card: open or close it in place. Opening an unread notice
  /// marks it read straight away.
  void open(String id) {
    if (_lastTappedId == id &&
        _sinceLastTap.isRunning &&
        _sinceLastTap.elapsed < doubleTapWindow) {
      return;
    }
    _lastTappedId = id;
    _sinceLastTap
      ..reset()
      ..start();

    final expanded = ref.read(expandedNoticeProvider.notifier);
    final opening = ref.read(expandedNoticeProvider) != id;
    expanded.toggle(id);
    if (opening) unawaited(markRead(id));
  }

  Future<void> markRead(String id) => _saveReadState(id, isRead: true);

  /// A swipe: flip the notice between read and unread, and tell the screen
  /// so it can offer Undo.
  Future<void> toggleRead(String id) async {
    final board = _board;
    if (board == null || board.savingIds.contains(id)) return;
    final notice = board.notices.where((n) => n.id == id).firstOrNull;
    if (notice == null) return;

    final isRead = !notice.isRead;
    _emit(ReadStateToggled(id, isRead: isRead));
    await _saveReadState(id, isRead: isRead);
  }

  /// Undo for a swipe. Waits for the swipe's own save to finish first, so a
  /// quick Undo is never dropped by the double-save guard.
  Future<void> undoToggle(String id, {required bool isRead}) async {
    await _inFlight[id];
    if (!ref.mounted) return;
    await _saveReadState(id, isRead: isRead);
  }

  /// Marks every unread notice read at once. If the save fails, exactly
  /// those notices go back to unread.
  Future<void> markAllRead() async {
    final board = _board;
    if (board == null || board.savingAll) return;

    final changed = {
      for (final n in board.notices)
        if (!n.isRead && !board.savingIds.contains(n.id)) n.id,
    };
    if (changed.isEmpty) return;

    _update(
      (b) => b.copyWith(
        notices: _withReadState(b.notices, changed, isRead: true),
        savingAll: true,
      ),
    );

    try {
      await _repository.markAllRead();
      if (!ref.mounted) return;
      _update((b) => b.copyWith(savingAll: false));
      _saveSucceeded();
    } on NoticeFailure {
      if (!ref.mounted) return;
      _update(
        (b) => b.copyWith(
          notices: _withReadState(b.notices, changed, isRead: false),
          savingAll: false,
        ),
      );
      _saveFailed(MarkAllReadFailed());
    }
  }

  /// Sets one notice read or unread, optimistically.
  ///
  /// Does nothing while a save for the same notice is still on its way,
  /// which is the double-tap guard for the network.
  Future<void> _saveReadState(String id, {required bool isRead}) async {
    final board = _board;
    if (board == null || board.savingIds.contains(id)) return;
    final notice = board.notices.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead == isRead) return;

    _update(
      (b) => b.copyWith(
        notices: _withReadState(b.notices, {id}, isRead: isRead),
        savingIds: {...b.savingIds, id},
      ),
    );

    final save = _sendReadState(id, isRead: isRead);
    _inFlight[id] = save;
    try {
      await save;
    } finally {
      // Only forget this save, not a newer one for the same notice.
      _inFlight.removeWhere(
        (key, value) => key == id && identical(value, save),
      );
    }
  }

  Future<void> _sendReadState(String id, {required bool isRead}) async {
    try {
      await (isRead ? _repository.markRead(id) : _repository.markUnread(id));
      if (!ref.mounted) return;
      _update((b) => b.copyWith(savingIds: {...b.savingIds}..remove(id)));
      _saveSucceeded();
    } on NoticeFailure {
      if (!ref.mounted) return;
      _update(
        (b) => b.copyWith(
          notices: _withReadState(b.notices, {id}, isRead: !isRead),
          savingIds: {...b.savingIds}..remove(id),
        ),
      );
      _saveFailed(ReadStateSaveFailed(id, wantedRead: isRead));
    }
  }

  // --------------------------------------------------------------- helpers

  Future<NoticeBoard> _load() async {
    final feed = await _repository.fetchNotices();
    return NoticeBoard(notices: feed.notices, serverTime: feed.serverTime);
  }

  /// The board, but only while the list is showing. During a reload or on
  /// the error screen there is nothing to change.
  NoticeBoard? get _board => switch (state) {
    AsyncData(:final value) => value,
    _ => null,
  };

  void _update(NoticeBoard Function(NoticeBoard board) change) {
    final board = _board;
    if (board != null) state = AsyncData(change(board));
  }

  void _saveFailed(NoticeEvent event) {
    _saveFailureShown = true;
    _emit(event);
  }

  void _saveSucceeded() {
    if (!_saveFailureShown) return;
    _saveFailureShown = false;
    _emit(SaveRecovered());
  }

  void _emit(NoticeEvent event) =>
      ref.read(noticeEventsProvider.notifier).emit(event);

  static List<Notice> _withReadState(
    List<Notice> notices,
    Set<String> ids, {
    required bool isRead,
  }) => [
    for (final n in notices)
      ids.contains(n.id) ? n.copyWith(isRead: isRead) : n,
  ];

  /// A refresh can land while saves are still on their way. The server
  /// does not know about those changes yet, so keep the local read state
  /// for them instead of flashing the old value.
  static NoticeBoard _keepPending(NoticeBoard current, NoticeBoard fresh) {
    final pending = current.savingAll
        ? {for (final n in current.notices) n.id}
        : current.savingIds;
    final local = {for (final n in current.notices) n.id: n.isRead};
    return fresh.copyWith(
      notices: [
        for (final n in fresh.notices)
          pending.contains(n.id) && local.containsKey(n.id)
              ? n.copyWith(isRead: local[n.id]!)
              : n,
      ],
      savingIds: current.savingIds,
      savingAll: current.savingAll,
    );
  }
}
