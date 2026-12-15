import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Ranglar palitrasi — iOS uslubi: kulrang guruh foni ustida oq kartalar,
/// bitta aniq ko'k urg'u rangi. Matn ranglari oq fonda WCAG AA (≥ 4.5:1)
/// kontrastga ega.
abstract final class AppColors {
  /// Urg'u: tugmalar, tanlangan holat, havolalar.
  static const Color primary = Color(0xFF0A62E0);
  static const Color primarySoft = Color(0xFFE8F0FD);
  static const Color onPrimarySoft = Color(0xFF0B3F94);

  /// Brend: kirish ekrani va asosiy kartochka foni.
  static const Color navy = Color(0xFF0B1B3F);
  static const Color navy2 = Color(0xFF1D3F86);

  /// Matn: asosiy, ikkinchi darajali, uchinchi (faqat yirik matn/belgi).
  static const Color ink = Color(0xFF0E1525);
  static const Color ink2 = Color(0xFF5A6273);
  static const Color ink3 = Color(0xFF8B93A2);

  /// Fonlar.
  static const Color background = Color(0xFFF2F3F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color fill = Color(0xFFEFF1F5);
  static const Color separator = Color(0xFFE4E7EC);
  static const Color border = Color(0xFFD5DAE1);

  /// Holatlar (matn uchun to'q, fon uchun och).
  static const Color success = Color(0xFF1C8139);
  static const Color successSoft = Color(0xFFE5F4EA);
  static const Color danger = Color(0xFFD1001C);
  static const Color dangerSoft = Color(0xFFFDE9EB);
  static const Color warning = Color(0xFFB85600);
  static const Color warningSoft = Color(0xFFFFF0E0);

  /// Belgi fonlari uchun qo'shimcha ranglar (statistika kartochkalari).
  static const Color violet = Color(0xFF6A47D6);
  static const Color teal = Color(0xFF0A7F86);
  static const Color pink = Color(0xFFC2185B);
  static const Color indigo = Color(0xFF3949AB);
}

/// Ilova temasi. "Daftar kabi sodda": katta shrift (asosiy matn ≥ 16,
/// raqamlar ≥ 18), bosiladigan joylar ≥ 48 px. Ko'rinishi iOS'ga yaqin:
/// Inter shrifti, katta sarlavhalar, yumshoq soyali kartalar, iOS sahifa
/// o'tishlari.
abstract final class AppTheme {
  static const String fontFamily = 'Inter';

  /// Qizil — xato, manfiy qoldiq, "Internet yo'q".
  static const Color danger = AppColors.danger;

  /// Yashil — kirim, yakunlangan.
  static const Color success = AppColors.success;

  /// To'q sariq — kutayotgan son.
  static const Color warning = AppColors.warning;

  static const double radius = 18;
  static const double radiusSmall = 12;

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    ).copyWith(
      primary: AppColors.primary,
      onPrimary: Colors.white,
      primaryContainer: AppColors.primarySoft,
      onPrimaryContainer: AppColors.onPrimarySoft,
      secondary: AppColors.navy,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.primarySoft,
      onSecondaryContainer: AppColors.onPrimarySoft,
      tertiaryContainer: AppColors.warningSoft,
      onTertiaryContainer: const Color(0xFF7A3A00),
      error: AppColors.danger,
      onError: Colors.white,
      errorContainer: AppColors.dangerSoft,
      onErrorContainer: const Color(0xFF8C0013),
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.ink2,
      surfaceTint: Colors.transparent,
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: const Color(0xFFF8F9FB),
      surfaceContainer: AppColors.fill,
      surfaceContainerHigh: const Color(0xFFE9ECF1),
      surfaceContainerHighest: const Color(0xFFE4E7EC),
      outline: AppColors.ink3,
      outlineVariant: AppColors.separator,
      shadow: AppColors.navy,
    );
    return _build(scheme);
  }

  static ThemeData _build(ColorScheme scheme) {
    final base = ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      fontFamily: fontFamily,
    );
    TextStyle? tune(TextStyle? s, double size, FontWeight w, {double spacing = 0, Color? color}) =>
        s?.copyWith(
          fontSize: size,
          fontWeight: w,
          letterSpacing: spacing,
          color: color ?? AppColors.ink,
          fontFamily: fontFamily,
        );
    final t = base.textTheme;
    final text = t.copyWith(
      displaySmall: tune(t.displaySmall, 34, FontWeight.w800, spacing: -0.8),
      headlineMedium: tune(t.headlineMedium, 30, FontWeight.w800, spacing: -0.7),
      headlineSmall: tune(t.headlineSmall, 24, FontWeight.w700, spacing: -0.4),
      titleLarge: tune(t.titleLarge, 21, FontWeight.w700, spacing: -0.3),
      titleMedium: tune(t.titleMedium, 18, FontWeight.w600, spacing: -0.2),
      titleSmall: tune(t.titleSmall, 16, FontWeight.w600, spacing: -0.1),
      bodyLarge: tune(t.bodyLarge, 17, FontWeight.w400, spacing: -0.2),
      bodyMedium: tune(t.bodyMedium, 16, FontWeight.w400, spacing: -0.1),
      bodySmall: tune(t.bodySmall, 14, FontWeight.w400, color: AppColors.ink2),
      labelLarge: tune(t.labelLarge, 16, FontWeight.w600, spacing: -0.1),
      labelMedium: tune(t.labelMedium, 14, FontWeight.w600),
      labelSmall: tune(t.labelSmall, 12.5, FontWeight.w600),
    );
    TextStyle style(double size, {FontWeight w = FontWeight.w400, Color? color, double spacing = -0.1}) =>
        TextStyle(
          fontFamily: fontFamily,
          fontSize: size,
          fontWeight: w,
          color: color,
          letterSpacing: spacing,
        );
    const minTap = Size(48, 48);
    final cardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: const BorderSide(color: Color(0x0D0E1525)),
    );
    final fieldBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    );
    WidgetStateProperty<T> states<T>(T selected, T other, {T? disabled}) =>
        WidgetStateProperty.resolveWith((s) {
          if (disabled != null && s.contains(WidgetState.disabled)) return disabled;
          return s.contains(WidgetState.selected) ? selected : other;
        });

    return base.copyWith(
      textTheme: text,
      primaryTextTheme: base.primaryTextTheme.apply(fontFamily: fontFamily),
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.background,
      splashFactory: InkSparkle.splashFactory,
      highlightColor: const Color(0x0A0E1525),
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
          TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
          TargetPlatform.fuchsia: CupertinoPageTransitionsBuilder(),
        },
      ),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) => const Icon(Icons.arrow_back_ios_new_rounded, size: 22),
        closeButtonIconBuilder: (_) => const Icon(Icons.close_rounded, size: 26),
      ),
      cupertinoOverrideTheme: const NoDefaultCupertinoThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        // Kontent ostiga kirganda — ingichka soya (iOS navigatsiya chizig'i).
        scrolledUnderElevation: 0.6,
        shadowColor: const Color(0x400B1B3F),
        centerTitle: false,
        titleSpacing: 16,
        toolbarHeight: 56,
        titleTextStyle: style(19, w: FontWeight.w700, color: AppColors.ink, spacing: -0.3),
        iconTheme: const IconThemeData(color: AppColors.primary, size: 26),
        actionsIconTheme: const IconThemeData(color: AppColors.primary, size: 26),
        systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(
          statusBarColor: Colors.transparent,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 1,
        shadowColor: const Color(0x330B1B3F),
        margin: EdgeInsets.zero,
        color: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: cardShape,
      ),
      listTileTheme: ListTileThemeData(
        minTileHeight: 60,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        iconColor: AppColors.ink2,
        titleTextStyle: style(17, w: FontWeight.w500, color: AppColors.ink, spacing: -0.2),
        subtitleTextStyle: style(15, color: AppColors.ink2),
        leadingAndTrailingTextStyle: style(16, w: FontWeight.w600, color: AppColors.ink),
        selectedColor: AppColors.primary,
        selectedTileColor: AppColors.primarySoft,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusSmall)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.fill,
        border: fieldBorder,
        enabledBorder: fieldBorder,
        disabledBorder: fieldBorder,
        focusedBorder: fieldBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: fieldBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
        ),
        focusedErrorBorder: fieldBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.danger, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        labelStyle: style(16, color: AppColors.ink2),
        floatingLabelStyle: WidgetStateTextStyle.resolveWith(
          (s) => style(
            15,
            w: FontWeight.w600,
            color: s.contains(WidgetState.error)
                ? AppColors.danger
                : (s.contains(WidgetState.focused) ? AppColors.primary : AppColors.ink2),
          ),
        ),
        hintStyle: style(16, color: AppColors.ink3),
        helperStyle: style(14, color: AppColors.ink2),
        errorStyle: style(14, w: FontWeight.w500, color: AppColors.danger),
        prefixIconColor: AppColors.ink2,
        suffixIconColor: AppColors.ink2,
        errorMaxLines: 3,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 56),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFFDCE0E7),
          disabledForegroundColor: AppColors.ink3,
          textStyle: style(17, w: FontWeight.w600, spacing: -0.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(64, 52),
          backgroundColor: Colors.white,
          foregroundColor: AppColors.primary,
          textStyle: style(16, w: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 1,
          shadowColor: const Color(0x330B1B3F),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: minTap,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          foregroundColor: AppColors.primary,
          backgroundColor: Colors.white,
          side: const BorderSide(color: AppColors.border),
          textStyle: style(16, w: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: minTap,
          foregroundColor: AppColors.primary,
          textStyle: style(16, w: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: minTap),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 6,
        focusElevation: 6,
        hoverElevation: 8,
        highlightElevation: 8,
        extendedTextStyle: style(17, w: FontWeight.w600, spacing: -0.2),
        extendedPadding: const EdgeInsets.symmetric(horizontal: 22),
        extendedSizeConstraints: const BoxConstraints.tightFor(height: 56),
        shape: const StadiumBorder(),
      ),
      chipTheme: ChipThemeData(
        shape: const StadiumBorder(),
        side: const BorderSide(color: AppColors.border),
        color: WidgetStateProperty.resolveWith((s) {
          if (s.contains(WidgetState.selected)) return AppColors.navy;
          if (s.contains(WidgetState.disabled)) return AppColors.fill;
          return Colors.white;
        }),
        labelStyle: style(15, w: FontWeight.w600).copyWith(
          color: WidgetStateColor.resolveWith(
            (s) => s.contains(WidgetState.selected) ? Colors.white : AppColors.ink,
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.ink2, size: 18),
        checkmarkColor: Colors.white,
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(64, 44)),
          backgroundColor: states(Colors.white, AppColors.fill),
          foregroundColor: states(AppColors.ink, AppColors.ink2),
          textStyle: WidgetStatePropertyAll(style(15, w: FontWeight.w600)),
          side: const WidgetStatePropertyAll(BorderSide(color: AppColors.fill, width: 3)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          elevation: states<double>(1, 0),
          shadowColor: const WidgetStatePropertyAll(Color(0x330B1B3F)),
          visualDensity: VisualDensity.standard,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(Colors.white),
        trackColor: states(const Color(0xFF30B44F), const Color(0xFFDCE0E7),
            disabled: AppColors.fill),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
        thumbIcon: const WidgetStatePropertyAll(
          Icon(Icons.circle, color: Colors.transparent),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: const BorderSide(color: AppColors.ink3, width: 1.5),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 70,
        indicatorColor: AppColors.primarySoft,
        indicatorShape: const StadiumBorder(),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            size: 26,
            color: s.contains(WidgetState.selected) ? AppColors.primary : AppColors.ink2,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => style(
            12.5,
            w: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
            color: s.contains(WidgetState.selected) ? AppColors.primary : AppColors.ink2,
            spacing: 0,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: Colors.white,
        indicatorColor: AppColors.primarySoft,
        indicatorShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        selectedIconTheme: const IconThemeData(color: AppColors.primary, size: 26),
        unselectedIconTheme: const IconThemeData(color: AppColors.ink2, size: 24),
        selectedLabelTextStyle: style(15, w: FontWeight.w700, color: AppColors.primary),
        unselectedLabelTextStyle: style(15, w: FontWeight.w500, color: AppColors.ink),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.ink,
        unselectedLabelColor: AppColors.ink2,
        labelStyle: style(16, w: FontWeight.w700),
        unselectedLabelStyle: style(16, w: FontWeight.w500),
        indicatorColor: AppColors.primary,
        indicatorSize: TabBarIndicatorSize.label,
        indicator: const UnderlineTabIndicator(
          borderSide: BorderSide(color: AppColors.primary, width: 3),
          borderRadius: BorderRadius.vertical(top: Radius.circular(3)),
        ),
        dividerColor: AppColors.separator,
        tabAlignment: TabAlignment.start,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 12,
        shadowColor: const Color(0x550B1B3F),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: style(20, w: FontWeight.w700, color: AppColors.ink, spacing: -0.3),
        contentTextStyle: style(16, color: AppColors.ink2),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        modalBackgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: Color(0xFFCDD2DA),
        dragHandleSize: Size(40, 5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 10,
        shadowColor: const Color(0x440B1B3F),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: style(16, color: AppColors.ink),
        labelTextStyle: WidgetStatePropertyAll(style(16, color: AppColors.ink)),
      ),
      menuTheme: const MenuThemeData(
        style: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(Colors.white),
          surfaceTintColor: WidgetStatePropertyAll(Colors.transparent),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1B2333),
        contentTextStyle: style(16, w: FontWeight.w500, color: Colors.white),
        actionTextColor: const Color(0xFF8CB8FF),
        elevation: 8,
        insetPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.separator, space: 1, thickness: 1),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.fill,
        circularTrackColor: Colors.transparent,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: AppColors.navy,
        headerForegroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        dayStyle: style(16),
        weekdayStyle: style(14, w: FontWeight.w600, color: AppColors.ink2),
        yearStyle: style(16),
        headerHeadlineStyle: style(26, w: FontWeight.w700, color: Colors.white),
        headerHelpStyle: style(15, w: FontWeight.w600, color: Colors.white),
        rangePickerBackgroundColor: Colors.white,
        rangePickerSurfaceTintColor: Colors.transparent,
        rangePickerHeaderBackgroundColor: AppColors.navy,
        rangePickerHeaderForegroundColor: Colors.white,
        rangeSelectionBackgroundColor: AppColors.primarySoft,
      ),
      tooltipTheme: TooltipThemeData(
        textStyle: style(14, color: Colors.white),
        decoration: BoxDecoration(
          color: const Color(0xFF1B2333),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      dataTableTheme: DataTableThemeData(
        headingTextStyle: style(15, w: FontWeight.w700, color: AppColors.ink),
        dataTextStyle: style(15, color: AppColors.ink),
        dividerThickness: 1,
      ),
      badgeTheme: const BadgeThemeData(backgroundColor: AppColors.danger),
    );
  }

  /// Raqamlar uchun uslub (≥ 18), jadval raqamlari bir xil kenglikda.
  static TextStyle number(BuildContext context, {Color? color, double size = 18}) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: size >= 24 ? FontWeight.w800 : FontWeight.w700,
      letterSpacing: size >= 24 ? -0.6 : -0.2,
      color: color ?? Theme.of(context).colorScheme.onSurface,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  /// Kartochka ostidagi yumshoq soya (Card ishlatilmagan joylar uchun).
  static const List<BoxShadow> softShadow = [
    BoxShadow(color: Color(0x0F0B1B3F), blurRadius: 3, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x140B1B3F), blurRadius: 18, offset: Offset(0, 8)),
  ];
}

/// iOS uslubidagi aylantirish: chetida "prujinali" qaytish.
class AppScrollBehavior extends MaterialScrollBehavior {
  const AppScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const BouncingScrollPhysics(parent: RangeMaintainingScrollPhysics());
}

/// Ekran kengligiga qarab moslashish (qurilma turiga emas).
abstract final class Breakpoints {
  static const double compact = 600;
  static const double expanded = 1100;

  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= compact;
}
