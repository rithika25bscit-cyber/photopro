import 'package:material_ui/material_ui.dart';

abstract final class PhotoraColors {
  // Core brand palette
  static const royalIndigo = Color(0xFF6C2BFF);
  static const saffron = Color(0xFFFF7A2F);
  static const peacockTeal = Color(0xFF00B8D4);
  static const lotusPink = Color(0xFFFF3D9A);
  static const marigold = Color(0xFFFFB703);

  // Premium glassmorphism gradient tokens
  static const electricPurple = Color(0xFF7B2FF7);
  static const neonPink = Color(0xFFFF2E93);
  static const oceanBlue = Color(0xFF2F80ED);
  static const sunsetOrange = Color(0xFFFF7A18);

  static const List<Color> heroGradient = [
    electricPurple,
    neonPink,
    oceanBlue,
    sunsetOrange,
  ];

  static const emeraldSafe = Color(0xFF00B87C);
  static const amberCaution = Color(0xFFF59E0B);
  static const crimsonRestricted = Color(0xFFE53935);
  static const consentPurple = Color(0xFF9C27B0);

  static const lightCanvas = Color(0xFFF7F2FF);
  static const darkCanvas = Color(0xFF0D0B1E);
  static const darkSurface = Color(0xFF171330);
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
        color: Colors.white.withValues(alpha: 0.72),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.85), width: 1.1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white.withValues(alpha: 0.76),
        indicatorColor: PhotoraColors.electricPurple.withValues(alpha: 0.16),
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
        color: Colors.white.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.16), width: 1.1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF141029).withValues(alpha: 0.78),
        indicatorColor: PhotoraColors.neonPink.withValues(alpha: 0.24),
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
