import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/storage/shared_preferences_provider.dart';
import '../domain/notice_repository.dart';
import 'mock/mock_api_config.dart';
import 'mock/mock_notice_adapter.dart';
import 'mock/mock_notice_server.dart';
import 'notice_repository_impl.dart';
import 'read_state_cache.dart';

part 'notices_data_providers.g.dart';

@Riverpod(keepAlive: true)
MockNoticeServer mockNoticeServer(Ref ref) {
  return MockNoticeServer(
    loadSeed: () => rootBundle.loadString(MockApiConfig.seedAsset),
  );
}

@Riverpod(keepAlive: true)
Dio noticeDio(Ref ref) {
  final dio = Dio(BaseOptions(baseUrl: MockApiConfig.baseUrl))
    ..httpClientAdapter = MockNoticeAdapter(
      server: ref.watch(mockNoticeServerProvider),
      isOnline: _deviceIsOnline,
    );
  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
ReadStateCache readStateCache(Ref ref) {
  return ReadStateCache(ref.watch(sharedPreferencesProvider));
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepositoryImpl(Ref ref) {
  return NoticeRepositoryImpl(
    ref.watch(noticeDioProvider),
    ref.watch(readStateCacheProvider),
  );
}

/// True unless every network interface is down (airplane mode, or Wi-Fi and
/// mobile data both off).
Future<bool> _deviceIsOnline() async {
  try {
    final results = await Connectivity().checkConnectivity();
    return results.any((r) => r != ConnectivityResult.none);
  } on PlatformException {
    return true;
  } on MissingPluginException {
    return true;
  }
}
