import 'package:flutter/material.dart';

class LoopColors {
  const LoopColors._();

  static const scaffold = Color(0xFF060A0F);
  static const background = Color(0xFF0D1117);
  static const card = Color(0xFF161B22);
  static const muted = Color(0xFF21262D);
  static const secondary = Color(0xFF1E2530);
  static const primary = Color(0xFF4F8CFF);
  static const accent = Color(0xFF22C55E);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);
  static const text = Color(0xFFFFFFFF);
  static const dim = Color(0xFF9CA3AF);
  static const border = Color(0x14FFFFFF);
}

ThemeData buildWorkoutLoopTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: LoopColors.primary,
      secondary: LoopColors.secondary,
      surface: LoopColors.card,
      error: LoopColors.danger,
    ),
    scaffoldBackgroundColor: LoopColors.scaffold,
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(
      fontFamily: 'Plus Jakarta Sans',
      bodyColor: LoopColors.text,
      displayColor: LoopColors.text,
    ),
    cardTheme: const CardThemeData(
      color: LoopColors.card,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(24)),
        side: BorderSide(color: LoopColors.border),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: LoopColors.primary,
        foregroundColor: LoopColors.text,
        minimumSize: const Size.fromHeight(56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        textStyle: const TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}
