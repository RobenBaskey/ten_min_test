import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'mock_api_config.dart';
import 'mock_notice_server.dart';

/// A Dio [HttpClientAdapter] that answers from [MockNoticeServer] instead of
/// the network, so the repository uses Dio exactly as it would with a real
/// backend.
///
/// It waits [loadLatency] for reads and [saveLatency] for writes, then checks
/// [isOnline]. If the device is offline the request fails with a connection
/// error, so turning off Wi-Fi and mobile data shows the real error state.
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    required this._server,
    required this._isOnline,
    this.loadLatency = MockApiConfig.loadLatency,
    this.saveLatency = MockApiConfig.saveLatency,
  });

  final MockNoticeServer _server;
  final Future<bool> Function() _isOnline;
  final Duration loadLatency;
  final Duration saveLatency;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await Future<void>.delayed(
      options.method == 'GET' ? loadLatency : saveLatency,
    );

    if (!await _isOnline()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'The device is offline',
      );
    }

    final response = await _server.handle(
      options.method,
      options.uri.path,
      options.uri.queryParameters,
    );
    return ResponseBody.fromString(
      jsonEncode(response.body),
      response.status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
