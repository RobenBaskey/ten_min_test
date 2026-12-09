import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Semantic colours for the notice board that the Material [ColorScheme]
/// has no slot for.
@immutable
class NoticePalette extends ThemeExtension<NoticePalette> {
  const NoticePalette({
    required this.unreadAccent,
    required this.iconTile,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.emptyIllustration,
    required this.errorIllustration,
    required this.readOpacity,
  });

  /// Accent bar and "New" label on unread cards.
  final Color unreadAccent;

  /// Background of the square category icon.
  final Color iconTile;

  final Color skeletonBase;
  final Color skeletonHighlight;

  /// Circle behind the empty-state megaphone.
  final Color emptyIllustration;

  /// Circle behind the error-state warning icon.
  final Color errorIllustration;

  /// Opacity applied to read cards so they fade back.
  final double readOpacity;

  @override
  NoticePalette copyWith({
    Color? unreadAccent,
    Color? iconTile,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? emptyIllustration,
    Color? errorIllustration,
    double? readOpacity,
  }) {
    return NoticePalette(
      unreadAccent: unreadAccent ?? this.unreadAccent,
      iconTile: iconTile ?? this.iconTile,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      emptyIllustration: emptyIllustration ?? this.emptyIllustration,
      errorIllustration: errorIllustration ?? this.errorIllustration,
      readOpacity: readOpacity ?? this.readOpacity,
    );
  }

  @override
  NoticePalette lerp(ThemeExtension<NoticePalette>? other, double t) {
    if (other is! NoticePalette) return this;
    return NoticePalette(
      unreadAccent: Color.lerp(unreadAccent, other.unreadAccent, t)!,
      iconTile: Color.lerp(iconTile, other.iconTile, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      emptyIllustration: Color.lerp(
        emptyIllustration,
        other.emptyIllustration,
        t,
      )!,
      errorIllustration: Color.lerp(
        errorIllustration,
        other.errorIllustration,
        t,
      )!,
      readOpacity: lerpDouble(readOpacity, other.readOpacity, t)!,
    );
  }
}
