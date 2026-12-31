import 'package:material_ui/material_ui.dart';

abstract final class PhotoraColors {
  static const royalIndigo = Color(0xFF5B2EFF);
  static const saffron = Color(0xFFFF6B2C);
  static const peacockTeal = Color(0xFF00B8A9);
  static const lotusPink = Color(0xFFE84393);
  static const marigold = Color(0xFFFFB703);

  static const emeraldSafe = Color(0xFF00A86B);
  static const amberCaution = Color(0xFFF59E0B);
  static const crimsonRestricted = Color(0xFFE53935);
  static const consentPurple = Color(0xFF9C27B0);

  static const lightCanvas = Color(0xFFFFF9F4);
  static const darkCanvas = Color(0xFF0E1022);
  static const darkSurface = Color(0xFF171A33);
}

abstract final class AppTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: PhotoraColors.royalIndigo,
      primary: PhotoraColors.royalIndigo,
      secondary: PhotoraColors.saffron,
      tertiary: PhotoraColors.peacockTeal,
      brightness: Brightness.light,
      surface: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: PhotoraColors.lightCanvas,
      appBarTheme: const AppBarTheme(
        backgroundColor: PhotoraColors.lightCanvas,
        foregroundColor: Color(0xFF1A1633),
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: PhotoraColors.royalIndigo.withValues(alpha: 0.08)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: PhotoraColors.royalIndigo.withValues(alpha: 0.14),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? PhotoraColors.royalIndigo : const Color(0xFF5D5A74),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? PhotoraColors.royalIndigo : const Color(0xFF5D5A74),
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: PhotoraColors.royalIndigo.withValues(alpha: 0.12)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: PhotoraColors.royalIndigo.withValues(alpha: 0.12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: PhotoraColors.royalIndigo, width: 1.6),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: PhotoraColors.royalIndigo,
      primary: const Color(0xFF9F85FF),
      secondary: PhotoraColors.saffron,
      tertiary: PhotoraColors.peacockTeal,
      brightness: Brightness.dark,
      surface: PhotoraColors.darkSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: PhotoraColors.darkCanvas,
      appBarTheme: const AppBarTheme(
        backgroundColor: PhotoraColors.darkCanvas,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: PhotoraColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF13162B),
        indicatorColor: const Color(0xFF9F85FF).withValues(alpha: 0.22),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? const Color(0xFFBBA9FF) : const Color(0xFFA0A3BD),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? const Color(0xFFBBA9FF) : const Color(0xFFA0A3BD),
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: PhotoraColors.darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xFF9F85FF), width: 1.6),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
