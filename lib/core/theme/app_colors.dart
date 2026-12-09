import 'package:material_ui/material_ui.dart';

/// Raw brand palette from the brief. Only the theme files read these;
/// widgets read colours through [Theme] and its extensions.
abstract final class AppColors {
  static const Color cyan = Color(0xFF0891B2);
  static const Color mist = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color coral = Color(0xFFE5484D);

  // Derived tones used to build the light and dark schemes.
  static const Color cyanLight = Color(0xFF67D3EA);
  static const Color white = Color(0xFFFFFFFF);
  static const Color slate = Color(0xFF5B6B75);
  static const Color line = Color(0xFFD9E2E7);
  static const Color skeleton = Color(0xFFDDE3EA);
  static const Color skeletonHighlight = Color(0xFFF0F3F6);
  static const Color coralTint = Color(0xFFFBE6E4);

  static const Color inkDeep = Color(0xFF08161D);
  static const Color inkSurface = Color(0xFF10232C);
  static const Color inkRaised = Color(0xFF173039);
  static const Color inkLine = Color(0xFF26414C);
  static const Color mistDim = Color(0xFF9DB4BD);
  static const Color coralDark = Color(0xFFFF6B6F);
  static const Color coralTintDark = Color(0xFF3A2024);
}
