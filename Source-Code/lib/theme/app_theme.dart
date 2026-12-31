import 'package:material_ui/material_ui.dart';

abstract final class PhotoraColors {
  // Core premium aurora palette (Purple, Pink, Blue, Black)
  static const voidBlack = Color(0xFF060612);
  static const obsidian = Color(0xFF0F0E24);
  static const midnightSurface = Color(0xFF161433);

  static const royalIndigo = Color(0xFF7C3AED); // Neon Purple
  static const saffron = Color(0xFFEC4899); // Vivid Pink accent
  static const peacockTeal = Color(0xFF2563EB); // Electric Blue
  static const electricCyan = Color(0xFF00D4FF);
  static const lotusPink = Color(0xFFFF3E9D);
  static const marigold = Color(0xFFFFB703);

  // Semantic legal status colors (high contrast on dark & light glass)
  static const emeraldSafe = Color(0xFF10D98F);
  static const amberCaution = Color(0xFFFFB020);
  static const crimsonRestricted = Color(0xFFFF4D6D);
  static const consentPurple = Color(0xFFC084FC);

  static const lightCanvas = Color(0xFFF3EFFF);
  static const darkCanvas = voidBlack;
  static const darkSurface = midnightSurface;

  // Signature gradients
  static const List<Color> auroraHero = [
    Color(0xFF5B21B6),
    Color(0xFFDB2777),
    Color(0xFF2563EB),
  ];

  static const List<Color> darkBackdrop = [
    Color(0xFF05050F),
    Color(0xFF1A0B3B),
    Color(0xFF0B1437),
    Color(0xFF060612),
  ];

  static const List<Color> lightBackdrop = [
    Color(0xFFF6F0FF),
    Color(0xFFFFEAF5),
    Color(0xFFE8F1FF),
  ];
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
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Color(0xFF171033),
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white.withValues(alpha: 0.72),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.85), width: 1.2),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white.withValues(alpha: 0.68),
        indicatorColor: PhotoraColors.royalIndigo.withValues(alpha: 0.16),
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected ? PhotoraColors.royalIndigo : const Color(0xFF4F4670),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? PhotoraColors.royalIndigo : const Color(0xFF4F4670),
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.78),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: PhotoraColors.royalIndigo.withValues(alpha: 0.18)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: PhotoraColors.royalIndigo.withValues(alpha: 0.18)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: PhotoraColors.lotusPink, width: 1.8),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        backgroundColor: Colors.white.withValues(alpha: 0.68),
        side: BorderSide(color: PhotoraColors.royalIndigo.withValues(alpha: 0.15)),
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: PhotoraColors.royalIndigo,
      primary: const Color(0xFFA78BFA),
      secondary: PhotoraColors.lotusPink,
      tertiary: PhotoraColors.electricCyan,
      brightness: Brightness.dark,
      surface: PhotoraColors.obsidian,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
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
        backgroundColor: PhotoraColors.voidBlack.withValues(alpha: 0.62),
        indicatorColor: PhotoraColors.lotusPink.withValues(alpha: 0.28),
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected ? Colors.white : const Color(0xFFB5B2D4),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? PhotoraColors.electricCyan : const Color(0xFFB5B2D4),
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.09),
        labelStyle: const TextStyle(color: Color(0xFFD6D2F0)),
        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.45)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.18)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.18)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: PhotoraColors.electricCyan, width: 1.8),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        backgroundColor: Colors.white.withValues(alpha: 0.08),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.16)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: const Color(0xFF120F2B).withValues(alpha: 0.94),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
    );
  }
}
