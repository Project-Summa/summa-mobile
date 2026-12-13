import 'package:material_ui/material_ui.dart';

/// Design tokens from `summa-docs/docs/phase-0/07_DESIGN_SYSTEM.md`
/// (Figma `MVP — Dashboard` baseline, ADR-008).
abstract final class AppColors {
  // Default accent — purple
  static const purple50 = Color(0xFFF3E8FF);
  static const purple100 = Color(0xFFE7E5FB);
  static const purple500 = Color(0xFFA44DDD);
  static const purple600 = Color(0xFF8B1FD4);
  static const purple700 = Color(0xFF7A0AC2);
  static const purple800 = Color(0xFF5C0A92);
  static const purple900 = Color(0xFF460E7B);

  // Dark surfaces (Figma navy)
  static const darkCanvas = Color(0xFF070E21);
  static const darkSurface = Color(0xFF0F172A);
  static const darkSubtle = Color(0xFF101936);

  // Light neutrals
  static const lightCanvas = Color(0xFFF7F9FC);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightSubtle = Color(0xFFF1F3F5);

  // Semantic — income/expense (AA text tones on light)
  static const incomeText = Color(0xFF047857);
  static const incomeIcon = Color(0xFF10B981);
  static const expenseText = Color(0xFFDC2626);
  static const expenseIcon = Color(0xFFEF4444);

  static const textPrimaryLight = Color(0xFF111827);
  static const textSecondaryLight = Color(0xFF4B5563);
  static const textPrimaryDark = Color(0xFFFFFFFF);
  static const textSecondaryDark = Color(0xFF98A9B5);
}

/// Curated accent set (user-selectable).
abstract final class AccentPalette {
  static const purple = Color(0xFF7A0AC2);
  static const blue = Color(0xFF3854D6);
  static const indigo = Color(0xFF534D9F);
  static const coral = Color(0xFFDA4E4E);

  static const all = <String, Color>{
    'purple': purple,
    'blue': blue,
    'indigo': indigo,
    'coral': coral,
  };
}
