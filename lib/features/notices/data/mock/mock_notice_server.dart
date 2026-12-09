import 'dart:convert';

import '../../domain/debug_controls.dart';

/// A status code and JSON body, as a real server would send.
typedef MockResponse = ({int status, Map<String, dynamic> body});

/// The fake backend. It keeps the notices and their read flags in memory, so
/// after a successful save the next `GET` returns the new state. It knows
/// nothing about HTTP transport or delays; `MockNoticeAdapter` does that.
///
/// It never fails on its own. The [flags] switches make the next load or
/// save fail once (or the next load come back empty), then reset.
class MockNoticeServer implements DebugControls {
  MockNoticeServer({required this._loadSeed, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final Future<String> Function() _loadSeed;
  final DateTime Function() _clock;

  Future<void>? _loading;
  final List<Map<String, dynamic>> _rows = [];

  @override
  DebugFlags flags = const DebugFlags();

  static final _singleNotice = RegExp(r'^/notices/([^/]+)/(read|unread)$');

  Future<MockResponse> handle(
    String method,
    String path,
    Map<String, String> query,
  ) async {
    await (_loading ??= _load());

    if (method == 'GET' && path == '/notices') {
      return _getNotices(unreadOnly: query['filter'] == 'unread');
    }
    if (method == 'POST' && path == '/notices/read-all') {
      return _markAllRead();
    }
    final match = _singleNotice.firstMatch(path);
    if (method == 'POST' && match != null) {
      return _setRead(match.group(1)!, isRead: match.group(2) == 'read');
    }
    return _error(404, 'not_found');
  }

  // GET /notices and GET /notices?filter=unread
  MockResponse _getNotices({required bool unreadOnly}) {
    if (flags.failNextLoad) {
      flags = flags.copyWith(failNextLoad: false);
      return _error(503, 'service_unavailable');
    }
    final returnEmpty = flags.emptyNextLoad;
    if (returnEmpty) flags = flags.copyWith(emptyNextLoad: false);

    final notices = [
      for (final row in _rows)
        if (!unreadOnly || row['is_read'] != true) Map.of(row),
    ];

    return (
      status: 200,
      body: {
        'server_time': _clock().toUtc().toIso8601String(),
        // Empty state, the brief's way: comment out the next line and
        // uncomment the one after it. (The debug sheet's "Return an empty
        // list" switch does the same without editing code.)
        'notices': returnEmpty ? <Object>[] : notices,
        // 'notices': <Object>[],
      },
    );
  }

  // POST /notices/{id}/read and POST /notices/{id}/unread
  MockResponse _setRead(String id, {required bool isRead}) {
    if (_consumeSaveFailure()) return _error(500, 'save_failed');
    final row = _rows.where((r) => r['id'] == id).firstOrNull;
    if (row == null) return _error(404, 'notice_not_found');
    row['is_read'] = isRead;
    return (status: 200, body: {'id': id, 'is_read': isRead});
  }

  // POST /notices/read-all
  MockResponse _markAllRead() {
    if (_consumeSaveFailure()) return _error(500, 'save_failed');
    var updated = 0;
    for (final row in _rows) {
      if (row['is_read'] != true) {
        row['is_read'] = true;
        updated++;
      }
    }
    return (status: 200, body: {'updated': updated});
  }

  bool _consumeSaveFailure() {
    if (!flags.failNextSave) return false;
    flags = flags.copyWith(failNextSave: false);
    return true;
  }

  MockResponse _error(int status, String code) =>
      (status: status, body: {'error': code});

  /// Reads the seed file once. Its dates are written relative to
  /// `seed_time`; they are moved forward by however long ago that was, so
  /// "2 h ago" in the file is still "2 h ago" today.
  Future<void> _load() async {
    final json = jsonDecode(await _loadSeed()) as Map<String, dynamic>;
    final seedTime = DateTime.parse(json['seed_time'] as String);
    final shift = _clock().difference(seedTime);

    _rows
      ..clear()
      ..addAll([
        for (final raw in json['notices'] as List<dynamic>)
          {
            ...raw as Map<String, dynamic>,
            'published_at': DateTime.parse(raw['published_at'] as String)
                .add(shift)
                .toUtc()
                .toIso8601String(),
          },
      ])
      ..sort(
        (a, b) => (b['published_at'] as String).compareTo(
          a['published_at'] as String,
        ),
      );
  }
}
