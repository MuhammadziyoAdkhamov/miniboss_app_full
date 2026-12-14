import 'package:flutter/material.dart';

/// Ilova temasi. "Daftar kabi sodda": katta shrift (asosiy matn ≥ 16,
/// raqamlar ≥ 18), bosiladigan joylar ≥ 48 px.
abstract final class AppTheme {
  static const Color _seed = Color(0xFF1F5FAD);

  /// Qizil — xato, manfiy qoldiq, "Internet yo'q".
  static const Color danger = Color(0xFFC62828);

  /// Yashil — kirim, yakunlangan.
  static const Color success = Color(0xFF2E7D32);

  /// To'q sariq — kutayotgan son.
  static const Color warning = Color(0xFFB26A00);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(seedColor: _seed);
    return _build(scheme);
  }

  static ThemeData _build(ColorScheme scheme) {
    final base = ThemeData(colorScheme: scheme, useMaterial3: true);
    final text = base.textTheme.copyWith(
      bodyLarge: base.textTheme.bodyLarge?.copyWith(fontSize: 17),
      bodyMedium: base.textTheme.bodyMedium?.copyWith(fontSize: 16),
      bodySmall: base.textTheme.bodySmall?.copyWith(fontSize: 14),
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
      ),
      labelLarge: base.textTheme.labelLarge?.copyWith(fontSize: 16),
    );
    const minTap = Size(48, 48);
    return base.copyWith(
      textTheme: text,
      scaffoldBackgroundColor: const Color(0xFFF6F7F9),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: text.titleLarge?.copyWith(color: scheme.onSurface),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: const OutlineInputBorder(),
        filled: true,
        fillColor: scheme.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        labelStyle: const TextStyle(fontSize: 16),
        errorStyle: const TextStyle(fontSize: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 52),
          textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: minTap,
          textStyle: const TextStyle(fontSize: 16),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: minTap,
          textStyle: const TextStyle(fontSize: 16),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: minTap),
      ),
      chipTheme: base.chipTheme.copyWith(
        labelStyle: const TextStyle(fontSize: 15),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      ),
      listTileTheme: const ListTileThemeData(
        minTileHeight: 56,
        titleTextStyle: TextStyle(fontSize: 17, color: Colors.black87),
        subtitleTextStyle: TextStyle(fontSize: 15, color: Colors.black54),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        contentTextStyle: TextStyle(fontSize: 16),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1),
    );
  }

  /// Raqamlar uchun uslub (≥ 18).
  static TextStyle number(BuildContext context, {Color? color, double size = 18}) {
    return TextStyle(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color ?? Theme.of(context).colorScheme.onSurface,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}

/// Ekran kengligiga qarab moslashish (qurilma turiga emas).
abstract final class Breakpoints {
  static const double compact = 600;
  static const double expanded = 1100;

  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= compact;
}
