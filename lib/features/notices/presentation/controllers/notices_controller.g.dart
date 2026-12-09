// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads the notice board and owns every change to it.
///
/// Read changes are optimistic: the list updates at once, the save goes to
/// the server afterwards, and a failed save is undone with a snackbar that
/// offers Retry.

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Loads the notice board and owns every change to it.
///
/// Read changes are optimistic: the list updates at once, the save goes to
/// the server afterwards, and a failed save is undone with a snackbar that
/// offers Retry.
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticeBoard> {
  /// Loads the notice board and owns every change to it.
  ///
  /// Read changes are optimistic: the list updates at once, the save goes to
  /// the server afterwards, and a failed save is undone with a snackbar that
  /// offers Retry.
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'f254600c50c2bdab42db14af5333ed716f421d7a';

/// Loads the notice board and owns every change to it.
///
/// Read changes are optimistic: the list updates at once, the save goes to
/// the server afterwards, and a failed save is undone with a snackbar that
/// offers Retry.

abstract class _$NoticesController extends $AsyncNotifier<NoticeBoard> {
  FutureOr<NoticeBoard> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<NoticeBoard>, NoticeBoard>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeBoard>, NoticeBoard>,
              AsyncValue<NoticeBoard>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
