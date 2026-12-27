import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const Color espressoDark = Color(0xFF2B1D17);
  static const Color roastBrown = Color(0xFF6B4A3A);
  static const Color caramelAccent = Color(0xFFC48A5A);
  static const Color warmLatte = Color(0xFFE7D6C1);
  static const Color creamSurface = Color(0xFFFAF6F0);

  static const Color minOrderBackground = Color(0xFFF8E9B0);
  static const Color progressOrange = Color(0xFFD97706);
  static const Color successGreen = Color(0xFF2E7D32);
  static const Color unavailableGrey = Color(0xFF9E9E9E);
  static const Color dangerRed = Color(0xFFC62828);
  static const Color timerPink = Color(0xFFFAD2D2);
  static const Color timerRed = Color(0xFFB91C1C);

  static const Color textHeading = Color(0xFF301C16);
  static const Color textMuted = Color(0xFF72564A);
  static const Color textPrice = Color(0xFF873D28);
  static const Color textSuccess = Color(0xFF2DB600);
  static const Color textTimer = Color(0xFFFF0000);
  static const Color textWarmLight = Color(0xFFE8C3A4);
  static const Color textBrownDeep = Color(0xFF48230D);
  static const Color summarySurface = Color(0xFFDFCBB2);

  static const Color outerBackdrop = Color(0xFF1E1612);
  static const Color subtleBorder = Color(0x262B1D17);
  static const Color hintText = Color(0x802B1D17);
}

class AppFonts {
  AppFonts._();

  static TextStyle playfairDisplay({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.playfairDisplay(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle inriaSerif({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.inriaSerif(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle poppins({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle inter({
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  // Playfair Display
  static TextStyle get pageHeading => playfairDisplay(
    fontSize: 38,
    fontWeight: FontWeight.w600,
    height: 1.08,
    color: AppColors.textHeading,
  );

  static TextStyle get noteCode => playfairDisplay(
    fontSize: 30,
    fontWeight: FontWeight.w600,
    height: 1.08,
    color: AppColors.textHeading,
  );

  static TextStyle get brandSplashLogin => playfairDisplay(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.24,
    color: AppColors.roastBrown,
  );

  static TextStyle get brandHeader => playfairDisplay(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.08,
    color: AppColors.textHeading,
  );

  // Inria Serif
  static TextStyle get tableNumber => inriaSerif(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.espressoDark,
  );

  static TextStyle get sectionHeading => inriaSerif(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.espressoDark,
  );

  static TextStyle get heroHeading => inriaSerif(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static TextStyle get reservationSubtitle => inriaSerif(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.espressoDark,
  );

  static TextStyle get heroSubtext => inriaSerif(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static TextStyle get tableMeta => inriaSerif(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: AppColors.espressoDark,
  );

  // Poppins
  static TextStyle poppinsButton(Color color) => poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: color,
  );

  static TextStyle get googleButton => poppins(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.roastBrown,
  );

  static TextStyle get loginInput => poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );

  static TextStyle get loginInputHint => poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.roastBrown,
  );

  static TextStyle get forgotPassword => poppins(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.roastBrown,
  );

  static TextStyle get createAccount => poppins(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.roastBrown,
  );

  // Inter
  static TextStyle get eyebrow => inter(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.6,
    color: AppColors.textPrice,
  );

  static TextStyle get eyebrowLight => eyebrow.copyWith(
    color: AppColors.textWarmLight,
  );

  static TextStyle get qrisTitle => inter(
    fontSize: 20,
    fontWeight: FontWeight.w300,
    height: 1.3,
    color: Colors.black,
  );

  static TextStyle get qrisNominal => inter(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.3,
    color: Colors.black,
  );

  static TextStyle qrisButton(Color color) => inter(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: color,
  );

  static TextStyle get totalAmount => inter(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrice,
  );

  static TextStyle get sectionLabel => inter(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.espressoDark,
  );

  static TextStyle get paymentLabel => inter(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textHeading,
  );

  static TextStyle get menuName => inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textHeading,
  );

  static TextStyle get tableAvailability => inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.espressoDark,
  );

  static TextStyle get ctaButton => inter(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static TextStyle get itemName => inter(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textHeading,
  );

  static TextStyle get bodyMuted => inter(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.3,
    color: AppColors.textMuted,
  );

  static TextStyle get inputLabel => inter(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.espressoDark,
  );

  static TextStyle minOrderStatus(Color color) => inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: color,
  );

  static TextStyle get menuPrice => inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrice,
  );

  static TextStyle get categoryChip => inter(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static TextStyle get floatingSubtext => inter(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.textWarmLight,
  );

  static TextStyle get floatingTitle => inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static TextStyle get infoMuted => inter(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  static TextStyle get timer => inter(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.textTimer,
  );

  static TextStyle get fieldCaption => inter(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  static TextStyle get tableMinOrder => inter(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.roastBrown,
  );
}

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final ColorScheme baseScheme = ColorScheme.fromSeed(
      seedColor: AppColors.roastBrown,
      brightness: Brightness.light,
    );
    final ColorScheme colorScheme = baseScheme.copyWith(
      primary: AppColors.roastBrown,
      onPrimary: Colors.white,
      secondary: AppColors.caramelAccent,
      onSecondary: Colors.white,
      surface: AppColors.creamSurface,
      onSurface: AppColors.textHeading,
    );

    final ThemeData base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.warmLatte,
    );

    final TextTheme interTextTheme = GoogleFonts.interTextTheme(base.textTheme)
        .apply(
          bodyColor: AppColors.textHeading,
          displayColor: AppColors.textHeading,
        );

    const OutlineInputBorder defaultBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide(color: AppColors.subtleBorder),
    );
    const OutlineInputBorder focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide(color: AppColors.roastBrown, width: 1.5),
    );
    const OutlineInputBorder errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide(color: AppColors.dangerRed),
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.warmLatte,
        foregroundColor: AppColors.espressoDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: AppFonts.brandHeader,
      ),
      textTheme: interTextTheme,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.creamSurface,
        hintStyle: AppFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: AppColors.textMuted,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: defaultBorder,
        enabledBorder: defaultBorder,
        focusedBorder: focusedBorder,
        errorBorder: errorBorder,
        focusedErrorBorder: errorBorder,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.subtleBorder,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
