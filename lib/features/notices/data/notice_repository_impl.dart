import 'package:dio/dio.dart';

import '../domain/notice.dart';
import '../domain/notice_failure.dart';
import '../domain/notice_repository.dart';
import 'dto/notice_dto.dart';
import 'read_state_cache.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._dio, this._cache);

  final Dio _dio;
  final ReadStateCache _cache;

  /// Ids from the last load, so "mark all read" knows what to save locally.
  final Set<String> _knownIds = {};

  @override
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false}) {
    return _guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      final dto = NoticesResponseDto.fromJson(response.data!);
      final saved = _cache.readAll();

      final notices = [
        for (final item in dto.notices)
          _withSavedFlag(item.toDomain(), saved[item.id]),
      ];
      _knownIds.addAll(notices.map((n) => n.id));

      return NoticeFeed(
        serverTime: dto.serverTime,
        notices: unreadOnly
            ? notices.where((n) => !n.isRead).toList()
            : notices,
      );
    });
  }

  @override
  Future<void> markRead(String id) => _setRead(id, isRead: true);

  @override
  Future<void> markUnread(String id) => _setRead(id, isRead: false);

  @override
  Future<int> markAllRead() {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      await _cache.save({for (final id in _knownIds) id: true});
      return response.data!['updated'] as int;
    });
  }

  Future<void> _setRead(String id, {required bool isRead}) {
    return _guard(() async {
      await _dio.post<Map<String, dynamic>>(
        '/notices/$id/${isRead ? 'read' : 'unread'}',
      );
      // Only saved locally once the server has accepted it.
      await _cache.save({id: isRead});
    });
  }

  Notice _withSavedFlag(Notice notice, bool? savedIsRead) =>
      savedIsRead == null ? notice : notice.copyWith(isRead: savedIsRead);

  /// Turns any transport or parsing error into a [NoticeFailure].
  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw switch (e.type) {
        DioExceptionType.badResponse => ServerFailure(e.response?.statusCode),
        DioExceptionType.cancel => const ServerFailure(null),
        _ => const NetworkFailure(),
      };
    } on NoticeFailure {
      rethrow;
    } catch (_) {
      // Malformed response body.
      throw const ServerFailure(null);
    }
  }
}
