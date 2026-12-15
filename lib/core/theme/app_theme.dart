
import 'package:flutter/material.dart';

@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    this.xs = 4,
    this.sm = 8,
    this.md = 16,
    this.lg = 24,
  });

  final double xs, sm, md, lg;

  @override
  AppSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
  }) =>
      AppSpacing(
        xs: xs ?? this.xs,
        sm: sm ?? this.sm,
        md: md ?? this.md,
        lg: lg ?? this.lg,
      );

  @override
  AppSpacing lerp(AppSpacing? other, double t) => this;
}

extension SpacingX on BuildContext {
  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;
}

class AppTheme {
  static const _primary = Color(0xFF0891B2);
  static const _tint = Color(0xFFE6F6FA);
  static const _ink = Color(0xFF0F2530);
  static const _danger = Color(0xFFE5484D);

  static ThemeData get light => _build(
        ColorScheme.fromSeed(
          seedColor: _primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: _primary,
          onSurface: _ink,
          primaryContainer: _tint,
          onPrimaryContainer: _ink,
          error: _danger,
        ),
      );

  static ThemeData get dark => _build(
        ColorScheme.fromSeed(
          seedColor: _primary,
          brightness: Brightness.dark,
        ).copyWith(error: _danger),
      );

  static ThemeData _build(ColorScheme cs) => ThemeData(
        useMaterial3: true,
        colorScheme: cs,
        scaffoldBackgroundColor: cs.surface,
        extensions: const [AppSpacing()],
        appBarTheme: AppBarTheme(
          backgroundColor: cs.surface,
          scrolledUnderElevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: cs.onSurface,
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: cs.inverseSurface,
          contentTextStyle: TextStyle(color: cs.onInverseSurface),
          actionTextColor: Colors.amber,
        ),
      );
}
