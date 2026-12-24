// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:waitway_client/waitway_client.dart';

/// WaitWay design system tokens, typography, and bilingual helper utilities.
class WaitWayTheme {
  const WaitWayTheme._();

  static const Color charcoalBackground = Color(0xFF171717);
  static const Color charcoalSurface = Color(0xFF171717);
  static const Color cardSurface = Color(0xFF343434);
  static const Color cardElevated = Color(0xFF343434);

  static const Color rosePrimary = Color(0xFFE8A0BF);
  static const Color roseAccent = Color(0xFFF4C2D7);
  static const Color roseSoft = Color(0xFFFFF5F8);

  static const Color mintPositive = Color(0xFF34D399);
  static const Color amberModerate = Color(0xFFFBBF24);
  static const Color coralBusy = Color(0xFFFB7185);
  static const Color slateMuted = Color(0xFFC5B6BD);
  static const Color iceWhite = Color(0xFFFFF5F8);
  static const Color softText = Color(0xFFE8DCE1);

  static const Color glassBorder = Color(0x55E8A0BF);
  static const Color subtleBorder = Color(0x1EFFFFFF);

  static ThemeData darkTheme() {
    final base = ThemeData.dark(useMaterial3: true);
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(base.textTheme)
        .apply(
          bodyColor: iceWhite,
          displayColor: iceWhite,
        );

    return base.copyWith(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: charcoalBackground,
      canvasColor: charcoalSurface,
      colorScheme: const ColorScheme.dark(
        primary: rosePrimary,
        onPrimary: charcoalBackground,
        secondary: roseAccent,
        onSecondary: charcoalBackground,
        tertiary: roseSoft,
        surface: cardSurface,
        onSurface: iceWhite,
        error: coralBusy,
        onError: charcoalBackground,
      ),
      textTheme: textTheme.copyWith(
        displayLarge: GoogleFonts.spaceGrotesk(
          textStyle: textTheme.displayLarge,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.1,
          color: iceWhite,
        ),
        displayMedium: GoogleFonts.spaceGrotesk(
          textStyle: textTheme.displayMedium,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.8,
          color: iceWhite,
        ),
        headlineLarge: GoogleFonts.spaceGrotesk(
          textStyle: textTheme.headlineLarge,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
          color: iceWhite,
        ),
        headlineMedium: GoogleFonts.spaceGrotesk(
          textStyle: textTheme.headlineMedium,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: iceWhite,
        ),
        titleLarge: GoogleFonts.spaceGrotesk(
          textStyle: textTheme.titleLarge,
          fontWeight: FontWeight.w600,
          color: iceWhite,
        ),
        titleMedium: GoogleFonts.plusJakartaSans(
          textStyle: textTheme.titleMedium,
          fontWeight: FontWeight.w600,
          color: iceWhite,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: glassBorder, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: charcoalSurface,
        hintStyle: const TextStyle(color: slateMuted),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: rosePrimary, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: rosePrimary,
          foregroundColor: charcoalBackground,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: iceWhite,
          side: const BorderSide(color: glassBorder),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cardElevated,
        contentTextStyle: const TextStyle(
          color: iceWhite,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: rosePrimary),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static IconData iconForCategory(String iconKey) {
    return switch (iconKey) {
      'restaurant' => Icons.restaurant_rounded,
      'medical' => Icons.local_hospital_rounded,
      'bank' => Icons.account_balance_rounded,
      'civic' => Icons.assured_workload_rounded,
      'transit' => Icons.directions_transit_rounded,
      'retail' => Icons.shopping_bag_rounded,
      _ => Icons.place_rounded,
    };
  }

  static Color accentForCategory(String slug) {
    return switch (slug) {
      'food_canteens' => roseSoft,
      'healthcare_labs' => roseAccent,
      'banking_counters' => rosePrimary,
      'government_services' => const Color(0xFFE8A0BF),
      'transport_counters' => const Color(0xFFF4C2D7),
      'retail_checkout' => const Color(0xFFFFF5F8),
      _ => rosePrimary,
    };
  }

  static Color colorForEstimate(WaitEstimate estimate) {
    if (estimate.status != EstimateStatus.available ||
        estimate.estimatedMinutes == null) {
      return slateMuted;
    }
    final mins = estimate.estimatedMinutes!;
    if (mins <= 7) return mintPositive;
    if (mins <= 15) return amberModerate;
    return coralBusy;
  }

  static Color colorForCrowd(CrowdLevel level) {
    return switch (level) {
      CrowdLevel.noQueue => mintPositive,
      CrowdLevel.shortQueue => amberModerate,
      CrowdLevel.longQueue => coralBusy,
    };
  }

  static String englishCrowdLabel(CrowdLevel level) {
    return switch (level) {
      CrowdLevel.noQueue => 'No queue',
      CrowdLevel.shortQueue => 'Short queue',
      CrowdLevel.longQueue => 'Long queue',
    };
  }

  static String hindiCrowdLabel(CrowdLevel level) {
    return switch (level) {
      CrowdLevel.noQueue => 'कोई लाइन नहीं',
      CrowdLevel.shortQueue => 'छोटी लाइन',
      CrowdLevel.longQueue => 'लंबी लाइन',
    };
  }

  static String sourceLabel(ReportSource source) {
    return switch (source) {
      ReportSource.quickReport => 'Quick Report',
      ReportSource.queueTimer => 'Queue Timer',
      ReportSource.staffUpdate => 'Staff Demo',
      ReportSource.demoSeed => 'Demo Sample',
    };
  }

  static String formatWaitHeadline(WaitEstimate estimate) {
    return switch (estimate.status) {
      EstimateStatus.available when estimate.estimatedMinutes != null =>
        estimate.estimatedMinutes == 0
            ? '< 1 min'
            : '~${estimate.estimatedMinutes} min',
      EstimateStatus.stale => 'Unknown',
      EstimateStatus.insufficientData => 'Unknown',
      _ => 'Unknown',
    };
  }
}
