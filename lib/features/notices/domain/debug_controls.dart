import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_controls.freezed.dart';
part 'debug_controls.g.dart';

/// One-shot switches for demoing failure paths. The mock API never fails on
/// its own; each switch makes the next matching call fail (or come back
/// empty) once, then turns itself off.
@freezed
abstract class DebugFlags with _$DebugFlags {
  const factory DebugFlags({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
    @Default(false) bool emptyNextLoad,
  }) = _DebugFlags;
}

abstract interface class DebugControls {
  DebugFlags get flags;

  set flags(DebugFlags value);
}

/// Bound to the mock server in `lib/app/di.dart`.
@Riverpod(keepAlive: true)
DebugControls debugControls(Ref ref) {
  throw UnimplementedError('debugControlsProvider is bound in app/di.dart');
}
