// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_controls.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Bound to the mock server in `lib/app/di.dart`.

@ProviderFor(debugControls)
final debugControlsProvider = DebugControlsProvider._();

/// Bound to the mock server in `lib/app/di.dart`.

final class DebugControlsProvider
    extends $FunctionalProvider<DebugControls, DebugControls, DebugControls>
    with $Provider<DebugControls> {
  /// Bound to the mock server in `lib/app/di.dart`.
  DebugControlsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugControlsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugControlsHash();

  @$internal
  @override
  $ProviderElement<DebugControls> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DebugControls create(Ref ref) {
    return debugControls(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugControls value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugControls>(value),
    );
  }
}

String _$debugControlsHash() => r'f230549748c23eaa52d672708a7184fa04ebf0bd';
