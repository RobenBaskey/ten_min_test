// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_events.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Carries the latest event. The screen listens and shows a snackbar.

@ProviderFor(NoticeEvents)
final noticeEventsProvider = NoticeEventsProvider._();

/// Carries the latest event. The screen listens and shows a snackbar.
final class NoticeEventsProvider
    extends $NotifierProvider<NoticeEvents, NoticeEvent?> {
  /// Carries the latest event. The screen listens and shows a snackbar.
  NoticeEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeEventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeEventsHash();

  @$internal
  @override
  NoticeEvents create() => NoticeEvents();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeEvent? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeEvent?>(value),
    );
  }
}

String _$noticeEventsHash() => r'0327548206b3d4a6fea07811d01fb8c94fe7a1eb';

/// Carries the latest event. The screen listens and shows a snackbar.

abstract class _$NoticeEvents extends $Notifier<NoticeEvent?> {
  NoticeEvent? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeEvent?, NoticeEvent?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeEvent?, NoticeEvent?>,
              NoticeEvent?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
