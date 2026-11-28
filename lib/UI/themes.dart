import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Themes {
  // Colors

  // Light Theme
  static const Color backgroundLight = Color(0xffF5F4F0);
  static const Color surfaceLight = Color(0xffFFFFFF);
  static const Color dividorLight = Color(0xffECECE6);
  static const Color secondaryTextLight = Color(0xff5F665F);
  static const Color primaryTextLight = Color(0xff171B18);

  // Light Theme
  static const Color backgroundDark = Color(0xff101317);
  static const Color surfaceDark = Color(0xff1A1F26);
  static const Color dividorDark = Color(0xff262C35);
  static const Color secondaryTextDark = Color(0xff9AA3B2);
  static const Color primaryTextDark = Color(0xffEEF1F6);

  static const Color outline = Color(0xff8A918A);
  static const Color accentText = Color(0xff8DB4F5);
  static const Color bar = Color(0xff151A20);
  static const Color track = Color(0xffEDEEE8);

  // Tints
  static const Color tint100 = Color(0xffEEF3FC);
  static const Color deepBlue = Color(0xff3F66BB);
  static const Color tint200 = Color(0xffDCE6F8);

  // Typography
  static TextStyle title = GoogleFonts.inter(
    fontSize: 28,
    letterSpacing: -0.025 * 28,
    fontWeight: FontWeight.w700,
    height: 34 / 28,
  );

  static TextStyle screenTitle = GoogleFonts.inter(
    fontSize: 22,
    letterSpacing: -0.02 * 22,
    fontWeight: FontWeight.w700,
    height: 28 / 22,
  );

  static TextStyle displayNumber = GoogleFonts.inter(
    fontSize: 60,
    height: 64 / 60,
    letterSpacing: -0.03 * 60,
    fontWeight: FontWeight.w700,
  );

  static TextStyle timer = GoogleFonts.inter(
    fontSize: 38,
    fontWeight: FontWeight.w700,
    height: 42 / 38,
  );

  static TextStyle heading = GoogleFonts.inter(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    height: 22 / 17,
    letterSpacing: -0.01 * 17,
  );

  static TextStyle sectionTitle = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 20 / 15,
  );

  static TextStyle itemTitle = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 20 / 15,
  );

  static TextStyle body = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 21 / 14,
  );

  static TextStyle secondary = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 16 / 13,
  );

  static TextStyle caption = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );

  static TextStyle time = GoogleFonts.inter(
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
    height: 16 / 12.5,
  );

  static TextStyle label = GoogleFonts.inter(
    fontSize: 11.5,
    height: 16 / 11.5,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.06 * 11.5,
  );

  static TextStyle button = GoogleFonts.inter(
    fontSize: 16,
    height: 20 / 16,
    fontWeight: FontWeight.w700,
  );

  static List<Color> pickColorsList = [
    Color(0xff5E8FE0),
    Color(0xff9582D2),
    Color(0xff3FA79B),
    Color(0xffE0735F),
    Color(0xffD0922E),
    Color(0xff6B7280),
  ];

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: backgroundLight,
      dividerColor: dividorLight,

      colorScheme: const ColorScheme.light(
        background: backgroundLight,
        surface: surfaceLight,
        outline: outline,
        primary: primaryTextLight,
        secondary: secondaryTextLight,
      ),

      // Text Theme mapping with specific Light Mode coloring
      // textTheme: TextTheme(
      //   displayLarge: displayNumber.copyWith(color: primaryTextLight),
      //   displayMedium: timer.copyWith(color: primaryTextLight),
      //   headlineLarge: title.copyWith(color: primaryTextLight),
      //   headlineMedium: screenTitle.copyWith(color: primaryTextLight),
      //   headlineSmall: heading.copyWith(color: primaryTextLight),
      //   titleLarge: sectionTitle.copyWith(color: primaryTextLight),
      //   titleMedium: itemTitle.copyWith(color: primaryTextLight),
      //   titleSmall: secondary.copyWith(color: secondaryTextLight),
      //   bodyLarge: body.copyWith(color: primaryTextLight),
      //   bodyMedium: time.copyWith(color: secondaryTextLight),
      //   bodySmall: caption.copyWith(color: secondaryTextLight),
      //   labelLarge: button.copyWith(color: primaryTextLight),
      //   labelSmall: label.copyWith(color: secondaryTextLight),
      // ),
      appBarTheme: AppBarThemeData(
        backgroundColor: backgroundLight,
        scrolledUnderElevation: 0,
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,

        // backgroundColor: backgroundLight,
        selectedIconTheme: IconThemeData(size: 24, color: deepBlue),
        unselectedIconTheme: IconThemeData(size: 24, color: secondaryTextLight),

        selectedItemColor: deepBlue,
        unselectedItemColor: primaryTextLight,

        // selectedLabelStyle: caption,
        // unselectedLabelStyle: caption,
      ),
    );
  }

  // --- Dark Theme Factory ---
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundDark,
      dividerColor: dividorDark,

      colorScheme: const ColorScheme.dark(
        background: backgroundDark,
        surface: surfaceDark,
        outline: outline,
        primary: primaryTextDark,
        secondary: secondaryTextDark,
      ),

      // Text Theme mapping with specific Dark Mode coloring
      textTheme: TextTheme(
        displayLarge: displayNumber.copyWith(color: primaryTextDark),
        displayMedium: timer.copyWith(color: primaryTextDark),
        headlineLarge: title.copyWith(color: primaryTextDark),
        headlineMedium: screenTitle.copyWith(color: primaryTextDark),
        headlineSmall: heading.copyWith(color: primaryTextDark),
        titleLarge: sectionTitle.copyWith(color: primaryTextDark),
        titleMedium: itemTitle.copyWith(color: primaryTextDark),
        titleSmall: secondary.copyWith(color: secondaryTextDark),
        bodyLarge: body.copyWith(color: primaryTextDark),
        bodyMedium: time.copyWith(color: secondaryTextDark),
        bodySmall: caption.copyWith(color: secondaryTextDark),
        labelLarge: button.copyWith(color: primaryTextDark),
        labelSmall: label.copyWith(color: secondaryTextDark),
      ),

      appBarTheme: AppBarThemeData(backgroundColor: backgroundDark),
    );
  }
}
