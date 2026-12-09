// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_filter.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeFilterController)
final noticeFilterControllerProvider = NoticeFilterControllerProvider._();

final class NoticeFilterControllerProvider
    extends $NotifierProvider<NoticeFilterController, NoticeFilter> {
  NoticeFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterControllerHash();

  @$internal
  @override
  NoticeFilterController create() => NoticeFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$noticeFilterControllerHash() =>
    r'464ce27b24a73d44c7121d3dfab0ab8b97221f13';

abstract class _$NoticeFilterController extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The id of the notice that is open in place, if any. One at a time.

@ProviderFor(ExpandedNotice)
final expandedNoticeProvider = ExpandedNoticeProvider._();

/// The id of the notice that is open in place, if any. One at a time.
final class ExpandedNoticeProvider
    extends $NotifierProvider<ExpandedNotice, String?> {
  /// The id of the notice that is open in place, if any. One at a time.
  ExpandedNoticeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expandedNoticeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expandedNoticeHash();

  @$internal
  @override
  ExpandedNotice create() => ExpandedNotice();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$expandedNoticeHash() => r'5a1c714b1f21286be1ac0ced37efa38202d52bd3';

/// The id of the notice that is open in place, if any. One at a time.

abstract class _$ExpandedNotice extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The notices to draw under the current filter.
///
/// The open notice stays in the list even when it no longer matches. Without
/// this, opening a notice under "Unread" marks it read and it would vanish
/// in the same tap.

@ProviderFor(visibleNotices)
final visibleNoticesProvider = VisibleNoticesProvider._();

/// The notices to draw under the current filter.
///
/// The open notice stays in the list even when it no longer matches. Without
/// this, opening a notice under "Unread" marks it read and it would vanish
/// in the same tap.

final class VisibleNoticesProvider
    extends $FunctionalProvider<List<Notice>, List<Notice>, List<Notice>>
    with $Provider<List<Notice>> {
  /// The notices to draw under the current filter.
  ///
  /// The open notice stays in the list even when it no longer matches. Without
  /// this, opening a notice under "Unread" marks it read and it would vanish
  /// in the same tap.
  VisibleNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visibleNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visibleNoticesHash();

  @$internal
  @override
  $ProviderElement<List<Notice>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Notice> create(Ref ref) {
    return visibleNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Notice> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Notice>>(value),
    );
  }
}

String _$visibleNoticesHash() => r'790cee582d7558ad5cd80e73111f6408aefe16fe';
