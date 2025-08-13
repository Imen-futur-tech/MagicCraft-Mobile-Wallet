import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A class that contains all theme configurations for the application.
/// Implements Mystical Minimalism design with Arcane Depths color scheme
/// for cryptocurrency wallet applications.
class AppTheme {
  AppTheme._();

  // Arcane Depths Color Palette
  static const Color primaryBackgroundDark = Color(0xFF1A1B2F);
  static const Color secondaryBackgroundDark = Color(0xFF252641);
  static const Color accentPurple = Color(0xFF6E4B9E);
  static const Color goldHighlight = Color(0xFFF1C40F);
  static const Color successGreen = Color(0xFF2ECC71);
  static const Color warningAmber = Color(0xFFF39C12);
  static const Color errorRed = Color(0xFFE74C3C);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA0A3BD);
  static const Color borderSubtle = Color(0xFF3A3B52);

  // Light theme colors (minimal usage for crypto apps)
  static const Color primaryBackgroundLight = Color(0xFFF8F9FA);
  static const Color secondaryBackgroundLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF1A1B2F);
  static const Color textSecondaryLight = Color(0xFF6C757D);

  // Shadow and overlay colors
  static const Color shadowDark = Color(0x33000000);
  static const Color overlayDark = Color(0x80000000);

  /// Dark theme - Primary theme for crypto wallet
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: goldHighlight,
      onPrimary: primaryBackgroundDark,
      primaryContainer: accentPurple,
      onPrimaryContainer: textPrimary,
      secondary: accentPurple,
      onSecondary: textPrimary,
      secondaryContainer: secondaryBackgroundDark,
      onSecondaryContainer: textPrimary,
      tertiary: successGreen,
      onTertiary: primaryBackgroundDark,
      tertiaryContainer: successGreen.withValues(alpha: 0.2),
      onTertiaryContainer: successGreen,
      error: errorRed,
      onError: textPrimary,
      surface: secondaryBackgroundDark,
      onSurface: textPrimary,
      onSurfaceVariant: textSecondary,
      outline: borderSubtle,
      outlineVariant: borderSubtle.withValues(alpha: 0.5),
      shadow: shadowDark,
      scrim: overlayDark,
      inverseSurface: textPrimary,
      onInverseSurface: primaryBackgroundDark,
      inversePrimary: accentPurple,
    ),
    scaffoldBackgroundColor: primaryBackgroundDark,
    cardColor: secondaryBackgroundDark,
    dividerColor: borderSubtle,

    // AppBar Theme - Mystical minimalism
    appBarTheme: AppBarTheme(
      backgroundColor: primaryBackgroundDark,
      foregroundColor: textPrimary,
      elevation: 0,
      shadowColor: shadowDark,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.15,
      ),
      iconTheme: const IconThemeData(
        color: textPrimary,
        size: 24,
      ),
      actionsIconTheme: const IconThemeData(
        color: textPrimary,
        size: 24,
      ),
    ),

    // Card Theme - Elevated surfaces
    cardTheme: CardTheme(
      color: secondaryBackgroundDark,
      elevation: 4,
      shadowColor: shadowDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      margin: const EdgeInsets.all(8.0),
    ),

    // Bottom Navigation - Contextual navigation
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: secondaryBackgroundDark,
      selectedItemColor: goldHighlight,
      unselectedItemColor: textSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      selectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // FloatingActionButton - Contextual actions
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: goldHighlight,
      foregroundColor: primaryBackgroundDark,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
    ),

    // Button Themes
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: primaryBackgroundDark,
        backgroundColor: goldHighlight,
        elevation: 2,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: goldHighlight,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        side: const BorderSide(color: goldHighlight, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: accentPurple,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
      ),
    ),

    // Text Theme - Inter font family
    textTheme: _buildTextTheme(isDark: true),

    // Input Decoration - Smart address input styling
    inputDecorationTheme: InputDecorationTheme(
      fillColor: primaryBackgroundDark,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: borderSubtle),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: borderSubtle),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: goldHighlight, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: errorRed),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: errorRed, width: 2),
      ),
      labelStyle: GoogleFonts.inter(
        color: textSecondary,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: GoogleFonts.inter(
        color: textSecondary.withValues(alpha: 0.7),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      prefixIconColor: textSecondary,
      suffixIconColor: textSecondary,
    ),

    // Switch Theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return goldHighlight;
        }
        return textSecondary;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return goldHighlight.withValues(alpha: 0.3);
        }
        return borderSubtle;
      }),
    ),

    // Checkbox Theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return goldHighlight;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(primaryBackgroundDark),
      side: const BorderSide(color: borderSubtle, width: 2),
    ),

    // Radio Theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return goldHighlight;
        }
        return borderSubtle;
      }),
    ),

    // Progress Indicator Theme
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: goldHighlight,
      linearTrackColor: borderSubtle,
      circularTrackColor: borderSubtle,
    ),

    // Slider Theme
    sliderTheme: SliderThemeData(
      activeTrackColor: goldHighlight,
      thumbColor: goldHighlight,
      overlayColor: goldHighlight.withValues(alpha: 0.2),
      inactiveTrackColor: borderSubtle,
      valueIndicatorColor: goldHighlight,
      valueIndicatorTextStyle: GoogleFonts.inter(
        color: primaryBackgroundDark,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),

    // TabBar Theme
    tabBarTheme: TabBarTheme(
      labelColor: goldHighlight,
      unselectedLabelColor: textSecondary,
      indicatorColor: goldHighlight,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Tooltip Theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: secondaryBackgroundDark,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: shadowDark,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      textStyle: GoogleFonts.inter(
        color: textPrimary,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // SnackBar Theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: secondaryBackgroundDark,
      contentTextStyle: GoogleFonts.inter(
        color: textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      actionTextColor: goldHighlight,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      elevation: 6,
    ),

    // Dialog Theme
    dialogTheme: DialogTheme(
      backgroundColor: secondaryBackgroundDark,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      titleTextStyle: GoogleFonts.inter(
        color: textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      contentTextStyle: GoogleFonts.inter(
        color: textSecondary,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
    ),
  );

  /// Light theme - Minimal usage for crypto applications
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: accentPurple,
      onPrimary: textPrimary,
      primaryContainer: accentPurple.withValues(alpha: 0.1),
      onPrimaryContainer: accentPurple,
      secondary: goldHighlight,
      onSecondary: primaryBackgroundDark,
      secondaryContainer: goldHighlight.withValues(alpha: 0.1),
      onSecondaryContainer: goldHighlight,
      tertiary: successGreen,
      onTertiary: textPrimary,
      tertiaryContainer: successGreen.withValues(alpha: 0.1),
      onTertiaryContainer: successGreen,
      error: errorRed,
      onError: textPrimary,
      surface: secondaryBackgroundLight,
      onSurface: textPrimaryLight,
      onSurfaceVariant: textSecondaryLight,
      outline: textSecondaryLight.withValues(alpha: 0.3),
      outlineVariant: textSecondaryLight.withValues(alpha: 0.2),
      shadow: Colors.black26,
      scrim: Colors.black54,
      inverseSurface: primaryBackgroundDark,
      onInverseSurface: textPrimary,
      inversePrimary: goldHighlight,
    ),
    scaffoldBackgroundColor: primaryBackgroundLight,
    cardColor: secondaryBackgroundLight,
    dividerColor: textSecondaryLight.withValues(alpha: 0.2),
    textTheme: _buildTextTheme(isDark: false), dialogTheme: DialogThemeData(backgroundColor: secondaryBackgroundLight),
    // Additional light theme configurations would follow the same pattern
  );

  /// Helper method to build text theme with Inter font family
  static TextTheme _buildTextTheme({required bool isDark}) {
    final Color textHigh = isDark ? textPrimary : textPrimaryLight;
    final Color textMedium = isDark ? textSecondary : textSecondaryLight;
    final Color textDisabled = isDark
        ? textSecondary.withValues(alpha: 0.6)
        : textSecondaryLight.withValues(alpha: 0.6);

    return TextTheme(
      // Display styles - Headings
      displayLarge: GoogleFonts.inter(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        color: textHigh,
        letterSpacing: -0.25,
      ),
      displayMedium: GoogleFonts.inter(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        color: textHigh,
      ),
      displaySmall: GoogleFonts.inter(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: textHigh,
      ),

      // Headline styles
      headlineLarge: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: textHigh,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: textHigh,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textHigh,
      ),

      // Title styles
      titleLarge: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: textHigh,
        letterSpacing: 0.15,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: textHigh,
        letterSpacing: 0.15,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textHigh,
        letterSpacing: 0.1,
      ),

      // Body styles
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textHigh,
        letterSpacing: 0.5,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textHigh,
        letterSpacing: 0.25,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textMedium,
        letterSpacing: 0.4,
      ),

      // Label styles
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textHigh,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textMedium,
        letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: textDisabled,
        letterSpacing: 0.5,
      ),
    );
  }

  /// Data text style using JetBrains Mono for addresses and hashes
  static TextStyle dataTextStyle({
    required bool isDark,
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: isDark ? textPrimary : textPrimaryLight,
      letterSpacing: 0.5,
    );
  }

  /// Box shadow for elevated elements
  static List<BoxShadow> get elevatedShadow => [
        BoxShadow(
          color: shadowDark,
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ];

  /// Box shadow for floating elements
  static List<BoxShadow> get floatingShadow => [
        BoxShadow(
          color: shadowDark,
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ];
}
