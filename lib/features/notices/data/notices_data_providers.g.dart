// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mockNoticeServer)
final mockNoticeServerProvider = MockNoticeServerProvider._();

final class MockNoticeServerProvider
    extends
        $FunctionalProvider<
          MockNoticeServer,
          MockNoticeServer,
          MockNoticeServer
        >
    with $Provider<MockNoticeServer> {
  MockNoticeServerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockNoticeServerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockNoticeServerHash();

  @$internal
  @override
  $ProviderElement<MockNoticeServer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MockNoticeServer create(Ref ref) {
    return mockNoticeServer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockNoticeServer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockNoticeServer>(value),
    );
  }
}

String _$mockNoticeServerHash() => r'3ed1a62d98b92bf4173c45b12221c81547d3c16e';

@ProviderFor(noticeDio)
final noticeDioProvider = NoticeDioProvider._();

final class NoticeDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  NoticeDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return noticeDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$noticeDioHash() => r'cc30bfd7b8fb820412d3b1b67d98a177edb680a8';

@ProviderFor(readStateCache)
final readStateCacheProvider = ReadStateCacheProvider._();

final class ReadStateCacheProvider
    extends $FunctionalProvider<ReadStateCache, ReadStateCache, ReadStateCache>
    with $Provider<ReadStateCache> {
  ReadStateCacheProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'readStateCacheProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$readStateCacheHash();

  @$internal
  @override
  $ProviderElement<ReadStateCache> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReadStateCache create(Ref ref) {
    return readStateCache(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReadStateCache value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReadStateCache>(value),
    );
  }
}

String _$readStateCacheHash() => r'2de335fd3b60c3a3d33160dab2ae4029727f7648';

@ProviderFor(noticeRepositoryImpl)
final noticeRepositoryImplProvider = NoticeRepositoryImplProvider._();

final class NoticeRepositoryImplProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  NoticeRepositoryImplProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryImplProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryImplHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepositoryImpl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryImplHash() =>
    r'8385fb0ad44776f6772f0587e1e9195d03e54693';
